#!/usr/bin/env python3
"""Run SPIN on a source Promela model for each property (LTL or invalid-end-state check)."""
import json, os, re, subprocess, sys, time
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "spingraph"))
from spingraph import strip_ltl
model, propfile, out = sys.argv[1], sys.argv[2], sys.argv[3]
props = json.load(open(propfile))
os.makedirs(out, exist_ok=True)
base = strip_ltl(open(model).read())
res = {}
for name, f in props.items():
    d = os.path.join(out, name); os.makedirs(d, exist_ok=True)
    if f == "DEADLOCK":
        open(os.path.join(d, "m.pml"), "w").write(base)
        comp = "gcc -O2 -w -DSAFETY -DNOCLAIM -DCOLLAPSE -o pan pan.c"
        run = ["./pan", "-m" + os.environ.get("SPIN_M","10000000"), "-w" + os.environ.get("SPIN_W","27")]
    else:
        open(os.path.join(d, "m.pml"), "w").write(base + f"\nltl {name} {{ {f} }}\n")
        comp = "gcc -O2 -w -DCOLLAPSE -o pan pan.c"
        run = ["./pan", "-a", "-f", "-m" + os.environ.get("SPIN_M","10000000"), "-w" + os.environ.get("SPIN_W","27"), "-N", name]
    t = time.time()
    subprocess.run(["spin", "-a", "m.pml"], cwd=d, capture_output=True, text=True)
    pt = os.path.join(d, "pan.t")
    if os.path.exists(pt):
        s = open(pt).read().replace('printf("conditional self-loop\\n");', 'printf("conditional self-loop\\n"); if(0)')
        open(pt, "w").write(s)
    subprocess.run(comp, cwd=d, shell=True, capture_output=True, text=True)
    r = subprocess.run(run, cwd=d, capture_output=True, text=True, timeout=21600)
    dt = round(time.time() - t, 2)
    o = r.stdout + r.stderr
    open(os.path.join(d, "pan.out"), "w").write(o)
    err = re.search(r"errors: (\d+)", o)
    st = re.search(r"(\d+) states, stored", o)
    mem = re.search(r"([\d.]+)\s+total actual memory usage", o)
    verdict = "error" if not err else ("true" if err.group(1) == "0" else "false")
    res[name] = {"verdict": verdict, "seconds": dt, "states": int(st.group(1)) if st else None,
                 "memMB": float(mem.group(1)) if mem else None}
    print(name, res[name], flush=True)
json.dump(res, open(os.path.join(out, "results.json"), "w"), indent=1)
