"""Structural round-trip audit; this is not a semantic-equivalence proof."""
import argparse
from collections import Counter
import json
from pathlib import Path
import re
import sys

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('--code', required=True, type=Path)
parser.add_argument('--ir', required=True, type=Path)
parser.add_argument('--pml', required=True, type=Path)
args = parser.parse_args()
sys.path.insert(0, str(args.code))
sys.dont_write_bytecode = True
from pml2smv_ir_v4 import PMLToIRConverter, load_ir_json
from pml_visitor_v4 import parse_pml

original = load_ir_json(str(args.ir))
restored = PMLToIRConverter(parse_pml(args.pml.read_text(encoding='utf-8'), silent=True)).convert()

def canonical(value):
    value = re.sub(r'\s+', '', str(value))
    return re.sub(r'\b(?:True|False)\b', lambda m: m[0].lower(), value)

def effects(proc):
    values = []
    for edge in proc.transitions:
        for trigger in edge.triggers:
            fields = trigger.variables if trigger.action_type == 'receive' else trigger.messages
            fields = fields or [trigger.message]
            values.append((trigger.action_type, trigger.channel, tuple(map(canonical, fields))))
        for action in edge.actions:
            values.append(('assign', canonical(action.target), canonical(action.value)))
    return Counter(values)

checks = {
    'message_types': set(original.mtype) == set(restored.mtype),
    'channel_capacity_and_fields': original.channel_details == restored.channel_details,
    'global_declarations': original.global_variables == restored.global_variables,
    'global_initializers': original.init_assignments == restored.init_assignments,
    'process_count': len(original.processes) == len(restored.processes),
}
for index, (before, after) in enumerate(zip(original.processes, restored.processes)):
    checks[f'process_{index}_effects'] = effects(before) == effects(after)
    checks[f'process_{index}_parameter_bindings'] = before.parameter_vars == after.parameter_vars
    checks[f'process_{index}_local_initializers'] = before.local_initial_values == after.local_initial_values

print(json.dumps({'checks': checks, 'all_passed': all(checks.values()),
                  'scope': 'Declarations, initialization, instance count and action multiset only; '
                           'control-flow ordering and full trace equivalence require further checks.'},
                 ensure_ascii=False, indent=2))
raise SystemExit(0 if all(checks.values()) else 1)
