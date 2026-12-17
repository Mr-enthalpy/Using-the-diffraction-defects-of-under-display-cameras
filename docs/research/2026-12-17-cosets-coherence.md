# 哪些相干交叉项能解开五带混合？

2026-12-17 · 指数二子晶格、有限瞳的差分恒等式与一个单曝光反演

这篇从系统 B 细格点的奇偶分组出发。核心结果是一组条件下的严格对照。相同的级次位置、相同的全部级次能量、同一个有限瞳、同一片共同通带和相同的非负场景类，可以有两种不同的稳定性。

* 丢弃全部级次间交叉项，或只丢弃奇偶两类之间的交叉项，五带反演都没有统一的 Lipschitz 界。
* 在下文给出的一副相机中，保留交叉项后有显式的稳定五带逆。改变周期单元相对有限瞳的相位，可以保持每一级次的能量完全不变，又使稳定性消失。
* 已知有限瞳几何时，可从同一张图读出所需三个光学系数。即使两个特殊点的比值都成了 $0/0$，只要奇数标签波段有光且一项相干边界系数非零，非负可和场景仍能自标定。§5 给出两个区域上的反演及其稳定性边界。

§3–5 先限制场景位于指数二子晶格，每个点的五个亮度独立。§6 放宽到整个整数格后，全相干模型仍能无噪唯一恢复，最坏放大倍数多出场景边长的三次方。另两种模型此时有严格同像的有限非负场景。§7 给出圆瞳下只读特定陪集的精确误差界。没有给任意连续场景或真实手机建立唯一逆。稳定性比较只用所有波段都通过的频率，避免把各带截频边缘当成额外的分带器。

## 1　从实测提示到条件模型

系统 B 的 [I1 协议](https://github.com/Mr-enthalpy/optic_system/blob/ece93e53bd5ccc8c8a1bab42bf47bc9c6793de38/docs/reports/2026-12-01-i1-minimal-protocol.md)记录了一个已有的整数关系。以 $D=[d_1,d_2]$ 为候选强格基，
$Q=[(d_1-d_2)/2,(d_1+d_2)/2]$ 为细格基。强格标签 $(a,b)$ 在细格中为 $(a-b,a+b)$。所以候选强格是

$$
\Lambda=\{j\in\mathbb Z^2:j_1+j_2\equiv0\pmod 2\},\qquad
\mathbb Z^2/\Lambda\simeq\mathbb Z/2,\qquad h=(1/2,1/2).
$$

非平凡特征为 $\exp(2\pi i j\cdot h)=(-1)^{j_1+j_2}$。整数映射和中心化消光规则已有记录。[I1 结果](https://github.com/Mr-enthalpy/optic_system/blob/ece93e53bd5ccc8c8a1bab42bf47bc9c6793de38/docs/reports/2026-12-01-i1-offline-result.md)没有把条件系数验收为物理能量。[I2 对照](https://github.com/Mr-enthalpy/optic_system/blob/ece93e53bd5ccc8c8a1bab42bf47bc9c6793de38/docs/reports/2026-12-01-i2-nuisance-result.md)也没有给出稳定的全相干优势。本篇不改这些结论。衍射多谱成像已有[利用光阑衍射进行光谱投影的工作](https://openaccess.thecvf.com/content/ICCV2023/papers/Lv_Aperture_Diffraction_for_Compact_Snapshot_Spectral_Imaging_ICCV_2023_paper.pdf)，下文不主张首次使用衍射编码或陪集。

将瞳面写在与细格对偶的坐标中，单位晶胞为 $\mathbb T^2=\mathbb R^2/\mathbb Z^2$。$p$ 为单带周期复透射，$p\in L^2(\mathbb T^2)$，系数 $c_j$ 按 $\exp(2\pi i j\cdot u)$ 展开。$W$ 为有限瞳。取 OTF 变换号使

$$
R(s)=\int W(u+s)\overline{W(u)}\,p(u+s)\overline{p(u)}\,du .
\tag{1}
$$

这来自标量 Fraunhofer 场的模平方与瞳自相关，完整保留所有相干交叉项。$R(0)$ 是积分通量，归一化 OTF 为 $H=R/R(0)$。只对局部等晕、空间非相干场景和谱线间强度相加使用后续卷积公式。角坐标、谱线、位移和 OTF 原点须遵守同一约定。

定义

$$
P(s)=\int_{\mathbb T^2}p(u+s)\overline{p(u)}\,du
=\sum_j |c_j|^2e^{2\pi i j\cdot s},\qquad
P_{\rm e,o}(s)=\tfrac12[P(s)\pm P(s+h)] .
\tag{2}
$$

由 Parseval，级数绝对收敛。$P$ 是周期的，$R$ 一般有界支撑。偶类、奇类的**单元频谱功率**分别为 $P_{\rm e}(0),P_{\rm o}(0)$，不是在重叠强度图上截框分配的能量。$P(h)/P(0)$ 是两者之差除以总和。若偶类以外的功率为零，则 $p(u+h)=p(u)$ 几乎处处，反之亦然。

记 $p=e+o$，其中 $e,o$ 分别在平移 $h$ 下不变、反号。下文考察三种光学计算。

* C 使用 (1)。
* G 在 (1) 中将 $p(u+s)\overline{p(u)}$ 换成 $e(u+s)\bar e(u)+o(u+s)\bar o(u)$。
* D 仅保留相同级次相乘，得到 $R_D(s)=P(s)\int W(u+s)\bar W(u)du$。

**一个不依赖矩形的观测量。** 若 $W$ 实，$s\in h+\mathbb Z^2$，则 C 的被积场因子恰为
$|e|^2-|o|^2+e\bar o-o\bar e$。
G 和 D 在这些位置必为实，C 的虚部只来自两类之间。若有未知共同像移，$R(s)^2\overline{R(2s)}$ 消掉线性相位，对 G、D 必为实，因为整数处 $p$ 重复。其虚部非零可否决这两种理想解释。为零不能确证它们，§4 的全实例子就会漏检。未知瞳相位、非对称次像、窗口截断和多色混合都可能破坏这个检验。这里的 $s$ 是单带归一化坐标。

## 2　周期因子能从全相干 OTF 单独读出吗？

### 2.1　四个样本，边长不必是整数

令 $W$ 为与晶格轴对齐的均匀矩形指示函数，边长 $L_1,L_2$。取 $s_i\ge0$ 和正整数 $a,b$，满足 $s_1+a\le L_1,\ s_2+b\le L_2$。则

$$
\boxed{R(s)-R(s+(a,0))-R(s+(0,b))+R(s+(a,b))=ab P(s).}
\tag{3}
$$

**证明。** 四个被积场因子相同，因为都在 $s+\mathbb Z^2$ 上。四个重叠矩形有公共下角，容斥后只留下边长为 $a,b$ 的角块。对周期函数的该块积分恰为 $ab$ 倍胞平均。其它象限改用向外步进。G、D 也满足同一式。$\square$

所以已去掉整体倍率的 OTF 上，用 (3) 在 $s=h,0$ 的结果相除就能读出奇偶对比。无需知道共同的通量或边界截掉了哪个相位。每个读数误差至多 $\epsilon$ 时，除以 $ab$ 后的误差至多 $4\epsilon/(ab)$，再作比值须给分母下界。差分为零只说明周期因子为零，不保证原 OTF 为零。若 $W$ 的幅度不均或有像差，容斥消去一般失效。

### 2.2　沿某些多边形重叠路径的三点公式

更一般地，设 $W$ 为凸多边形指示函数，$k\in\mathbb Z^2$。假定 $D_j=\operatorname{supp}W\cap(\operatorname{supp}W-s-jk)$ 在 $j=0,1,2$ 有相同有向边序列、边方向不变，对应顶点为 $v_l+j m_l$ 且 $m_l\in\mathbb Z^2$。令 $A_j$ 为面积。则

$$
R(s+2k)-2R(s+k)+R(s)=(A_2-2A_1+A_0)P(s).
\tag{4}
$$

要求右侧面积差非零才能除。对于边法向有理的多边形，在交叠组合类型不变的区间内，顶点速度由两条边的线性方程确定，步长乘公分母后可满足整数条件，仍需足够长的同类型区间。

**证明。** 对单一非零整数频率 $\ell$，用散度定理把 $e^{2\pi i\ell\cdot u}$ 的面积积分化为边积分。若沿边的切向频率非零，每条边的贡献只用到固定方向及两端相位，整数位移不改它们。若切向频率为零，贡献是固定相位乘边长，边长关于 $j$ 仿射。二阶差分均为零。零频率贡献面积。用三角多项式在 $L^1$ 中逼近周期场乘积，三个有界多边形内误差由有限个胞误差控制，即得 (4)。$\square$

### 2.3　整数边长时，四个符号通道分别包含什么

取 $W=\mathbf1_{[0,N]^2}$，$N$ 正整数。先看一维周期函数 $f$，$t\in[0,1)$，定义 $M f=\int_0^1 f$ 和 $B_t f=t M f-\int_{-t}^0 f$。直接分割区间可得

$$
\int_{[0,N]\cap([0,N]-s)} f
=(N-|s|)M f+\operatorname{sgn}(s) B_{\{s\}} f,\quad |s|\le N.
$$

对于负 $s$，下端为 $-s$，用一个整周期补回即可。约定零处符号取 0。令 $f_t(u)=p(u+t)\bar p(u)$，$t=\{s\}$ 逐坐标取小数。两个轴分别用上述恒等式。写 $l_i=N-|s_i|,\ \sigma_i=\operatorname{sgn}s_i$，得到

$$
R_C(s)=l_1l_2P(t)+\sigma_1 l_2 D_x(t)+
l_1\sigma_2D_y(t)+\sigma_1\sigma_2D_{xy}(t).
\tag{5}
$$

三个 $D$ 依次作用 $B_{t_1}M,MB_{t_2},B_{t_1}B_{t_2}$ 于 $f_t$。因为 $B_t$ 消去常数，它们只含级次交叉项。G 用其自身的场乘积，同样展开。D 模型中三项全零。三种模型 $R(0)=N^2P(0)$ 相同。这里 $D_x$ 等的下标指方向，与模型 D 的简称区分。

取 $v_i\in[0,1)$，$n$ 为正整数，$m_i$ 为正整数且 $n(m_i+1)\le N$。在 $s_i=n(v_i+\sigma_i m_i)$ 上取四个符号组合。令 $\langle\cdot\rangle$ 为四项均值，$U=P/P(0)$，$V=D_x/P(0)$。则

$$
\begin{aligned}
\langle H\rangle &=(1-nm_1/N)(1-nm_2/N)U(nv),\\
N\langle\sigma_1 H\rangle&=(1-nm_2/N)[V(nv)-nv_1 U(nv)].
\end{aligned}\tag{6}
$$

这是因为 $l_i=N-nm_i-\sigma_i n v_i$ 且 $M,B$ 的输入小数部分不变。第一式在有限瞳内精确抽取周期部分，第二式能在扣除已知的几何项后读出**一类被平均掉的交叉项**。此处无需峰分离，也没有将强度中每个亮斑强行指定给某一级次。

## 3　用两组陪集读出五带的矩

为了让不同波长的观测在同一个场景坐标上耦合，另作以下条件假设。

1. 单色谱线精确为 $\lambda_n=50n$ nm，$n\in I=\{9,10,11,12,13\}$。归一化像面单位取 50 nm 对应的细格位移基，方向与尺度已知。各带级次位移恰为 $nj$，即 OTF 自变量为 $n\xi$。这是精确共度假设，未据五档标称波长认定实际装置符合。
2. 每个波段的场景是位于 $\Lambda$ 上的点阵，系数 $x_n(l)$ 可独立变化。也可用共同已知形状，只要其变换在所用区域上有正的模下界，先除去即可。$\Lambda$ 是另加给**场景**的空间约束，不能从显示层有周期推出。它意味着 $X_n(\xi)=\sum_{l\in\Lambda}x_n(l)e^{2\pi i l\cdot\xi}$ 同时以整数和 $h$ 为周期。仅给显示掩模作陪集分解不足以得到这个条件。
3. 使用 $N=40M$，$M$ 为任意正整数，所有波段采用同一归一化矩形瞳。只使用共同频域 $\Omega_N=(-N/13,N/13)^2$ 中的连续读数
$$
Y(\xi)=\sum_{n\in I}H_n(n\xi) X_n(\xi).
$$
输入系数包括未分离的带通量。未加入未知逐带像移。频域支撑、像素平均、相位采样和有限视场另有要求，本推导不把手机 RAW 当成已给出的 $Y$。

把同一频率的平移副本放在一起、再检查小矩阵是否一致可逆，与已有的[平移不变空间多通道采样理论](https://gauss.uc3m.es/agarcia/papers/11ijwmip.pdf)有共同背景。这里要解出的具体问题是有限瞳的哪些组合产生哪些行，以及在光学系数未知时怎样得到这些行。

取 $v\in[0,1)^2$。由于 $X_n(v+\sigma m)=X_n(v)$，对 $Y$ 在 (6) 中所用的四点作平均。写 $a=m_1/N,b=m_2/N$。平均给出
$T_0-(a+b)T_1+abT_2$，其中

$$
T_j(v)=\sum_n n^j U_n(nv)X_n(v),\qquad j=0,1,2 .
$$

取 $(m_1,m_2)$ 为 $(M,M),(M,2M),(2M,2M)$，三个系数行独立（行列式绝对值为 $(1/40)^3$）。所有点都在 $\Omega_N$ 内。再由 (6) 的带符号平均加回 $v_1(T_1-bT_2)$，得到 $L_0-bL_1$，其中

$$
L_j(v)=\sum_n n^j V_n(nv)X_n(v),\qquad j=0,1 .
$$

用两个不同的 $b$ 即可读出。上述步骤只用几何。若每个 $Y$ 样本有误差至多 $\epsilon$，则 $T$ 误差为 $O(\epsilon)$，$L$ 误差为 $O(N\epsilon)$，常数与 $M$ 无关。把 $v$ 换成 $v'=\{v+h\}$ 再做一次。每个场景频率用至多 24 个复读数，未声称最少。

**一般分组规律。** 由于 $nv'\equiv nv+nh$，偶数 $n$ 的贡献在 $T(v)-T(v')$ 中严格消失。对奇数 $n$，差式只保留奇类级次。记
$T_j^\pm=(T_j(v)\pm T_j(v'))/2$，$L_j^\pm$ 同理。则

$$
T_j^-=\sum_{n=9,11,13} n^j \frac{P_{n,\rm o}(nv)}{P_n(0)}X_n(v).
\tag{7}
$$

这里 $n=9,11,13$ 表示遍历三项。差分后剩下的是五个波长中三个奇数标签与二维奇类级次的联合选择。二者属于不同的空间。若这三个乘子均非零，可以先反演三阶 Vandermonde，再从总和中扣掉这三带，余下的两个偶数标签用两阶矩即可分离。这个公式允许各带有完全不同的复透射。若要求稳定，需要相应的乘子下界，下一节故意取它们必定过零的情形。

## 4　同一级次功率下，相干性可以决定是否存在稳定逆

固定二维周期单元
$$
p(u)=
[1+\beta\cos(2\pi u_1+\phi)]
[1+\gamma\cos(2\pi u_2+\psi)],
\qquad
r=\beta^2/2,\quad s=\gamma^2/2,\quad 0<s\le r/2,\quad 0<r<1/2.
\tag{8}
$$

本节各带共享该单元。约定 $\beta,\gamma>0$，符号可吸收进相位。单元处处为正，可整体衰减到不超过 1，归一化 OTF 不变。两相位描述图案相对截取边界的位置，不是额外的逐波段像移。$K=(1+r)(1+s)$。一维公式逐项积分给出

$$
\begin{aligned}
d_x&=-\big(\beta\cos\phi+\beta^2\cos(2\phi)/4\big)/\pi,\\
U(t)&=(1+r\cos(2\pi t_1))(1+s\cos(2\pi t_2))/K,\\
V(t)&=d_x\sin(2\pi t_1)(1+s\cos(2\pi t_2))/K .
\end{aligned}\tag{9}
$$

$d_y$ 类似。具体地，一维 $B_t$ 消去与 $u$ 无关的项，积分 $[-t,0]$ 上的一次余弦和给 $\beta\cos\phi\sin(2\pi t)/\pi$，乘积项扣掉均值后给 $\beta^2\cos(2\phi)\sin(2\pi t)/(4\pi)$。两个轴相乘得到 C 的全部 OTF。所有级次的 $|c_j|^2$ 都与 $\phi,\psi$ 无关。

**定理 1。** 对 (8) 的全相干模型，只要 $d_x\ne0$，从 §3 的读数对每个 $v$ 都能稳定恢复五个 $X_n(v)$。对固定单元常数可取 $C N$，即输出误差至多 $C N$ 乘 24 项输入误差的欧氏范数。对 $L^2$ 场景频谱与 $\Omega_N$ 内的 $L^2$ 数据也有相应界。若 $d_y\ne0$ 而 $d_x=0$，可另行研究交换坐标后的条件，本定理只用前一方向。

**证明。** 写 $C_n=\cos(2\pi n v_1),S_n=\sin(2\pi n v_1),D_n=\cos(2\pi n v_2)$。在三个奇数标签上，(7) 和带符号平均给出以下五个方程的系数，暂将 $1/K$ 提出。

$$
n^j(r C_n+sD_n)\quad(j=0,1,2),\qquad
n^j d_x S_n\quad(j=0,1).
\tag{10}
$$

偶数标签在这五行消失。再取 $\pi_2(n)=(n-10)(n-12)$，组合 $T_2^+-22T_1^++120T_0^+$。这是第六行，其系数为
$$
\pi_2(n)(1+rs C_nD_n).
\tag{11}
$$

三阶 Vandermonde 先处理所有 $r C_n+sD_n\ne0$ 的列。在零列上，$|C_n|\le s/r\le1/2$，故 $|S_n|\ge\sqrt3/2$。只剩一、两列时带符号的两行足够。

若三列都为零，(10) 的最后两行的核由 $S_n X_n$ 依次为 $(1,-2,1)$ 的向量生成。代入 (11) 后，得到

$$
3\,\frac{1-r^2 C_9^2}{S_9}
+2\,\frac{1-r^2 C_{11}^2}{S_{11}}
+3\,\frac{1-r^2 C_{13}^2}{S_{13}} .
$$

每个分式距 $\operatorname{sign}S_n$ 至多 $\max(1/16,2/\sqrt3-1)<0.16$。任意符号的 $\pm3\pm2\pm3$ 绝对值至少为 2，总扰动小于 $8\cdot0.16$，故不为零。这样六行始终满列秩。扣去奇数带后，$U$ 有正下界，偶数带由 $T_0,T_1$ 解出。

实现时不必判断浮点数是否恰为零。统一用 (10)、(11) 的六行最小二乘解，再解两带。连续性和紧致性给出最小奇异值的统一正下界。§3 的几何读数变换只有带符号行付出 $N$ 倍。对 $v$ 积分，所用平移及半平移在观测域上的重数有统一上界，故得到 $L^2$ 结论。$\square$

### 保留类内相干仍可能失败

**定理 2。** 取 $\phi=\psi=\pi/4$。定理 1 适用。可是对同一单元的 G 和 D，即使使用 $\Omega_N$ 内的全部数据，也不存在从图像 $L^2$ 到五带场景 $\ell^2$ 的统一 Lipschitz 逆。对 C，若共同通带上的图像用均方根范数计，最优最坏反演放大倍数按 $\Theta(N)$ 增长。这些障碍在要求比较的两场景都非负时仍成立。

**证明。** 在场级把 $p(u)$ 和 $p(u+h)$ 分别通过同一有限瞳，两个强度取平均等于 G。因为这两个场恰为偶场加或减奇场。由 (9)，在所取相位下 $d_x,d_y$ 同时反号。相乘并平均，G 只剩 D 与
$$
\frac{\sigma_1\sigma_2}{N^2K}\,d_xd_y
\sin(2\pi t_1)\sin(2\pi t_2)
$$
这一项。它是类内交叉项，通常不为零。

取 $v_*=(1/4,1/4)$。同一场景频率的所有副本位于 $v_*+\mathbb Z^2$ 及 $v_*+h+\mathbb Z^2$。在两组上 $U(nv)$ 都等于同一个正数 $u_n$，其中奇数带全为 $1/K$。D 的系数为
$u_n(1-n|\xi_1|/N)(1-n|\xi_2|/N)$。考虑五维向量
$$
w_n=\frac{(1,-2,0,2,-1)_n}{u_n}
$$
（分子按 $9,10,11,12,13$ 排列）。分子与次数 0、1、2 的多项式正交，故 D 给出零。G 的额外项在偶数带为零，在奇数带的正弦乘积为 1。分子在奇数带之和为零，所以 G 仍为零。这一论证用到了五带共同通带，若另取只通过部分波段的区域，上述多项式消去可能不再成立。

一个频率点的核不能直接推出 $\ell^2$ 上有非零同像对。取局限在这个频率及其陪集副本附近、满足实场景共轭对称的光滑小包，乘以 $w$ 并把输入能量归一。这里 $-v_*\equiv v_*+h$。令小包支撑缩小，有限个副本和各自连续的 OTF 使输出能量趋零。逆变换得到实的快速衰减序列，逐带取正负部分作为两套非负场景。也可再截成有限支撑逼近，故这是真实不稳定性。未声称 G 或 D 在几乎处处都失秩。

对 C，额外的一次边界项在整个通带均为 $O(N^{-1})$，二次项为 $O(N^{-2})$。将同一小包用于 C，副本总数为 $O(N^2)$，均方根归一消去该重数，得到至少常数倍 $N$ 的噪声放大。反向在 §3 中不必只取三个整数对。把 $m_i$ 取在 $M$ 和 $2M$ 附近两个宽度为固定小比例 $M$ 的不交整数区间，保持 $n(m_i+1)\le N$。对有序的低低、低高、高高三组独立作笛卡尔平均，公式 (6) 对 $m_i$ 各自仿射，等效于各自均值。均值矩阵仍一致可逆。每组含 $\gtrsim N^2$ 个样本，Cauchy–Schwarz 使平均后的 $L^2$ 误差受共同通带均方根控制，定理 1 给出 $O(N)$ 上界。有限个小 $M$ 直接使用原三组吸收到常数。$\square$

**保持全部级次功率的另一副全相干相机。** 固定同一 $\beta,\gamma$，分别把相位取为使 $d_x=d_y=0$ 的根。在 0 和 $\pi/2$ 之间符号改变，故根存在。此时 (5) 的三个边界项都消失，整幅 C 退化为 D。它和前一副相机的所有 $|c_j|^2$ 完全相同。**仅知道奇偶能量比，甚至知道每一级的功率，仍不足以判定稳定性。**

## 5　从同一张图读出所需的三个光学系数

**定理 3。** 在 (8) 的 C 模型和 §3 的几何条件下，假定光学单元参数未知，知道轴、尺度、$N$ 和原点。取有限支撑或绝对可和的场景，使频谱点值有意义。记

$$
A^\pm(v)=120T_0^\pm(v)-22T_1^\pm(v)+T_2^\pm(v),\quad
a=(0,1/4),\quad b=(1/4,0).
$$

若 $A^+(a),A^+(b)$ 都非零，则

$$
r=A^-(a)/A^+(a),\qquad s=A^-(b)/A^+(b).
\tag{12}
$$

再令 $g=(g_9,g_{11},g_{13})^\top$ 满足
$\sum_{n=9,11,13} n^j g_n=T_j^-(b)$，$j=0,1,2$。若 $g_9-g_{11}+g_{13}\ne0$，则

$$
d_x=s\,L_0^-(b)/(g_9-g_{11}+g_{13}).
\tag{13}
$$

若读出的 $d_x\ne0$，三者足以完成定理 1 的整个反演。不必为绝对相位的多种可能表示选定其中一套。

**证明。** $\pi_2$ 在两条偶数谱线上为零。对所有奇数谱线，在 $a$ 上 $C_n=1,D_n=0$，在 $b$ 上 $C_n=0,D_n=1$。代入 (10)、(11)，分别得两个比值。在 $b$ 上 $g_n=sX_n(b)/K$，$S_n$ 依次为 $1,-1,1$，故有 (13)。$\square$

这也给出拒绝模型的检查。精确比值必须为实，且满足 (8)、(9) 的范围。三个分母本身可从数据检查，若有一个接近零，不能沿用此处的稳定性保证。对固定的分母正下界、有限的信号上界和远离退化点的单元参数，点值误差用最大范数计时，这些代数运算局部 Lipschitz。由此不能宣称未知参数情形对任意 $L^2$ 数据噪声也稳定，因为在连续频域读单点不是 $L^2$ 有界操作。若每带场景已知支撑于一组有限格点，可在有限频率网格上做完整反演，误差界随支撑与分母变化。定理 1、2 的 $L^2$ 稳定性陈述固定了算子。

**与不限制空间场景的区别。** 若去掉 $X(v+h)=X(v)$，两个陪集处对应不同的未知场景。若连 $X(v+k)=X(v)$ 也去掉，则四个符号点也不能相加当作同一组未知量。此时 (3) 和 (6) 仍是单带光学事实，(7) 及 (12) 不再是场景读出。把真实图像切成相同间距的小块不会自动满足这些恒等式。

### 5.1　去掉点值与三个分母条件

在非负场景上，还可以得到更强的结论。令 $\mathcal O=\{9,11,13\}$。这里关心的光学参数只有 $(r,s,d_x)$。$d_y$ 不必知道，亦不要求非零。

**定理 3a。** 在 §3 与 (8) 的 C 模型内，$d_x\ne0$。对任意绝对可和的非负场景，只要 $\sum_{n\in\mathcal O}\|x_n\|_1>0$，共同通带的图像作为 $L^2$ 等价类就唯一确定这三个参数和五幅场景。允许仅有一条奇数谱线发光，允许 (12) 的两个分母同时为零。

更定量地，光学参数限制在上述范围的紧子集，总光量至多 $B$，奇数带总光量至少 $b>0$。假定场景在空间上一致紧，即对任意 $\eta>0$ 有固定半径使所有场景落在该半径外的总光量小于 $\eta$。则任意两套这样的世界有

$$
\|(\Delta r,\Delta s,\Delta d_x)\|_2+
\left(\sum_n\|\Delta x_n\|_2^2\right)^{1/2}
\le C N\|\Delta Y\|_{\rm rms}.
\tag{13a}
$$

常数依赖上述界和空间集中程度。若允许同一 $(r,s)$ 有两个不同的 $d_x$，而场景类含一个固定的奇数带点源，则联合反演的 $N$ 因子一般不能减少。

**证明第一步，两个区域给出比例。** 以下对 $X,T,L$ 都只取实部，因为 (9) 的权重为实。记
$$
R_0=r+s,\qquad \rho=r/R_0\in[2/3,1],\qquad \alpha=d_x/R_0 .
$$
在角坐标 $(t,u)=2\pi(v_1,v_2)$ 中取
$E=[3a,4a]\times[a,2a]$，$F=[a,2a]\times[3a,4a]$，$a>0$ 充分小。用 (7) 的三阶矩直接算出三个数值函数
$$
q_n=(rC_n+sD_n)X_n/K,\quad n\in\mathcal O .
$$
这里没有除以未知的光学系数。令 $\langle\cdot\rangle_J$ 表示区域平均，对试探比例 $p\in[2/3,1]$ 设
$$
B_n(p)=pC_n+(1-p)D_n,\qquad
F_J(p)=\left\langle\sum_{n\in\mathcal O}
\frac{S_n q_n}{t B_n(p)}\right\rangle_J,\qquad
I_J=\langle L_0^-/t\rangle_J,\quad J=E,F .
$$
由 (10) 得 $I_J=\alpha F_J(\rho)$。

一致紧保证所有 $X_n$ 在原点附近一致接近各自的总光量。证明只须先截掉小尾部，再在有限格点上用余弦的连续性。故在两块上 $F_J(p)$ 一致有正下界。对 $p$ 求导，求和中多出 $(D_n-C_n)/B_n(p)$。在 $E$ 上该因子在 $[c a^2,C a^2]$ 内，在 $F$ 上则在 $[-C a^2,-c a^2]$ 内，常数与小 $a$ 无关。这是因为 $n$ 取固定正整数且两坐标的平方差绝对值至少为 $5a^2$。将 $X_n$ 换成各带总光量时，各项均同号或为零，导数绝对值至少 $c' b a^2$。换回时误差为 $o(a^2)$，一致成立。由此
$$
\frac{F_E(\rho)}{F_F(\rho)}=\frac{I_E}{I_F}
$$
左边对试探比例严格递增，导数至少为常数乘 $a^2$。解出 $\rho$，再由 $I_E/F_E(\rho)$ 得 $\alpha$。这里即使有总光量很小的单带，其实部变号也无妨。

**第二步，消去未知偶数带得到绝对尺度。** 现在使用未作半格差分的 $T_0,T_1,L_0$。对试探 $w\in[0,3/4]$ 置
$$
f_n(w)=\frac{S_n}{t(1+\rho w C_n)},\qquad
H_n^*(w)=\frac{(1+\rho w C_n)(1+(1-\rho)wD_n)}{B_n(\rho)}.
$$
令 $\ell_n(w)=b_0(w)+b_1(w)n$ 为在 $10,12$ 处插值 $f_n(w)$ 的直线，系数也依赖 $(t,u)$。定义

$$
\Psi(w)=\left\langle
w(b_0T_0+b_1T_1)
+\sum_{n\in\mathcal O}(f_n-\ell_n) H_n^*(w) q_n
\right\rangle_E .
$$

则 $\Psi(R_0)=\langle L_0/t\rangle_E/\alpha$。事实上，写 $z_n=U(nv)X_n$，真值处 $L_0/t=\alpha R_0\sum_n f_n z_n$。插值部分恰由两个矩给出，余项只剩奇数带，且其 $R_0 z_n=H_n^*(R_0)q_n$。这一步没有估计偶数谱线的振幅。

为证该标量方程只有一根，注意 $f_n(w)=n/(1+\rho w)+O(a^2)$，余项及其对 $w$ 的一阶导数都一致为 $O(a^2)$。插值保持首项，$H_n^*$ 及其导数有界。于是
$$
\Psi'(w)=\frac{\langle T_1\rangle_E}{(1+\rho w)^2}+O(Ba^2).
$$
小 $a$ 时首项有统一正下界，因为 $U$ 趋于 1，$T_1$ 接近所有带的光量乘标签之和。解出 $R_0$ 即得三个参数。

**第三步，稳定性与量词。** 固定上述足够小的正 $a$。各区域上的已知权函数有界，区域平均为 $L^2$ 有界泛函。仿照定理 2 分组平均，$T,L$ 的 $L^2$ 差分别至多为常数乘数据均方根差及其 $N$ 倍。比较两套世界，先固定同一个试探比例比较两条比值曲线，再用导数下界控制两根之差。同法比较 $\Psi$，其对已解比例和输入矩的依赖也一致 Lipschitz。这就证明了参数项的界。定理 1 中六行矩阵、偶数带乘子及其左逆在所取紧集上一致有界且 Lipschitz。真值矩的范数为 $O(B)$，故代入两组参数后场景误差仍只付一次 $N$。这证明 (13a)。任意两个绝对可和的固定场景本身构成一致紧的类，故无噪唯一性无需预先指定共同半径。反向取同一场景和两副仅边界系数不同的单元，由 (5)、(9) 得图像均方根差为 $O(1/N)$，参数距离固定。$\square$

这里的比较界在模型像集上成立。对任意带噪数据，可取任意满足同一先验界且与数据误差不超过噪声预算的世界，与真值比较至多多付因子 2。不能把小 $a$ 免费取到零。除了比值曲线斜率随 $a^2$ 缩小，区域平均和除以 $t$ 也要付代价。

**无噪时不指定区域大小也可显式读出。** 记 $D_a(p)=F_E(p)/F_F(p)$，对每个足够小的 $a$ 由数据计算。则
$$
\begin{aligned}
\rho &=\frac23+\lim_{a\downarrow0}
\frac{I_E/I_F-D_a(2/3)}{D_a'(2/3)},\qquad
\alpha=\lim_{a\downarrow0}\frac{I_E}{F_E(2/3)},\\
\kappa&=\lim_{a\downarrow0}\frac{\langle L_0/t\rangle_E}{\langle T_1\rangle_E},
\qquad R_0=\frac{\kappa}{\alpha-\rho\kappa}.
\end{aligned}
$$
每次对 $p$ 求导都带一个 $O(a^2)$ 的余弦差，故 $D_a''=O(a^4)$。一阶 Taylor 展开除以至少 $c a^2$ 的导数后余项趋零。第二个极限仅用 $B_n(p)\to1$。由 (9) 最后一个极限是 $\kappa=d_x/(1+r)$。全程未对未知场景频谱求导，亦无需空间矩存在。这些极限用于精确读出，有噪稳定性用前面固定区域的方程。

### 5.2　只有光量下界为何不够

**反例。** 固定 $r,d_x\ne0$，取两个不同的 $s_1,s_2$，各自选择使 $d_y=0$ 的相位。只看标签 10，它的竖向编码除公共几何因子外恰为
$$
J_i(v_2)=\frac{1+s_i\cos(20\pi v_2)}{1+s_i}.
$$
让世界 1 的该带场景频谱为 $J_2$，世界 2 的为 $J_1$。两者都是位于 $(0,0),(0,\pm10)$ 的非负单位光量场景，满足偶陪集限制。该带观测严格相同，因为只出现乘积 $J_1 J_2$。这已给出缺失全部奇数带时的精确歧义。

再给两者加上同一条标签 9 的场景，单位光量均分在 $m$ 个不同偶格点。它的 $\ell^2$ 范数只有 $m^{-1/2}$，由周期复制和 $|H|\le1$，两世界数据均方根差至多 $C m^{-1/2}$。但偶数带场景的距离以及 $s$ 的差始终不变。总光量、奇数光量、单元参数范围都保持有界且远离所需退化点。故不约束空间分布时，联合逆连场景这一部分都不一致连续。这个反例允许每个场景单独有限支撑，和定理 3a 的逐对唯一性相容。

## 6　撤去偶陪集场景限制，交叉项还能带来什么？

现在把输入从 $\Lambda$ 放宽到整个 $\mathbb Z^2$。仍取 (8) 和共同通带 $\Omega_N$，光学系数已知。此时只知道 $X_n(v+k)=X_n(v)$，不再把 $v+h$ 两侧的读数混用。保留下来的 $T_0,T_1,T_2,L_0,L_1$ 已足以揭示一个更强的差别。

**定理 4。** 以下三个结论使用 $\phi=\psi=\pi/4$ 的同一光学单元。

1. D 和 G 各自都有有限支撑、非负的不同五带场景，在共同通带内严格同像。
2. C 在整个 $\ell^2(\mathbb Z^2)^5$ 上单射，但没有统一 Lipschitz 逆。原点附近有两个方向的灵敏度均按到原点距离的三次方缩小，另外三个方向保持正下界。此处固定 $N$。
3. 若将每带支撑限制在 $K_0\times K_0$ 个连续格点内的同一个已知方块，$r$ 在允许区间内除至多有限个例外值外，C 的最优最坏反演放大倍数为
$$
\boxed{\quad\Theta(N K_0^3).\quad}
\tag{14}
$$
采用五带 $\ell^2$ 范数和共同通带上的图像均方根范数。结论同时适用于非负场景之间的比较。常数可依赖固定单元。§8 的 $r=8/25$ 已通过精确检验。对照定理 2，限制在指数二子晶格上时没有 $K_0^3$ 这一项。

### 6.1　G 和 D 的有限支撑核

固定 $v$，把 $Y(v+k)$ 中对应的五个未知量排列为 $X_n(v)$。D 全部读数的行在三个向量 $(n^j U(nv))_{n\in I}$，$j=0,1,2$ 张成的空间里。由定理 2 的公式，G 至多再增加一行 $(\sin(2\pi n v_1)\sin(2\pi n v_2))_n$。这些行是 Laurent 多项式向量，系数为实数（两个正弦相乘）。在两个变量的实有理函数域上，至多四行五列必有非零核向量。清分母即可得到非零实系数 Laurent 多项式解，等式在整个环面上成立。逆变换有有限支撑。取每带正负部分即为所求两套场景，还能加同一有限背景。证明同时说明单纯的行数比较为何在这里能给出**有限支撑**的真实等像对，关键是多项式关系。

### 6.2　C 的五行逆和三次退化

记 $\theta=2\pi v_1$，$g_r(t)=\sin t/(1+r\cos t)$。以 $z_n=U(nv)X_n(v)$ 为未知，$U$ 处处有正下界。把两个 $L$ 行除以 $d_x$，五个可读方向为

$$
1,\quad n,\quad n^2,\quad g_r(n\theta),\quad n g_r(n\theta)
\qquad(n=9,\ldots,13).
\tag{15}
$$

在 $\theta=\pi/2$ 处后两行用到 $(1,0,-1,0,1)$。若有核向量，奇数三项只能正比于 $(1,2,1)$。组合 $\pi_2$ 后在它上面得到 $3-2+3=4$，故奇数项全零，偶数项随之全零。行列式实解析且非恒零，仅有有限个横向坏频率。所以几乎处处直接解 (15) 即得无噪唯一性。

在 0 附近，
$$
g_r(t)=\frac{t}{1+r}+\frac{2r-1}{6(1+r)^2}t^3+O(t^5).
$$
从末两行减去前面已有的一次和二次向量的适当倍数，再除以 $\theta^3$，极限新增 $n^3,n^4$ 的非零倍数。由五个不同整数的 Vandermonde 行列式非零，最小的两个奇异值恰为三次阶。另两个沿第二轴的带符号方向用 $g_s(2\pi n v_2)$ 同理，因 $d_y\ne0$。在原点附近使用带符号的小坐标 $v_i$，(6) 仍成立，保留 $nv_i$ 的符号即可。选绝对值较大的一轴，得到整组副本对两个最小方向至少有三次阶的灵敏度。

反向看整个通带。在 $z$ 变量中，任意副本的行是
$$
\prod_{i=1}^2 \left[1-\frac{n|\xi_i|}{N}
+\frac{\operatorname{sgn}(\xi_i)}N d_i g_{r_i}(2\pi n v_i)\right],
\qquad (r_1,r_2)=(r,s).
\tag{16}
$$
若将 $g$ 换为一次 Taylor 项，则整个乘积只是 $n$ 的二次多项式。余差逐元素为 $O(|v|^3/N)$，因为 $|\xi_i|/N$ 有界。由此对正交于前三个幂次的二维子空间得到匹配上界。特别地，三次退化不是只由选取五行读出造成的。这里零点的频谱坐标总取距整数最近的代表。逐副本比较时允许在通带边界增删行，它们也满足同一上界。

### 6.3　从局部退化到整个有限场景的精确阶

还需排除在其它频率出现更坏的零点。置 $X=\cos\theta$。用 $T_n,U_{n-1}^{\rm Ch}$ 表示第一、第二类 Chebyshev 多项式，与场景频谱及周期因子无关。把 (15) 的行列式乘以 $\prod_n(1+rT_n(X))$，提取 $\sin^2\theta$，剩下的多项式 $F_r(X)$ 由五列
$$
\big(1+rT_n,\ n(1+rT_n),\ n^2(1+rT_n),\
U_{n-1}^{\rm Ch},\ nU_{n-1}^{\rm Ch}\big)^\top
$$
构成。它对 $r$ 至多三次。§8 用整数运算对四个不同有理 $r$ 验证它能被 $(X-1)^2$ 整除，商 $G_r$ 次数至多 32。因此逐项按 $r$ 插值后这两点对所有 $r$ 成立。取 $r=8/25$，把前三行各乘 25 清分母。所得商次数 32，在 $1,-1$ 的值分别为 $85536,-40800000$，模 101 保次数，且与导数互素。故有理数域上也无重根。于是最高次系数、两个端点值和关于 $X$ 的判别式均非恒零多项式。除至多有限个 $r$，内点实根均简单且不碰端点。

记 $Z$ 为 (15) 在一维周期坐标中的有限奇异点集。0 附近用 §6.2 的三次界，半周期附近用 $\sin^2\theta$ 和 $G_r(-1)\ne0$ 得至少二次界，余下各点由行列式简单零和其它奇异值有界得至少一次界。故全轴最小奇异值至少为 $c\,\operatorname{dist}(v_1,Z)^3$。按定理 2 在整数副本上分组平均，得到

$$
\|Y\|_{\rm rms}^2\ge c N^{-2}\int_{[0,1)^2}
\operatorname{dist}(v_1,Z)^6 \sum_n |X_n(v)|^2\,dv .
$$

这里可在半开单位方块中使用 §3 的正坐标读出。对每个固定 $v_2$，横向频谱只含 $K_0$ 个连续指数项，故最大模平方至多为横向积分的 $K_0$ 倍。删掉 $Z$ 中各点半径 $1/(4|Z|K_0)$ 的区间，至少保留一半能量。由 Parseval 得到 (14) 的放大上界。

**达到该阶的有限场景。** 选任意实非零向量 $w$ 正交于 $1,n,n^2$，令
$$
X_n(v)=w_n\prod_{j\ne n} U(jv)\,B(v).
$$
则 $z$ 恰为同一个标量乘 $w$。取 $B$ 为两轴各一个同长度 $m$ 的 Dirichlet 和的五次幂之积，即用 $D_m(t)=\sum_{k=0}^{m-1}e^{2\pi i k t}$。因 $U$ 为固定阶三角多项式，可取 $m\asymp K_0$ 并统一平移，使全部系数支撑落在给定方块内（对充分大 $K_0$）。$|D_m(t)|\le\min(m,C/\operatorname{dist}(t,\mathbb Z))$，且在零点附近宽 $c/m$ 的区间内至少为 $c'm$。分段积分给出
$\||v|^3B\|_2\le C m^{-3}\|B\|_2$
（用居中的周期代表）。由 (16) 中的余项界，它在远离原点时也可扩大常数沿用，得 $\|Y\|_{\rm rms}\le C N^{-1}K_0^{-3}\|X\|_2$。取实空间正负部分仍在同一方块内。这里的增长阶按 $K_0$ 充分大理解。$\square$

## 7　圆瞳的区别，以及半格读数所能保证的最小误差

这里回到只有一个波段、直接观测标定强度的情形。不限定场景格点。令 $W=\mathbf1_{\mathcal B}$，$\mathcal B$ 是半径 $R$ 的圆盘。为使障碍足够强，限制单元为纯相位 $|p|=1$，并给解码器精确的 $W$、原点、总量、所有整数和全部半格 $s\in h+\mathbb Z^2$ 处的复 OTF。使用未归一化的 (1)，因为 $R(0)$ 等于已知面积。以下半径另写为 $R_{\rm p}$ 以区别 $R(s)$。

对每个半格位移定义周期计数及其对称化

$$
M_s(u)=\sum_{k\in\mathbb Z^2} W(u+k)W(u+k+s),\qquad
S_s(u)=\tfrac12(M_s(u)+M_{-s}(u)).
$$

$M_s(u+h)=M_{-s}(u)$。只需保留 $|s|<2R_{\rm p}$ 的每对 $\pm s$ 中一个。令 $f(u)=p(u+h)\bar p(u)$。$f(u+h)=\bar f(u)$，所以 $z=\operatorname{Re}f$ 在 $h$ 平移下不变，$|z|\le1$，且

$$
P(h)=\int z,\qquad \operatorname{Re}R(s)=\int S_s z .
$$

所有整数处的 $R(k)$ 与 $p$ 无关，等于几何重叠面积。

**定理 5。** 给定每个半格复读数绝对误差界 $\epsilon_s$（共轭对保留一次），对上述光学类，估计 $P(h)$ 的最优最坏绝对误差恰为

$$
\boxed{\quad
\inf_{a_s\in\mathbb R}
\left[\int_{\mathbb T^2}\left|1-\sum_s a_s S_s(u)\right|du+
\sum_s |a_s|\epsilon_s\right].
\quad}
\tag{17}
$$

奇类功率份额为 $(1-P(h))/2$，误差也除以 2。该式对任意有界支撑的实二值瞳成立。对圆瞳，除去离散几何碰撞所形成的至多可数个半径，无噪误差仍严格正。

**证明。** 线性加权实部直接给出上界。$S_s$ 只有有限种联合取值，按值分区。有限维线性规划对偶给出右侧等于在 $|z|\le1$、$|\int S_s z|\le\epsilon_s$ 下 $\int z$ 的最大值。取每块常数即足够。各块在 $h$ 下不变，在半胞 $0\le u_1<1/2$ 内按面积切分成 $+1,-1$ 两种符号，使均值为相应常数，再用 $h$ 复制。得到取值 $\pm1$ 的不变函数 $\sigma$，所有这些积分保持。第一副单元在半胞上取 1，其平移半胞取对应的 $\sigma$。第二副在平移半胞换成 $-\sigma$。于是 $f=\pm\sigma$，虚部全为零。两套整数数据相同，半格读数都能与零观测兼容，目标相反，达到下界。这解释了为何给出全部复数、允许非线性读出也不能改善 (17)。

对圆瞳，只需排除 $\sum a_s S_s=1$ 几乎处处。将 $u$ 放回整平面，圆心集为 $\mathbb Z^2$ 和 $h+\mathbb Z^2$。每项为两族圆盘指示函数的乘积之和。排除任意三个不同圆心的圆周三交半径，以及相切半径。集合至多可数，因为每组三个不共线的圆心至多确定一个外接圆。对任一保留的 $s$，选一对圆心差为 $s$ 的圆周交点，两圆横截，局部没有第三条圆弧。看四个小扇区中函数常值的混合差，常数和任何只跨一条边改变的项都消失。就这对圆盘的乘积留下 $\pm a_s/2$。故每个 $a_s$ 都须为零，矛盾。有限维张成闭，所以距离严格正。$\square$

这个结论只限制给定两套陪集的读数。没有排除利用整幅连续 OTF 其它位置估计该量，亦没有断言圆瞳的误差很大。一个简单上界是只取 $s=h$，除以透镜形重叠面积。覆盖平面的单位方格中，只有与重叠区域边界相交的方格影响平移计数相对面积的差。它们落在宽度固定的两条圆周邻域中，个数 $O(R_{\rm p})$。面积为 $\Theta(R_{\rm p}^2)$，故大瞳时无噪误差至多 $O(1/R_{\rm p})$，未声称此阶最优。

### 具体的两副掩模，奇类功率相差超过五个百分点

取 $R_{\rm p}^2=9/10$。非零半格向量在正方形对称群下只有 $(1,1)/2$ 和 $(3,1)/2$ 两个轨道。把胞划为 $64^2$ 格。只用能以整数不等式证明在整格内两个圆盘族的所有归属均不变的方格。对每格取两个轨道各自的 $M_s$ 均值乘 8，记为 $(A,B)$。其余方格整体设待实现的平均符号为零，仍须按 $S_s$ 的实际取值分区平分正负，不能只按格中心近似。

| $(A,B)$ | 格数 $c$ | 指定符号总和 $v$，单位为一格面积 |
|---|---:|---:|
| $(8,0)$ | 776 | 156 |
| $(10,1)$ | 224 | 224 |
| $(12,2)$ | 768 | 768 |
| $(14,2)$ | 944 | −944 |
| $(16,4)$ | 496 | 32 |

对每类先取常数 $v/c$。分类在正方形对称群与半胞平移作用下不变，故验证两个轨道均值即验证每个向量。表中 $\sum A v=\sum B v=0$。按定理 5 的切分将连续值改为纯符号，若切分破坏旋转对称性，则先按**全体** $S_s$ 的联合取值再细分并逐块保均值。于是两世界全部半格复数读数都为零，整数读数相同，$P(h)$ 分别为 $\pm236/4096$。两者的奇类份额相差 $236/4096=5.76171875$ 个百分点。附录用整数重验。该下界无需半径处于通用位置。

## 8　误差怎样进入求逆，及复算

### 8.1　近似周期性需要什么精度

令 $\mathcal A$ 表示模型在共同通带上的前向算子，数据用均方根，场景用五带 $\ell^2$。设其下界为 $\sigma>0$，真实算子与模型相差的算子范数至多 $\delta$。由三角不等式，真实算子的下界至少 $\sigma-\delta$。用模型的最小范数左逆，输入范数至多 $B$ 且测量误差至多 $\epsilon$ 时，场景误差至多 $(\epsilon+B\delta)/\sigma$。这里假定光学系数已知。若用 (12)、(13)，须另计点值误差及小分母。若用定理 3a，在该定理的场景类内以 $\epsilon+B\delta$ 为预算做兼容性比较即可。

在 (8) 的固定有限谐波模型内，$H$ 的全域 Lipschitz 常数可取与 $N$ 无关的量。可对 (5) 分段求导，跨接缝用自相关连续性。若只有归一化级次间距 $n$ 改成 $n+\Delta_n$，积分坐标和场景网格保持不变，则在 $\Omega_N$ 内
$$
\delta\le C \min\big(1,N\max_n|\Delta_n|\big).
$$
逐带应用 Lipschitz 界并把有界周期副本数除以区域面积即可。相同估计适用于带内按已知归一权重平均、透射和场景在该带内确实固定的情形，可将最大偏差换成各带平均绝对偏差的最大值。这给偶陪集反演一个保守的充分小量 $N^2\max|\Delta_n|$，完整格点还要乘 $K_0^3$。没有证明这是必需精度。波长关系、实际瞳形、单色仪线宽、像素积分、非理想灰阶、相位和图像原点都未在系统 B 上按这些范数验证。仅凭峰位置近似缩放不足以采用此逆。

这里对场景的格点与观测坐标有较强要求。以 50 nm 对应的角向细格为单位，会让共同通带远宽于场景频谱的一个周期。若实际传感器采不到所需副本，或者不同颜色在不同像素相位上进一步混叠，(6) 的代数读数就不是已给定量。以上结果不能转述为真实手机的一帧五带恢复。

### 8.2　证书与合成算例

* 多项式证书只用整数，按定义枚举 $5!$ 项行列式，精确除两次 $X-1$。模 101 的 Euclid 算法检验商与导数互素，先检查首项没有消失。这里的模运算只用于多项式无重根证明。
* 圆瞳证书使用 $1/128$ 为坐标单位。对于格内点到某圆心的距离，分别将各轴距离取整格最大值与最小值，最远点在内或最近点在外才确定归属。枚举每轴 $-3$ 到 3 的晶格平移已经覆盖全部可能入圆点。代码对 12 个有贡献的有向位移分别检查有理权重和为零。
* 合成部分取 $\beta=0.8,\gamma=0.46,\phi=\psi=\pi/4$。五个 $24\times24$ 非负点阵各自独立抽取，非零位置限于偶陪集。每带归一到总量 1 只为控制合成量级，解码不使用这个信息。前向按每一对级次直接积有限瞳重叠区的复指数，解码按 (6)、(10)–(13)。输入是频域数据的指定样本，按长度 24 的离散变换回读，未模拟 Bayer RAW。这里用正指数定义场景变换。三个系数的解为 $(0.32,0.1058,-0.18006326\ldots)$。

| $N$ | 无噪场景相对误差 | $v_*$ 处 C 的 24 行最小奇异值 | 一次 $10^{-6}$ 相对数据扰动后的场景相对误差 |
|---:|---:|---:|---:|
| 40 | $2.56\times10^{-13}$ 以下 | $5.23\times10^{-4}$ | 0.00162 |
| 80 | $1.39\times10^{-12}$ 以下 | $2.13\times10^{-4}$ | 0.00346 |
| 160 | $3.08\times10^{-12}$ 以下 | $9.43\times10^{-5}$ | 0.00393 |

G、D 和改相位使边界项消失的 C 在同一位置的最小奇异值均小于 $10^{-14}$。扰动是对 24 项堆叠的复数数据数组施加的一次合成压力测试，不要求重复点一致，亦未强制共轭对称。它没有真实噪声律或统计置信度。最后检查 (15) 中两个小奇异值除以 $\theta^3$，在 $\theta=0.00125$ 时约为 5.753 和 0.002244。有限数值不能证明全域界。

另取 $N=40$，按定理 3a 用 $a=0.007$ 弧度，两块各用 $8\times8$ 中点求积。先用相同的随机点阵，再取仅原点发光、五带光量依次为 $(1,0,3,0,0)$ 的场景。后者有 $3\cdot1-1\cdot3=0$，故 (12) 两个分母都为零。两例用区域公式读出三个参数的欧氏误差分别小于 $3.2\times10^{-12}$ 和 $1.2\times10^{-12}$。前向与读出在相同求积点上比较，未据此估计连续积分误差或证明有噪条件数。

Python 3.13.5、NumPy 2.5.4，保留断言。本文为条件数学推导、整数证书和浮点合成检查。未作形式证明、硬件操作、保留测量重算或 T1/T2/T3 验收。未核实这些具体命题的首创性。

```python
from itertools import permutations
def add(a,b):
    z=[0]*max(len(a),len(b))
    for v in (a,b):
        for i,c in enumerate(v):z[i]+=c
    while z and z[-1]==0:z.pop()
    return z
def mul(a,b):
    z=[0]*(len(a)+len(b))
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            z[i+j]+=x*y
    return add(z,[])
def cheby(a,b):
    s=[a,b]
    for _ in range(12):
        s.append(add(mul([0,2],s[-1]),mul([-1],s[-2])))
    return s
def determinant(r,t):
    a,b=cheby([1],[0,1]),cheby([],[1])
    cols=[]
    for n in range(9,14):
        f=add([t],mul([r],a[n]))
        cols.append([f,mul([n],f),mul([n*n],f),b[n],mul([n],b[n])])
    total=[]
    for p in permutations(range(5)):
        k=sum(p[i]>p[j] for i in range(5) for j in range(i+1,5))
        z=[(-1)**k]
        for i,j in enumerate(p):z=mul(z,cols[i][j])
        total=add(total,z)
    return total
def factor(f):
    g=[-sum(f[:j]) for j in range(1,len(f))]
    assert mul([-1,1],g)==f
    return g
def gcdtest(f,p):
    a=[v%p for v in f]
    b=[(i*v)%p for i,v in enumerate(f)][1:]
    if not a[-1] or not b[-1]:return -1
    while b:
        while len(a)>=len(b):
            v=a[-1]*pow(b[-1],-1,p)
            for j in range(1,len(b)+1):a[-j]=(a[-j]-v*b[-j])%p
            while a and not a[-1]:a.pop()
        a,b=b,a
    return len(a)-1
for r,t in [(8,25),(1,4),(1,8),(1,3)]:
    f=determinant(r,t)
    g=factor(factor(f))
    assert len(g)<=33
    if (r,t)==(8,25):
        assert len(g)==33 and sum(g)==85536
        assert sum(z*(-1)**i for i,z in enumerate(g))==-40800000
        assert gcdtest(g,101)==0
    print("polynomial",r,t,len(g)-1,gcdtest(g,101))

# Disk certificate. Coordinates use units of 1/(2*64).
from itertools import product
from collections import Counter
from fractions import Fraction as F
def disk():
    m=64
    lattice=[(2*m*i,2*m*j) for i,j in product(range(-3,4),repeat=2)]
    def orbit(u,v):
        return sorted({(m*x*a,m*y*b) for a,b in [(u,v),(v,u)]
                       for x,y in product([-1,1],repeat=2)})
    def members(x,y):
        points=set()
        for u,v in lattice:
            i,j=abs(x+u),abs(y+v)
            if 10*((i+1)**2+(j+1)**2)<=9*(2*m)**2:
                points.add((x+u,y+v))
            elif 10*(max(i-1,0)**2+max(j-1,0)**2)<=9*(2*m)**2:
                return None
        return points
    D=[orbit(1,1),orbit(3,1)]
    count=Counter()
    obs=Counter()
    v={(8,0):156,(10,1):224,(12,2):768,(14,2):-944,(16,4):32}
    for i,j in product(range(m),repeat=2):
        x,y=2*i+1,2*j+1
        a,b=members(x,y),members(x+m,y+m)
        if a is None or b is None:continue
        M={(u,w):sum((s+u,t+w) in b for s,t in a) for ds in D for u,w in ds}
        tag=tuple(sum(M[d] for d in ds)*8//len(ds) for ds in D)
        count[tag]+=1
        for d in M:obs[tag,d]+=M[d]
    assert count=={(8,0):776,(10,1):224,(12,2):768,(14,2):944,(16,4):496}
    assert all(abs(v[t])<=count[t] for t in v)
    assert all(sum(F(v[t],count[t])*obs[t,d] for t in v)==0 for ds in D for d in ds)
    assert F(sum(v.values()),m*m)==F(59,1024)
    print("disk",count,F(sum(v.values()),m*m))
disk()

import numpy as np
from numpy.linalg import norm,svd,solve

n=np.arange(9,14,dtype=float)
odd=[0,2,4]
even=[1,3]
vstar=np.array([.25,.25])
beta,gamma=.8,.46
L=24
rng=np.random.default_rng(904)
x=rng.uniform(.01,1,(5,L,L))
i,j=np.indices((L,L))
x[:,(i+j)%2==1]=0
x/=x.sum(axis=(1,2))[:,None,None]
X=np.fft.ifft2(x)*L**2
T=np.array([[1,-a-b,a*b] for a,b in [(1/40,1/40),(1/40,2/40),(2/40,2/40)]])
B=np.array([[1,-1/40],[1,-2/40]])
Q=np.array([120.,-22.,1.])
V=np.stack([n**j for j in range(3)])
def axis(s,N,b,phi):
    # Direct coherent order pairs, integrated over the actual overlap.
    ell=N-np.abs(s)
    center=(N-s)/2
    c=np.array([b*np.exp(-1j*phi)/2,1,b*np.exp(1j*phi)/2])
    parts=[0,0]
    for k in range(-1,2):
        for m in range(-1,2):
            d=k-m
            term=np.exp(2j*np.pi*(k*s+d*center))*np.sinc(d*ell)
            parts[d%2]+=c[k+1]*c[m+1].conjugate()*term
    out=np.stack(parts)*ell/N/(1+b*b/2)
    assert np.max(abs(out.imag))<1e-10
    return out.real
def block(v,N,model='C',phases=(np.pi/4,np.pi/4)):
    offsets=np.array([[a*j,b*k] for j,k in [(1,1),(1,2),(2,2)]
                      for a in [-1,1] for b in [-1,1]])*(N//40)
    t=(v[...,None,None,:]+offsets[:,None,:])*n[:,None]
    a,b=axis(t[...,0],N,beta,phases[0])
    c,d=axis(t[...,1],N,gamma,phases[1])
    if model=='G':return a*c+b*d
    if model=='C':return (a+b)*(c+d)
    def diag(u,g):
        return (1-np.abs(u)/N)*(1+g*g*np.cos(2*np.pi*u)/2)/(1+g*g/2)
    return diag(t[...,0],beta)*diag(t[...,1],gamma)
def transfer(v,N,model='C',phases=(np.pi/4,np.pi/4)):
    return np.concatenate([block(u,N,model,phases) for u in (v,(v+.5)%1)],axis=-2)

def moments(y,t,N):
    out=[]
    for u,rows in zip((t,(t+.5)%1),np.split(y,2,axis=-1)):
        z=rows.reshape(*rows.shape[:-1],3,4)
        H=z.mean(axis=-1)@np.linalg.inv(T).T
        J=N*(z[...,:2,:]@np.array([-1,-1,1,1])/4)
        J+=u[...,0,None]*(H[...,1:2]-np.array([1/40,2/40])*H[...,2:3])
        out.append(np.concatenate([H,J@np.linalg.inv(B).T],axis=-1))
    return (out[0]+out[1])/2,(out[0]-out[1])/2
def identify(plus,minus):
    a,b=(0,L//4),(L//4,0)
    r,s=[(Q@minus[k][:3])/(Q@plus[k][:3]) for k in (a,b)]
    g=solve(V[:,odd],minus[b][:3])
    d=s*minus[b][3]/(g@[1,-1,1])
    return np.real([r,s,d])
def left(v,r,s,d):
    C=np.cos(2*np.pi*v[...,0,None]*n)
    D=np.cos(2*np.pi*v[...,1,None]*n)
    S=np.sin(2*np.pi*v[...,0,None]*n)
    K=(1+r)*(1+s)
    U=(1+r*C)*(1+s*D)/K
    A=np.concatenate([(r*C+s*D)[...,None,:]*V,
                      d*S[...,None,:]*V[:2],
                      (1+r*s*C*D)[...,None,:]*(Q@V)],axis=-2)[...,odd]/K
    return U,A
def invert(y,t,N):
    plus,minus=moments(y,t,N)
    p=identify(plus,minus)
    U,A=left(t,*p)
    out=np.zeros((L,L,5),complex)
    rhs=np.concatenate([minus,(plus[...,:3]@Q)[...,None]],axis=-1)
    out[...,odd]=(np.linalg.pinv(A)@rhs[...,None])[...,0]
    rem=(plus+minus)[...,:2]-(U[...,odd]*out[...,odd])@V[:2,odd].T
    out[...,even]=(rem@np.linalg.inv(V[:2,even]).T)/U[...,even]
    xhat=np.fft.fft2(out,axes=(0,1)).transpose(2,0,1)/L**2
    return p,xhat
def demo():
    t=np.stack([i,j],axis=-1)/L
    for N in (40,80,160):
        H=transfer(t,N)
        y=np.einsum('ijka,aij->ijk',H,X)
        p,xhat=invert(y,t,N)
        print("blind",N,p,norm(xhat-x)/norm(x),svd(H,compute_uv=False)[...,-1].min())
        assert norm(xhat-x)<1e-7*norm(x)
        for scale in (1.e-8,1.e-6):
            u=rng.normal(size=y.shape)+1j*rng.normal(size=y.shape)
            pn,xn=invert(y+scale*norm(y)*u/norm(u),t,N)
            print("noise",scale,norm(pn-p),norm(xn-x)/norm(x))
        for label in ['C','G','D']:
            f=transfer(vstar,N,label)
            print(label,N,svd(f,compute_uv=False)[-1])
        # Same powers, phases chosen so boundary terms are zero.
        root=lambda b:np.arccos(b/(2+np.sqrt(4+2*b*b)))
        f=transfer(vstar,N,'C',(root(beta),root(gamma)))
        print("phase",N,svd(f,compute_uv=False)[-1])
        assert svd(f,compute_uv=False)[-1]<1e-10
demo()

def near_origin():
    r=8/25
    for theta in [.01,.005,.0025,.00125]:
        g=np.sin(n*theta)/(1+r*np.cos(n*theta))
        Z=np.vstack([V,g,n*g])
        s=svd(Z,compute_uv=False)[-2:]
        print('cubic',theta,s/theta**3)
near_origin()

def patch_test():
    # A, B in angular coordinates. Composite midpoint quadrature.
    h=.007
    z=h*(np.arange(8)+.5)/8
    a,b=np.meshgrid(z+3*h,z+h)
    t=np.stack([np.stack([a,b],-1),np.stack([b,a],-1)])/(2*np.pi)
    t=t.reshape(2,-1,2)
    th=t[...,0,None]*2*np.pi
    C,S,D=np.cos(th*n),np.sin(th*n),np.cos(t[...,1,None]*2*np.pi*n)
    def root(f,lo,hi):
        sg=np.sign(f(hi))
        assert sg*f(lo)<0
        for _ in range(60):
            mid=(lo+hi)/2
            if sg*f(mid)>0:hi=mid
            else:lo=mid
        return (lo+hi)/2
    for source in [x,np.array([1,0,3,0,0])[:,None,None]*np.ones((5,1,1))]:
        # Second test has A^+=0 at both special points, and no even power.
        u,v=np.indices(source.shape[1:])
        Z=np.exp(2j*np.pi*(t@np.stack([u.ravel(),v.ravel()])))
        data=Z@source.reshape(5,-1).T
        y=(transfer(t,40)@data[...,None])[...,0]
        P,M=moments(y,t,40)
        T0,T1=(P+M).real[...,:2].transpose(2,0,1)
        q=M.real[...,:3]@np.linalg.inv(V[:,odd]).T
        def mean(f):return f.sum(-1).mean(-1)
        def F(rho):
            return mean(q*(S/th/(rho*C+(1-rho)*D))[...,odd])
        J=(M.real[...,3]/th[...,0]).mean(-1)
        rho=root(lambda r:F(r)[0]/F(r)[1]-J[0]/J[1],2/3,1)
        alpha=J[0]/F(rho)[0]
        target=((P+M).real[...,3]/th[...,0]).mean(-1)/alpha
        def residual(R):
            f=S/th/(1+rho*R*C)
            m=(f[...,3]-f[...,1])/2
            b=f[...,1]-10*m
            H=(1+rho*R*C)*(1+(1-rho)*R*D)/(rho*C+(1-rho)*D)
            rem=(f-b[...,None]-m[...,None]*n)*H
            return (R*(b*T0+m*T1).mean(-1)+mean(q*rem[...,odd])-target)[0]
        R=root(residual,0,.75)
        par=np.array([rho*R,(1-rho)*R,alpha*R])
        err=norm(par-[.32,.1058,-.8/np.sqrt(2)/np.pi])
        print("patch",par,err)
        assert err<1.e-7
patch_test()
```
