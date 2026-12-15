#!/usr/bin/env python3
"""Explore the full SPIN state graph of a Promela model and dump, for every
reachable state, a projection onto observable variables, plus every edge.

The graph comes from SPIN's own pan verifier (no partial-order reduction), so the
result does not depend on our Promela parser.  Observables are given in a spec:
  endpoints: [{pid, proctype, labels:[...], locals:[...]}]   (pc projected to label index or -1)
  globals:   ["st[0]", ...]
  channels:  ["AtoN", ...]                                    (length and all slot fields)
"""
import json, os, re, shutil, subprocess, sys, argparse

SPIN = os.environ.get("SPIN", "spin")
HERE = os.path.dirname(os.path.abspath(__file__))

def run(cmd, cwd, **kw):
    r = subprocess.run(cmd, cwd=cwd, shell=isinstance(cmd, str), capture_output=True, text=True, **kw)
    if r.returncode != 0:
        raise RuntimeError(f"{cmd} failed:\n{r.stdout}\n{r.stderr}")
    return r.stdout + r.stderr

def strip_ltl(text):
    # remove ltl blocks: ltl name { ... } with balanced braces
    out, i = [], 0
    for m in re.finditer(r'\bltl\s+\w+\s*\{', text):
        pass
    res = ""; i = 0
    pat = re.compile(r'\bltl\s+\w+\s*\{')
    while True:
        m = pat.search(text, i)
        if not m:
            res += text[i:]; break
        res += text[i:m.start()]
        depth, j = 1, m.end()
        while depth:
            if text[j] == '{': depth += 1
            elif text[j] == '}': depth -= 1
            j += 1
        i = j
    return res

def label_states(model_text, spec, work):
    refs = []
    for ep in spec["endpoints"]:
        for lab in ep["labels"]:
            refs.append((ep["pid"], ep["proctype"], lab))
    claim = "never {\n  do\n  :: (" + " || ".join(f"{pt}[{pid}]@{lab}" for pid, pt, lab in refs) + ") -> skip\n  :: true\n  od\n}\n"
    open(os.path.join(work, "probe.pml"), "w").write(model_text + "\n" + claim)
    run([SPIN, "-o2", "-o3", "-a", "probe.pml"], work)
    pm = open(os.path.join(work, "pan.m")).read()
    m = re.search(r'if \(!\((.*?)\)\)\s*\n\s*continue;', pm[pm.find("CLAIM never_0"):], re.S)
    expr = m.group(1)
    hits = re.findall(r'\(\(int\)\(\((P\d+) \*\)Pptr\(BASE\+(\d+)\)\)->_p\)==(\d+)\)', expr)
    if len(hits) != len(refs):
        raise RuntimeError(f"label probe mismatch {len(hits)} vs {len(refs)}")
    table, ptype = {}, {}
    for (pid, pt, lab), (ps, pid2, st) in zip(refs, hits):
        assert int(pid2) == pid
        table.setdefault(pid, []).append(int(st))
        ptype[pid] = ps
    return table, ptype

def gen_hook(spec, table, ptype):
    L = ["#include <stdint.h>", "#include <stdlib.h>",
         "static uint64_t *OBS_H=0; static FILE *OBS_FE=0,*OBS_FN=0; static uint64_t *OBS_SEEN=0; static uint64_t OBS_MASK=0;",
         "static uint64_t obs_hash(const unsigned char*p,int n){uint64_t h=1469598103934665603ULL;for(int i=0;i<n;i++){h^=p[i];h*=1099511628211ULL;}h^=h>>29;h*=0xbf58476d1ce4e5b9ULL;h^=h>>32;return h?h:1;}",
         "static uint64_t OBS_CNT=0; static int obs_seen(uint64_t h){uint64_t i=h&OBS_MASK;while(OBS_SEEN[i]){if(OBS_SEEN[i]==h)return 0;i=(i+1)&OBS_MASK;}OBS_SEEN[i]=h; if(++OBS_CNT*10>OBS_MASK*7){fprintf(stderr,\"OBS table full; rerun with larger --log2\\n\"); exit(3);} return 1;}",
         "void OBS_DONE(void);","void OBS_DOWN(void){",
         " if(!OBS_H){ int k=atoi(getenv(\"OBS_LOG2\")?getenv(\"OBS_LOG2\"):\"22\"); OBS_MASK=(1ULL<<k)-1; OBS_SEEN=calloc(1ULL<<k,8); OBS_H=calloc(maxdepth+4,8); OBS_FE=fopen(\"edges.bin\",\"wb\"); OBS_FN=fopen(\"nodes.txt\",\"w\"); setvbuf(OBS_FE,0,_IOFBF,1<<22); setvbuf(OBS_FN,0,_IOFBF,1<<22); atexit(OBS_DONE);}",
         " uint64_t h=obs_hash((const unsigned char*)&now, vsize);",
         " OBS_H[depth]=h;",
         " if(depth>0){uint64_t e[2]={OBS_H[depth-1],h}; fwrite(e,8,2,OBS_FE);}",
         " if(!obs_seen(h)) return;",
         " fprintf(OBS_FN,\"%016llx\",(unsigned long long)h);"]
    for ep in spec["endpoints"]:
        pid, P = ep["pid"], ptype[ep["pid"]]
        sts = table[pid]
        cases = " ".join(f"case {s}: li={i}; break;" for i, s in enumerate(sts))
        L.append(f" {{ int li=-2; if (BASE+{pid} < now._nr_pr) {{ int pc=((int)(({P} *)Pptr(BASE+{pid}))->_p); li=-1; switch(pc){{ {cases} default: break; }} }} fprintf(OBS_FN,\" %d\",li); }}")
    for ep in spec["endpoints"]:
        pid, P = ep["pid"], ptype[ep["pid"]]
        for v in ep.get("locals", []):
            L.append(f" if (BASE+{pid} < now._nr_pr) fprintf(OBS_FN,\" %d\",(int)(({P} *)Pptr(BASE+{pid}))->{v}); else fprintf(OBS_FN,\" x\");")
    for g in spec.get("globals", []):
        L.append(f" fprintf(OBS_FN,\" %d\",(int)now.{g});")
    for c in spec.get("channels", []):
        nf = spec.get("chanfields", {}).get(c, 1)
        L.append(f" {{ int q=now.{c}; if(q<=0||q>(int)now._nr_qs){{fprintf(OBS_FN,\" q\");}} else {{ int n=q_len(q); fprintf(OBS_FN,\" %d\",n); for(int s=0;s<n;s++) for(int f=0;f<{nf};f++) fprintf(OBS_FN,\":%d\",qrecv(q,s,f,0)); }} }}")
    L.append(' fputc(\'\\n\',OBS_FN);')
    L.append("}")
    L.append("void OBS_DONE(void){ if(OBS_FE){fclose(OBS_FE);fclose(OBS_FN);OBS_FE=0;} }")
    return "\n".join(L) + "\n"

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("model"); ap.add_argument("spec"); ap.add_argument("out")
    ap.add_argument("--log2", default="22"); ap.add_argument("--w", default="24")
    a = ap.parse_args()
    spec = json.load(open(a.spec))
    os.makedirs(a.out, exist_ok=True)
    text = strip_ltl(open(a.model).read())
    table, ptype = label_states(text, spec, a.out)
    open(os.path.join(a.out, "model.pml"), "w").write(text)
    run([SPIN, "-o2", "-o3", "-a", "model.pml"], a.out)
    pc = open(os.path.join(a.out, "pan.c")).read()
    # never abort on stuttering self-loops (`:: skip` in a do); they are legitimate behaviour
    pt = open(os.path.join(a.out, "pan.t")).read().replace('printf("conditional self-loop\\n");', 'printf("conditional self-loop\\n"); if(0)')
    open(os.path.join(a.out, "pan.t"), "w").write(pt)
    i = pc.index("\nnew_state(void)")
    j = pc.index("\nDown:\n", i)
    pc = pc[:j] + "\nDown:\n\tOBS_DOWN();\n" + pc[j + len("\nDown:\n"):]
    k = pc.index('#include "pan.h"') + len('#include "pan.h"')
    pc = pc[:k] + "\nvoid OBS_DOWN(void); void OBS_DONE(void);\n" + pc[k:]
    pc += "\n" + gen_hook(spec, table, ptype)
    open(os.path.join(a.out, "pan.c"), "w").write(pc)
    run("gcc -O2 -w -DNOREDUCE -DSAFETY -DNOCLAIM -DCOLLAPSE -o pan pan.c", a.out)
    env = dict(os.environ, OBS_LOG2=a.log2)
    out = subprocess.run(["./pan", "-m50000000", "-c0", "-n", f"-w{a.w}"], cwd=a.out, capture_output=True, text=True, env=env).stdout
    open(os.path.join(a.out, "pan.out"), "w").write(out)
    meta = {"labels": {ep["pid"]: ep["labels"] for ep in spec["endpoints"]}, "label_states": table,
            "pan": re.findall(r"(\d+) states, stored|(\d+) transitions", out)}
    json.dump(meta, open(os.path.join(a.out, "meta.json"), "w"), indent=1)
    print(out[out.find("State-vector"):out.find("hash conflicts")])

if __name__ == "__main__":
    main()
