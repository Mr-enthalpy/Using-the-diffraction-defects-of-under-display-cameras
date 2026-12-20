# 现场研究指令

先读[本仓规则](../../AGENTS.md)。PSF 工作以光学仓 [udc-main 状态](https://github.com/Mr-enthalpy/optic_system/blob/udc-main/docs/psf-current-state.md)和[路线图](https://github.com/Mr-enthalpy/optic_system/blob/udc-main/docs/roadmap.md)为准。先看 `git ls-tree HEAD optic_system reconstruction`，再对照成员 HEAD 和工作树。恢复的光学固定版本没有后期报告，按下方固定链接或在成员运行 `git show ece93e5:docs/reports/2026-12-15-plate-actions-review.md`。实施前另读所属成员的 AGENTS。

## 可直接粘贴的任务

沿现有授权研究固定、被动条件下的真实系统。自行决定这一轮最值得深挖的事实。读完所属项目的证据边界和当前状态后，可以从硬件几何、处理过程、实验动作、失败块、原始协议、计算误差或别处开始。也可以追究一项一直被默认成立但没有独立根据的前提。

尽可能就地把选中的问题做深。有用的产物可以只是一个复核过的异常、一组彼此冲突的解释、一项之前没想到应保存的量，或者某个数学例子在此装置上根本不可能发生的证据。若出现新的物理解释或数学方法，可以直接深入。无需按另一仓的研究问题筛选事实。

保留对象、条件、原始单位、时间关系、样本之间的依赖、获准使用的记录出处，以及换一种处理后仍成立和不再成立的部分。还说不清的地方原样保留。对实测、处理结果、拟合和推断分别给出依据。注明会改变判断的最小新增信息，若尚不清楚就如实写下原因。

本任务限于已获授权的离线分析。不要启动采集、接触设备、消费留出真值、改写失败或验收状态、改变子模块指针或扩大到主动照明与动态屏幕编码。需要新实验时给出建议并留在所属成员的审批流程中。现场状态只在所属成员维护。

将完整发现保留在所属项目。若有适合共享的事实，交由维护者按[材料对应页](exchange.md)转写。不能转写也保留原发现。

## 查证入口

- 早期系统 B 的 A/B/C 是姿态。[装置登记](https://github.com/Mr-enthalpy/optic_system/blob/ece93e53bd5ccc8c8a1bab42bf47bc9c6793de38/docs/reports/2026-11-30-apparatus-register.md)中的直照建议曾是计划。后期请对照[实际光路](https://github.com/Mr-enthalpy/optic_system/blob/ece93e53bd5ccc8c8a1bab42bf47bc9c6793de38/docs/reports/2026-12-10-oap-splitter-setup.md)和[契约修订](https://github.com/Mr-enthalpy/optic_system/blob/ece93e53bd5ccc8c8a1bab42bf47bc9c6793de38/docs/reports/2026-11-30-psf-model-contract.md)。参考臂不能直接校正所有入射通量。
- 例如沿[动作预登记与两次修订](https://github.com/Mr-enthalpy/optic_system/blob/ece93e53bd5ccc8c8a1bab42bf47bc9c6793de38/docs/reports/2026-12-14-plate-actions.md) → [六块执行](https://github.com/Mr-enthalpy/optic_system/blob/ece93e53bd5ccc8c8a1bab42bf47bc9c6793de38/docs/reports/2026-12-14-plate-actions-execution.md) → [替换块](https://github.com/Mr-enthalpy/optic_system/blob/ece93e53bd5ccc8c8a1bab42bf47bc9c6793de38/docs/reports/2026-12-15-plate-actions-b-replacement-execution.md) → [复核与更正](https://github.com/Mr-enthalpy/optic_system/blob/ece93e53bd5ccc8c8a1bab42bf47bc9c6793de38/docs/reports/2026-12-15-plate-actions-review.md)。此处 A/B/C 为保持、插拔、调谐。M02 超时作废，M02R 定位有效而块失败。动作中的路径不可见，机械耦合尚未证实。报告末尾的建议没有执行授权。
- [重建成员证据](../../reconstruction/docs/evidence.md)与[证明索引](../../reconstruction/research/proofs/README.md)服务具体的系统 B 离线项目。其原启动词只在明确续做该项目时适用。系统 A 的代码和协议查[历史快照](https://github.com/Mr-enthalpy/reconstruction/tree/42c2302a16deb1d8e1177f90fde474abc9c091b5)，不要从该分支说明中的旧 Meta 指针推断当前组合。
