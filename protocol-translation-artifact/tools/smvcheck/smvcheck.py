#!/usr/bin/env python3
"""Check that the NuSMV model generated from IR has the same observable behaviour
as the SPIN state graph (dumped by spingraph.py + stable).

Observable relations (all compared in both directions):
  S  stable configurations (every endpoint at a protocol label)
  R  reachable data valuations (locals, globals, channel contents)
  V  data-level one-step changes  (prev data -> data, prev != data)
  D  direct label-to-label one-step changes between stable configurations
SMV ⊆ SPIN is one INVARSPEC per relation; SPIN ⊆ SMV uses a FROZENVAR that picks
an element, plus one CTL formula EF(hit(pick)) that must hold in every initial state.
"""
import json, os, re, subprocess, sys, argparse, time
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "spingraph"))
from compare import load

def parse(o):
    return o.split()

class Obs:
    def __init__(self, spec, mtypes, procs, smv_globals):
        self.spec, self.mt, self.procs, self.g = spec, mtypes, procs, smv_globals
        self.E = len(spec["endpoints"])
        self.labels = [ep["labels"] for ep in spec["endpoints"]]
        self.locals = [(i, v) for i, ep in enumerate(spec["endpoints"]) for v in ep.get("locals", [])]
    def mname(self, v):
        N = len(self.mt); return "M_" + self.mt[N - v]
    def lab(self, fields):
        c = []
        for i in range(self.E):
            li = int(fields[i])
            c.append(f"{self.procs[i]}_s = ST_{self.labels[i][li]}")
        return c
    def data(self, fields, prefix=""):
        c, k = [], 0
        for (i, v) in self.locals:
            x = fields[k]; k += 1
            c.append(f"{prefix}{self.procs[i]}_{v} = {'TRUE' if x == '1' else 'FALSE'}")
        for g in self.spec.get("globals", []):
            x = fields[k]; k += 1
            c.append(f"{prefix}{self.g[g]} = {x}")
        for ch in self.spec["channels"]:
            x = fields[k]; k += 1
            parts = x.split(":")
            c.append(f"{prefix}{ch}_len = {parts[0]}")
            for s, v in enumerate(parts[1:]):
                c.append(f"{prefix}{ch}_{s} = {self.mname(int(v))}")
        return c
    def datavars(self):
        vs = [f"{self.procs[i]}_{v}" for (i, v) in self.locals] + [self.g[g] for g in self.spec.get("globals", [])]
        for ch in self.spec["channels"]:
            vs += [f"{ch}_len", f"{ch}_0"]
        return vs

def conj(c): return "(" + " & ".join(c) + ")" if c else "TRUE"

def build(base, spec, sets, procs, smv_globals, out, which):
    text = open(base).read()
    mt = re.search(r"mtype\s*=\s*\{([^}]*)\}", open(spec["_pml"]).read()).group(1)
    mtypes = [m.strip() for m in mt.split(",") if m.strip()]
    ob = Obs(spec, mtypes, procs, smv_globals)
    S, E, I, T, D, V, R = sets
    stable = " & ".join(f"{procs[i]}_s in {{{', '.join('ST_' + l for l in ob.labels[i])}}}" for i in range(ob.E))
    dv = ob.datavars()
    E_ = ob.E
    def full(o, prefix=""):
        f = parse(o); lab = [(prefix + x) for x in ob.lab(f[:E_])]
        return conj(lab + ob.data(f[E_:], prefix))
    def dat(o, prefix=""):
        return conj(ob.data(parse(o), prefix))
    lines = [text, "", "-- conformance instrumentation", f"DEFINE cf_stable := {stable};"]
    hist = dv + [f"{p}_s" for p in procs]
    lines.append("VAR cf_started : boolean;")
    for v in hist:
        lines.append(f"VAR prev_{v} : {decl_of(text, v)};")
    lines.append("ASSIGN init(cf_started) := FALSE; next(cf_started) := TRUE;")
    for v in hist:
        lines.append(f"ASSIGN init(prev_{v}) := {v}; next(prev_{v}) := {v};")
    lines.append("DEFINE cf_prev_stable := " + " & ".join(f"prev_{procs[i]}_s in {{{', '.join('ST_' + l for l in ob.labels[i])}}}" for i in range(ob.E)) + ";")
    lines.append("DEFINE cf_same_data := " + " & ".join(f"prev_{v} = {v}" for v in dv) + ";")
    lines.append("DEFINE cf_same_lab := " + " & ".join(f"prev_{p}_s = {p}_s" for p in procs) + ";")
    specs = []
    if which == "sub":
        lines.append("DEFINE cf_inS := " + " | ".join(full(o) for o in sorted(S)) + ";")
        lines.append("DEFINE cf_inR := " + " | ".join(dat(o) for o in sorted(R)) + ";")
        lines.append("DEFINE cf_inV := " + " | ".join(conj([dat(a, 'prev_')[1:-1], dat(b)[1:-1]]) for a, b in sorted(V)) + ";")
        lines.append("DEFINE cf_inD := " + " | ".join(conj([full(a, 'prev_')[1:-1], full(b)[1:-1]]) for a, b in sorted(D)) + ";")
        lines += ["INVARSPEC NAME smv_S_sub_spin := cf_stable -> cf_inS;",
                  "INVARSPEC NAME smv_R_sub_spin := cf_inR;",
                  "INVARSPEC NAME smv_V_sub_spin := (cf_started & !cf_same_data) -> cf_inV;",
                  "INVARSPEC NAME smv_D_sub_spin := (cf_started & cf_prev_stable & cf_stable & !(cf_same_data & cf_same_lab)) -> cf_inD;"]
    else:
        rel = {"S": sorted(S), "R": sorted(R), "V": sorted(V), "D": sorted(D)}[which]
        n = len(rel)
        lines.append(f"FROZENVAR cf_pick : 0..{n - 1};")
        if which == "S":
            hit = [f"cf_pick = {k} : {full(o)};" for k, o in enumerate(rel)]
            cond = "cf_stable & cf_hit"
        elif which == "R":
            hit = [f"cf_pick = {k} : {dat(o)};" for k, o in enumerate(rel)]
            cond = "cf_hit"
        elif which == "V":
            hit = [f"cf_pick = {k} : {conj([dat(a, 'prev_')[1:-1], dat(b)[1:-1]])};" for k, (a, b) in enumerate(rel)]
            cond = "cf_started & cf_hit"
        else:
            hit = [f"cf_pick = {k} : {conj([full(a, 'prev_')[1:-1], full(b)[1:-1]])};" for k, (a, b) in enumerate(rel)]
            cond = "cf_started & cf_prev_stable & cf_stable & cf_hit"
        lines.append("DEFINE cf_hit := case\n  " + "\n  ".join(hit) + "\n  TRUE : FALSE;\nesac;")
        lines.append(f"SPEC NAME spin_{which}_sub_smv := EF ({cond});")
    open(out, "w").write("\n".join(lines) + "\n")

def decl_of(text, v):
    m = re.search(r"^\s*" + re.escape(v) + r"\s*:\s*([^;]*);", text, re.M)
    return m.group(1)

def strip_specs(text):
    return "\n".join(l for l in text.splitlines() if not re.match(r"\s*(LTLSPEC|SPEC|CTLSPEC|INVARSPEC|COMPUTE)\b", l))

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("smv"); ap.add_argument("spec"); ap.add_argument("graph"); ap.add_argument("out")
    ap.add_argument("--procs", required=True); ap.add_argument("--globals", default="{}")
    ap.add_argument("--pml", required=True); ap.add_argument("--picks", default="S,R,V,D")
    a = ap.parse_args()
    os.makedirs(a.out, exist_ok=True)
    spec = json.load(open(a.spec)); spec["_pml"] = a.pml
    sets = load(a.graph)
    base = os.path.join(a.out, "base.smv")
    open(base, "w").write(strip_specs(open(a.smv).read()))
    procs = a.procs.split(","); gl = json.loads(a.globals)
    res = {}
    for which in ["sub"] + [x for x in a.picks.split(",") if x]:
        f = os.path.join(a.out, f"check_{which}.smv")
        build(base, spec, sets, procs, gl, f, which)
        t = time.time()
        cmd = ["NuSMV", "-coi", f] if which == "sub" else ["NuSMV", f]
        r = subprocess.run(["NuSMV", "-dynamic", f], capture_output=True, text=True)
        outp = r.stdout + r.stderr
        open(f + ".log", "w").write(outp)
        for m in re.finditer(r"-- (?:invariant|specification) (.*?)\s+is (true|false)", outp):
            name = m.group(1)
            res[name[:60]] = m.group(2)
        res[f"time_{which}"] = round(time.time() - t, 2)
        if "error" in outp.lower() and "is true" not in outp and "is false" not in outp:
            res[f"error_{which}"] = outp[-800:]
    res["sizes"] = {k: len(x) for k, x in zip("SEITDVR", sets)}
    print(json.dumps(res, indent=1))
    json.dump(res, open(os.path.join(a.out, "result.json"), "w"), indent=1)

if __name__ == "__main__":
    main()
