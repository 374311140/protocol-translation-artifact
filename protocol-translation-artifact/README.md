# 复现材料：语义保持的协议模型跨工具转换与独立一致性验证

## 目录

| 目录 | 内容 |
|---|---|
| `code/` | 转换器（Promela→IR→Promela/SMV）及单元测试（37个） |
| `tools/spingraph/` | 原模型SPIN完整状态图导出（`spingraph.py`）、可观测关系计算（`stable.c`）、比较（`compare.py`）、CTL直接计算与反例重放（`ctlgraph.c`） |
| `tools/smvcheck/` | SMV模型与SPIN状态图的一致性检查（不变式与冻结变量可达检查） |
| `tools/mutate/` | 故障注入（M1~M6，论文使用M2~M6） |
| `tools/runners/` | SPIN/NuSMV逐条性质运行与计时 |
| `models/` | 4个原始Promela模型（含原子初始化版本 `*_A.pml`）；往返Promela、SMV与IR由 `run_all.sh` 生成到 `out/gen/` |
| `props/` | 性质定义（NuSMV用JSON，SPIN用JSON） |
| `results/` | 全部实验日志与汇总JSON |

## 环境

- SPIN 6.5.2（`git checkout version-6.5.2`后编译）
- NuSMV 2.5.4（亦可用2.7.1）
- Python ≥ 3.10，`antlr4-python3-runtime==4.13.2`
- gcc

## 一键复现

```bash
# 1 单元测试
cd code && python3 -m pytest -q

# 2 生成往返Promela与SMV（输入变量编码为默认）
python3 code/protocol_pipeline.py --input models/dccp1_A.pml --target smv \
    --properties props/dccp.json --output-directory out/dccp1 --output-prefix dccp1 --no-verify
# 旧编码对照：加 --step-encoding state；整数值域：--range VAR=LO:HI

# 3 原模型与往返模型的SPIN状态图比较
python3 tools/spingraph/spingraph.py models/dccp1_A.pml props/spec/dccp1_src.json g_src --log2 27 --w 27
python3 tools/spingraph/spingraph.py out/dccp1/dccp1.pml props/spec/dccp1_rt.json g_rt --log2 27 --w 27
tools/spingraph/stable g_src 2 noE && tools/spingraph/stable g_rt 2 noE
python3 tools/spingraph/compare.py g_src g_rt

# 4 原模型状态图上直接计算CTL（字段0/1为两端点协议状态编号）
tools/spingraph/ctlgraph g_src ctl "AG EF & = 0 0 = 1 0"

# 5 NuSMV逐条验证与计时（DCCP-F建议使用变量顺序文件）
python3 tools/runners/nusmv_each.py out/dccp1/dccp1.verify.smv res 21600 -i props/dccp_input.ord

# 6 NuSMV反例在原模型上重放
python3 tools/runners/smvtrace2obs.py res/theta3.log props/spec/dccp1_src.json models/dccp1.pml \
    DCCP_AtoN,DCCP_BtoN '{}' theta3.obs
tools/spingraph/ctlgraph g_src replay theta3.obs
```

内存：DCCP-F的完整状态图约2 680万状态，导出与CTL计算需约6 GB内存。

## 说明

- 状态图导出关闭了SPIN的偏序归约（-DNOREDUCE）与语句合并（-o3），并保留只写变量（-o2）。
- `do`循环中的`:: skip`会被SPIN的验证器判为"无条件自环"而中止，脚本会关闭这一检查，它不影响语义。
- 原模型按原子初始化处理（`*_A.pml`把init中的run序列放入atomic）；非原子版本的差异只出现在进程尚未全部创建的启动阶段。
- `./run_all.sh [tcp sctp dccp0 dccp1]` 按论文第5节的顺序完成全部步骤，结果写入 `out/`。TCP在2核机器上约2 min。

## 论文数据与待补测项

`results/tables/` 是论文表5~表9的原始Markdown，`results/logs/` 是对应日志：`*_input.log`（输入变量编码）、`*_state.log`（状态变量编码）、`scale_*`（通道容量实验）、`mut_*`（故障注入）、`smvconf_*.json`（SMV侧一致性检查）、`*.obs`（反例重放用的观测序列）。

在作者的2核/8 GB环境中，DCCP-F的NuSMV验证θ2运行超过1 h未结束，θ2~θ6在两种编码下均未取得结果（论文表6注a）。在内存更大的机器上可补测。推荐用 `./run_dccp1_nusmv.sh 4`（按性质并行，记录峰值内存，进度写入 `out/taskA/progress.log`），或逐条运行：

```bash
python3 tools/runners/nusmv_each.py out/gen/dccp1/dccp1.verify.smv out/nusmv_input/dccp1 21600 -i props/dccp_input.ord
python3 tools/runners/nusmv_each.py out/gen/dccp1_state/dccp1.verify.smv out/nusmv_state/dccp1 21600 -i props/dccp_state.ord
```

SCTP的故障注入只完成了M3；M4、M5可用 `tools/mutate/run_mutants.sh` 补测。M1（else恒使能）在4个模型中均未进入实验。
