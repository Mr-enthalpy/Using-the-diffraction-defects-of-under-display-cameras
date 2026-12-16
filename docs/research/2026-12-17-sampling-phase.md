# 位移什么时候能携带光谱信息？

2026-12-17 · 系统 B 提出的问题 · 解析推导和有理数证书

同一副理想衍射相机，移动不到一个像素，读出的数学结构就变了。**改变的是连续图像与像素积分网格之间的相对位置。** 在离散数据上平移数组不能得到这种变化。

本文给出一个可复算的实例。五个波段、7 × 7 亮斑、每带固定形状的横纵边际，14 × 14 个原始读数。沿用[第四篇](2026-12-17-spectral-readout.md)的场景类，撤去空间变化秩上限，用足全部像素。主要结论如下。

| 条件 | 同一算例中得到的结论 |
|---|---|
| 两轴偏移相同 | 至少五个方向受交换对称性遮蔽。在原点恰为五个，其中一个改变带权强度 |
| 原点附近两轴偏移不同，位移已知 | 五个方向同时恢复。最小奇异值按两轴偏移之差的绝对值一阶增长 |
| 偏移在 $(0.1,-0.1)+[-0.004,0.004]^2$ 内，未知，黑电平已扣准 | 仅需两项随候选位置变化的加权读数就能确定二维位移。之后五个带权强度可以线性读出 |
| 同一小方框内，四个原生采样相位还各有一个未知加性常数 | 存在完全相同的 196 个读数，对应不同位置和不同光谱份额。反例的两个位置各自固定时，场景和四个常数都能一起解出 |
| 仅放宽一个亮斑内部的二维分布，保持它的横纵边际 | 即使五带绝对强度固定，两个位置方向仍可被遮蔽，宽度分别为八阶和九阶。若同时读光谱，500 nm 份额的局部不确定度随标定条件在六、七、八阶之间变化，见 §7 |

这些位置以**算例像素间距**为单位。上述方框是已证明的一个区域，未声称最大。这里的位移信息利用了已知的场景坐标锚点，不能推广为任意自然图像的绝对定位。

§8 进一步问标定需要交给求逆多少信息。在指定基准图附近，保护单个 500 nm 份额只需一个特定的标定加权和，保护全部五带份额需要四个连续实数。证明同时给出线性读出和对任意连续标定压缩的下界。这里的“保护”指把误差的渐近阶恢复到位移和基线已知的水平。

## 1　问题的物理来源和边界

系统 B 的 [550 nm 七对复核](https://github.com/Mr-enthalpy/optic_system/blob/ece93e53bd5ccc8c8a1bab42bf47bc9c6793de38/docs/reports/2026-12-15-plate-actions-review.md)中，M02R 的平滑翼位移为 $(-2.727,+0.565)$ acquired px，载频相位估计为 $(-2.777,+0.483)$ px，两个估计共享部分信息。即使配准并拟合统一倍率，指定平滑环域仍有约 2.87% 的相对残差。该块未通过稳定性与通量检查。[模型契约的 P0b 修订](https://github.com/Mr-enthalpy/optic_system/blob/ece93e53bd5ccc8c8a1bab42bf47bc9c6793de38/docs/reports/2026-11-30-psf-model-contract.md)还记录了某些弱波段暗参考的按通道成批偏置。这两种效应各有实测动机，没有证据说它们在同一帧以本文的形式共同发生。

本篇只取其中两个问题。一个固定连续光学响应在移动后如何被采样，以及一次曝光的基线不确定性如何改变可读信息。实际入射条件变化可能改变光学响应，照明强度也可能改变。没有把上述实测位移、DN、比例或通道偏置当作算例参数。尤其不能把 M02R 的残差当成该例中白噪声的范数界。

### 前向约定

[第二篇 §3](2026-12-17-finite-window-color.md)给出光学积分。简记五条谱线 $\lambda_b=450,500,550,600,650$ nm，$\omega_b=600/\lambda_b$。一维瞳由中心 $-4/5,0,4/5$、宽度 $2/5$ 的三个开口组成。独立 $U,V$ 在总开口上均匀分布。$X$ 的密度正比于 $(1-(x/2)^2)_+^4$，$Y$ 在 $[-1,1]$ 均匀分布，均独立。二维取乘积，包含同一点源瞳内相干交叉项、空间非相干叠加和方形像素面积积分。单轴读出为

$$
K_b(t)_{ij}=\omega_b\,\mathbb E\cos\left[\omega_b(U-V)
\big(\tfrac52(i-j-3.5-t)+X+Y\big)\right],
\quad 0\le i<14,\ 0\le j<7 .
$$

观测坐标第一、第二轴的偏移记为 $s=(s_1,s_2)$。正向移动减小上述采样差。对像素 $(i,j)$，相对增益取矩阵

$$
C=\begin{pmatrix}1&2&4&8&6\\2&6&8&4&1\\8&6&3&1&1\end{pmatrix}
$$

的零起算第 $(i\bmod2)+(j\bmod2)$ 行。$F_b(s)$ 表示将 $K_b(s_1)\otimes K_b(s_2)$ 每行乘相应增益后的 $196\times49$ 矩阵。相位标签是算例索引，不用它指认实际手机的滤色片原点。

令 $\mathbf E$ 为 7 × 7 全 1 阵，$J$ 的列为 $e_{j+1}-e_j$，$0\le j<6$。每带输入为

$$
X_b=q_b\mathbf E+JZ_bJ^\top\ge0,\qquad
Z_b\in\mathbb R^{6\times6},\qquad q_b\ge0 .
$$

各带可有完全不同的空间结构。每带行、列和都等于 $7q_b$。$m(x)=\sum_b q_b>0$。各带的场景光谱与通量增益若分不开，$q_b$ 仍是两者的乘积。把五个 $q_b$ 和五个逐行展平的 $Z_b$ 拼成 $x\in\mathbb R^{185}$，

$$
y=A(s)x=\sum_bF_b(s)\operatorname{vec}X_b .
$$

这个有限子模型里场景有 185 个线性坐标，观测 196 维。它可以满列秩。新的结构问题是如何用剩下的线性约束读出额外的连续参数。原来不受限的场景没有这些边际约束。若允许任意平移场景本身，移动坐标原点和反向移动场景完全等价，绝对位置立即失去意义。

## 2　哪些移动真正打开了原来遮蔽的方向

**定理 1。** 对全部 $s_1=s_2$，$\operatorname{rank} A(s)\le180$。在原点秩为 180。存在原点的一个邻域和常数 $0<c<C$，使其中 $s_1\ne s_2$ 时，五个最小奇异值全部介于 $c|s_1-s_2|$ 和 $C|s_1-s_2|$ 之间。其余 180 个有共同正下界。一个直接推论是，任意足够小的非对角位移都足以在无噪模型下恢复全部 185 个坐标。

**证明。** 输入按两轴互换分为 110 维对称部分和 75 维反对称部分。沿对角线，二者分别进入 105 维和 91 维的输出块，故最多取秩 $105+75$。将对称输出取上三角，反对称输出取严格上三角。在原点记两个对角块为 $S,T$，从对称输入到严格上三角的第一轴导数减其转置为 $D$。附录证明以下 196 × 185 矩阵满列秩，$\rho=1/250$ 只用于数值缩放。

$$
\begin{pmatrix} S&0\\ \rho D&T\end{pmatrix}.
$$

因此 $T$ 满列秩。$S$ 满行秩另由[第三篇的 105 阶子式](2026-12-17-spectral-gain-quotient.md)给出。于是 $A(0)$ 秩 180，原点的核全在对称输入内。上述分块检验的实质是 $D$ 将 $\ker S$ 单射地送入模掉 $\operatorname{im}T$ 的空间。第三篇的 $UW=Vk$ 给出了这个核中会改变光谱权重的方向。

引入坐标 $t=s_2,\ h=s_1-s_2$。对角线附近选择固定的非奇异 180 阶主块（允许先换行列）。由有界可逆的左右块消元，矩阵化为非奇异块及一个 16 × 5 余块 $R(t,h)$。$R(t,0)=0$，因为对角线秩不超过 180。由光学积分解析，$R(t,h)=hR_1(t,h)$。在原点 $R_1$ 代表上述核到余空间的导数，最多相差非奇异基变换和反对称投影中的因子 2。可直接对消元式求导，左右变换的导数与原矩阵相乘，在核到余空间块中都为零。故 $R_1(0,0)$ 满列秩。连续性与有界可逆变换给出上下界。$\square$

此外，某个 185 阶子式是非恒零实解析函数，故在整个理想平移族中，满列秩的偏移形成开稠密集，例外集测度为零。这个推论不提供数值稳定性。上面的线性开合律解释了为什么非常小的偏移即使已知，也可能迫使完整反演极度放大噪声。

## 3　用两项读数找出未知位置

令

$$
\Omega=(1/10,-1/10)+[-1/250,1/250]^2.
$$

**定理 2。** 对每个候选 $s\in\Omega$，可仅从已知算例构造 $2\times196$ 矩阵 $W(s)$ 及 $5\times196$ 矩阵 $Q(s)$。记 $E_qx=q$。以下各式对任意 $s,t\in\Omega$、任一允许的 $x$ 同时成立，使用欧氏范数及其诱导矩阵范数。

$$
\begin{gathered}
W(s)A(s)=0,\quad \|W(s)\|\le1.04,\qquad
Q(s)A(s)=E_q,\quad \|Q(s)\|\le2,\\
\operatorname{sym}\big(W(s)\partial_t[A(t)x]\big)\succeq0.60\,m(x)I_2,\qquad
\|Q(s)\partial_t[A(t)x]\|\le17\,m(x).
\end{gathered}
$$

其中 $\partial_t$ 形成两列偏导数。各点 $A(s)$ 均有左逆，范数小于 1900。这个界与只读五个带权强度的常数 2 相差很大，两个都是上界，不等于实际条件数。

**从证书到解码。** 对真实 $y=A(t)x$，任取候选 $s$，沿连接两点的线段积分，

$$
\boxed{\quad (t-s)^\top W(s)y\ \ge\ 0.60\,m(x)\|t-s\|^2.\quad}
$$

所以向量 $W(s)y$ 总指向含有真位置的一侧。它的唯一零点是 $t$。每次测试只需对当前图像作两个加权求和。既不用配准参考图，也不用先解出 $Z_b$。若 $W(s)y\ne0$，可保留方框中满足 $(u-s)^\top W(s)y\ge0$ 的半平面。也可直接极小化 $\|W(s)y\|$。这里只以全域零点及分离关系保证正确性，不假定数值求根器总能收敛。取得 $t$ 后，$Q(t)y$ 就是五个带权强度。

**稳定性。** 设 $y'=A(s)x'$，$e=y-y'$。利用 $W(s)y'=0$，

$$
m(x)\|t-s\|\le(1.04/0.60)\|e\|,\qquad
\|q-q'\|\le(2+17\cdot1.04/0.60)\|e\|<32\|e\|
$$

最后的严格不等式对非零 $e$ 使用，零时两边都为零。第一式也可交换两场景取更大的 $m$。若观测含未知范数至多 $\epsilon$ 的噪声，任何两个兼容解释的带权差至多 $64\epsilon$。对直接数值解码，选 $s$ 使 $\|W(s)y_{\rm obs}\|\le1.04\epsilon$，真位置必通过。则 $m(x)\|t-s\|\le 2.08\epsilon/0.60$，用 $Q(s)y_{\rm obs}$ 的误差至多 $61\epsilon$。亮度趋零时位置可变得不稳定，带权本身的绝对误差仍有界。

### 为什么只需检查有限种亮度分布

$X_b/q_b$ 的每一行和每一列之和都是 7，正带可由 $7$ 倍置换矩阵的凸组合表示，零带则整个为零。将读出除以 $m(x)$，所有导数都在五个波段共 $5\times5040$ 个顶点导数的凸包内。半正定不等式和上范数球均凸。附录在整个位移方框的笛卡尔平方上验证每个顶点，而非只检查 $s=t$ 的局部导数。这一步允许我们比较**不同位置、不同场景、不同通量**的两幅图。

### 可迁移的判别原理

上述证明不依赖像素数量或卷积，只依赖一族可微前向算子、归一化后可行亮度导数的凸包和一套随位置变化的行。固定 $s$，对单位二维向量 $v$ 和允许的归一化场景 $x$，令 $P_s$ 投影到 $\operatorname{im}A(s)$ 的正交补，记

$$
H_{v,t,x}=v\big(P_s\,\partial_t[A(t)x]\,v\big)^\top .
$$

令 $\mathcal H_s$ 为所有这些矩阵的闭凸包。存在 $\|W\|_F\le1,\ WA(s)=0$ 使定理 2 中的导数下界为某个正数，当且仅当 $0\notin\mathcal H_s$。最优下界正是 $\operatorname{dist}_F(0,\mathcal H_s)$。因为对任一这样的行组，方向读数是 Frobenius 内积 $\langle W,H\rangle$，由最近点和 Cauchy–Schwarz 得上界。若最近点非零，将其单位化给出取等的 $W$，若为零取 $W=0$。这也解释了附录搜索阶段的最小范数凸组合。只在中心搜索有限个最坏方向是生成候选的手段，覆盖全域依靠后续有理数证书。原点属于凸包只能否决这种统一方向证书，不能直接否决可辨识性。

## 4　位置与黑电平可以分别求解，却不能总是联合求解

对上面的相机另加四个相位常数。$G$ 的列为 $i\bmod2+2(j\bmod2)$ 各取 $0,1,2,3$ 的指示函数。即使两种绿色相位的光谱响应相等，允许其读出基线不同。常数是相对于名义暗参考的有符号误差。

**定理 3。** 取 $s=(0.1,-0.1)$ 和 $t=s+(0.0005,0.00025)$。两者都在 $\Omega$ 内。各自的 $[A(s),G]$ 与 $[A(t),G]$ 均满列秩。可是存在

$$
A(s)x+Gd=A(t)x',\qquad
m(x)=1,\quad\|d\|_\infty<0.0008 ,
$$

两场景每带每个亮斑的带权系数均大于 0.007，且

$$
\frac{q'_{500}}{m(x')}-q_{500}>0.0007 .
$$

可取已知逐带通量增益都为 1，此时这是严格的份额差，超过 0.07 个百分点。这里“每个系数大于 0.007”针对 $X_b$ 的 49 个元素，零边际变化坐标 $Z_b$ 可以正也可以负。两世界用同一光学相机，第二个世界取基线误差为零。两组偏置也可同时加上一个公共基线。数值是相对于本例的光学积分和亮度单位，**不是 DN**。

**证明。** 两个满列秩结论分别由附录的近似左逆检验给出。要证明等像，将 $x,x',d$ 合为 374 个坐标，把 196 行观测等式及第一场景总量 1 合为 $Hy=b$。浮点线性规划寻找让两边所有亮斑最暗一格仍尽量亮的候选。取有理数近似 $z$ 和候选右逆 $R$。若 $e=\|HR-I\|_2<1$，则严格等式解

$$
z_*=z-R(HR)^{-1}(Hz-b)
$$

与候选的距离不超过 $\|R\|_2\|Hz-b\|_2/(1-e)$。附录证得此半径小于 $0.00005$。任一亮斑用一个带权和至多四个有符号坐标，半径的五倍足以覆盖单格误差。对第二场景的 500 nm 带权向下扣、总量向上加五倍半径，与第一场景该带向上加半径后比较，仍得到所述差异。这里不使用优化器声称的最优性。$\square$

这提供了三组直接对照。位置未知但无加性偏置时，定理 2 给出唯一读数。允许四个偏置但位置固定在两个端点之一并已知时，定理 3 的满列秩仍给出唯一读数。联合未知时，两个参数对应的观测集合确实有交。每一套都比读数维度小，简单计数未揭示这种歧义。结论针对允许任意四个相位常数的误差集合，未证明四个都必需。若有额外暗场观测能固定基线，这对场景就不再给出相同的所有信息。

## 5　证书如何覆盖连续区域

下面各矩阵的近似计算只用于寻找见证。验收依靠整数、有理数、Frobenius 范数上界、行列式和凸性。程序的最后一节另作浮点解码演示。它不参与证明。

### 光学积分

令 $z=(s-(0.1,-0.1))/\rho\in[-1,1]^2$，$\rho=1/250$。先按[第三篇附录](2026-12-17-spectral-gain-quotient.md)中的偶矩法计算单轴关于 $z$ 的系数，再作张量积，总次数保留至 7。中心处单轴采样偏移最大为 24。计入亮斑与像素后相位绝对值至多 $2(4/3)(24+3)=72$。单轴每一个理想像素间距的相位导数小于 7。余弦 Taylor 多项式取到 301 次，归一化位移的第 $j$ 阶系数余项不超过

$$
2(7\rho)^j 72^{302-j}/[j!(302-j)!],\qquad 0\le j\le7 .
$$

这一界来自先对余弦求导再用余项界。偶矩和每个单轴系数以有理数算出。$S=10^{16}$，系数按 $1/S$ 舍入。单轴系数绝对值至多 $4/3$，两轴相乘再乘至多 8 的增益，单个二维系数误差取 $32/S$。

沿方框半径作单变量 Taylor 展开。二维强度的两轴相位速度绝对和小于 $14\rho$，前因子上界 16。总次数 7 的余项逐元素不超过 $16(14\rho)^8/8!$。这是对两余弦乘积使用和差公式所得。加上 36 个系数的舍入误差得到程序中的 epsF。对 $A$ 中带权列的 49 项求和和各零边际列的至多四项求和，取统一误差界 $196\cdot49\cdot\mathrm{epsF}$ 覆盖整个矩阵的 Frobenius 误差。导数则直接对相位求一次导并展开到 6 次，得到逐轴逐元素 $16\cdot7(14\rho)^7/7!$，另计归一化系数微分的舍入误差。程序乘 $2\cdot14\cdot49$ 覆盖两列、像素数的平方根及归一化场景总量。定理 1 在原点处只使用前两个单轴系数。

### 连续左逆和权重

程序提出三个有理系数多项式 $P,D,P_s$，次数依次为 2、5、5。后一个下标为 spectral 的记号。对每项用缩放整数相乘并通过整数平方根向上取 Frobenius 范数，对总次数较高的项也可直接用范数乘积。整个方框中每个单项式绝对值都不超过 1。记 $\|P\|_\Sigma$ 为所有系数的 Frobenius 范数上界之和，其余同理。

* 证明 $e=\sup\|PA-I\|_2<1$ 后，$L=(PA)^{-1}P$ 是连续的严格左逆，$\|L\|_2\le\|P\|_\Sigma/(1-e)$。
* 取 $W=D-(DA)L$。校正量不超过 $\sup\|DA\|_2\,\sup\|L\|_2$，记作 ed。
* 取 $Q=P_s+(E_q-P_sA)L$，同法验证其范数和校正量。

对 $s,t$ 两点的四个归一化分量，展开 $D(s)\partial_t[A(t)x]$。保留常量和总次数 1 部分。对 25,200 个归一化场景顶点逐个检查四维立方体的 16 个角，确认每个 2 × 2 对称部分减 $0.7I$ 后正定。这一部分为仿射函数，故角点检查足够。总次数 2、3 的混合项用顶点上的最大 Frobenius 范数求和，更高次用范数乘积。再扣除 ed 引起的误差和光学导数截断误差，合计小于 0.10。相同方法对 $Q$ 与导数的乘积给出上界。为避免误用，$s,t$ 在这里独立取值，导数只作用于第二个位置。

### 数值回读

在所列运行环境中，整框左逆残差上界约 0.371，左逆范数上界约 1820.57，$W$ 的校正量上界约 $6.08\times10^{-5}$。保留余量后得到方向下界 0.60，谱读出范数上界 2，谱读出与位置导数乘积上界 17。原点导数块的左逆残差上界小于 $3.1\times10^{-7}$。两次含四偏置的固定位置左逆残差上界均小于 $1.8\times10^{-6}$。反例的右逆校正半径上界约 $4.84\times10^{-5}$。这些是计算上界，非实测分辨率或拟合精度。

### 适用范围和先例

[Golub 与 Pereyra 的变量投影](https://www.sciencedirect.com/science/article/pii/B9780125142502500123)讨论可分离的非线性最小二乘，[Ling 与 Strohmer 的自标定研究](https://arxiv.org/abs/1611.04196)讨论联合未知量的代数处理。本文同样消去线性未知量，但对所有场景、任意两个候选位置验证有方向的分离关系。开稠密结论用到[非零实解析函数的零集性质](https://arxiv.org/abs/1512.07276)。检索没有确证这些具体结论的首创性。

只做了数学推导、合成光学计算和计算机辅助证明。没有运行新的硬件实验、打开保留波段、重拟合系统 B 或改变任何采集协议。以上结果没有做 Lean 形式验证。它们尤其依赖已知边际、理想离散谱、已知核形、采样几何、固定参数范围和前向线性。它们不授权移动手机以追求更高秩。

## 6　保持两个完整边际，只改变一个亮斑内部

定理 2 同时用了两条信息。每带的两个边际形状已知，而且亮斑内部的二维分布固定。为分开它们，允许 550 nm 中央亮斑 $(3,3)$ 在内部小方形 $R$ 上增加 $\psi\in C_c^\infty(R^\circ)$。要求其两轴边际逐点为零，变化后该亮斑仍处处非负。所用坐标是 §1 中 $X$ 的连续坐标，亮斑的未扰动密度是该格的带权系数乘以两个归一化 $X$ 密度之积。取 $R$ 在正密度区内。**这项变化对整幅场景两个方向的完整边际都没有影响。**

令 $k_t(\xi)\in\mathbb R^{196}$ 是中央亮斑中点源 $\xi$ 对所有像素的响应，包含像素面积和各像素的 550 nm 增益。即 §1 中两轴各取 $j=3$、把随机 $X$ 固定为 $-\xi_i$。记

$$
B_t\psi=\int_R k_t(\xi)\psi(\xi)\,d\xi .
$$

### 固定其它所有场景参数时的最小代价

固定 $s,x$ 和位移方向 $v\ne0$，中央格系数为正。令 $b=\partial_s[A(s)x]v$，$\eta(h)$ 为使

$$
A(s+hv)x+B_{s+hv}\psi=A(s)x
$$

成立的允许变化的最小 $L^1$ 范数下确界。实际从一处移到另一处的总带权量为此范数的一半。令 $\ell=w^\top k_s$，定义

$$
\Gamma_R(w)=\inf_{f,g}\|\ell(u,z)-f(u)-g(z)\|_{\infty,R}
=\sup_{n\ge2,\ u_i,z_i}
\frac{\left|\sum_{i=1}^n [\ell(u_i,z_i)-\ell(u_{i+1},z_i)]\right|}{2n},
\quad u_{n+1}=u_1 .
$$

$f,g$ 在相应区间连续。右端用方形内横纵交替的闭路。这一等价是 [Diliberto–Straus 的经典逼近公式](https://msp.org/pjm/1951/1-2/pjm-v1-n2-p04-p.pdf)。下面同时说明光滑性和非负性怎样进入读出问题。

**定理 4。** 每个固定的正边长方形上，对所有足够小的 $h$ 都存在严格同像解，且

$$
\boxed{\displaystyle\lim_{h\to0}\frac{\eta(h)}{|h|}
=\max_{\|w\|=1}\frac{|w^\top b|}{\Gamma_R(w)}.}
$$

**证明。** 暂去非负限制。若 $w$ 消去全部光滑零边际扰动，代入 $\psi=\partial_1\partial_2\varphi$ 得 $\partial_1\partial_2\ell=0$ 在方形内部成立。由实解析性在全平面成立。$\ell$ 可积，故其连续 Fourier 变换在坐标轴外为零，进而处处为零。这里 196 个响应是同一个可积、正积分的像素积分核在不同中心的平移，各乘非零增益。该核的变换在原点附近非零，有限指数和在开集上消失只能所有系数皆零（限制到使投影中心互异的直线再求导）。故 $w=0$，$B_s$ 满射。同理在邻近位置也满射。

对连续函数 $\ell$，在有限乘积网格上到行函数加列函数的最大范数距离，等于与行列和为零、绝对值总和至多 1 的矩阵配对的最大值，由有限维范数对偶即得。正格从行指向列，负格反向，边权为绝对值。每点流入等于流出，逐回路减去最小边权可无抵消地分解为交替闭路。故对偶值等于最大闭路平均。细化网格，对行列函数分别作线性插值，误差至多增加 $\ell$ 的网格振幅，得到连续公式。任意光滑零边际扰动都消去 $f+g$，故单位 $L^1$ 球的配对值至多为 $\Gamma_R(w)$。反过来，每个闭路的点质量可用内侧的光滑单位质量乘积小包逼近，同一坐标始终共用同一小包，各边取交替符号并除以 $2n$。两边际严格消去且范数至多 1。于是 $\Gamma_R$ 正是上述配对的上确界，由满射性它是范数。

对数据 $a$，$\inf_{B_s\phi=a}\|\phi\|_1$ 是有限维像空间上的商范数，其对偶范数就是 $\Gamma_R$。任取 $w$ 与等像式配对，利用 $k_{s+hv}\to k_s$ 在 $R$ 上一致收敛，得到所述下界。取一个 $-b$ 的近最小光滑原像 $\phi$，先令 $\psi=h\phi$。剩余数据误差为 $O(h^2)$。在 $s$ 选择 196 个像向量组成基的固定光滑零边际函数。邻近位置仍为基，逆一致有界。用它们精确补去余差，只增加 $O(h^2)$ 的 $L^1$ 与一致范数。原密度在 $R$ 有正下界，所以固定 $\phi$ 后充分小的 $h$ 同时满足非负性。最后令近最小误差趋零。$\square$

以方形中心为锚减去两条中线上的函数并加回中心值，得到 $\Gamma_R(w)\le |R|\sup_R|\partial_1\partial_2\ell|/4$。取 $w=W(s)^\top v$，定理 2 给出分子至少 $0.60m(x)\|v\|^2$。因此再小的开集都能给出严格碰撞，与实现单位位移所需的代价随面积缩小而迅速上升完全相容。这个结论先令 $h\to0$。下一节直接研究允许区域缩小时，满足亮度非负的同像集有多宽。

## 7　亮斑内的未知形状会掩盖多少光谱变化

在 §6 的方形取 $R_r=[-r,r]^2$，中心为中央亮斑中心。只允许此处有额外的零边际变化。基准图 $y_0$ 取 $s_0=(0.1,-0.1)$、每带 $q_b=1$、各 $Z_b=0$、黑电平偏置和形变均为零。现在允许所有 180 个零行列和坐标一起变化。它们对横纵边际没有影响。另选下表的一行，$u$ 为该行允许的带权、位移和基线参数相对基准的增量，未列入的量固定。所有有限维参数限于基准的一个充分小的固定邻域中，$\psi$ 只受 §6 的支撑、边际、光滑和非负要求，**没有施加随 $r$ 一致的导数上界**。

记 $\mathcal U(r,\epsilon)$ 为能产生与 $y_0$ 的欧氏距离至多 $\epsilon$ 的数据的所有上述 $u$。其中 $\epsilon=0$ 是精确同像。下表的每个数字是具有相应宽度的独立坐标数。

| 可变参数 $u$ | $r^6+\epsilon$ | $r^7+\epsilon$ | $r^8+\epsilon$ | $r^9+\epsilon$ | 500 nm 份额最大绝对偏差的阶 |
|---|---:|---:|---:|---:|---|
| 仅二维位置 | 0 | 0 | 1 | 1 | 恒为 0 |
| 仅五个带权 | 0 | 0 | 4 | 1 | $r^8+\epsilon$ |
| 五个带权和二维位置 | 0 | 1 | 5 | 1 | $r^7+\epsilon$ |
| 五个带权、二维位置和四项黑电平 | 1 | 4 | 5 | 1 | $r^6+\epsilon$ |

**定理 5。** 对每行都有固定的正交分解 $u=\sum_{d=4}^7u_d$，各维数见表。存在与 $r,\epsilon$ 无关的 $0<c<C$，使充分小的 $r>0,\epsilon\ge0$ 满足

$$
\boxed{\quad
\{u:\ \forall d,\ \|u_d\|\le c(r^{d+2}+\epsilon)\}
\subseteq \mathcal U(r,\epsilon)
\subseteq
\{u:\ \forall d,\ \|u_d\|\le C(r^{d+2}+\epsilon)\}.
\quad}
$$

最后一列的份额定义为 $q_{500}/\sum_b q_b$，非零项均同时有上下界。分解针对带权、位移、偏置组成的联合坐标，一般是它们的线性组合。第一行的两方向是实际位置空间中的一对正交方向。这里的阶是渐近结论，尚未给出手机上可用的尺度、常数或噪声水平。

### 从光学响应算出这些方向

记 $N$ 为 $A(s_0)$ 的后 180 列，$U$ 为前 5 列，$T=\partial_s[A(s_0)x_0]$，$G$ 同 §4。四行的参数导数 $L$ 依次为 $T,U,[U,T],[U,T,G]$。以 $a,b\ge1$ 为整数，定义

$$
m_{ab}=\frac{\partial_1^a\partial_2^b k_{s_0}(0)}{a!\,b!},\qquad
M_d=[m_{ab}:a+b\le d],\qquad
F_d=\operatorname{im}[N,M_d].
$$

纯轴导数消失是两个完整边际给出的约束。定义递增子空间

$$
H_d=\{u:Lu\in F_d\},\qquad u_d=\operatorname{proj}_{H_d\cap H_{d-1}^{\perp}}u .
$$

以下每个矩阵在所列的 $d$ 上都达到行列数中较小者。附录的 shape_certificate 验证这一事实。令 $U_0$ 的四列为 $4U_j+U_{500}$，$j$ 遍历其它四个波段，它们正对应 500 nm 份额微分为零的带权变化。

| 矩阵 | 验证的 $d$ |
|---|---|
| $[N,M_d]$ | 6, 7 |
| $[N,T,M_d]$ | 5, 6 |
| $[N,U,M_d]$ | 5, 6 |
| $[N,U,T,M_d]$ | 4, 5 |
| $[N,U,T,G,M_d]$ | 3, 4 |
| $[N,U_0,M_d]$ | 6 |
| $[N,U_0,T,M_d]$ | 5 |
| $[N,U_0,T,G,M_d]$ | 4 |

$M_d$ 有 $d(d-1)/2$ 列。因增列前后嵌套，前五行的检验覆盖各自从满列秩到满行秩的转换。故

$$
\dim H_d=\dim u+\min(196,180+d(d-1)/2)
-\min(196,180+\dim u+d(d-1)/2).
$$

这给出 $H_3=0$、$H_7$ 为全空间和上表各维数。特别地，五带和位置同时变化时，扣除 $N$ 后只剩 16 维，七个参数方向与最低十个混合导数方向恰好相交一维。只数这两组向量的个数无法保证交恰好一维，也无法判断这个方向是否改变某一份额。后三个检验表明各有带权的情形中，首个非零 $H_d$ 与份额微分的核相交后维数恰少一维。

### 上界证明

令 $z$ 为 180 个场景变化坐标，$\delta=\|(z,u)\|$，$\tau$ 为 $u$ 中的位移，位置已知时取零。$[N,L]$ 满列秩，有限维未变形模型相对基准的数据差为 $Nz+Lu+O(\|\tau\|\delta)$。由非负性与零总量，$\|\psi\|_1$ 至多为未变形中央亮斑在方形内质量的两倍，故为 $O(r^2)$。两个零边际消去常数及纯轴项，得到

$$
\|B_{s_0+\tau}\psi\|=O(r^4),\qquad
\|(B_{s_0+\tau}-B_{s_0})\psi\|=O(\|\tau\|r^4).
$$

由局部满列秩并取邻域足够小吸收二次项，$\delta=O(r^4+\epsilon)$。初次以基准导数展开的总余差至多为 $O(r^8+\epsilon)$。对 $k$ 在原点展开到三次，所有保留的形变项都在 $F_3$ 内，截断差为 $O(r^6)$。投影到 $F_3^\perp$ 并利用 $H_3=0$，得到 $u=O(r^6+\epsilon)$。因此 $\tau$ 同样小，前述总余差改善为 $O(r^{10}+\epsilon)$。这一步排除了位移和形变相乘污染最窄一层的可能。

对 $d=4,5,6,7$ 逐一展开到 $d-1$ 次并投影到 $F_{d-1}^\perp$，余差为 $O(r^{d+2}+\epsilon)$。固定线性映射 $\operatorname{proj}_{F_{d-1}^\perp}L$ 的核是 $H_{d-1}$，因此 $u$ 到此核的距离有同样的上界，覆盖 $u_d$。这个证明还给出了线性读数。投影数据后用该映射的伪逆即可读出相应的正交补分量，误差阶对靠近基准读数的上述解释成立。

### 下界证明，所有分量可以同时指定

先令 $\epsilon=0$。从 $M_7$ 按总次数递增选 16 列与 $N$ 拼成基，保留前 15 列再选一列七次项即可。给每个入选指标 $(a,b)$ 构造 $(-1,1)^2$ 上紧支撑的光滑函数 $\phi_{ab}$，两边际均为零，到总次数 7 的混合矩只有 $(a,b)$ 为 1，其余为零。具体地，对一维 $1,t,\ldots,t^6$ 用光滑非负、在开子区间严格正的紧支撑权作 Gram 矩阵，逆矩阵给出乘权的对偶函数。分别取第 $a,b$ 个对偶函数的乘积即可。

令 $\psi_{ab,r}(\xi)=\phi_{ab}(\xi/r)$。未乘系数时它们的高度有统一上界，且

$$
B_{s_0+\tau}\psi_{ab,r}
=r^{a+b+2}m_{ab}+O(r^{10}+\|\tau\|r^4).
$$

给定要求的 $u$，满足 $\|u_d\|\le c r^{d+2}$。位置已由 $u$ 指定。关于 $z$ 和 16 个函数系数的真实等像方程是**线性的**，其矩阵为

$$
D_r=[N(s_0+\tau),\, B_{s_0+\tau}\psi_{ab,r}],
$$

其中 $N(s)$ 表示该位置对应的后 180 列。把后 16 列各除以 $r^{a+b+2}$，极限是刚选的基，因为 $\|\tau\|=O(cr^6)$。故 $\|D_r^{-1}\|=O(r^{-9})$。

还需证明逆解足够小，直接乘这个最坏逆界会失败。对每个 $u_d$，由 $Lu_d\in F_d$，可用 $N$ 和入选的至多 $d$ 次列表示 $-Lu_d$，未缩放系数为 $O(cr^{d+2})$。把每个混合列系数除以它自己的 $r^{a+b+2}$，所得函数系数为 $O(c)$，场景系数为 $O(cr^6)$。叠加四层后代回精确方程，因上式的形变余项和有限维 Taylor 余项，误差至多 $O(cr^{10})$。再由 $D_r^{-1}$ 精确补去，只需增加 $O(cr)$ 的系数。固定足够小的 $c$，所有格仍为正，中央亮斑有固定正密度下界，故加上这些光滑扰动后仍非负。得到了整个内框的严格等像解。

当 $\epsilon>0$，把框中每一项拆成一个半径 $cr^{d+2}$ 和一个半径 $c\epsilon$ 的向量之和。对第一部分使用上面的构造，保持 $z,\psi$ 不动再加第二部分。参数到数据的导数一致有界，且前面保留了严格正余量。缩小 $c$ 即可使数据误差不超过 $\epsilon$。最后在首个非零层取份额微分非零的单位向量，应用内框及一阶展开即得最后一列下界，上界由光滑性给出。$\square$

### 证书和解释

shape_certificate 复用 §5 的积分，但在求点源响应时去掉亮斑分布 $X$ 的平均，只保留像素 $Y$。位移展开的步长从 $-\tfrac52\rho$ 改为 $-1$，程序使用四倍坐标，故 step 取 $-4$。单轴相位对内部坐标的导数绝对值小于 3，所需次数为 1 至 6。附录检查 Taylor 余项小于 $0.01/S$。单轴真系数绝对值至多 $2\cdot 3^l/l!\le9$，两轴相乘、乘增益、舍入后每个混合列元素误差小于 $200/S$。$T$ 的列需将原一次系数乘 $250$ 并加 $5\cdot49$ 项，逐元素误差至多 $250\cdot245\cdot32/S$。故统一取 $10^7/S$ 足够。对宽矩阵先转置，所检验矩阵的两边长均小于 210，故乘 210 覆盖 Frobenius 误差。各候选左逆的乘积残差加上输入误差放大项后均小于 0.1。

这一计算与[近碰撞点源的超分辨研究](https://arxiv.org/abs/1904.09186)和[聚集节点的 Vandermonde 矩阵研究](https://arxiv.org/abs/1907.07119)共享由低阶矩控制误差尺度的思想。本例的未知量是一个非负连续亮斑的局部重分配、整幅场景及标定参数。哪个光谱份额落入哪一层，需要把混合导数和整幅相机的参数导数放在同一数据空间里比较。未据此主张首创。

定理 3 和定理 5 检验不同问题。这里局限在一幅指定图像的一套参数的小邻域，固定形状时该处局部稳定。定理 3 的两套解释可以落在其它地方。开放更多亮斑、限制形变的导数、改变像素积分或滤色片增益都可能改变这些阶。系统 B 的数据尚不能给出这里的 $r$，也没有验证这组导数关系。

## 8　标定需要交给求逆的最少信息

取定理 5 最后一行。把 $u$ 写成 $(\Delta q,\nu)$，$\nu=(\tau,d)$ 为两项位移和四项基线变化，$V=[T,G]$。本节只问在上述局部比较中，能否把光谱份额的不确定度压到位移和基线全已知时的 $O(r^8+\epsilon)$。用 $p(q)=q/\sum q_b$，记 $P=p'(\mathbf1)=(I-\mathbf1\mathbf1^\top/5)/5$。若只取其中一个份额就只保留对应的行。

**定理 6。** 标定向求逆提供 $k$ 个实数，允许是 $\nu$ 的任意连续函数，也允许随 $r$ 改变。比较定理 5 邻域内均与 $y_0$ 相差至多 $\epsilon$ 且标定读数相同的任意两套解释。对每个标定映射取所有这种对的份额距离上确界，再对映射取下确界。全部归一化份额的这一最优直径为

$$
\begin{array}{c|ccc}
k & 0 & 1,2,3 & \ge4\\ \hline
\text{最优直径} & \Theta(r^6+\epsilon)&\Theta(r^7+\epsilon)&\Theta(r^8+\epsilon).
\end{array}
$$

若只看 500 nm 份额，$k=0$ 时为 $\Theta(r^6+\epsilon)$，$k\ge1$ 即为 $\Theta(r^8+\epsilon)$。所以要恢复完全标定时的阶，对 500 nm 只需 **1** 个实数，对全部归一化份额需要 **4** 个。上界均可用固定线性读数达到。数目不计获取这些标量要用多少曝光或像素。这里的最小性涵盖 $\epsilon=0$，若噪声远大于各层宽度，层间差异会被淹没。

**构造和上界。** $[N,U,M_5]$ 的 195 列独立。对 $P$ 的独立行求解

$$
wN=0,\qquad wU=P,\qquad wM_5=0,\qquad C=wV .
$$

这里 $w$ 可有多行。对定理 5 中的数据 $y$，由同一上界证明，位置引起的二阶余项为 $O(r^{10}+\epsilon)$，形变在消去五次及以下混合矩后只余 $O(r^8)$，份额的非线性余项也是 $O(r^{10}+\epsilon)$。所以

$$
p(q)-p(\mathbf1)=w(y-y_0)-C\nu+O(r^8+\epsilon)
$$

在所选行成立。其余行由总和约束恢复。若读出 $C\nu$ 有范数至多 $\sigma$ 的误差，局部误差上界增加 $O(\sigma)$。特别地，当 $y$ 与 $y_0$ 相差至多 $\epsilon$ 且 $\|C\nu\|\le\sigma$ 时，500 nm 份额最大偏差的精确阶为

$$
\boxed{\quad r^8+\epsilon+\min(\sigma,r^6).\quad}
$$

上界取有无标定两界的较小者。下界中 $r^8+\epsilon$ 取定理 5 的纯带权情形。另取最后一行的 $H_4$ 中改变该份额的单位方向，乘足够小的常数倍 $\min(\sigma,r^6)$，用精确内框即可达到剩余项。

**一个标量对全部份额的作用。** 取 500 nm 的那一行 $C$。因 $wM_5=wN=0$，在 $H_4$ 上 $C\nu=-P\Delta q$，由份额检验，此线性函数在一维 $H_4$ 上单射。对任意两个标定相同的解释，差向量在其它各层的分量均为 $O(r^7+\epsilon)$。既然总标定差为零，$H_4$ 分量也只能是这个阶。故全份额直径至多七阶加噪声。没有标定时直接用定理 5。

**连续标定的下界。** 附录另验 $[N,T,G,M_5]$ 为可逆的 196 阶方阵。于是 $H_5$ 内的每个 $\Delta q$ 都恰对应一个 $\nu$，因为 $U\Delta q+V\nu\in F_5$ 可唯一解出 $\nu$ 和 $F_5$ 的展开系数。取其中满足 $\mathbf1^\top\Delta q=0$ 的四维空间。在其中取 $\|\Delta q\|=c' r^7$ 的三维球面，$c'>0$ 固定且足够小。由线性有界性和定理 5 的内框，球面每一点都能产生严格相同的 $y_0$。

若 $k\le3$，把球面上各点的 $\nu$ 送入标定映射，不足三维时补零。由 [Borsuk–Ulam 定理](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/matousek1x.pdf) 有一对对径点标定完全相同。所有点总带权恰为 5，故这对的份额距离恰为 $2c'r^7/5$。这一步没有把标定函数线性化。无标定的六阶下界取定理 5 最后一行，任意多标定的八阶加噪声下界则取第二行，那里所有 $\nu=0$。两处都只看 500 nm 已足够。$\square$

**怎样从一幅参考图形成这个标量。** 在更强的条件下，若已知参考场景恰为未变形的 $x_0$，参考图 $c=A(s_0+\tau)x_0+Gd$ 与场景共享同一位移和同一批偏置，则 $w(c-y_0)=C\nu+O(\|\tau\|^2)$，直接用 $w(y-c)$ 即可读出相对份额变化至上述精度。若参考和场景间基线改变 $\Delta d$，就额外留下带符号的 $wG\Delta d$ 项（取 $\Delta d$ 为场景减参考）。若位移不同，一阶另有 $wT\Delta\tau$。这说明了在该模型和局部尺度下哪些标定偏差会进入最终份额。实际单色仪点源并非这里的已知五带参考场景，没有假设系统 B 已经获得这种参考。

**对形变光滑性的敏感度。** 若额外规定 $\psi$ 的全部 $j$ 阶导数有统一的固定正上界，$j\ge1$ 为固定整数，则定理 5、6 中的每个 $r^a$ 宽度都改成 $r^{a+j}$，噪声项和标量个数不变。确实，由紧支撑从边界沿一轴积分 $j$ 次，$\|\psi\|_\infty=O(r^j)$。上界证明中形变的各阶贡献都多得 $r^j$，首次和改进后的参数界依次变成 $O(r^{4+j}+\epsilon)$ 和 $O(r^{6+j}+\epsilon)$。下界仍用同一个 $D_r$，目标缩小后光滑函数系数为 $O(cr^j)$，校正为 $O(cr^{j+1})$，足以抵消求导的 $r^{-j}$。球面半径同样乘 $r^j$。这一推论要求的是形变自身的导数界。

上述结论围绕 $y_0$，常数随具体的光学响应和权重而变。它没有给任意场景建立统一的标定压缩。若允许不连续的无限精度实数编码，或额外标定直接观测未知场景形变，球面论证不适用。

## 附录　复算代码

使用 Python、NumPy、SciPy。验证时使用 NumPy 2.5.4、SciPy 1.18.1，未安装新依赖。保留断言。若其它线性代数库给出不同的候选，必须重新通过全部界检查。最后 demo 用独立的 40 点 Gauss–Legendre 积分生成 12 幅图像，其中五幅为单带极端顶点，七幅为任意正谱与独立置换顶点。用两个读数求根并读回带权。本次最大位置及带权欧氏误差分别小于 $2\times10^{-15}$ 和 $2\times10^{-14}$。它只检查本次实现，不证明浮点求根一定成功。

```python
from math import comb, factorial, isqrt, gcd
from fractions import Fraction as Fr
from itertools import permutations
import numpy as np
from numpy.linalg import svd, norm, pinv

S=10**16
rad=Fr(1,250)
order=7
def keys(n):
    return [(i,m-i) for m in range(n+1) for i in range(m+1)]
def pairs(p):
    i,j=p
    return [((k,l),(i-k,j-l)) for k in range(i+1) for l in range(j+1)]
def plus(a,b):
    return [sum(comb(2*j,2*k)*a[k]*b[j-k] for k in range(j+1))
            for j in range(len(a))]
n=150
u=[Fr(5,3*(2*j+1))*(1-Fr(3,5)**(2*j+1)+Fr(1,5)**(2*j+1))
   for j in range(n+1)]
x=[Fr(1)]
for j in range(1,n+1):
    x.append(x[-1]*Fr(4*(2*j-1),2*j+9))
b=plus(x,[Fr(1,2*j+1) for j in range(n+1)])
h=plus(u,u)
# Common-denominator polynomial coefficients in the variable 4 z.
def common(row):
    D=1
    for p in row:
        D=D*p.denominator//gcd(D,p.denominator)
    return [p.numerator*(D//p.denominator) for p in row], D
def line(nm,step=-10*rad,moments=b):
    a=Fr(600,nm)
    f=[a*(-a*a)**j*h[j]/factorial(2*j) for j in range(n+1)]
    z,d=common([sum(comb(2*j,2*k)*f[j]*moments[j-k] for j in range(k,n+1))/16**k
                for k in range(n+1)])
    out={}
    for j in range(0,102):
        if j%10 not in (4,5,6):
            continue
        out[j]=[round(Fr(sum(z[k]*comb(2*k,l)*j**(2*k-l)
                          for k in range((l+1)//2,n+1)),d)*step**l*S)
                for l in range(order+1)]
    return out
# 14 x 14 sensor, |z| <= 24, |z+X+Y| <= 27.
for l in range(order+1):
    assert 2*(7*rad)**l*Fr(72**(302-l),factorial(302-l)*factorial(l))<Fr(1,100*S)
tab=[line(nm) for nm in [450,500,550,600,650]]
def ker(off):
    def value(t,j,a,d):
        h=10*(j-a)-35-off
        return t[abs(h)][d]*(-1 if h<0 and d%2 else 1)
    return [np.array([[[value(t,j,a,d) for a in range(7)] for j in range(14)]
                        for t in tab],dtype=object) for d in range(order+1)]
X,Y=ker(1),ker(-1)
J=np.diff(np.eye(7,dtype=object),axis=1)
B=np.kron(J,J)
i=np.arange(14)
C=np.array([[1,2,4,8,6],[2,6,8,4,1],[8,6,3,1,1]],dtype=object)
c=C[(i[:,None]%2+i%2).ravel()].T
raw={}
A={}
for t in keys(order):
    r,s=t
    F=np.array([np.kron(a,b) for a,b in zip(X[r],Y[s])])*c[:,:,None]
    F=(F+S//2)//S
    raw[t]=F
    A[t]=np.column_stack([F.sum(axis=2).T]+[g@B for g in F])
def real(a):
    return np.array(a,float)/float(S)
def rnd(a):
    return np.array(
        [[int(round(v*float(S))) for v in row] for row in a],dtype=object)
zero=(0,0)
assert all(type(x) is int for x in raw[zero].flat)
perms=np.array(list(permutations(range(7))))
def pack(Y):
    z=Y.reshape(5,Y.shape[1],7,7)
    return (7*z[:,:,np.arange(7),perms].sum(axis=3)).transpose(0,2,1).reshape(-1,Y.shape[1])
def form(F):
    return [F[1,0],F[0,1]]
a=real(A[zero])
R=svd(a,full_matrices=True)[0][:,185:].T
O=np.stack([pack(R@real(t)) for t in form(raw)],-1)/float(rad)
def init(O):
    Y=O.transpose(1,0,2).reshape(11,-1)
    return O.mean(axis=0).T@np.linalg.inv(Y@Y.T)*len(O)
def train(A,its=100):
    W=init(A)
    W=W/norm(W)
    S=[]
    for i in range(its):
        p=W@A
        off=(p[:,0,1]+p[:,1,0])/2
        mid=(p[:,0,0]+p[:,1,1])/2
        d=(p[:,0,0]-p[:,1,1])/2
        lam=mid-np.hypot(off,d)
        j=lam.argmin()
        if i and lam[j]>.997*norm(W)**2:break
        v=np.linalg.eigh(p[j]+p[j].T)[1][:,0]
        g=np.outer(v,A[j]@v)
        S.append(g.ravel())
        if i==0:weights=np.array([1.]);W=g;continue
        weights=np.r_[weights,0.]
        while True:
            Q=np.array(S)
            a=np.linalg.lstsq(Q[:-1].T-Q[-1,:,None],-Q[-1],rcond=1e-12)[0]
            a=np.r_[a,1-a.sum()]
            if min(a)>-1e-10:
                weights=a
                break
            bad=a<-1e-10
            t=np.min(weights[bad]/(weights[bad]-a[bad]))
            weights+=t*(a-weights)
            k=np.where((weights<=1e-10)&bad)[0][0]
            S.pop(k)
            weights=np.delete(weights,k)
        W=(weights@Q).reshape(2,11)
        if norm(W)<1e-7:break
    return W/norm(W),i

W=train(O)[0]@R
Q=pinv(a)
X0={zero:np.eye(196)}
for t in keys(5)[1:]:
    X0[t]=-sum(X0[p]@real(A[q])@Q for p,q in pairs(t) if q!=zero)
P={t:rnd(Q@X0[t]) for t in keys(2)}
D={t:rnd(W@X0[t]) for t in keys(5)}
print("generated",norm(W),norm(Q),flush=True)
def fro(M,scale=S):
    return Fr(isqrt(int((M*M).sum()))+1,scale)
def poly(F):
    return sum(fro(m) for m in F.values())
def residual(F,is_left):
    # Sum monomial norms. At high degrees, use submultiplicativity instead.
    limit=3 if is_left else 6
    rem=sum(fro(F[p])*fro(A[q]) for p in F for q in A if sum(p)+sum(q)>limit)
    for t in keys(limit):
        Z=sum(F[p]@A[q] for p,q in pairs(t) if p in F and q in A)
        if is_left and not sum(t):
            Z-=S*S*np.eye(185,dtype=object)
        rem+=fro(Z,S*S)
    return rem+poly(F)*epsA
# Total order-7 Taylor expansion, with the per-coefficient quantization error.
epsF=Fr(16)*(14*rad)**8/factorial(8)+Fr(32*len(A),S)
epsA=196*49*epsF
ep=residual(P,True)
print("inverse",float(ep),float(poly(P)),float(epsA),flush=True)
assert ep<1
ki=poly(P)/(1-ep)
ed=residual(D,False)*ki
print("projection",float(ki),float(ed),float(poly(D)+ed),flush=True)
def diff(t):
    i,j=t
    return [(i+1)*raw[i+1,j],(j+1)*raw[i,j+1]]
def rawbound(t):
    return 49*sum(Fr(isqrt(int((F*F).sum(axis=1).max()))+1,S)/rad for F in diff(t))
def mixed(p,t):
    return np.stack([pack(D[p]@F) for F in diff(t)],-1)
def errterms():
    sums=Fr(0)
    for p in D:
        for t in keys(6):
            deg=sum(p)+sum(t)
            if deg<2: continue
            if deg<=3:
                z=mixed(p,t)
                sums+=Fr(isqrt(int((z*z).sum(axis=(1,2)).max()))+1,S*S)/rad
            else:
                sums+=fro(D[p])*rawbound(t)
    return sums
epsDeriv=2*14*49*(16*7*(14*rad)**7/factorial(7)+Fr(32*7*28,S)/rad)
total=sum(rawbound(t) for t in keys(6))
cost=errterms()+ed*total+(ed+poly(D))*epsDeriv
print('tail',float(cost),float(total),float(epsDeriv),flush=True)
# Degree <= 1 in the two independent points has 16 corners.
base=mixed(zero,zero)
pieces=[mixed(p,zero) for p in keys(1)[1:]]+[mixed(zero,p) for p in keys(1)[1:]]
from itertools import product
cut=Fr(7,10)
for sg in product([-1,1],repeat=4):
    H=base+sum(sg[j]*F for j,F in enumerate(pieces))
    H=H*rad.denominator
    a0=H[:,0,0]-int(cut*S*S)*rad.numerator
    d0=H[:,1,1]-int(cut*S*S)*rad.numerator
    off=H[:,0,1]+H[:,1,0]
    assert min(a0)>0 and min(4*a0*d0-off*off)>0
print('margin',float(cut-cost),float((cut-cost)/(poly(D)+ed)))
def diag():
    X=ker(0)
    def axial(x,y):
        F=np.array([np.kron(a,b) for a,b in zip(x,y)])*c[:,:,None]
        F=(F+S//2)//S
        return np.column_stack([F.sum(axis=2).T]+[g@B for g in F])
    V0= axial(X[0],X[0])
    D1= axial(X[1],X[0])
    I=np.eye(185,dtype=object)
    sym=[*I[:5]]
    skew=[]
    for l in range(5):
        for i in range(6):
            for j in range(i,6):
                e=I[5+36*l+i*6+j]
                h=I[5+36*l+j*6+i]
                sym.append(e+h if i!=j else e)
                if i!=j:skew.append(e-h)
    sym=np.array(sym).T
    skew=np.array(skew).T
    ss=V0@sym
    tt=V0@skew
    dg=D1@sym
    ii,jj=np.triu_indices(14,1)
    cut=14*ii+jj
    flip=14*jj+ii
    top=ss[np.triu_indices(14)[0]*14+np.triu_indices(14)[1]]
    mat=np.block([[top,np.zeros((105,75),dtype=object)],
                  [dg[cut]-dg[flip],tt[cut]]])
    inv=rnd(pinv(real(mat)))
    eps=fro(inv@mat-S*S*np.eye(185,dtype=object),S*S)+fro(inv)*196*Fr(32*98,S)
    print('diagonal',float(eps),float(fro(inv)),flush=True)
    assert eps<Fr(31,10**8)
diag()
Ps={t:rnd(Q[:5]@X0[t]) for t in keys(5)}
def spectral():
    out=Fr(0)
    for t in keys(7):
        Z=sum(Ps[p]@A[q] for p,q in pairs(t) if p in Ps and q in A)
        if t==zero:
            Z-=S*S*np.eye(5,185,dtype=object)
        out+=fro(Z,S*S)
    out+=sum(fro(Ps[p])*fro(A[q]) for p in Ps for q in A if sum(p)+sum(q)>7)
    kn=poly(Ps)+ki*(out+poly(Ps)*epsA)
    print("spectral",float(kn),float(out))
    assert kn<2
    return ki*(out+poly(Ps)*epsA)
eq=spectral()
def cross():
    val=eq*total+(eq+poly(Ps))*epsDeriv
    for p in Ps:
        for t in keys(6):
            if sum(p)+sum(t)>2:
                val+=fro(Ps[p])*rawbound(t)
            else:
                v=np.stack([pack(Ps[p]@F) for F in diff(t)],-1)
                val+=Fr(isqrt(int((v*v).sum(axis=(1,2)).max()))+1,S*S)/rad
    print('cross',float(val))
    return val
crossBound=cross()
assert ep<Fr(372,1000) and ed<Fr(61,1000000)
assert ki<1900 and poly(D)+ed<Fr(104,100)
assert cut-cost>Fr(60,100) and crossBound<17
# Two offsets, with an independent additive constant per parity pair.
from scipy.optimize import linprog
def black_example():
    aux=np.eye(4,dtype=object)[(i[:,None]%2+2*(i%2)).ravel()]
    t0=A[zero]
    t1=sum((A[k] // (8**k[0]*16**k[1])) for k in A)
    for T in [t0,t1]:
        B0=np.column_stack([T,S*aux])
        P0=rnd(pinv(real(B0)))
        err=fro(P0@B0-S*S*np.eye(189,dtype=object),S*S)+fro(P0)*(epsA+196*Fr(len(A),S))
        print('fixed with offsets',float(err))
        assert err<Fr(18,10**7)
    mat=np.zeros((197,374),dtype=object)
    mat[:196]=np.column_stack([t0,-t1,S*aux])
    mat[-1,:5]=S
    b=np.eye(197,dtype=object)[:,-1:]*S
    F=np.zeros((490,375))
    C0=np.column_stack((np.kron(np.eye(5),np.ones((49,1))),np.kron(np.eye(5),B.astype(float))))
    F[:245,:185]=-C0
    F[245:,185:370]=-C0
    F[:,-1]=1
    opt=linprog(-np.eye(375)[-1],A_ub=F,b_ub=np.zeros(490),
                A_eq=np.column_stack([real(mat),np.zeros(197)]),
                b_eq=real(b).ravel(),bounds=(None,None),method='highs-ipm',
                options={'primal_feasibility_tolerance':1e-9,'dual_feasibility_tolerance':1e-9})
    assert opt.success
    z=rnd(opt.x[:-1,None])
    R=rnd(pinv(real(mat)))
    z-=R@(mat@z-b*S)//(S*S)
    # Five columns with sum weight 49, and 180 with sum weight four.
    dm=2*14*123*epsF+196*Fr(len(A),S)
    e=fro(mat@R-S*S*np.eye(197,dtype=object),S*S)+dm*fro(R)
    assert e<1
    radius=fro(R)/(1-e)*(fro(mat@z-b*S,S*S)+dm*fro(z))
    print('joint correction',float(radius),float(e))
    assert radius<Fr(5,100000)
    def val(start):
        return (C0.astype(int).astype(object)@z[start:start+185]).min()
    assert Fr(min(val(0),val(185)),S)-5*radius>Fr(7,1000)
    assert Fr(max(abs(z[370:,0])),S)+radius<Fr(8,10000)
    p=Fr(z[1,0],S)+radius
    q=(Fr(z[186,0],S)-radius)/(Fr(sum(z[185:190,0]),S)+5*radius)
    assert q-p>Fr(7,10000)
    print('500 nm',float(p),float(q),float(q-p))
black_example()
# Mixed Taylor coefficients of the response before source integration.
def shape_certificate():
    moments=[Fr(1,2*j+1) for j in range(n+1)]
    point=line(550,-4,moments)
    def col(off,l):
        def value(j):
            h=10*(j-3)-35-off
            return point[abs(h)][l]*(-1 if h<0 and l%2 else 1)
        return np.array([value(j) for j in range(14)],dtype=object)
    M=np.column_stack([(np.kron(col(1,k),col(-1,l))*c[2]+S//2)//S
                       for k,l in keys(7) if min(k,l)>0])
    N=A[zero][:,5:]
    q=A[zero][:,:5]
    p=4*q[:,[0,2,3,4]]+q[:,1:2]
    T=np.column_stack([A[1,0][:,:5].sum(axis=1),A[0,1][:,:5].sum(axis=1)])*250
    G=S*np.eye(4,dtype=object)[(i[:,None]%2+2*(i%2)).ravel()]
    for l in range(1,7):
        assert 2*3**l*Fr(72**(302-l),factorial(302-l)*factorial(l))<Fr(1,100*S)
    def check(label,cols,sizes):
        errs=[]
        for m in sizes:
            mat=np.column_stack([N,*cols,M[:,:m]])
            if mat.shape[1]>196:mat=mat.T
            inv=rnd(pinv(real(mat)))
            err=fro(inv@mat-S*S*np.eye(mat.shape[1],dtype=object),S*S)
            err+=fro(inv)*210*Fr(10**7,S)
            assert err<Fr(1,10)
            errs.append(float(err))
        print(label,max(errs),flush=True)
    check('N',[],[15,21])
    check('position',[T],[10,15])
    check('bands',[q],[10,15])
    check('both',[q,T],[6,10])
    check('all',[q,T,G],[3,6])
    check('fixed share I',[p],[15])
    check('fixed share II',[p,T],[10])
    check('fixed share III',[p,T,G],[6])
    check('nuisance',[T,G],[10])
shape_certificate()
# Floating-point illustration only: compute images with a separate quadrature.
from numpy.polynomial.legendre import leggauss
from scipy.optimize import root
def demo():
    u,w=leggauss(40)
    b=w*(1-u*u)**4
    b/=sum(b)
    freq=600/np.array([450.,500.,550.,600.,650.])
    def kernel(h):
        v=2.5*(np.arange(14)[:,None]-np.arange(7)-3.5-h)
        s=freq[:,None,None,None,None]*(v[:,:,None,None]+2*u[:,None]+u[None,:])
        amp=np.sinc(s/(5*np.pi))*(1+2*np.cos(4*s/5))/3
        return (amp**2*b[:,None]*w[None,:]/2).sum(axis=(-1,-2))*freq[:,None,None]
    def response(t):
        return np.array([np.kron(u,v) for u,v in zip(kernel(t[0]),kernel(t[1]))])*c.astype(float)[:,:,None]
    def evalpoly(poly,h):
        return sum(v*h[0]**p*h[1]**q for (p,q),v in poly.items())
    rows={k:real(m) for k,m in D.items()}
    left={k:real(m) for k,m in P.items()}
    spec={k:real(m) for k,m in Ps.items()}
    center=np.array([.1,-.1])
    def read(t,y,final=False):
        F=response(t)
        At=np.column_stack([F.sum(axis=2).T]+[f@B.astype(float) for f in F])
        h=(t-center)/float(rad)
        L=evalpoly(left,h)
        dual=np.linalg.solve((L@At).T,np.eye(5,185).T if final else (evalpoly(rows,h)@At).T).T@L
        if final:
            G=evalpoly(spec,h)
            return (G+dual-np.linalg.solve((L@At).T,(G@At).T).T@L)@y
        return (evalpoly(rows,h)-dual)@y
    rng=np.random.default_rng(25)
    errs=[]
    for j in range(12):
        h=rng.uniform(-.0039,.0039,2)
        t=center+h
        q=np.eye(5)[j] if j<5 else rng.dirichlet(np.ones(5))
        sources=7*np.eye(7)[perms[rng.integers(5040,size=5)]].reshape(5,49)
        y=np.einsum('ijk,ik,i->j',response(t),sources,q)
        fit=root(read,center,args=(y,),tol=1e-11)
        got=read(fit.x,y,True)
        errs.append([norm(t-fit.x),norm(q-got)])
    print('demo',np.max(errs,axis=0))
    assert np.max(errs)<1e-7
demo()
```
