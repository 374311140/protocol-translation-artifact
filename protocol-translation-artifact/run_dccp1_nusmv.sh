#!/bin/bash
# DCCP-F：两种编码下逐条NuSMV验证，按性质并行。
# 用法：./run_dccp1_nusmv.sh [并行进程数，默认4]
# 可选环境变量：THETAS="theta2 theta3"（只跑部分性质）；ENCS="input"（只跑一种编码）；LIMIT=21600（单条上限，秒）
set -u
cd "$(dirname "$0")"
P=${1:-4}; THETAS=${THETAS:-"theta1 theta2 theta3 theta4 theta5 theta6"}; ENCS=${ENCS:-"input state"}; LIMIT=${LIMIT:-21600}
command -v NuSMV >/dev/null || { echo "找不到 NuSMV，请检查 PATH"; exit 1; }
[ -x /usr/bin/time ] || { echo "缺少 /usr/bin/time（GNU time）"; exit 1; }
for e in $ENCS; do
  d=dccp1; [ $e = state ] && d=dccp1_state
  if [ ! -f out/gen/$d/dccp1.verify.smv ]; then
    extra=""; [ $e = state ] && extra="--step-encoding state"
    python3 code/protocol_pipeline.py --input models/dccp1.pml --target smv --properties props/dccp.json \
      --output-directory out/gen/$d --output-prefix dccp1 --no-verify $extra > out_gen_$e.log 2>&1 || { echo "生成 $e 编码的SMV失败，见 out_gen_$e.log"; exit 1; }
  fi
done
mkdir -p out/taskA
{ echo "开始 $(date '+%F %T')  并行=$P  上限=${LIMIT}s"; uname -a; nproc; free -g | head -2; echo quit | NuSMV -int 2>&1 | head -1; } >> out/taskA/progress.log
for e in $ENCS; do for t in $THETAS; do echo "$e $t"; done; done | xargs -P "$P" -L 1 bash -c '
  e=$0; t=$1; d=dccp1; [ $e = state ] && d=dccp1_state; o=out/taskA/${e}_$t; mkdir -p $o
  echo "$(date "+%F %T") 开始 $e $t" >> out/taskA/progress.log
  ONLY=$t /usr/bin/time -v -o $o/time.txt python3 tools/runners/nusmv_each.py out/gen/$d/dccp1.verify.smv $o '"$LIMIT"' -i props/dccp_$e.ord > $o/summary.txt 2>&1
  echo "$(date "+%F %T") 结束 $e $t: $(tail -1 $o/summary.txt)  峰值内存(KB): $(grep "Maximum resident" $o/time.txt | awk "{print \$NF}")" >> out/taskA/progress.log
'
echo "全部结束 $(date '+%F %T')" >> out/taskA/progress.log
