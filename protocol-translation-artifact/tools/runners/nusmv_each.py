#!/usr/bin/env python3
"""Check every LTLSPEC/CTLSPEC/INVARSPEC of an SMV file in its own NuSMV process; record result and time.
Usage: nusmv_each.py <file.smv> <outdir> [timeout_s] [extra NuSMV args...]   env ONLY=theta2,theta3 restricts properties."""
import re, subprocess, sys, time, json, os
smv, out = sys.argv[1], sys.argv[2]
timeout = int(sys.argv[3]) if len(sys.argv) > 3 else 21600
extra = sys.argv[4:]  # e.g. -dynamic or -i ordfile
text = open(smv).read()
specs = re.findall(r'^(LTLSPEC|CTLSPEC|INVARSPEC) NAME (\w+)', text, re.M)
if os.environ.get('ONLY_LTL'): specs = [s for s in specs if s[0] in ('LTLSPEC','INVARSPEC') and not s[1].startswith('generated')]
if os.environ.get('ONLY'): keep = set(os.environ['ONLY'].split(',')); specs = [x for x in specs if x[1] in keep]
res = {}
os.makedirs(out, exist_ok=True)
for kind, name in specs:
    cmd = os.path.join(out, f"{name}.cmd")
    chk = {"LTLSPEC": "check_ltlspec", "CTLSPEC": "check_ctlspec", "INVARSPEC": "check_invar"}[kind]
    open(cmd, "w").write(f"go\n{chk} -P {name}\nquit\n")
    t = time.time()
    try:
        r = subprocess.run(["NuSMV", "-dynamic", *extra, "-source", cmd, smv], capture_output=True, text=True, timeout=timeout)
        o = r.stdout + r.stderr
        m = re.search(r"-- (?:specification|invariant) .* is (true|false)", o)
        verdict = m.group(1) if m else "error"
    except subprocess.TimeoutExpired as e:
        o = (e.stdout or b"").decode() if isinstance(e.stdout, bytes) else (e.stdout or "")
        verdict = "timeout"
    dt = round(time.time() - t, 2)
    open(os.path.join(out, f"{name}.log"), "w").write(o)
    res[name] = {"kind": kind, "verdict": verdict, "seconds": dt}
    print(name, kind, verdict, dt, flush=True)
json.dump(res, open(os.path.join(out, "results.json"), "w"), indent=1)
