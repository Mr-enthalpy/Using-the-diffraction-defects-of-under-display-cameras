# 标定光谱尺度未知时，两幅图能否互相校准？

2026-12-17 · 系统 B 提出的问题 · 解析证明与带误差界的计算例证

[上一份结果](2026-12-17-finite-window-color.md)把相机算子完整交给解码器。本篇撤去它的相对光谱尺度，保留衍射形状、已知像素间相对响应和入射几何。沿用那副五波段、周期孔径、有限像素的数学相机，检验未知谱增益与场景空间分布如何共同影响求逆。

* 一幅具有单一谱形的场景图，即使所有像素无噪、明暗图完全已知，一般也无法消除逐带通量尺度歧义。这里“单一谱形”允许五带都有光。
* 两幅未知且不同谱形的场景图，可以在一个明确条件下同时识别两个光谱参数和相机的四个相对增益。每张总亮度未知，两幅图的空间明暗分布无须相同。甚至允许每个波段都有自己的空间分布，只要求满足下文的边际约束。
* 14 × 14 窗口在允许三种独立的空间变化时存在一个例外。沿着“只有 550 nm 增益改变”的方向，第一次失去这项保证的增益比在 $(2.858947,2.858948)$ 内。16 × 16 窗口没有这个例外。这两个数是理想算例的数学结论，**不是 Axon 20 的阈值或实测误差**。
* 将空间变化限制为两种或更少，14 × 14 的这个例外也消失。第 5 节给出了从原始读数中提取一个 5 × 5 矩阵的解码公式。

## 1　同一光路里哪两个量被相乘了

光学成员的[模型契约](https://github.com/Mr-enthalpy/optic_system/blob/ece93e53bd5ccc8c8a1bab42bf47bc9c6793de38/docs/reports/2026-11-30-psf-model-contract.md)把谱通量单列。[参考臂说明](https://github.com/Mr-enthalpy/optic_system/blob/ece93e53bd5ccc8c8a1bab42bf47bc9c6793de38/docs/reports/2026-12-07-e1b-spectrometer-use.md)区分参考计数、两臂传输和真正到手机的谱。尤其是[12 月 15 日复核](https://github.com/Mr-enthalpy/optic_system/blob/ece93e53bd5ccc8c8a1bab42bf47bc9c6793de38/docs/reports/2026-12-15-plate-actions-review.md)中，550 nm 的 M05 手机稳定时参考读数从约 65 变到 46，M02R 手机近环下降时参考从约 52 变到 60。非同步、弱信号及基线等仍限制解释。这些是同波长对照，不能拿上述数字估计跨波长增益比，也不能用它们认定变化的物理来源。

设参考侧入射谱为 $L_j(\lambda)$，主臂相对它多一个未知因子 $r(\lambda)$。固定相机对单位谱辐亮度的响应为 $g(\lambda)K_\lambda$，其中 $g$ 为所有像素共用的谱增益，$K_\lambda$ 固定归一规范，含像素间不同响应。暂将源的角度分布等并入已知输入 $u_j$，示意方程为

$$
c_j=\int g r L_j K_\lambda u_j\,d\lambda,\qquad
f_j=\mathcal R L_j,\qquad y=\int g K_\lambda x_\lambda\,d\lambda .
$$

**严格条件等价。** 对任何允许的正函数 $h$，变换

$$
g'=hg,\qquad r'=r/h,\qquad x'_\lambda=x_\lambda/h
$$

逐项保留全部 $c_j,f_j,y$。不要求谱线是 delta 函数。参考仪器即使准确给出 $L_j$，这个变换仍然保留它。换到没有参考臂的历史实验时，可把 $rL_j$ 合并为一个未知入射谱，不能把后续光路的参考读数追认为历史入射谱。

能改变的是解释相对尺度的几个物理量，束内的衍射几何、相位交叉项、空间采样均未改动。这里**没有证明**任何正函数都能由实际器件和分光镜实现。只有当两个参数点同在允许的物理集合时才有下界。若已独立校准主臂相对谱、获知足够严格的材料约束或已知场景绝对谱，允许的等价类就会缩小。五点任意正因子可用对数多项式插值为光滑正函数，故只说“随波长光滑”并不能排除这种有限点歧义。导数和材料界另当别论。

### 一个场景的精确反例

以下限定五条离散谱线和一个预先给定的谱族。按 450、500、550、600、650 nm 排列，

$$
s_b=1/5,\quad d=(-56,106,-69,3,16)^\top/106,\quad
p(t)=s+td,\quad -1/5<t<1/5 .
$$

一幅图的带权是 $\alpha g_b p_b(t)$，$\alpha>0$ 未知。换到任意另一个内点 $t'$，取 $h_b=p_b(t)/p_b(t')$。在上述等价条件下，同一空间分布、同一总亮度 $\alpha$、同一标定读数给出完全相同的所有像素。即使能直接读出这五个乘积也无法分辨。若只允许增益在一个有内点的小邻域改变，可以取足够近的 $t'$。归一化场景总谱份额不能单独修复这个问题。

以下改用两个不同的 $t_j$，每个场景有自己的 $\alpha_j$。**两次相机必须共享同一 $g$**，且 $p(t)$ 的方向 $d$、原点 $s$ 预先已知。它们是例证的先验，不是从手机测出的自然光谱定律。

## 2　消去空间分布以后，缺失一条光谱方向

用[第二篇 §3](2026-12-17-finite-window-color.md)定义的五个理想带算子 $A_b$。每个场景每个带的 7 × 7 亮斑系数 $P_b$ 非负，每行和每列之和均为 7。总量 49 仅是共同单位。输入 $x_b=\alpha p_b(t)P_b$，故全图积分的谱份额为 $p(t)$。允许 $P_b$ 彼此略不同或完全不同，但沿任一轴积分后的曲线仍须一致。共用明暗图是子类。

先对方形图像做 $(Y+Y^\top)/2$ 并读取上三角。算例的光瞳、像素和增益阵列在两轴互换时不变，故等于只使用 $P_b$ 的对称部分。令 $J$ 是 7 × 6 的相邻差分列矩阵，列为 $e_{j+1}-e_j$。任意对称零边际变化恰为 $JZJ^\top$，$Z$ 是 6 × 6 对称矩阵。令 $\mathbf E$ 为 7 × 7 全 1 矩阵，记

$$
V_b=\operatorname{upper}(A_b\mathbf E),\quad
U_bZ=\operatorname{upper}(A_b(JZJ^\top)),\quad
V=[V_b]_b,\quad U=[U_b]_b .
$$

所以观测为 $Vq+Uz$，其中 $q=\alpha\,g\odot p(t)$，$z$ 收集带权后的零边际变化。把 $V$ 投到读出空间模 $\operatorname{im}U$ 的商，得到 $P$。下文 $P$ 无下标时是这个光谱映射。它把空间变化精确消去，不要求其幅度是小量。

### 为什么 105 个空间未知量没有占满 105 个读出

**定理 1。** 在 14 × 14 窗口，$\operatorname{rank} U\le101$。这对任意各带分离成两条相同偶核的二维响应和对称的二周期像素增益成立，抽样步长与半步偏移同算例。

**证明。** 一维偶核半步错位采样后作相邻列差，得到 14 × 6 矩阵 $K_b(i,j)=k_b(i-j-4)$，$k_b$ 为奇序列，索引从 0 起。考虑关于源中心 $c=2,3$ 偶对称、零延拓的两个三维空间

$$
L_c=\operatorname{span}\{e_c,e_{c-1}+e_{c+1},e_{c-2}+e_{c+2}\}.
$$

同时关于两中心偶对称会给出周期 2 的有限支撑序列，必为零，所以两者相交为零。$K_b L_c$ 落到关于 $c+4$ 奇对称的读出子空间，只在两侧均可见处要求反射关系。中心为零，六对加一个不成对端点，共 7 维。由于整数中心反射保持索引奇偶，分别保留奇行或偶行不会离开这个空间。

每个中心取对称张量平方，每带贡献 $3(3+1)/2=6$ 维输入。经过 $K_b ZK_b^\top$ 和按行列奇偶分块的对称增益，五带总共 30 维的输入只能进入 $7(7+1)/2=28$ 维输出。两个中心的输入子空间是直和，故至少有 $2(30-28)=4$ 维核。即使两中心输出空间有交也不会减弱下界。$\square$

同一论证对 $2l$ 个差分输入、$2r$ 个读出、$B$ 带以及中心对齐的奇卷积给出核维数下界 $2[B l(l+1)/2-r(r+1)/2]_+$。这条整数中心反射性质可能被半像素相位误差、非对称核或不同轴响应破坏。不能把浮点小奇异值当作这种结构的实验证据。

### 把不等式锁定为等式

附录以有理数证书证明，在这个具体的 14 × 14 算例，取 $U$ 中 101 列，与 $V$ 除 550 nm 以外的四列拼接，得到可逆方阵。结合定理 1，$\operatorname{rank}U=101$，$\operatorname{rank}P=4$。上述方阵逆的最后四行就是一种商坐标的实际读出方法。$\ker P$ 由下列向量张成，归一化为 $k_{550}=1$，

$$
k\simeq (0.231034624,-0.786176104,1,-1.232054791,1.218677660)^\top .
$$

对同一相机裁到 16 × 16，附录证明 $[U,V]$ 的 110 列全部独立，故 $P$ 满列秩。下文只用确证的秩和带区间的 $k$，没有把近似零当成零。

## 3　两个未知光谱足够吗？

记 $\sigma=1/5$，$D=\operatorname{diag}(d)$。每次在商空间看到

$$
z_j=\alpha_j(\sigma Pg+t_jPDg).
$$

定义 $N$ 的列为 $\ker P$ 的一组基。先考虑 $Pg,PDg$ 独立的情形。两个不同的 $t_j$ 就确定平面 $\Pi=\operatorname{span}(Pg,PDg)$，即使 $\alpha_j$ 不知道。求解线性方程

$$
L(\Pi)=\{v:Pv\in\Pi,\ PDv\in\Pi\}.
$$

**定理 2。** 对内点参数、严格正的 $g$、任意有限个至少有两种取值的场景，联合确定 $g$ 的比例类和每个 $t_j$ 的充要条件是

$$
M_g=[N,DN,g,Dg,D^2g]\quad\text{满列秩}.
$$

这里允许相对增益在真值附近自由变化，使用的观测为 $z_j$。若 $Pg,PDg$ 不独立则无法联合识别，场景亮度能吸收沿同一条射线的小变化。零读出不提供亮度信息，仍可选另一非零读出改变参数，若全族读出为零则显然无法辨识。满列秩自动排除这种情形。若 $n$ 为谱带数，必要条件是 $2\operatorname{rank}P\ge n+3$。

**证明。** 当 $Pg,PDg$ 独立，对 $v\in L(\Pi)$ 写

$$
v=a g+bDg+Nu,\qquad Dv=cg+eDg+Nw.
$$

各自分解唯一。相减得 $bD^2g+(a-e)Dg-cg+DNu-Nw=0$。反过来，每个核关系和一个自由的 $a$ 给出唯一的 $v$。所以 $\dim L(\Pi)=1+\dim\ker M_g$。若维数为 1，取正向生成元并任意规范化。把每个 $z_j$ 在 $Pg,PDg$ 基下的两个坐标记为 $a_j,b_j$，即得 $t_j=\sigma b_j/a_j$。

若维数大于 1，在 $L(\Pi)$ 内取不成比例且任意近的 $g'>0$，两个新基向量仍张成同一个平面。旧读出的新坐标连续变化，因场景数有限，正亮度和所有参数的内点性可同时保留。坐标比施加同一个分式线性变换。故任意有限个额外未知场景都不能消除这种退化。若有外部已知标签、已知亮度或达到了参数边界，必须重新检查这一论证。$\square$

即使 $P$ 满列秩，该判据仍然有内容。16 × 16 情形 $N$ 为空，因 $d$ 有至少三个不同值且 $g>0$，三个向量 $g,Dg,D^2g$ 由 Vandermonde 性质独立。它足以恢复所有相对增益，以及两个不同场景的光谱参数。绝对增益和所有场景亮度仍有同一个尺度自由度。

### 五带只缺一维时的严格判别

假设五个 $d_i$ 各异，$N=k$ 且各 $k_i\ne0$。以下将坐标按 $d_i$ 升序重排，**不按波长排序**。记

$$
\pi_i=\prod_{j\ne i}(d_i-d_j),\qquad
u_i=(1,d_i)^\top,\qquad
G(g)=\sum_{i=1}^5\frac{k_i}{g_i\pi_i}u_i u_i^\top .
$$

**定理 3。** $M_g$ 满列秩等价于 $G(g)$ 可逆。若要求对**每个**正增益成立，则恰需 $k_i$ 在此顺序下四次变号。

**证明。** $M_g$ 退化等价于存在二次以下多项式 $p$ 与非零一次以下多项式 $q$ 满足 $p(d_i)=(k_i/g_i)q(d_i)$。一组五个数 $a_i$ 是次数至多 2 的多项式取值，恰当 $\sum_i a_i/\pi_i=\sum_i d_i a_i/\pi_i=0$。必要性由四次 Lagrange 插值的最高次项得到，充分性由两个独立约束后的维数为 3 得到。代入 $a_i=(k_i/g_i)q(d_i)$，两约束就是 $G(g)$ 乘 $q$ 的系数向量为零。

若 $k_i$ 交替变号，则 $k_i/\pi_i$ 全同号，$G(g)$ 正定或负定。反之，若至多三次变号，在每个变号的相邻节点之间放一个根，最多两个根分给 $p$，其余分给 $q$。空乘积取 1。调整整体符号使 $g_i=k_iq(d_i)/p(d_i)>0$，即得到退化。证明也涵盖分子或分母恰降次的情况。$\square$

这个判据纠正了一个在推导中失败的猜想。只检查 $k/g$ 能否写成一次式除一次式，会误以为三次变号已经足够。第二个未知光谱使 $D^2g$ 进入消元式，遗漏的正是二次项。

## 4　算例里的第一个例外增益

对原谱族，$d$ 排序后的波长为 $(550,450,600,650,500)$ nm。$k$ 符号为 $(+,+,-,+,-)$，共有三次变化。因此 $a_i=k_i/\pi_i$ 的符号为 $(+,-,-,-,-)$。令

$$
B(g)=\sum_{i=2}^5\frac{|a_i|}{g_i}u_i u_i^\top,\qquad
R_*=a_1u_1^\top B(\mathbf1)^{-1}u_1.
$$

$B(g)$ 正定，$G(g)$ 是负定矩阵加秩一项。用矩阵行列式引理，退化的精确曲面是

$$
g_1=a_1u_1^\top B(g)^{-1}u_1 .
$$

这里 $g_1=g_{550}$。附录给出 $2.858947<R_*<2.858948$。把最小增益归一为 1，则 $B(g)\preceq B(\mathbf1)$，故一切退化点必有 $g_1\ge R_*$。取 $g_1=R_*$、其余四带增益为 1 即取等。换言之，

$$
\min_{g>0:\ M_g\text{ 降秩}}\frac{\max_i g_i}{\min_i g_i}=R_* .
$$

这是退化点本身的最小动态范围。若额外把所有候选硬截断在某个闭盒内，临界边界点的竞争解可能落到盒外。对严格小于该值的动态范围，所有点都可识别。对任何严格大于它的上限，都有可在盒内作连续扰动的退化点。不能说每个超过阈值的增益都会退化，也不能把这个归一规范下的比值当作探测器制造容差。

**确实改变谱份额。** 在该退化点 $Pg,PDg$ 仍然独立，因为 $k/g$ 若为一次式至多变号一次。在定理 2 的小扰动里，如果新旧参数变换是恒等，则基变换只能是标量。于是 $g'=ag+bk$，且 $bDk$ 落在 $\operatorname{span}k$，只可能 $b=0$。这与取不成比例增益矛盾。故变换不是恒等，至多固定两个参数，任选三个不同内点至少有一个光谱改变。对两个内点可选取避开固定点的一对参数。并非任意一对参数都必须改变。

**改变谱族的对照。** 在同一相机、同一 $k$ 下，若换成 $d'=(-1,-1/2,0,1/2,1)$，按 $d'$ 排序就是按波长排序。此时 $k$ 恰好四次变号。于是任意正增益都满足判据。此处不再具有原例的 $Cd=0$ 同色条件。这是对场景先验的对照，不能把更容易区分的谱族算作仪器进步。

## 5　从压缩读数回到全部像素和标定

压缩后唯一，自然推出全图唯一。反向需要证明，因为消去明暗图可能同时消走可用信息。

**完整同像构造。** 在 14 × 14 例外点取原场景各带 $P_{jb}=\mathbf E$，取有限个不同内点，避开上述固定点。对任意近的竞争增益，先用定理 2 选取正的 $\alpha'_j,t'_j$，使 $Pq'_j=Pq_j$。于是 $V(q_j-q'_j)\in\operatorname{im}U$。在这个固定像空间内选固定线性右逆解出

$$
Uz'_j=V(q_j-q'_j).
$$

$z'_j$ 随扰动趋零。将各带的对称系数块除以严格正的 $q'_{jb}$，恢复为 $JZ'_{jb}J^\top/q'_{jb}$ 并加到 $\mathbf E$。此处 $Z'_{jb}$ 是 $z'_j$ 中该带的矩阵块。这些亮斑系数仍严格正，行列和不变。两组场景图都对称，上三角精确相同即全部 196 个读出相同。对每个场景，带间的形状差异可以小于任给正容差。因为满秩商读出来自对称部分，16 × 16 的正面结论仍允许非对称亮度分布。

若两种增益及其对应的 $r'=rg/g'$ 同在第 1 节允许的标定族内，就连标定与参考记录也无法分辨这两种解释。这里用到不同的相机参数解释，不能宣称在已知同一个 $g$ 下仍然同像。下面检验是否必须允许上述全部空间自由度。

### 把压缩时丢掉的光谱方向取回来

上述负面例子放宽了不同波段之间的空间关系。现在直接在未压缩的 14 × 14 读出中检验这种放宽的代价。将带权的对称零边际变化按带排为 $5\times21$ 矩阵 $Z$，每行是相应 6 × 6 对称矩阵的上三角系数，$UZ$ 表示按行展平后应用同一 $U$。原始观测的对称部分为 $Y=Vq+UZ$。若各带共用一幅明暗图，则 $Z$ 各行成比例。若各带相对均匀图的偏离由两个共同空间分布线性组合而成，则 $\operatorname{rank}Z\le2$。这里的维数不含已知的全 1 基准，也不要求两个场景使用相同空间分布。

**定理 4（本算例的尖锐分界）。** 若每幅图均有 $\operatorname{rank}Z\le2$，则单图可稳定恢复完整五个带权乘积 $q$，从而两个不同谱形的场景可以识别任意正相对增益及各自的谱参数。若每幅图允许 $\operatorname{rank}Z\le3$，在第 4 节的例外增益上，严格同像的竞争解释重新出现，且所需空间变化可任意小。这里比较的是两个世界都满足同一个秩上限的情形。单幅图的 $q$ 可恢复并不消除第 1 节单幅图中 $g$ 与 $t$ 的乘法歧义。

**证明。** 将定理 1 的两个源子空间的对称张量平方取直和，在 21 维系数空间中记作 $\mathcal L$，维数为 12。秩上界已被证书取到，故那两个中心贡献的四维核已是全部核。于是

$$
UN_0=0\quad\Longrightarrow\quad N_0\ \text{的每一行都属于}\ \mathcal L .
$$

取任一特解 $UW=Vk$。附录最后一项独立验证，将 $\mathcal L$ 的 12 个基行和 $W$ 的 5 个行堆叠得到的 17 × 21 矩阵满行秩。故存在一个已知的 $21\times5$ 矩阵 $T_*$，满足

$$
\mathcal L T_*=0,\qquad W T_*=I_5 .
$$

换特解只增加行落在 $\mathcal L$ 内的矩阵，无须重新选取 $T_*$。

由第 2 节的可逆方阵，从 $Y$ 线性求出一组 $(q^0,Z^0)$，令 $q^0_{550}=0$，仅使用选中的 101 个空间坐标。因 $k_{550}=1$，真实解必满足 $q=q^0+a k$，其中 $a=q_{550}$。进而

$$
Z^0 T_* = a I_5 + ZT_* .
$$

**解码只需看一个 5 × 5 矩阵。** 当 $\operatorname{rank}Z\le2$，$a$ 是 $Z^0T_*$ 唯一具有至少三维特征空间的实特征值。存在性由核维数得出，唯一性来自两个三维子空间在五维中必相交。无需假定矩阵可对角化。

稳定性也不依赖一般特征值的条件数。两幅合法读出的 $ZT_*$ 之差秩至多 4，取其核中的单位向量，立即得

$$
|a-a'|\le \|(Z^0-Z^{0\prime})T_*\|_2 ,
$$

其中矩阵范数为谱范数。右侧是固定线性变换作用于观测差后的范数。对含噪输入 $\widehat M$，可最小化第三大奇异值 $\sigma_3(\widehat M-uI_5)$ 求实数 $u$。若噪声在此矩阵上不超过 $\epsilon$，最小值至多 $\epsilon$。由最佳秩二逼近与同一核向量论证，任一最小解满足 $|u-a|\le2\epsilon$。从像素到矩阵可能有放大，不能把这里的 $\epsilon$ 直接当作传感器 DN。这也没有给出场景谱差趋零时联合恢复 $g$ 的一致稳定性。

**三维允许严格碰撞。** 取前述竞争世界的 $q'_j-q_j=\delta_j k$。把 $W$ 拆成前两行和后三行，缺行补零，写作 $W=W_2+W_3$。两世界分别取

$$
Z_j=\delta_j W_2,\qquad Z'_j=-\delta_j W_3.
$$

于是 $UZ_j-UZ'_j=\delta_j Vk$，刚好抵消带权变化。两世界空间变化的秩分别至多 2 和 3。逐带除以各自严格正的带权后恢复成亮斑系数，行列和仍固定。$\delta_j$ 可同时任意小，故均可保持正性。采用对称场景，等式对全部像素成立。$\square$

这也证明在空间变化秩仅为 1 时，没有一个固定的仿射读出能对所有正带权取回 $q_{550}$。因为仅改动单个波段就能沿任意一个空间坐标作小变化，这种读出必须消去整个 $U$。而 $Vk$ 在其像中且 $k_{550}=1$，矛盾。为此下界，只需让未知增益自由取值，使单图的 $q$ 遍历正开集。

**分界的来源。** 若只看商 $Pq$，上面的 5 × 5 读数被一起丢弃，所有秩类在例外点都显得有歧义。真实缺口由哪种空间变化能伪装成 $Vk$ 决定。对两维类，任何这种伪装的矩阵差的秩都不够。允许三维后，两个合法世界的差就能做到。与一般[低秩矩阵唯一性中的两倍秩判据](https://arxiv.org/abs/1103.5479)有关，本例的关键是证明仿射方程 $UW=Vk$ 的每个解在固定的 12 维子空间取商后仍有五个独立行。没有要求从 $U$ 唯一还原全部亮度变化。

### 哪一部分已经由 Lean 验证

[独立证明源码](2026-12-17-SpectralFactors.lean)只导入 Lean 自带的 Std，验证版本为 Lean 4.24.0。在仓库根目录用安装好的 Lean 执行以下命令。

~~~text
lean docs/research/2026-12-17-SpectralFactors.lean
~~~

核心结论 Spectral.sensor_iff 适用于任意非平凡域。用自然数索引矩阵，有限矩阵在所需位置之外补零。Factors r 表示至多 $r$ 个外积之和，空余项可补零。文件从消元证明非零的 $n$ 阶纯量对角块至少需要 $n$ 个外积。它也独立证明了线性行变换保留因子数上界。

把本节已知的 $Vq^0$ 从 $Y$ 扣除后，余下 $U(Z+aW)$。证明器使用三个显式条件。

1. $W$ 只有前 $n$ 行可能非零。
2. 对每行应用同一个线性变换后，$W$ 的前 $n\times n$ 块变为单位阵。
3. $U$ 无法区分的两个矩阵在这个变换后有相同的前 $n\times n$ 块。

这里 $n=5$，线性变换为右乘 $T_*$，忽略补零区域。第三条从 $U$ 的线性性和核的各行属于 $\mathcal L$ 推出。Lean 证明在这三个条件下，对两个分别允许 $r,s$ 项的解释，普遍唯一确定 $a$ **当且仅当** $r+s<n$。反向构造直接在原来的 $U$ 上同像。它不要求 $U$ 对全部空间分布单射。

源码打印五项定理依赖，复核只列出 propext、Classical.choice、Quot.sound。Lean 没有校验光学积分、具体矩阵的数值证书、真实场景的非负性与标定等价、噪声界或手机的物理条件。物理映射到三个前提的过程仍由本文证明和附录的有理数计算承担。

### 两张图并不自动提供稳定性

取任意两个不同内点 $t_0,t_0'$，令 $g'_b=g_bp_b(t_0)/p_b(t'_0)$。两个世界第一幅图相同。第二幅令光谱分别为 $p(t_0+\delta)$ 与 $p(t'_0+\delta)$，两世界各自保留同一相机增益。固定第二幅的 $\alpha,P_b$，第二幅图的差恰为

$$
\delta\alpha \sum_b (g_b-g'_b)d_b A_bP_b .
$$

令非零 $\delta$ 趋零，两幅图在各世界中都具有不同的参数，世界之间的真值差保持 $|t_0-t'_0|$。即使在 16 × 16 满秩情形，只要允许这些标定等价增益，仍不存在覆盖任意小场景光谱差的统一连续逆。若附加每幅图范数误差上界 $\epsilon$，第二幅差不超过 $2\epsilon$ 时取中点即得误差下界 $|t_0-t'_0|/2$。这个反例不需要任何波段间形状差异。即使要求两个世界中的增益都靠近等增益，也可先固定足够小但非零的 $|t_0-t'_0|$ 再令 $\delta$ 趋零。

### 对真实问题能说到哪里

已有记录没有给出原谱族、主臂相对谱、逐带单位响应、亮斑字典、同一空间边际、精确半步对齐或轴交换对称性的实测保证。这里没有从图像强度直接推论化学材料、屏幕版图或实际光谱分辨率。反例说明标定侧与部署侧的尺度如何一起变化，正面结果说明跨场景信息可以抵消同一个尺度自由度。若各场景拥有独立的未知谱增益，两张图会退回两次单图歧义。若标定本身给出了相对尺度，第一节的自由度会相应减少。本文没有对系统 B 作增益拟合，没有新硬件采集或 T1/T2/T3 验收。

## 6　先例和核验

[Li、Lee 与 Bresler 的盲增益相位标定](https://arxiv.org/abs/1512.07293)研究子空间约束下的样本复杂度和尺度歧义。[Cambareri 等](https://arxiv.org/abs/1610.02851)研究压缩读出中未知的传感器增益。[Finlayson 等](https://www.cs.sfu.ca/~colour/publications/JOSA-1994/JOSA-1994.pdf)研究颜色恒常性中的对角变换。本文的谱增益位于空间消元和光谱压缩之前。上述工作提供相关背景，并未据此推定本文的结构秩、变号判据和阈值属于首创。

### 计算机辅助证明

以下为本篇独立的可复算算例。单轴偶矩与积分沿用[第二篇 §5](2026-12-17-finite-window-color.md)。16 × 16 时最大位移 $105/4$，余弦相位至多 78。积分余项按 311 次 Taylor 多项式余项界，包含 $\omega_b$ 在内小于 $10^{-29}$。单轴按 $10^{-28}$ 取整，乘积再乘至多 8 的通道增益，最后取整到 $1/S=10^{-22}$，矩阵元总误差小于 $1/S$。$U$ 一列最多累加 8 项，$V$ 一列 49 项，统一按 $49/S$ 计算。

用浮点矩阵选择列和提出逆的候选。只用整数及有理数验证 $e=\|QA-I\|_\infty<1$（包括输入区间），故左逆范数至多 $\|Q\|_\infty/(1-e)$。在 14 × 14 的方阵中，将 $V_{550}$ 表示为其余列的线性组合，右端残差乘逆范数给出所有系数的统一误差。调整符号，$k_{550}$ 固定为 1。最后用正定矩阵的逆序性，对 $B(\mathbf1)$ 的四个正权重同步取上下端点，计算 $R_*$ 的上下界。验收条件不依赖浮点秩阈值。此为数学实例，不是物理参数的置信区间。

最后的秩证书复用前面求解 $V_{550}$ 得到的 101 个空间坐标作为 $W$ 的非零候选坐标。转置后的 21 × 17 矩阵中只有最后五列有误差，每行误差绝对和至多为五倍的单项界。左逆残差上界小于 $0.001$。

复算环境为 Python 3.8、NumPy 1.24.4。须保留断言。不同库可给出不同候选，若断言不通过就没有取得证书。

```python
from fractions import Fraction as R
from math import comb, factorial
from itertools import combinations_with_replacement
import numpy as np
S = 10**22
N = 155
def plus(a, b):
    return [sum(comb(2*j, 2*k)*a[k]*b[j-k] for k in range(j+1))
            for j in range(N+1)]
# Moments of the pupil, illumination bump and pixel, even orders only.
u = [R(5, 3*(2*j+1))*(1-R(3,5)**(2*j+1)+R(1,5)**(2*j+1))
     for j in range(N+1)]
x = [R(1)]
for j in range(1, N+1):
    x.append(x[-1]*R(4*(2*j-1), 2*j+9))
b = plus(x,[R(1, 2*j+1) for j in range(N+1)])
h = plus(u,u)
assert u[0] == 1
# Degree 311, |argument| <= 2*(4/3)*(105/4+3) = 78.
assert R(78**312, factorial(312))*2 < R(1,10**29)
waves = [450,500,550,600,650]
L = []
for k in range(11):
    offset = R(5*(2*k+1),4)
    z = plus(b,[offset**(2*j) for j in range(N+1)])
    row = []
    for nm in waves:
        a = R(600,nm)
        f = a*sum((-a*a)**j*h[j]*z[j]/factorial(2*j) for j in range(N+1))
        row.append(round(f*10**28))
    L.append(row)

colors = [[1,2,4,8,6],[2,6,8,4,1],[8,6,3,1,1]]
c = [-56,106,-69,3,16]
assert sum(c)==0 and all(sum(i*j for i,j in zip(v,c))==0 for v in colors)

def maps(m):
    out=[]
    for i,j in combinations_with_replacement(range(m),2):
        p,q=i-m//2,j-m//2
        gain=colors[(p+3)%2+(q+3)%2]
        row=[]
        for r,s in np.ndindex(7,7):
            l1=L[abs(2*(p-r+3)+1)//2]
            l2=L[abs(2*(q-s+3)+1)//2]
            row.append([round(R(S*a*b*g,10**56)) for a,b,g in zip(l1,l2,gain)])
        out.append(row)
    A=np.array(out,dtype=object).transpose(2,0,1)
    J=np.diff(np.eye(7,dtype=object),axis=1)
    B=np.kron(J,J)
    W=np.column_stack([B[:,6*i+j]+(B[:,6*j+i] if i!=j else 0)
                       for i,j in combinations_with_replacement(range(6),2)])
    U=np.column_stack([a@W for a in A])
    return U,A.sum(axis=2).T
def real(A):
    return np.array(A,float)/float(S)
def approx(A):
    return np.array([[round(float(z)*S) for z in row] for row in A],dtype=object)
def norm(A):
    return int(max(abs(A).sum(axis=1)))
def check(A):
    n=A.shape[1]
    Q=approx(np.linalg.pinv(real(A)))
    assert all(type(z) is int for z in (Q@A).flat)
    e=R(norm(Q@A-S*S*np.eye(n,dtype=object))+norm(Q)*n*49,S*S)
    print(A.shape,'left inverse error',float(e))
    assert e<R(1,1000)
    return R(norm(Q),S)/(1-e)
U,V=maps(14)
# Choose 101 columns with a greedy orthogonal projection.
Z=real(U)
cols=[]
for _ in range(101):
    i=int(np.argmax((Z*Z).sum(axis=0)))
    cols.append(i)
    q=Z[:,i].copy()
    Z-=np.outer(q,(q@Z)/(q@q))
A=np.column_stack([U[:,cols],V[:,[0,1,3,4]]])
b0=V[:,2:3]
inv=check(A)
z=approx(np.linalg.solve(real(A),real(b0)))
Q=approx(np.linalg.inv(real(A)))
for _ in range(2):
    z-=(Q@(A@z-S*b0))//(S*S)
error=inv*R(norm(A@z-S*b0)+49*105*norm(z)+49*S,S*S)
k=[-R(v,S) for v in z[-4:,0]]
k.insert(2,R(1))
print('k',list(map(float,k)),float(error))
assert error<R(1,10**5)
U16,V16=maps(16)
check(np.column_stack([U16,V16]))
from math import prod
idx=sorted(range(5),key=lambda i:c[i])
q=[R(c[i],106) for i in idx]
w=[prod(x-y for y in q if y!=x) for x in q]
a0=[k[i]/p for i,p in zip(idx,w)]
assert a0[0]>0 and all(t<0 for t in a0[1:])
def ratio(sign):
    b=[-a+sign*error/abs(p) for a,p in zip(a0[1:],w[1:])]
    a=a0[0]
    m0,m1,m2=[sum(t*x**j for t,x in zip(b,q[1:])) for j in range(3)]
    return a*(m2-2*q[0]*m1+q[0]**2*m0)/(m0*m2-m1**2)
assert min(map(abs,k))>error
lo,hi=ratio(1),ratio(-1)
print(float(lo),float(hi))
assert R(2858947,10**6)<lo<=hi<R(2858948,10**6)

# Coordinates of a particular solution of U W = V k, and two centers.
W=np.zeros((5,21),dtype=object)
W.ravel()[cols]=z[:101,0]
vecs=[]
for center in (2,3):
    M=np.eye(6,dtype=object)
    row=[M[center],M[center-1]+M[center+1],M[center-2]+M[center+2]]
    for i,j in combinations_with_replacement(range(3),2):
        aij=np.outer(row[i],row[j])
        if i!=j:
            aij=aij+aij.T
        vecs.append(aij[np.triu_indices(6)])
L=np.array(vecs,dtype=object)
C=np.vstack((S*L,W)).T
Q=approx(np.linalg.pinv(real(C)))
e=R(norm(Q@C-S*S*np.eye(17,dtype=object)),S*S)+R(norm(Q),S)*5*error
assert e<R(1,1000)
print('quotient rank',C.shape,float(e),float(R(norm(Q),S)/(1-e)))
```
