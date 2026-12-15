#!/bin/bash
# usage: run_mutants.sh <model> <propjson> <spinprops_rt> <procs> <globals> <mutants...>
# expects: out/gen/<model>/<model>.ir.json (from protocol_pipeline), out/graph/<model>_srcA (from spingraph+stable)
H=$(cd "$(dirname "$0")/../.." && pwd)
M=$1; P=$2; SP=$3; PROCS=$4; GL=$5; shift 5
mkdir -p $H/out/mut && cd $H/out/mut
for mm in "$@"; do
  D=${M}_$mm
  rm -rf $D; python3 $H/tools/mutate/mutate.py $H/out/gen/$M/$M.ir.json $mm $D $P || continue
  if [ -f $D/mut.pml ]; then
    python3 $H/tools/spingraph/spingraph.py $D/mut.pml $H/props/spec/${M}_rt.json $D/graph --log2 27 --w 26 > $D/graph.log 2>&1
    $H/tools/spingraph/stable $D/graph 2 noE 2>/dev/null
    python3 $H/tools/spingraph/compare.py $H/out/graph/${M}_srcA $D/graph > $D/conformance.json
    rm -f $D/graph/edges.bin $D/graph/pan
    python3 $H/tools/runners/spin_each.py $D/mut.pml $SP $D/spin > $D/spin.log 2>&1
  else
    python3 $H/tools/smvcheck/smvcheck.py $D/mut.smv $H/props/spec/${M}_rt.json $H/out/graph/${M}_rt $D/smvconf --procs $PROCS --globals "$GL" --pml $H/models/$M.pml --picks "" > $D/smvconf.log 2>&1
  fi
  ONLY_LTL=1 python3 $H/tools/runners/nusmv_each.py $D/mut.verify.smv $D/nusmv 3600 > $D/nusmv.log 2>&1
  echo "done $D"
done
