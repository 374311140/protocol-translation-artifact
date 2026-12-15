"""Prepare paper LTL checks for the selected TCP/DCCP round-trip experiments.

The generic converter is unchanged. DCCP's verification-only copy observes each
IR PC at edge commit, and toggles a bit iff that PC changes. A non-atomic skip
separates monitored edges, so adjacent atomic fragments cannot form a chain.
"""
import argparse
from collections import Counter
import hashlib
import json
from pathlib import Path
import re
import sys

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('--protocol', choices=['TCP', 'DCCP'], required=True)
parser.add_argument('--code', type=Path, required=True)
parser.add_argument('--directory', type=Path, required=True)
parser.add_argument('--properties', type=Path, required=True)
args = parser.parse_args()
sys.path.insert(0, str(args.code))
sys.dont_write_bytecode = True
from pml2smv_ir_v4 import load_ir_json
from ir_to_promela import ir_to_promela

prefix = args.protocol.lower()
ir_path = args.directory / f'{prefix}_roundtrip.ir.json'
base_path = args.directory / f'{prefix}_roundtrip.pml'
model = load_ir_json(str(ir_path))
properties = json.loads(args.properties.read_text(encoding='utf-8-sig'))
model.ctl_properties = {}
model.ltl_properties = dict(properties['ltl_properties']) if args.protocol == 'TCP' else {}
generated = ir_to_promela(model)
audit = {'protocol': args.protocol, 'ir_sha256': hashlib.sha256(ir_path.read_bytes()).hexdigest(),
         'base_pml_sha256': hashlib.sha256(base_path.read_bytes()).hexdigest(),
         'ctl': 'Not checked by SPIN', 'instrumentation': []}
assert generated.split('\nltl ', 1)[0] == base_path.read_text(encoding='utf-8').split('\nltl ', 1)[0], 'Base PML differs from IR generation'

if args.protocol == 'DCCP':
    expected_properties = {
        'theta1': '!(eventually (always (((next(DCCP_AtoN_s) == DCCP_AtoN_s) && (next(DCCP_BtoN_s) == DCCP_BtoN_s)))))',
        'theta2': 'always !((DCCP_AtoN_s == ST_TIMEWAIT) && (DCCP_BtoN_s == ST_TIMEWAIT))',
        'theta3': 'always !((DCCP_AtoN_s == ST_CLOSEREQ) && (DCCP_BtoN_s == ST_CLOSEREQ))',
    }
    compact = lambda s: re.sub(r'\s+', '', s)
    assert {k: compact(v) for k, v in properties['ltl_properties'].items()} == {k: compact(v) for k, v in expected_properties.items()}, 'This DCCP observation mapping only supports the documented three paper properties'
    audit['original_ltl'] = properties['ltl_properties']
    # Fail rather than instrument a different model/layout silently.
    endpoints = [p for p in model.processes if p.name in {'DCCP_AtoN', 'DCCP_BtoN'}]
    assert len(endpoints) == 2 and all(p.parameter_vars['i']['value'] in [0, 1, '0', '1'] for p in endpoints)
    assert len({str(p.parameter_vars['i']['value']) for p in endpoints}) == 2
    audit['instances'] = [
        {'instance': p.name, 'index': p.parameter_vars['i']['value'],
         'state_codes': {s: j for j, s in enumerate(dict.fromkeys([p.initial_state] + p.states))}}
        for p in endpoints
    ]
    assert not model.ltl_properties
    pattern = re.compile(r'(/\* Source instance: (\w+) \*/\nproctype (\w+)\([^\n]*\) \{\n)(.*?)(\n\})', re.S)
    state_codes = None
    known_names = {p.name: p for p in endpoints}

    def normalize(text):
        return re.sub(r'\s+', '', text).replace('True', 'true').replace('False', 'false')

    def instrument(match):
        global state_codes
        header, name, template, body, closing = match.groups()
        if name not in known_names:
            return match[0]
        proc = known_names[name]
        states = list(dict.fromkeys([proc.initial_state] + proc.states))
        codes = {state: index for index, state in enumerate(states)}
        if state_codes is not None:
            assert all(codes[s] == state_codes[s] for s in ['TIMEWAIT', 'CLOSEREQ'])
        state_codes = codes
        channels = list(dict.fromkeys(t.channel for e in proc.transitions for t in e.triggers))
        aliases = {name: f'ir_chan_{i}' for i, name in enumerate(channels)}
        def rename(text):
            return re.sub(r'\b\w+\b', lambda m: aliases.get(m[0], m[0]), str(text))
        expected = []
        for edge in proc.transitions:
            assert not edge.is_else
            if edge.triggers:
                t = edge.triggers[0]
                fields = (t.variables if t.action_type == 'receive' else t.messages) or [t.message]
                primitive = aliases[t.channel] + ('?' if t.action_type == 'receive' else '!') + ', '.join(map(rename, fields))
            elif edge.actions:
                a = edge.actions[0]
                primitive = rename(a.target) + '=' + rename(a.value)
            else:
                primitive = 'timeout' if edge.is_timeout else rename(edge.guard or 'true')
            expected.append((edge.source, edge.target, normalize(primitive)))
        observed, output, source = [], [], None
        for line in body.splitlines():
            label = re.fullmatch(r'(\w+):', line)
            if label:
                source = label[1]
                output.append(line)
                continue
            stripped = line.strip()
            if source not in codes or not stripped or stripped in {'if', 'do', 'fi;', 'od;'}:
                output.append(line)
                continue
            # Local declarations precede the initial label; ir_finished is not an IR edge.
            if source is None or stripped.startswith('ir_finished:'):
                output.append(line)
                continue
            branch = stripped.startswith(':: ')
            statement = stripped[3:] if branch else stripped
            jump = re.fullmatch(r'(.*?)\s*(?:;|->)\s*goto\s+(\w+);?', statement)
            if jump:
                primitive, target = jump[1].strip(), jump[2]
            else:
                assert branch, f'Unrecognized emitted statement: {line}'
                primitive, target = re.sub(r'\s*->\s*skip$', '', statement), source
            assert target in codes, f'Unknown target {target}'
            observed.append((source, target, normalize(primitive)))
            updates = f'ir_observed_pc[i] = {codes[target]};'
            if source != target:
                updates += ' ir_change_bit[i] = 1 - ir_change_bit[i];'
            lead = '    :: ' if branch else '    '
            # One IR primitive + observation update; never merge two IR edges.
            output.append(f'{lead}atomic {{ {primitive}; {updates} }}; skip; goto {target};')
        assert Counter(expected) == Counter(observed), 'IR-edge/monitor audit failed'
        audit['instrumentation'].append({'instance_template': name, 'template': template,
                                        'states': codes, 'checked_edges': len(observed)})
        return header + '\n'.join(output) + closing

    generated = pattern.sub(instrument, generated)
    assert state_codes and audit['instrumentation']
    # i=0/1 and initial-state code 0 match the two observed instances.
    generated = 'int ir_observed_pc[2];\nbit ir_change_bit[2];\n' + generated
    generated += f'\n#define OBS_TIMEWAIT {state_codes["TIMEWAIT"]}\n#define OBS_CLOSEREQ {state_codes["CLOSEREQ"]}\n'
    generated += '''
/* theta1: infinitely many changes of at least one endpoint's full IR PC.
   On a finite PC domain this is equivalent to !F G(X(a)=a && X(b)=b).
   It does not assert eventual connection establishment or closure. */
ltl theta1 { (([] <> (ir_change_bit[0] == 0)) && ([] <> (ir_change_bit[0] == 1))) || (([] <> (ir_change_bit[1] == 0)) && ([] <> (ir_change_bit[1] == 1))) }
ltl theta2 { [] !((ir_observed_pc[0] == OBS_TIMEWAIT) && (ir_observed_pc[1] == OBS_TIMEWAIT)) }
ltl theta3 { [] !((ir_observed_pc[0] == OBS_CLOSEREQ) && (ir_observed_pc[1] == OBS_CLOSEREQ)) }
'''
    audit['theta1_scope'] = 'Full IR PCs, including microstates, matching the existing NuSMV formula; not merely protocol-state progress.'
    audit['edge_boundary'] = 'atomic { one IR primitive; observe target; toggle on PC change }; non-atomic skip; goto target'
    audit['relation'] = 'At each committed edge, observed_pc[i] is the target IR node. Intermediate observer control steps are stuttering steps.'

target = args.directory / f'{prefix}_properties.pml'
target.write_text(generated, encoding='utf-8')
(args.directory / f'{prefix}_observation_map.json').write_text(json.dumps(audit, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(target)
