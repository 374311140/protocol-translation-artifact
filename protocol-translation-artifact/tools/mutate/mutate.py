#!/usr/bin/env python3
"""Inject semantic faults into a JSON IR (so that *both* backends inherit them),
or into the SMV backend only, to test whether cross-tool agreement and our
independent conformance check detect translation faults."""
import json, sys, copy, os
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "code"))
from pml2smv_ir_v4 import load_ir_json
from pml2smv_bounded_v2 import ir_to_smv
from ir_to_promela import ir_to_promela

def m_else_true(d):
    n = 0
    for f in d["fsm"]:
        for t in f["transitions"]:
            if t.get("else"):
                del t["else"]; n += 1
    return n
def m_timeout_true(d):
    n = 0
    for f in d["fsm"]:
        for t in f["transitions"]:
            if t.get("guard") == ["timeout"]:
                t["guard"] = ["true"]; n += 1
    return n
def m_drop_guard(d):
    n = 0
    for f in d["fsm"]:
        for t in f["transitions"]:
            if t.get("guard") and t["guard"] != ["timeout"]:
                t["guard"] = ["true"]; n += 1
    return n
def m_recv_any(d):
    n = 0
    for f in d["fsm"]:
        used = False
        for t in f["transitions"]:
            for tr in t.get("trigger", []):
                if tr["type"] == "recv" and not tr.get("is_variable"):
                    tr["messages"] = ["mut_any"]; tr["is_variable"] = True; n += 1; used = True
        if used:
            f["local_variables"].append({"name": "mut_any", "type": "mtype"})
    return n
def m_merge_micro(d):
    """Merge q -a-> m -b-> q' (m internal, single in/out edge) into one atomic edge."""
    n = 0
    for f in d["fsm"]:
        changed = True
        while changed:
            changed = False
            ins, outs = {}, {}
            for t in f["transitions"]:
                ins.setdefault(t["to"], []).append(t); outs.setdefault(t["from"], []).append(t)
            for s in list(f["states"]):
                if not s.startswith("__micro"): continue
                if len(ins.get(s, [])) != 1 or len(outs.get(s, [])) != 1: continue
                a, b = ins[s][0], outs[s][0]
                if a.get("else") or b.get("else") or b.get("guard") or a.get("guard") == ["timeout"]: continue
                ta, tb = a.get("trigger", []), b.get("trigger", [])
                if any(x["type"] == y["type"] for x in ta for y in tb): continue
                if (ta and tb and ta[0]["channel"] == tb[0]["channel"]): continue
                if a.get("actions") and b.get("actions"): continue
                if (a.get("actions") or ta) and tb and tb[0]["type"] == "recv": continue  # keep receive first
                a["to"] = b["to"]; a["trigger"] = ta + tb
                if b.get("actions"): a["actions"] = a.get("actions", []) + b["actions"]
                f["transitions"].remove(b); f["states"].remove(s); n += 1; changed = True
                break
    return n
MUT = {"M1_else_true": m_else_true, "M2_timeout_true": m_timeout_true, "M3_drop_guard": m_drop_guard,
       "M4_recv_any": m_recv_any, "M5_merge_atomic": m_merge_micro}
if __name__ == "__main__":
    ir, mut, out = sys.argv[1], sys.argv[2], sys.argv[3]
    props = sys.argv[4] if len(sys.argv) > 4 else None
    os.makedirs(out, exist_ok=True)
    d = json.load(open(ir))
    if mut == "M6_legacy_encoding":
        n = 1
    else:
        n = MUT[mut](d)
    print(f"{mut}: {n} sites")
    if n == 0: sys.exit(3)
    p = os.path.join(out, "mut.ir.json"); json.dump(d, open(p, "w"), indent=1)
    m = load_ir_json(p)
    if props:
        sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "code"))
        from add_ir_properties import load_property_file
        from protocol_pipeline import _with_properties
        from pathlib import Path
        mv = load_ir_json(p); _with_properties(mv, Path(props), None)
    else:
        mv = m
    enc = "state" if mut == "M6_legacy_encoding" else "input"
    open(os.path.join(out, "mut.smv"), "w").write(ir_to_smv(m, enc))
    if props: open(os.path.join(out, "mut.verify.smv"), "w").write(ir_to_smv(mv, enc))
    if mut not in ("M5_merge_atomic", "M6_legacy_encoding"):
        mm = copy.deepcopy(m); mm.ltl_properties = {}; mm.ctl_properties = {}
        open(os.path.join(out, "mut.pml"), "w").write(ir_to_promela(mm))
