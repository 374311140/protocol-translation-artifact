#!/bin/bash
# Reproduce all experiments.  Requires spin (6.5.2), NuSMV (2.5.4 or 2.7.1), gcc, python3 + antlr4 runtime.
# Usage: ./run_all.sh [models...]      default: tcp sctp dccp0 dccp1
# Results go to ./out ; DCCP-F (dccp1) needs ~6 GB RAM and several hours of NuSMV time.
set -u
H=$(cd "$(dirname "$0")" && pwd); cd $H
MODELS=${@:-tcp sctp dccp0 dccp1}
mkdir -p out/gen out/graph out/spin out/nusmv_input out/nusmv_state out/replay
gcc -O2 -w -o tools/spingraph/stable tools/spingraph/stable.c
gcc -O2 -w -o tools/spingraph/ctlgraph tools/spingraph/ctlgraph.c
( cd code && python3 -m pytest -q ) || exit 1
prop() { case $1 in dccp*) echo dccp;; *) echo $1;; esac; }
procs() { case $1 in tcp) echo TCP_AtoN,TCP_BtoN;; sctp) echo SCTP_AtoN,SCTP_BtoN;; *) echo DCCP_AtoN,DCCP_BtoN;; esac; }
globs() { case $1 in tcp) echo '{"state[0]":"state_0","state[1]":"state_1"}';; sctp) echo '{"st[0]":"st_0","st[1]":"st_1"}';; *) echo '{}';; esac; }
for m in $MODELS; do
  p=$(prop $m)
  # 1 convert: IR, round-trip Promela, SMV (input-variable encoding and legacy state encoding)
  python3 code/protocol_pipeline.py --input models/$m.pml --target pml --output-directory out/gen/$m --output-prefix $m --no-verify
  python3 code/protocol_pipeline.py --input models/$m.pml --target smv --properties props/$p.json --output-directory out/gen/$m --output-prefix $m --no-verify
  python3 code/protocol_pipeline.py --input models/$m.pml --target smv --properties props/$p.json --output-directory out/gen/${m}_state --output-prefix $m --no-verify --step-encoding state
  # 2 SPIN state graphs of the source (atomic init) and the round-trip model, observable relations
  L=22; [ $m = dccp1 ] && L=27
  python3 tools/spingraph/spingraph.py models/${m}_A.pml props/spec/${m}_src.json out/graph/${m}_srcA --log2 $L --w $L
  python3 tools/spingraph/spingraph.py out/gen/$m/$m.pml props/spec/${m}_rt.json out/graph/${m}_rt --log2 $L --w $L
  tools/spingraph/stable out/graph/${m}_srcA 2 noE; tools/spingraph/stable out/graph/${m}_rt 2 noE
  python3 tools/spingraph/compare.py out/graph/${m}_srcA out/graph/${m}_rt > out/graph/${m}_compare.json
  # 3 SMV-side conformance (subset invariants; add --picks S,R,V,D for the reverse direction on small models)
  if [ $m != dccp1 ]; then
    python3 tools/smvcheck/smvcheck.py out/gen/$m/$m.smv props/spec/${m}_rt.json out/graph/${m}_rt out/smvconf_$m \
        --procs $(procs $m) --globals "$(globs $m)" --pml models/$m.pml --picks S,D
  fi
  # 4 SPIN on the source model, NuSMV with both encodings
  W=20; [ $m = dccp1 ] && W=27
  SPIN_W=$W SPIN_M=10000000 python3 tools/runners/spin_each.py models/${m}_A.pml props/${p}_spin.json out/spin/$m
  ORD=""; [ $m = dccp1 ] && ORD="-i props/dccp_input.ord"
  python3 tools/runners/nusmv_each.py out/gen/$m/$m.verify.smv out/nusmv_input/$m 21600 $ORD
  ORD=""; [ $m = dccp1 ] && ORD="-i props/dccp_state.ord"
  python3 tools/runners/nusmv_each.py out/gen/${m}_state/$m.verify.smv out/nusmv_state/$m 21600 $ORD
done
# 5 CTL truth on the source state graphs (fields: 0/1 endpoint protocol state, then locals, globals, channels)
G=tools/spingraph/ctlgraph
[ -d out/graph/tcp_srcA ] && $G out/graph/tcp_srcA ctl "AG EF & = 2 0 = 3 0" "AG EF & = 2 4 = 3 4" "AG -> = 2 5 & EF = 2 7 EF = 2 8" > out/ctl_tcp.txt
[ -d out/graph/sctp_srcA ] && $G out/graph/sctp_srcA ctl "EF = 6 9" "EF = 7 9" "EF = 6 8" "EF = 7 8" "AG EF & = 6 0 = 7 0" > out/ctl_sctp.txt
for m in dccp0 dccp1; do
  [ -d out/graph/${m}_srcA ] && $G out/graph/${m}_srcA ctl "EF & = 0 5 = 1 5" "AG & -> = 0 6 = 2 1 -> = 1 6 = 3 1" "AG EF & = 0 0 = 1 0" "AG -> & = 0 5 = 1 5 EF = 0 6" > out/ctl_$m.txt
done
# 6 replay NuSMV counterexamples of violated properties on the source state graph
for m in dccp0 dccp1; do
  for p in theta1 theta3 theta6; do
    LOG=out/nusmv_input/$m/$p.log
    if [ -f $LOG ] && grep -q "is false" $LOG; then
      python3 tools/runners/smvtrace2obs.py $LOG props/spec/${m}_src.json models/$m.pml DCCP_AtoN,DCCP_BtoN '{}' out/replay/${m}_$p.obs
      $G out/graph/${m}_srcA replay out/replay/${m}_$p.obs > out/replay/${m}_$p.txt
    fi
  done
done
echo "all done; see out/"
