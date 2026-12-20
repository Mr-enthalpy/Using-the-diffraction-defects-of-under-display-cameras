# 现场记录与一般研究的往来

本页供追溯来源及回到装置核验时使用。一般研究的独立工作区不需要检出本仓。两处通过有版本的材料和结论交换信息，没有新增构建或 Git 子模块依赖。

首批交接为独立本地仓 `inverse-problems` 的 `89ecc7b721758e60dd08ee34599b53dbf7248b86`。同级存放只是便利。其 `README.md`、`START.md` 和 `records/01.md` 至 `records/17.md` 可单独使用，`SOURCES.md` 提供原件的固定链接。该提交只作本地交接标识，UDC checkout 和验证均不依赖它。原始帧、个人数据、私有脚本与环境未迁移。早期 15 篇和 SpectralFactors 留在本仓，后续推导、Lean 与数值程序留在重建成员。

## 怎样续接工作

- 装置和实验状态仍只读光学成员的[状态页](https://github.com/Mr-enthalpy/optic_system/blob/udc-main/docs/psf-current-state.md)。原档案、保护协议、成员职责和留出边界照旧。
- 需要探索具体情形时使用[现场研究指令](field.md)。发现可以留在原项目。记录尚不能被已有理论解释的事实，无须先把它改造成一条定理。
- 一般性结果若要回到应用，在本仓说明具体引用的成果版本、解读、额外条件和不成立处。未经验证的推论保持条件性。新实验仍按所属成员协议另行决定。

## 现有材料的对应关系

版本依据为本仓研究线 `b68ae38`、重建成员 `188881f` 和光学维护线 `ece93e5`。引用维护线报告没有改变本仓的光学 gitlink `7ae87ab`。沿每份报告继续追溯实际采集和计算版本。下表只定位此次交接快照，后续更正引用替代版本，动态进展只在归属仓维护。

| 编号 | 固定出处 | 交付范围与对照方法 |
| --- | --- | --- |
| 01 | [12 月 2 日报告](https://github.com/Mr-enthalpy/optic_system/blob/ece93e53bd5ccc8c8a1bab42bf47bc9c6793de38/docs/reports/2026-12-02-psf-component-stage-report.md)、[孔径与标准误](https://github.com/Mr-enthalpy/optic_system/blob/ece93e53bd5ccc8c8a1bab42bf47bc9c6793de38/docs/reports/2026-12-02-i2-coverage-stability-result.md) | 设置 1 至 5 对应 450 至 650 nm，步长 50 nm。保留姿态 B/C、强弱位置、反向移动与局部对比。坐标单位为 acquired px，对比为 DN。未提供全场能量或成因。 |
| 02 | [覆盖与数值复核](https://github.com/Mr-enthalpy/optic_system/blob/ece93e53bd5ccc8c8a1bab42bf47bc9c6793de38/docs/reports/2026-12-02-i2-coverage-stability-result.md) | 取 C550 与 C600 第二折，保留截断、起点、直接计算和再拟合的差异。省略节点数组。只能复查恒等式和报告内对照。 |
| 03 | [十锚点分析](https://github.com/Mr-enthalpy/optic_system/blob/ece93e53bd5ccc8c8a1bab42bf47bc9c6793de38/docs/reports/2026-12-11-anchor-lattice-flux-residual.md) | 表按 B01 至 B10 原顺序，保留完整四列和三种窗的结果。配对统计复用锚点。 |
| 04 | [动作协议](https://github.com/Mr-enthalpy/optic_system/blob/ece93e53bd5ccc8c8a1bab42bf47bc9c6793de38/docs/reports/2026-12-14-plate-actions.md)、[结果](https://github.com/Mr-enthalpy/optic_system/blob/ece93e53bd5ccc8c8a1bab42bf47bc9c6793de38/docs/reports/2026-12-15-plate-actions-review.md) | M 前缀略去。动作 B 是插拔，C 是调谐。保留 M01 标准修订、M02 作废与 M02R 失败。未把两种位移当独立测量。 |
| 05 | [有限窗口 §3](https://github.com/Mr-enthalpy/Using-the-diffraction-defects-of-under-display-cameras/blob/b68ae381c929f3b1a3958afb52f407b7a61c3d93/docs/research/2026-12-17-finite-window-color.md) | 采用原无量纲参数与有限积分原式，去掉器件名。保留三个窗口，6 的等像例和 8、10 的解码结论。 |
| 06 | [采样位移](https://github.com/Mr-enthalpy/Using-the-diffraction-defects-of-under-display-cameras/blob/b68ae381c929f3b1a3958afb52f407b7a61c3d93/docs/research/2026-12-17-sampling-phase.md)、[信息传递](https://github.com/Mr-enthalpy/Using-the-diffraction-defects-of-under-display-cameras/blob/b68ae381c929f3b1a3958afb52f407b7a61c3d93/docs/research/2026-12-17-calibration-messages.md) | 保留原索引、局部输入范围及各阶段已知结果。复核原公式与证书，尤其是后者 §1、§5、§6。 |
| 07 | [定理 21](https://github.com/Mr-enthalpy/reconstruction/blob/188881f34b70abe0270d9e5d4e1d190e2605303c/research/proofs/README.md) | 取原题子族，令长度为 n，目标区间 [a,2a]，系数集限制在 [1,3]。不附推荐消元方法。 |
| 08 | [读数定义](https://github.com/Mr-enthalpy/reconstruction/blob/188881f34b70abe0270d9e5d4e1d190e2605303c/research/proofs/plateau.md)、[联合模型](https://github.com/Mr-enthalpy/reconstruction/blob/188881f34b70abe0270d9e5d4e1d190e2605303c/research/proofs/joint-window.md)、[形式实例](https://github.com/Mr-enthalpy/reconstruction/blob/188881f34b70abe0270d9e5d4e1d190e2605303c/research/proofs/Passive/OvalExample.lean)、[有理数复算](https://github.com/Mr-enthalpy/reconstruction/blob/188881f34b70abe0270d9e5d4e1d190e2605303c/research/proofs/verify_oval_joint.py) | 这里 n 为非负物点数，原文 d+1。展开逐项等式，保留窗外截断。只摘出无噪子问题。 |
| 09 | [定理 27 末节](https://github.com/Mr-enthalpy/reconstruction/blob/188881f34b70abe0270d9e5d4e1d190e2605303c/research/proofs/common.md) | 摘取实际反例中的两项数值关系，保留状态、目标和尺度条件。这个全局对照在原件中是纸面反例。 |
| 10 | [定理 33](https://github.com/Mr-enthalpy/reconstruction/blob/188881f34b70abe0270d9e5d4e1d190e2605303c/research/proofs/split.md) | 表的来源为附加假定，未从实际 RAW 提取。核对有限和及一般下界时区分形式化与纸面部分。 |
| 11 | [极限定义](https://github.com/Mr-enthalpy/reconstruction/blob/188881f34b70abe0270d9e5d4e1d190e2605303c/research/normal-energy/README.md)、[定理 41](https://github.com/Mr-enthalpy/reconstruction/blob/188881f34b70abe0270d9e5d4e1d190e2605303c/research/proofs/interval.md) | 逆向问题给定极限函数值，记录长度和极限取法保留。不可换成实测的两行。 |
| 12 | [条件与结论](https://github.com/Mr-enthalpy/reconstruction/blob/188881f34b70abe0270d9e5d4e1d190e2605303c/research/proofs/gauge-identifiability.md)、[定义](https://github.com/Mr-enthalpy/reconstruction/blob/188881f34b70abe0270d9e5d4e1d190e2605303c/research/proofs/Passive/Toeplitz/ToeplitzGauge.lean)、[证明](https://github.com/Mr-enthalpy/reconstruction/blob/188881f34b70abe0270d9e5d4e1d190e2605303c/research/proofs/Passive/Toeplitz/ToeplitzGaugeCoherent.lean) | 去掉径向函数的旧名称，保留正齐次律、两个存在性常数与固定系数。读数碰撞的适用类不直接外推至制造结构。 |
| 13 | [P0c 预登记与结果](https://github.com/Mr-enthalpy/optic_system/blob/ece93e53bd5ccc8c8a1bab42bf47bc9c6793de38/docs/reports/2026-12-11-oap-splitter-p0c.md) | 仅摘 400 nm 共享暗场、剔除和两种检验。D、D′ 对应 dD、dD′。 |
| 14 | [构造](https://github.com/Mr-enthalpy/reconstruction/blob/42c2302a16deb1d8e1177f90fde474abc9c091b5/docs/reports/2026-10-30-d5.4/spectral_response_analysis.md)、[受限逆](https://github.com/Mr-enthalpy/reconstruction/blob/42c2302a16deb1d8e1177f90fde474abc9c091b5/docs/reports/2026-10-30-d5.4/inverse_conditioning.md)、[裁决](https://github.com/Mr-enthalpy/reconstruction/blob/42c2302a16deb1d8e1177f90fde474abc9c091b5/docs/reports/2026-10-30-d5.4/scientific_decision.md) | 系统 A 的历史验证集模拟摘要。未转移测试集、权重或场景。 |
| 15 | [混合](https://github.com/Mr-enthalpy/reconstruction/blob/188881f34b70abe0270d9e5d4e1d190e2605303c/research/proofs/spread.md)、[近零限制](https://github.com/Mr-enthalpy/reconstruction/blob/188881f34b70abe0270d9e5d4e1d190e2605303c/research/proofs/near-zero.md)、[布局](https://github.com/Mr-enthalpy/reconstruction/blob/188881f34b70abe0270d9e5d4e1d190e2605303c/research/proofs/masks.md)、[复算](https://github.com/Mr-enthalpy/reconstruction/blob/188881f34b70abe0270d9e5d4e1d190e2605303c/research/proofs/verify_masks.py) | 扩至混合，固定候选。误差在表项上度量，有限枚举不证明全体布局。 |
| 16 | [光程条件](https://github.com/Mr-enthalpy/Using-the-diffraction-defects-of-under-display-cameras/blob/b68ae381c929f3b1a3958afb52f407b7a61c3d93/docs/research/2026-12-17-delay-spectrum.md) | 摘复透射与非负增量两问。波长标签同 01，观测权限不同。 |
| 17 | [定理 1–2](https://github.com/Mr-enthalpy/reconstruction/blob/188881f34b70abe0270d9e5d4e1d190e2605303c/research/shared-readouts/README.md)、[构造复算](https://github.com/Mr-enthalpy/reconstruction/blob/188881f34b70abe0270d9e5d4e1d190e2605303c/research/shared-readouts/verify.py) | 限于有限分支与固定投影，保留有序对和路由例。 |

## 下一批材料怎么进入

负责人选取已获准共享、能保留上下文的完整片段。能提供原关系时优先保留原关系。对实测值保留原单位或可逆换算、条件、取样次序、依赖和判废理由。对条件算例保留允许集合、给定信息、可作操作、既有结论与尚未覆盖的范围。某些要素不存在时不要求补齐。

转写可只改名称，也可能是摘记、限制到子族或数值摘要。写明具体做了什么。关键事实若依赖被删去的细节，应先补回或保留为不可转写。把出处、对应关系和不能逆用之处补在本页。研究侧读者只需看到可用材料及其边界。

已有证明和反例可直接读。遇到以前没有的新分类，先作为该研究的结论记录。不要自动据此重排以后所有的材料。只有独立评测另需保密时才另设留出。

## 从两端实际查证

- 从[替换块执行](https://github.com/Mr-enthalpy/optic_system/blob/ece93e53bd5ccc8c8a1bab42bf47bc9c6793de38/docs/reports/2026-12-15-plate-actions-b-replacement-execution.md)的 M02R 到记录 04 和 04.csv 的 02R，固定环 142860.98 → 115403.19 DN。以前值为分母得 −19.22%，以前后均值为分母得 −21.263%，21.736% 是 QC 上界。只取定位有效不能改判整块。反查从 04 回到本表、执行页和七对复核，再按会话与计划核查授权档案。复核基线与实际采集工作区应分别记录。
- 从 08 回查联合模型与 `Passive/OvalExample.lean` 的 `contrast`。n 个物点对应原 d+1，只有 n+1 项读数，左泄漏丢弃。两点时加入 1/128 使区间接触，三点时即使只有两端状态也有严格碰撞，新增观测同时扩大了输入类。反向从 Lean 实例到 08 可按 `check.py` 还原缩放后的合法输入。回到系统 B，[反向运动](https://github.com/Mr-enthalpy/optic_system/blob/ece93e53bd5ccc8c8a1bab42bf47bc9c6793de38/docs/reports/2026-12-01-ghost-return-model.md)没有证明恰好左右各错一格、无相干项、给定通量关系或固定相容集。这些条件仍缺证据，不能把 1/2048 当设备误差。
- 另一例是 06 的位移和黑电平。04 记录了局部位移，13 记录了另一批暗场的结构变化。没有证据表明两者在同一场景符合 06 的局部模型。2.87% 不能直接作全图误差球。

## 本地恢复与检查

在包含两个工作目录的父目录，选择未占用的目标目录。以下从本地提交恢复，不复制未跟踪文件。子模块 URL 仍指向原远端，需有读取权限。

```powershell
git clone --no-local -b codex/research-workspaces ./udc-research udc-copy
git -C udc-copy submodule update --init --recursive
git -C udc-copy ls-tree HEAD optic_system reconstruction
git clone --no-local ./inverse-problems math-copy
python math-copy/check.py
```

只需现场仓时可跳过最后两行。仅有 GitHub 默认分支不能恢复这两处本地提交。回到改组前可在主仓切回 `codex/ai4math-spectral-identifiability`，不递归切换成员。数学仓独立，保留或另名归档均不改变 UDC 历史。

## 交接时的离线复核

- 在独立仓干净克隆运行 10 项标准库检查。逐字段对回光学原报告 B01–B10 与七对表，保留列名简写、单位、精度及作废标记。在临时副本加入 M02→M03 的 9.66 min 间隔内固定环回升 +1.519% 的未解释摘记，直接链接即可，无需改变脚本或选择理论。原件没有改动。
- 主仓有限窗口文中的 Python 证书及独立 SpectralFactors.lean 通过。重建成员 `188881f` 干净克隆的 research 下 46 个 Python 脚本全部正常退出。08 对应的有理数脚本检查 4320 组三点碰撞、132 组两点碰撞（含 24 个接触）和 24 个分离区间。未跟踪文件不在复算集合。
- 在原成员 `research/proofs` 用 Lean 4.24.0 和既有缓存运行 `lake --no-cache build` 成功（3236 个任务，含既有风格警告）。从 Passive.lean 可达 522 个下级本地模块。日志中 1056 条公理输出只列标准三项。这是该提交的构建检查，未做空缓存重建或对所有纸面论证重新证明。
- 固定出处按各仓 Git 对象核对。没有重算私有 RAW、重拟合、采集、训练、留出评估或改变科学验收。
