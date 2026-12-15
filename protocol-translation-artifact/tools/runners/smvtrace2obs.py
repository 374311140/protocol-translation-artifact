#!/usr/bin/env python3
"""Convert a NuSMV counterexample (log text) into the observation format of spingraph,
so that it can be replayed on the SPIN state graph of the *source* Promela model."""
import json, re, sys
log, spec, pml, procs, gmap, out = sys.argv[1], sys.argv[2], sys.argv[3], sys.argv[4].split(","), json.loads(sys.argv[5]), sys.argv[6]
spec = json.load(open(spec))
mt = [m.strip() for m in re.search(r"mtype\s*=\s*\{([^}]*)\}", open(pml).read()).group(1).split(",") if m.strip()]
N = len(mt)
text = open(log).read()
text = text[text.find("Trace Type: Counterexample"):]
states, cur, loop = [], {}, None
for line in text.splitlines():
    line = line.strip()
    if line.startswith("-- Loop starts here"):
        loop = len(states)
    elif line.startswith("-> State:"):
        states.append(cur.copy()) if cur and states is not None and False else None
        cur = dict(cur); states.append(cur)
    elif "=" in line and states:
        k, v = [x.strip() for x in line.split("=", 1)]
        cur[k] = v
# the list holds references; rebuild proper snapshots
snap, acc = [], {}
idx = 0
for line in text.splitlines():
    line = line.strip()
    if line.startswith("-> State:"):
        if idx: snap.append(dict(acc))
        idx += 1
    elif "=" in line and idx:
        k, v = [x.strip() for x in line.split("=", 1)]
        acc[k] = v
if idx: snap.append(dict(acc))
labels = [ep["labels"] for ep in spec["endpoints"]]
def obs(s):
    f = []
    for i, p in enumerate(procs):
        st = s[f"{p}_s"]
        name = st[3:] if st.startswith("ST_") else st
        if name.startswith("__entry"):
            f.append("0")      # entry stutter = initial protocol state
        elif name in labels[i]:
            f.append(str(labels[i].index(name)))
        else:
            f.append("-1")
    for i, ep in enumerate(spec["endpoints"]):
        for v in ep.get("locals", []):
            f.append("1" if s[f"{procs[i]}_{v}"] == "TRUE" else "0")
    for g in spec.get("globals", []):
        f.append(s[gmap[g]])
    for ch in spec["channels"]:
        n = int(s[f"{ch}_len"]); item = str(n)
        for k in range(n):
            val = s[f"{ch}_{k}"]; item += ":" + str(N - mt.index(val[2:]))
        f.append(item)
    return " ".join(f)
lines = []
for k, s in enumerate(snap):
    if loop is not None and k == loop: lines.append("LOOP")
    lines.append(obs(s))
open(out, "w").write("\n".join(lines) + "\n")
print(f"{len(snap)} states, loop at {loop}")
