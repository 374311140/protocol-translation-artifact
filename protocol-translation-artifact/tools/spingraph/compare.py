#!/usr/bin/env python3
"""Compare stable-configuration quotients of two SPIN graph dumps."""
import sys, json, collections
def load(d):
    obs = {}
    for line in open(f"{d}/obs.txt"):
        i, s = line.rstrip("\n").split(" ", 1); obs[int(i)] = s
    S, E, I, T, D, V, R = set(), set(), set(), set(), set(), set(), set()
    for line in open(f"{d}/sedges.txt"):
        f = line.split()
        if f[0] == "S": S.add(obs[int(f[1])])
        elif f[0] == "E": E.add((obs[int(f[1])], obs[int(f[2])]))
        elif f[0] == "I": I.add(obs[int(f[1])])
        elif f[0] == "T": T.add((obs[int(f[1])], int(f[2])))
        elif f[0] == "D": D.add((obs[int(f[1])], obs[int(f[2])]))
        elif f[0] == "V": V.add((obs[int(f[1])], obs[int(f[2])]))
        elif f[0] == "R": R.add(obs[int(f[1])])
    return S, E, I, T, D, V, R
def main(a, b):
    A, B = load(a), load(b)
    names = ["stable configurations", "stable edges", "initial stable configs", "terminal configs", "direct stable steps", "data-level steps", "reachable data"]
    res = {}
    for n, x, y in zip(names, A, B):
        res[n] = {"A": len(x), "B": len(y), "A-B": len(x - y), "B-A": len(y - x), "equal": x == y}
    print(json.dumps(res, indent=1, ensure_ascii=False))
    return res
if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2])
