# 边缘稍微变软，五带读数会变好还是变坏？

2026-12-17 · 微观过渡宽度、像素个数与五带有效光量的联合误差界

[上一篇](2026-12-17-rectangular-edges.md)的硬直角给出三个光谱矩，留下两个精确不可见的总量方向。本篇改变同一块瞳的边缘过渡宽度 $\rho$，五幅场景仍然互相独立。出现三个共同成立的现象。

* 在严格硬边 $\rho=0$ 时，五带总量向量的最坏误差有正常数下界。
* 对任意固定的小 $\rho>0$，整幅连续图仍然可以严格同像，甚至原先可分的两个不同波段也可以互相抵消。
* 然而，当 $\rho$ 趋零、像素窗同时扩大且噪声同时降低时，**五带总量可以全部趋于精确**。在此模型中，有一个随窗口与噪声变化的最佳宽度阶。先取硬边极限再增大窗口将得出错误的联合极限。

本篇给出三参数的匹配上下界。它们针对五个有效光量，绝不等于五幅一般图像都可恢复。这里的宽度变化是对一族固定制造结构的比较，没有提出改变手机硬件或动态显示编码。

## 1　从复振幅的边缘过渡推导观测

[系统 B 的物理契约](https://github.com/Mr-enthalpy/optic_system/blob/ece93e53bd5ccc8c8a1bab42bf47bc9c6793de38/docs/reports/2026-11-30-psf-model-contract.md)要求保留瞳内交叉项。沿用上一篇 §1、§2.2 的单色线、归一、标量探测与采样约定，$n=9,\ldots,13$，标称波长 $50n$ nm。不同 $n$ 只改变瞳位移尺度。另要求**原点有固定的无非中心折叠小方块**，在此方块的每个点 $Y$ 只含主项。传感器其它区域可以混叠。取已知共同像素乘子 $D$，原点为 1，来自紧支撑概率测度。坐标中各带每单位像频率的两轴瞳位移都是 $n$ 倍，换单位的常数已吸入边和角的系数。

从有限分片常数矩形版图出发，其归一化瞳自相关在小方块内为
$$
H_0(s,t)=1-a|s|-b|t|+c|s||t|,\qquad a,b,c>0 .
$$
例如有正间隔的对齐矩形孔阵列。单元可重复，孔间的相干项在远处保留。把**整个复瞳函数**与两轴独立的核 $\rho^{-1}g(\cdot/\rho)$ 卷积，$g$ 为固定、已知、光滑紧支撑、非负的实概率密度，支撑在 $[-1/2,1/2]$。这是一种振幅过渡模型。实际屏幕的微观材料、边缘加工、屏到瞳传播、散射和相机外瞳均可能推翻它。若只有内孔变软而外瞳仍硬，不能直接用本篇公式。

令 $W$ 为两次独立 $g$ 抽样之差，定义
$$
f(t)=\mathbb E|t+W|,\qquad
\phi(t)=f(t)-|t|,\qquad
L_n(u)=\rho f(nu/\rho)=n|u|+\rho\phi(nu/\rho).
$$
$f$ 光滑，$\phi$ 偶、非负、支撑在 $[-1,1]$，各个偶矩严格正。由瞳自相关与卷积恒等式，取固定充分小的 $\rho_0$，在公共原点小方块内对 $0<\rho\le\rho_0$ 精确有
$$
\begin{aligned}
N_\rho&=1-(a+b)\rho f(0)+c\rho^2 f(0)^2,\\
P_n(u,v)&=1-aL_n(u)-bL_n(v)+cL_n(u)L_n(v),\\
Y(u,v)&=D(u,v)\sum_n P_n(u,v)X_n(u,v)/N_\rho .
\end{aligned}\tag{1}
$$
这是先按物理坐标平滑自相关、再按波长伸缩的结果。$N_\rho$ 是各带共同的零频归一量，远离零。若转而在像频率坐标对每带做相同宽度的平滑，以下分带机制会改变。用 (1) 做读取时假定 $a,b,c,\rho,g$ 已知。

设场景为非负有限测度，各有
$$
\int(1+|x|^2)\,d\mu_n(x)\le1,\qquad
X_n(\xi)=\int e^{2\pi i x\cdot\xi}\,d\mu_n(x),\quad m_n=X_n(0).
\tag{2}
$$
空间二阶绝对矩控制每个变换的二阶 Taylor 余量。对任意固定正 $\rho$，(1) 的单带传递在原点光滑非零。任选两条带，在小方块内给它们变换差 $(P_i,-P_j)\chi$，按第 $j,i$ 带排列，$\chi$ 为原点值 1 的实偶光滑截断。两者严格抵消。取逆变换的正负部分，再同比缩小满足 (2)。在 $\rho\downarrow0$ 时这个缩放代价需要重算，不能用固定 $\rho$ 的非唯一性作统一下界。

## 2　五带总量的完整误差公式

记 $\mathcal R$ 为任意解码器在 (2) 下恢复五维 $m$ 的最优最坏欧氏误差。给定 $\|l\|_\infty\le R$ 的像素，窗内确定性 $\ell^2$ 噪声预算 $\epsilon$。取 $R$ 充分大，允许 $R=\infty$。定义
$$
h=\max(\rho,1/R),\quad
s_j=\frac{\rho^{2j+2}}{h^{2j+1}},\qquad
D_j=\max\left(\frac{h^2}{s_j},\,
\left(\frac{\epsilon}{\sqrt h\,s_j}\right)^{4/5}\right)
\quad(j=0,1,2),\qquad
C=\max(h^{1/2},\epsilon^{2/11}).
\tag{3}
$$
$D_j$ 只在本篇表示误差尺度，区别于像素乘子 $D$。$C$ 是角点读数的代价。所有等价常数允许依赖固定图案、$g$、像素响应和公共频区，不依赖 $R,\epsilon,\rho$。

**定理 1。** 在上述条件下
$$
\boxed{\qquad
\mathcal R\asymp\min\{1,\ \max(D_1,\min(C,D_2))\}.
\qquad}
\tag{4}
$$
证明见 §§3–5。这里的两个优化分别来自不同的光谱方向。第五个方程既可用角点，也可用边缘过渡的下一阶约束。下界针对整幅窗内图像和所有可能的非线性解码器。

**窗口足够宽。** $R\ge1/\rho$ 时三个 $s_j$ 都等于 $\rho$，故
$$
\mathcal R\asymp \min\{1,\ \max(\rho,(\epsilon/\rho^{3/2})^{4/5})\}.
\tag{5}
$$
太软时精确同像差的代价大。太硬时新信息所占的频区太窄，噪声代价大。

**无噪而窗口未解析过渡区。** $h=1/R\ge\rho$ 时
$$
\mathcal R\asymp\min\left\{1,\ \max\left(\frac{h^5}{\rho^4},
\min\left(\sqrt h,\frac{h^7}{\rho^6}\right)\right)\right\}.
\tag{6}
$$
令 $\rho=h^\gamma$，$\gamma\ge1$，误差阶为

| $\gamma$ | 误差阶 |
|---|---|
| $[1,13/12]$ | $h^{7-6\gamma}$ |
| $[13/12,9/8]$ | $h^{1/2}$ |
| $[9/8,5/4]$ | $h^{5-4\gamma}$ |
| $[5/4,\infty)$ | 1 |

中间有一段宽度变化不改误差阶的区间，原因是此时使用角点比继续从短过渡区提取高阶信息更有效。

**联合极限。** 在允许该参数族的数学比较中，
$$
\inf_{0<\rho\le\rho_0}\mathcal R
\asymp\max(1/R,\epsilon^{4/11}).
\tag{7}
$$
取 $\rho$ 为右侧同阶即达上界。反向由 $s_1\le h$ 知 $D_1\ge\max(h,(\epsilon/h^{3/2})^{4/5})$，平衡两项即得。该比较在右侧充分小时成立，未声称常数最优。另有一个不涉及最优化的判断。当 $\rho\downarrow0$，五维误差趋零当且仅当
$$
h^5/\rho^4\to0,\qquad \epsilon h^{5/2}/\rho^4\to0 .
$$
必要性直接看 $D_1$，充分性还用到 $C\to0$。严格 $\rho=0$ 的下界用上一篇的三行核，不能在 (3) 中直接代零。

## 3　怎样读出五条光谱方程

为简洁写 $M_r=\sum_n n^r m_n$，允许负整数 $r$。本节在 (1) 中把 $D$ 吸收到 $X_n$，把 $Y$ 乘回 $N_\rho$。§§4–5 构造场景差时恢复原约定。这只改变统一矩界的常数。下面给出从像素直接取有限线性组合的读法。

### 3.1　已知过渡形状时，怎样把窄条与硬边分开

取测试宽度 $H$，令 $\lambda=\rho/H\ll1$。这里 $H$ 为尺度，不指 OTF。把实偶带限 Schwartz 测试 $\psi$ 作用于 $u=Hz$。窄条的平均有精确展开
$$
\int\psi(z)\rho\phi(nz/\lambda)\,dz
=\rho\lambda\sum_{j=0}^{4}
d_j\lambda^{2j}n^{-(2j+1)}\psi^{(2j)}(0)
+O(\rho\lambda^{11}),
\quad
d_j=\frac{\int y^{2j}\phi(y)\,dy}{(2j)!}>0 .
\tag{8}
$$
这是代换与 Taylor 公式。先规定每个测试对 $1,|z|$ 的积分值，再规定在 0 处的 0、2、4、6、8 阶导数。七个泛函独立，因为两个常规函数在去心轴上线性独立，其余是不同阶点分布。变换紧支撑的实偶 Schwartz 测试在实偶 Schwartz 空间稠密，故可取固定七个测试张成的空间实现任意七个约束。

现在将五个导数条件换成对五条实际窄条的指定积分值。将五个积分组成的向量依次左乘矩阵 $(n^{-(2j+1)})_{9\le n\le13,\ 0\le j\le4}^{-1}$（行按五个标签排列，列按 $j=0,\ldots,4$ 排列）及对角因子 $1/(\rho\lambda^{2j+1}d_j)$。矩阵是带非零行因子的 Vandermonde。变换后的五行在固定测试空间上与导数行仅差 $O(\lambda^2)$，故以下条件均可**精确**实现，测试的 Schwartz 半范数及变换支撑统一有界。

| 测试 | 对 $1,|z|$ 的读数 | 对第 $n$ 条窄条的读数 |
|---|---|---|
| $P$ | $1,0$ | 0 |
| $S$ | $0,1$ | 0 |
| $Q_j$，$j=0,1,2$ | $0,0$ | $\rho\lambda^{2j+1}n^{-(2j+1)}$ |

特别地，$Q_j$ 的范数无需除以 $\lambda$ 的高次幂。它的**读数**很小，实际反演才支付相应代价。表中每个测试随 $\lambda$ 变，省略下标。取固定足够大常数 $C_0$，$H=C_0 h$，既保证 $\lambda$ 足够小，又保证所有测试的周期化只使用窗口内像素。$Q_j$ 的尺度因子与 $s_j$ 只差固定倍数。较大的方向宽度也使用同样的构造。

### 3.2　两个方向的宽度分别取多大

固定小 $v$，对第一轴用表中任一测试。$X_n(u,v)$ 换为 $X_n(0,v)$ 的误差至多 $C H^2$，一次项因偶性消失，二阶余项由 (2) 控制。定义 $F_n(v)=X_n(0,v)$。不计该误差时，$P$ 读到
$$
\sum_n(1-bL_n(v))F_n(v),
$$
$S$ 除以 $H$ 后读到
$$
\sum_n n(-a+cL_n(v))F_n(v),
$$
$Q_j$ 除以 $\rho\lambda^{2j+1}$ 后读到
$$
\sum_n n^{-(2j+1)}(-a+cL_n(v))F_n(v).
$$
沿 $v$ 轴以宽度 $k\ge H$ 作 $P$ 读出，分别给出 $M_0,-aM_1,-a M_{-2j-1}$，新增偏差为 $O(k^2)$。这里第二个 $P$ 也按 $\rho/k$ 重新构造。以 $s$ 表示首轴除数，三个误差项为
$$
C\left(\frac{H^2}{s}+k^2+\frac{\epsilon}{s\sqrt{Hk}}\right).
\tag{9}
$$
最后一项来自像素 $\ell^2$ 对偶范数，每轴的周期化测试涉及 $O(1/H)$ 或 $O(1/k)$ 个有界系数。平移副本无需彼此独立。两轴积分按真实 $Y$ 的周期延拓。公共小区外的尾部必须另行控制。若在外轴远处，内层没有可用的局部展开，不能简单把外层的 $O(k^N)$ 除以很小的 $s$。

**局部化细节。** 为避免把外部尖点带入小除数，在用 (9) 前先把 $Y$ 乘上一个固定光滑截断 $\chi(u)\chi(v)$，支撑严格在公共小方块，等于 1 于原点邻域。这样两轴展开全域有效，等效将截断吸收进 $X_n$，二阶导数仍有界。测试变换支撑通过增大 $C_0$ 留在半窗内。对乘积积分实际只用窗内的系数。忽略窗外的误差由截断的 Fourier 系数快速衰减与 $\|Y\|_2\le C$ 给出，除以前为任意 $O(R^{-N})$，除以 $s$ 后小于 $C H^2/s$。无限窗无需此截尾。该做法不要求实际频率数据在小区外光滑。

取 $k$ 为 $H$ 和 $(\epsilon/(s\sqrt H))^{2/5}$ 的较大者。若已到固定小常数量级，直接用目标有界即可。得到负次矩的误差 $O(D_j)$，$M_0,M_1$ 代价不超过 $O(D_1)$。

另一种读法用首轴 $S$，第二轴也用 $S$ 再除以其宽度。它给 $c M_2$。以首轴宽度 $H'$、第二轴 $k$，误差为
$$
O(H'/k+k+\epsilon(H'k)^{-3/2}).
$$
取 $H'=C_0\max(h,\epsilon^{4/11})$、$k=\sqrt{H'}$ 得 $O(C)$。这里沿两轴都消去了整个过渡轮廓，故无额外的 $\rho/k$ 偏差。截断方式同上。

最后总是取 $0,1,-1,-3$ 四个指数，对第五个在 $2,-5$ 中选择代价较低者。五个不同实幂在五个正节点上线性独立。将节点取对数后，指数函数和先除最低指数，再求导并用 Rolle 定理归纳即可。两个固定矩阵都可逆，常数允许包含它们的条件数。得 (4) 上界。此处没有宣称负次矩在五个靠近的标签上数值条件良好。

## 4　有限窗口中，一条窄带能有多难看见？

以下均构造实带符号场景差，按预算同比缩小后分正负部分。$\mathcal W_2$ 记变换对应密度的带权全变差，见上一篇 §4。所有构造支撑在共同小方块内，不借助未测的高频折叠。先处理 $\rho\le h=1/R$。记
$$
J_j=\max\left(h^2/s_j,\ (\epsilon/(s_j\sqrt h))^{4/5}\right)=D_j .
$$

**窄条引理。** 在长宽 $O(\rho)\times O(K)$ 的矩形，$h\le K\le1$，考虑
$$
f(u,v)=A\,D(u,v)\rho\sum_n \phi(nu/\rho)b_n(v),
\qquad
\sum_n n^{-2i-1} b_n(v)=0\quad(0\le i<j),
\tag{10}
$$
$j=0,1,2$，$b_n$ 支撑在 $|v|\le C K$，$\|b_n\|_\infty\le C$、$\|b_n'\|_\infty\le C/K$。$A$ 为幅度。则
* 窗内像素的 $\ell^2$ 范数至多 $C A s_j\sqrt{hK}$。
* 若从任意固定一带减去一个光滑到所需阶数的局部频率补偿，可把窗内该项全部消去。场景代价 $\mathcal W_2$ 至多 $C A s_j/h^2$，零频改变量至多 $C A s_j$。该结论也可用于两轴交换以及有限个同尺度项。

**证明。** 首先只在 $u$ 上取第 $l$ 个整数系数，$|l|\le C'/h$。由 (10)，对 $D(u,v)e^{-2\pi i l u}$ 作 $2j-1$ 阶 Taylor 截断时，奇次项由偶性消失，偶次全由 (10) 消失。余项积分至多 $C A\rho^2(\rho/h)^{2j}=C A h s_j$。$j=0$ 直接估计。对 $v$ 用 Parseval，再对 $O(1/h)$ 个系数求平方和即得第一项。

第二项使用[上一篇 §5.1](2026-12-17-rectangular-edges.md)的有限矩匹配引理，但须加强其中输入的估计，不能直接把 $\rho$ 当成 $h$。仍取 $Q=D P_{11}/N_\rho$，其在固定小块上一致接近 1，逐轴各一次的导数与混合导数统一有界，故 (24) 的压缩及换回坐标估计都一致。将上一篇 (24) 右侧的**已投影输入**
$$
P_R\{w^{-1}\mathcal E[J(f\circ T_2)]\}
$$
先只沿第一轴取角 Fourier 系数。原点附近角映射及逆映射光滑；另一原点副本取对应反射，权重在支撑处远离退化端点。每项换回 $u$ 后，(10) 乘上光滑权与 $e^{-i l T^{-1}(u)}$ 或其反射，$2j$ 阶导数至多 $C h^{-2j}$。奇偶分解等价于有限次反射的和，矩消去不变。故每个系数仍至多 $C A h s_j$，对另一轴求一次导数至多多付 $C/K$。导数前的系数在另一轴上支撑总长 $O(K)$。第二轴再投影只减小 $L^2$ 范数及其导数范数。沿第一轴用 Parseval 后，恰得上一篇 (22) 的四个界，取 $s=h,t=K,M=C A s_j$。沿用该引理 (24) 的吸收、换元与加权 Cauchy–Schwarz 得结论。补偿可取 Hermitian 对称。$\square$

这里及下文均可将少量补偿加到第 11 带；为避免目标差被补偿消掉，选择非零质量差的其它坐标来比较。实际需要的只是五维向量范数。

### 4.1　第一个不可省的代价 $D_1$

取固定非零实向量 $w$ 消去标签幂次 $0,1,2,-1$。由不同幂次在任意四个正节点上独立，所有坐标非零。取光滑偶截断 $\chi$，原点附近为 1，支撑在固定小区。令
$$
\Delta X_n=w_n\,\chi(u/K)\chi(v/K).
\tag{11}
$$
不计最后的共同缩放，场景代价 $O(K^{-2})$。代入 (1)，硬边部分全消失。第一轴窄条的系数为 $w_n(-a+cn|v|)\chi(v/K)$，满足 (10) 中的 $j=1$，因为 $M_{-1}=M_0=0$。第二轴同理。这里要求 $\chi(u/K)=1$ 在 $|u|\le\rho/9$ 上，必要时取 $K$ 至少为 $h$ 的固定大倍数。双窄条乘积另处于 $\rho\times\rho$ 小方块，幅度 $O(\rho^2)$，逐轴 Fourier 系数至多 $C\rho^4$。窗内范数至多 $C\rho^4/h\le C s_1\sqrt{hK}$。同样的角投影输入在两轴各截 $O(1/h)$ 项，给上一篇 (22) 中 $s=t=h$、$M=C\rho^4/h^2\le C s_1$，故精确补偿同样可做。

若 $D_1$ 由窗口项控制，取 $K$ 固定，精确补偿并按小常数乘 $\min(1,h^2/s_1)$ 缩小。若由噪声项控制，取 $K$ 为 $\sqrt{\min(1,D_1)}$ 的固定小倍数，按同样的 $K^2$ 阶缩小，不补偿。因 $D_1\ge h$，可令 $K\gg h$。窗内数据差至多 $C K^2 s_1\sqrt{hK}\le C'\epsilon$。两者都得所需下界。

若 $h=\rho$ 且窗口大于 $1/\rho$，不需要有限矩匹配。窄条在全频图的 $L^2$ 范数为 $O(\rho\sqrt{\rho K})$，仍给噪声下界。对无噪项，取 $K$ 固定，直接用 (11) 的残差除以非零单带传递，在整个小区内补偿。单条窄带沿细方向宽 $\rho$、幅度 $O(\rho)$，另一轴的 $|v|$ 在原点附近由光滑 $L_n(v)$ 截平。按另一轴二进分割，常数部分先单独保留，变化部分在尺度 $s\ge\rho$ 上为 $O(s)$，缩放导数同阶；$s\le\rho$ 合并为一块。分母的倒数也可拆成 $v=0$ 的值与 $O(s)$ 变化。由上一篇的矩形缩放估计，总 $\mathcal W_2$ 代价为 $O(1/\rho)$。双窄条更小。故可缩放到 $\rho$ 阶，得 (5) 的匹配下界。

## 5　角点与软边能否互相救回最后一个方向？

只剩 $\rho\le h=1/R$，且
$$
r=\min(C,D_2)\ge D_1
$$
的情形。需同一对场景同时掩盖两种读法。以下默认 $r$ 充分小，大常数区间可通过缩小所考虑的 $\epsilon,\rho_0,1/R$ 保证，因为 $r\le C$。令
$$
k=\max(r,\sqrt h),\qquad t=k^2,\qquad K=\sqrt r .
$$
则 $h\le t\ll k\le K$，最后一步因 $r\ge D_1\ge h$ 成立。取 $w$ 消去 $0,1,-1,-3$，并归一使 $\sum n^2 w_n=1$。各坐标都非零。令 $\chi_s=\chi(u/s)\chi(v/s)$，其中 $\chi$ 在零点附近为 1，支撑在 $[-1,1]$。以下用光滑频率差，先不计最后的共同缩放。

### 5.1　外圈同时消去四个约束

起始取 $w\chi_K$，代价 $O(K^{-2})$。将 $\chi_K-\chi_k$ 的环分成两类锥区。在 $|v|\gtrsim |u|$ 上，用依赖 $y=|v|$ 的向量 $W(y)$ 替换 $w$，使如下五行与它的内积依次为 $0,0,0,0,1$，
$$
1-bny,\qquad
n(-a+cny),\qquad
n^{-1}(-a+cny),\qquad
n^{-3}(-a+cny),\qquad n^2 .
\tag{12}
$$
在 $y=0$ 可逆，所以 $W(0)=w$，$W(y)-w=O(y)$ 并解析。前两行消去硬边贡献的常数与 $|u|$ 项。后两条负幂行消去窄条前两个偶矩。另一个锥区交换坐标及 $a,b$，用平滑角向单位分解，使每条轴附近只有相应一类锥区。在二进半径 $s$ 上，改变量的缩放导数为 $O(s)$，故代价至多 $C\sum_{s\gtrsim k}s^{-1}\le C'/k$。

在第一轴窄带 $|u|\le\rho/9$ 内，外圈非零时 $|v|\gtrsim k\gg\rho$，$\chi_K-\chi_k$ 只依赖 $v$。故 (12) 确实使窄条在 (10) 中达到 $j=2$。沿切向的系数支撑到 $K$，有一个细节需要处理。$\chi_K-\chi_k$ 的导数可为 $O(1/k)$，未必是 $O(1/K)$。将该窄条拆成两条，用**同一个** $W(|v|)$ 各乘 $\chi(v/K)$ 和 $-\chi(v/k)$，分别适用引理。它们在内圈相消，拆分不改变实际响应。第二轴同理。外圈无双窄条乘积。于是外圈剩余项满足
$$
\text{窗内范数}\ \le C' s_2\sqrt{hK},\qquad
\text{或精确补偿代价}\ \le C's_2/h^2.
$$
若 $D_2=h^2/s_2$ 则补偿代价至多 $C'/r$。若 $D_2$ 由噪声项控制，缩放 $r$ 后范数至多 $C' r^{5/4}s_2\sqrt h\le C'\epsilon$。两种选择与内圈处理独立。

### 5.2　内圈同时处理硬角和过渡区

内圈 $w\chi_k$ 的硬边响应为 $c|uv|\chi_k$。用第 11 带加入[上一篇 (20)](2026-12-17-rectangular-edges.md) 的修正，内截止宽度取 $t$、外尺度取 $k$，分母使用第 11 带硬边表达式。令绝对值截断在 $|u|\le t$ 或 $|v|\le t$ 时为零，因此修正的全部支撑在两个过渡区之外。其 $\mathcal W_2$ 代价至多 $C k/t=C/k$。硬边残差只在 $O(t)\times O(k)$ 的横竖窄带，幅度 $O(tk)$，满足上一篇 (22)。若 $k=\sqrt h$，则 $t=h$，有限矩匹配引理可精确补偿，代价 $O(k/h)=O(1/k)$。若 $k=r>\sqrt h$，用全频范数 $O((tk)^{3/2})$，乘 $r$ 后为 $O(r^{11/2})=O(\epsilon)$，因为此时 $r\le C=\epsilon^{2/11}$。

还须处理内圈的软边贡献。在第一轴窄条内拆为
$$
\rho\sum_n w_n\phi(nu/\rho)
\big[-a+cn|v|\big]\chi(v/k)
$$
以及另计的双窄条项。常数部分满足 $j=2$ 的窄条引理，归入 §5.1 的同类预算。余下部分的物理幅度为 $O(\rho k)$，切向尺度 $k$，法向尺度 $\rho$。若 $k=r>\sqrt h$，其全频范数至多 $C'(\rho k)^{3/2}\le C'(tk)^{3/2}$，同硬边残差处理。若 $k=\sqrt h$，对余下部分用 (10) 的 $j=0,A=k$，补偿代价 $O(k s_0/h^2)\le O(k/h)$。双窄条在前者全频范数为 $O(\rho^3)$，后者按 §4.1 的双窄条估计，补偿代价 $O(\rho^4/h^4)=O(1)$。所有补偿都能只改第 11 带。

综上，未缩放的总预算 $O(1/r)$。除第 11 带外，其余坐标的零频保持 $w_n$，因为所有外环和硬角修正都在原点为零。按充分小常数乘 $r$ 缩放，取正负部分，两套非负场景满足 (2)，窗内数据差至多 $2\epsilon$，目标相隔至少常数乘 $r$。这证明了 $\min(C,D_2)$ 的下界，结合 §4 得 (4)。$\square$

## 6　未知过渡宽度将怎样进入共同标定？

下面只改变一个条件。过渡的形状 $g$ 和几何 $a,b,c$ 已知，所有谱线和单位点参照共享同一个未知宽度 $\rho$。实验中的照度和暗场误差若不满足这里的归一及噪声条件，不能直接使用下述精度。

在单色 $n_0$ 参照图上，避开两轴但仍在共同方块内，有 $P_{n_0}=H_0(n_0u,n_0v)$，只剩归一量 $1/N_\rho$ 随宽度变动。由于 $N'_0=-(a+b)f(0)\ne0$，这个标量在零附近有 Lipschitz 逆。并且参照**整幅图**对 $\rho$ 在零点右侧具有 $L^2$ 非零导数。证明是硬边自相关全域分片双线性、紧支撑且 Lipschitz。平滑导数可写成平移后梯度与位移向量的平均。离开节点线时，导数在 $\rho\downarrow0$ 趋于零，因为平滑位移均值为零。导数全域一致有界，故未归一化项的导数在 $L^2$ 趋零。像素平均及有限折叠不改变这一结论。归一项留下非零导数。于是有一个固定像素的导数在充分小宽度内与零有固定距离，参照窗足够大后，宽度的最坏估计误差至多 $C\epsilon_c$。反向参照图在全数组中 Lipschitz，所以局部区间内宽度精度一般不能优于 $\epsilon_c$，还须截在区间长度内。

**一个保守界与一个更好的界。** 假定先验给定名义宽度 $\rho_*$，真值在 $[\rho_*,2\rho_*]$，$R\gtrsim1/\rho_*$。若把标定误差当作一般图像噪声，(5) 会把 $\epsilon_y$ 置换成 $\epsilon_y+C\epsilon_c$。实际上可以直接把前向变化代入测试。$\partial_\rho P_n$ 在固定小方块内一致有界，归一及乘子导数也有界。按估计宽度 $\widehat\rho$ 构造 §3.1 的三个 $Q_j$ 读数，取 $H$ 为固定大常数乘 $\rho_*$，无须使用角点备选项。测试在积分变量中 $L^1$ 一致有界，除数至少常数乘 $\rho_*$。因此有
$$
\mathcal R_{\rm joint}\ \le C\min\left(1,
\rho_*+(\epsilon_y/\rho_*^{3/2})^{4/5}
+\epsilon_c/\rho_*\right).
\tag{13}
$$
在只取有限窗口时，截断的误差按 §3.2 处理。这个界是充分保证，尚未证明最后一项是必要代价。它说明共同结构中的一维宽度扰动与遍布图像的同范数对抗误差不能直接互换。例如希望在 $\epsilon_y\lesssim\rho_*^{11/4}$ 时保住 $O(\rho_*)$ 的精度，$\epsilon_c=O(\rho_*^2)$ 已足够。若同时有场景阶段宽度漂移，则标定本身未覆盖该差值。

### 6.1　进一步消去宽度，场景本身能否代替该项标定？

**定理 2。** 在上面的 $[\rho_*,2\rho_*]$ 分支，设 $R\ge C_0/\rho_*$，其中 $C_0$ 为足够大固定常数。所有带的幅度都可以为零，未设最小照度。若几何、过渡形状以及有效增益约定已知，**不知道宽度且完全不给参照图**，五带总量的最坏误差仍满足
$$
\boxed{\quad
\mathcal R_{\rm blind}\asymp\min\{1,\ \max(\rho_*,(\epsilon_y/\rho_*^{3/2})^{4/5})\} .
\quad}
\tag{14}
$$
因此 (13) 中的标定项可以从本目标的最优最坏界删除。定理没有给出任意暗场景上宽度本身的统一精度。若场景全黑，宽度当然可以完全不可读。

**证明。** 令 $\tau=\rho/\rho_*\in[1,2]$，把归一量先合并到光量中，$z_n=m_n/N_\rho$。先考虑一维轮廓
$$
F_{\tau,z}(s)=\sum_n z_n\tau f(ns/\tau),\qquad
M=\sum_n z_n .
$$
保留 $M$ 以及 $F_{\tau,z}$ 对实偶、带限 Schwartz 零均值测试的所有积分。也就是说轮廓先只知道到一个加法常数。两个轮廓若仅相差常数，在 $|s|>2/9$ 处都是某个斜率乘 $|s|$，因此两个斜率相同且常数为零。原点值恰为 $\tau f(0) M$。若 $M>0$，故 $\tau$ 相同。再由 (8) 中的窄条偶矩，取 $j=0,\ldots,4$ 可知 $z$ 相同。若 $M=0$，非负性强制 $z=0$。即使某几条线不发光也不改变结论。零均值带限测试足以检测所有非常数的偶轮廓差，这是因为其在零均值偶 Schwartz 测试中稠密。

**只用六个轮廓测试。** 令 $b_0=1/4$，记 $\delta_s^+$ 为在 $\pm s$ 各取一半的评价。对任意支撑于 $[-b_0,b_0]$ 的偶测度 $\lambda$，取
$$
\lambda^\circ=\lambda-A\delta_{b_0}^+-B\delta_{2b_0}^+,\qquad
A+B=\int d\lambda,\quad b_0(A+2B)=\int |s|\,d\lambda .
$$
它消去常数和 $|s|$。先取 $\lambda=\delta_0$，再取五次 $\lambda=s^{2j}\mathbf1_{[-b_0,b_0]}ds$，$0\le j\le4$。由于补偿点都在过渡区外，所得六个读数精确为
$$
\tau f(0) M,\qquad
\tau^{2j+2}\!\left(\int y^{2j}\phi(y)\,dy\right)
\sum_n z_n n^{-(2j+1)} .
\tag{15}
$$
令 $d=\|z-z'\|_2+\min(M,M')|\tau-\tau'|$。总量与首个读数之差直接控制第二项。五个偶矩读数去掉 $\tau$ 的变化时也只需这一项，因为可把变化因子放在较小质量一边。五个非零矩常数与固定 Vandermonde 逆给出 $d$ 的统一上界，为七个读数差的欧氏范数乘常数。此界无须除以暗场景的光量。

点值还不能直接拿来做带噪测量。把六个 $\lambda^\circ$ 分别与同一个单位积分的实偶带限 Schwartz 核 $\Lambda w(\Lambda s)$ 卷积。两轮廓差的全域 Lipschitz 常数至多 $C d$。这是因为对 $s$ 求导后是 $n f'(ns/\tau)$ 的加权和，继续对 $\tau$ 求导所得函数在过渡区外为零且有界。故两世界的读数差在平滑前后至多变化 $C'd/\Lambda$。固定足够大的 $\Lambda$ 就保留原下界的一半。六个测试现在都是零均值带限 Schwartz 函数，无需知道真实 $\tau$。这些证明常数可能很大，特别是五个标签靠近时。

**从场景取这些读数。** 在 $u=\rho_* s$ 方向使用任一选定的零均值测试，沿 $v=k t$ 取实偶带限 Schwartz 平均，要求常数矩为 1、$|t|$ 矩为 0。不需要该平均依赖真宽度。先沿第一轴，(1) 中与 $u$ 无关的常数部分消失，一次场景项因偶性消失。除以 $-a\rho_*$ 后，余项 $O(\rho_*)$。外轴得到每带的 $F_{\tau,z}$ 贡献乘上经平均的空间变化与 $1-(c/a)L_n(v)$。$n|v|$ 的首项被平均消去，光滑余量 $O(k^2)$，未消去的 $\rho\phi(nv/\rho)$ 为 $O(\rho_*)$。合起来恰以
$$
O\!\left(\rho_*+k^2+\frac{\epsilon_y}{\rho_*^{3/2}\sqrt k}\right)
$$
精度得到每个轮廓积分。用相同两轴宽度、普通偶平均代替首轴零均值测试且不作小除法，得到 $M$ 的同阶或更好精度。局部化与频率截尾如 §3.2，$C_0$ 覆盖选中的有限测试即可。

取 $k=\max(\rho_*,(\epsilon_y/\rho_*^{3/2})^{2/5})$，若其不小则用质量上界。将有限读数在参数紧集上作最小残差匹配，由刚证的割线界，$d$ 受同阶控制。最后 $m=N_{\tau\rho_*} z$，因 $N$ 有界且 Lipschitz，质量向量差至多常数乘 $d$，即使一组质量为零也成立。下界固定一个宽度用定理 1。$\square$

这个结论不要求将所有标定误差归给场景。它依赖已知 $f$、正确的波长相对尺度、同一宽度和共同光量归一。上一篇 (28) 的角点权重扰动会在这类光量目标上与场景严格混淆。此处仅改变已知形状的共同宽度，轮廓加总量却能消去该自由度。窗口未分辨宽度、各带有不同未知形状、参考光谱有未知线宽时没有上述盲读出保证。

## 7　数值与精确检查，包含一次误差回升

下列 Python 3.13.5、NumPy 2.5.4 复算使用明确的 $g(x)\propto \exp[-1/(1-4x^2)]\mathbf1_{|x|<1/2}$。只做合成积分，未重算设备原始帧或访问保留数据。

* 对 §§4–5 两个消去向量用有理数余子式求解。对任意 $y\ge0$，$\phi(y)=2\mathbb E[(W-y)_+]$。积分交换给
$$
\int y^{2j}\phi(y)\,dy=\frac{\mathbb E W^{2j+2}}{(j+1)(2j+1)} .
$$
用 64、96、128 点 Gauss 积分分别从两边算，五个矩最大相对差低于 $2\times10^{-14}$。将 $\lambda$ 从 $1/2$ 减到 $1/4$，两条带符号窄带的单个余弦系数测得幂次约 3.994、5.997，检查的是 (10) 中的消去，不能替代最坏误差证明。
* 用 $\tau=1.67$，$z=(0.25,0,0.55,0.2,0)$，从未平滑的轮廓积分 (15) 回读。这是理想轮廓的代数对照，五维欧氏误差在三组积分中均低于 $2\times10^{-8}$。已按 11 的幂对行缩放的矩阵条件数仍约 $2.97\times10^4$。
* 另取单个单位方孔 $a=b=c=1$，点采样，五带的**质量**取上面 $z$ 的数值。每个带光的组分由横轴上两个反向等亮点构成。实际变换含有各自不同的余弦。取 $v=0$，$u=\rho_*s$，$s$ 在 $[0,1/2]$ 等距取 201 点。令 $\Delta(s)=(Y(0)-Y(\rho_*s,0))/\rho_*$。在用总量近似各变换时，$r=(\Delta(1/2)-2\Delta(1/4))/Y(0)$ 等于 $\tau f(0)/(1-\rho_*\tau f(0))$。先反解宽度比例，再连同总量对整条剖面最小二乘。这个检查使用连续频率点值，**没有实现定理 2 的有限窗口测试**。设计矩阵条件数约 $1.11\times10^6$。以下不截断负数、不使用变换的真实空间位置做纠偏。

| $\rho_*$ | 宽度比例估计 | 光量向量欧氏误差 |
|---:|---:|---:|
| $10^{-3}$ | 1.6700590 | $8.08\times10^{-2}$ |
| $10^{-4}$ | 1.6700059 | $8.16\times10^{-3}$ |
| $10^{-5}$ | 1.6700006 | $8.16\times10^{-4}$ |
| $10^{-6}$ | 1.67000006 | $8.23\times10^{-5}$ |
| $10^{-7}$ | 1.670000007 | $1.52\times10^{-5}$ |
| $10^{-8}$ | 1.670000035 | $3.48\times10^{-5}$ |

最后一级回升与先相减、再除小量以及病态矩阵放大的机制相容，未逐项确定误差来源。该浮点结果可随数值库而变。数学界的常数没有在 Axon 20 上核定。没有实机操作、形式化证明、完整先验验收或首创性声明。瞳面过渡与通常的[光瞳渐晕和变迹讨论](https://djvu.online/file/ej4aFH0hNKFsF)有背景联系，以上各误差阶均由本文的具体模型推导。

```python
import numpy as np
from numpy.polynomial.legendre import leggauss
from numpy.linalg import solve,norm,cond
from fractions import Fraction as F
from itertools import permutations
from math import prod
n=np.arange(9.,14)
def determinant(A):
    return sum((-1)**sum(a>b for i,a in enumerate(p) for b in p[i+1:])
               *prod(A[i][k] for i,k in enumerate(p))
               for p in permutations(range(len(A))))
def certificate(rows):
    A=[[F(k)**j for k in range(9,14)] for j in rows]
    w=[(-1)**i*determinant([r[:i]+r[i+1:] for r in A]) for i in range(5)]
    assert all(w) and all(sum(a*b for a,b in zip(row,w))==0 for row in A)
    return np.array([float(a/max(map(abs,w))) for a in w])
w1=certificate([0,1,2,-1])
w2=certificate([0,1,-1,-3])
assert abs(w1@n**(-3))>1.e-10 and abs(w2@n**(-5))>1.e-12
def bump(x):
    y=np.zeros_like(x)
    ok=abs(x)<.5
    y[ok]=np.exp(-1/(1-4*x[ok]**2))
    return y
# Density of W on 0..1, integrated without a grid convolution.
def quad(N):
    x,w=leggauss(N)
    def density(t):
        m=.5*(1-t[...,None])
        u=m*x+.5*t[...,None]
        return m[...,0]*((bump(u)*bump(u-t[...,None]))@w)/(w@bump(x/2)/2)**2
    def phi(t):
        a=abs(t)
        d=.5*np.maximum(1-a,0)
        v=a[...,None]+d[...,None]*(x+1)
        return 2*d*(((v-a[...,None])*density(v))@w)
    y=(1+x)/2
    L=np.arange(5)
    direct=(y[None,:]**(2*L[:,None]))@(w*phi(y))
    via_w=((y[None,:]**(2*L[:,None]+2))@(w*density(y)))/((L+1)*(2*L+1))
    err=norm(direct/via_w-1,np.inf)
    print("edge moments",N,err)
    assert err<1.e-7
    tau=1.67
    z=np.array([.25,0,.55,.2,0])
    # Integrate the plateau-subtracted profile on subintervals at each endpoint.
    def profile(t):
        r=t[:,None]*n
        return (r+tau*phi(r/tau))@z
    slope=profile(np.array([.25]))[0]/.25
    f0=w@(y*density(y))
    t0=(profile(np.array([0.,.5]))@np.array([1.,1.])-2*.25*slope)/(z.sum()*f0)
    J=np.zeros(5)
    ends=np.r_[0.,tau/n[::-1],.25]
    for a,b in zip(ends[:-1],ends[1:]):
        t=a+(b-a)*y
        J+=(t[None,:]**(2*L[:,None]))@((b-a)*w*(profile(t)-slope*t))
    matrix=(11/n[None,:])**(2*L[:,None]+1)
    zhat=solve(matrix,J/via_w/t0**(2*L+2)*11.**(2*L+1))
    print("blind",N,t0,zhat,norm(zhat-z),cond(matrix))
    assert abs(t0-tau)<1.e-7
    assert norm(zhat-z)<1.e-4
    if N==96:
        # Fourier coefficient of the strip, computed by direct integration.
        for w0,j in ((w1,1),(w2,2)):
            def integral(lam):
                return lam**2*((w0/n)@(np.cos(2*np.pi*lam*y/n[:,None])@(w*phi(y))))
            vals=[integral(v) for v in [1.,.5,.25]]
            print("powers",j,vals,np.log2(abs(vals[1]/vals[2])))
            assert abs(np.log2(abs(vals[1]/vals[2]))-2*j-2)<.1
    if N==96:
        # Square, along the axis v=0. Independent even two-spot scenes.
        # The data given here are samples of the continuous Y, not RAW pixels.
        xloc=np.array([.04,.16,.07,.11,.03])
        pts=np.linspace(0,.5,201)
        def design(t):
            nz=pts[:,None]*n
            return nz+t*phi(nz/t)-t*f0
        true=design(tau)
        print("condition with total",cond(np.vstack([true,np.ones(5)])))
        for width in (1.e-3,1.e-4,1.e-5,1.e-6,1.e-7,1.e-8):
            Y=((1-width*true/(1-width*tau*f0))
               *np.cos(2*np.pi*width*pts[:,None]*xloc))@z
            delta=(Y[0]-Y)/width
            ratio=(delta[-1]-2*delta[100])/Y[0]
            th=ratio/(f0*(1+width*ratio))
            fit=np.vstack([design(th)/(1-width*th*f0),np.ones(5)])
            xhat=np.linalg.lstsq(fit,np.r_[delta,Y[0]],rcond=None)[0]
            print("axis",width,th,norm(xhat-z))
for N in (64,96,128):quad(N)
```

## 8　真正按有限像素读数求和，及一次物理上不可能的低误差拟合

以下是另一个可直接在像素坐标计算的例子。它与定理 2 共享软边方孔模型，解码用远处的一组加权和，未把它等同于定理 2 的六个测试。取 §7 单位方孔、点采样，记 $G=|\widehat g|^2$。一维核由瞳卷积精确给出
$$
K_n(q)=\frac{\operatorname{sinc}^2(q/n)G(\rho q/n)}
{n(1-\rho f(0))},\qquad \operatorname{sinc}(t)=\frac{\sin\pi t}{\pi t}.
$$
二维核为两轴乘积。取 $\rho=\tau\rho_*$，$\tau=1.67$，有效光量 $(0.25,0,0.55,0.2,0)$。各带用两个不等位置的等亮点，位置见代码。位置倍率 1 为主试验，倍率 4 主动扩大位置偏差，只作压力测试，不要求仍满足单位矩预算。

半宽 $R=64/\rho_*$。取 $w(t)=(1-t^2)_+^6$，$V(t)=(1+13t^2)w(t)$，$h=\sqrt{\rho_*}/8$。第一个读数按 $V(hi)V(hj)$ 对像素求和。其它 64 个读数先沿纵轴按 $V(hj)$ 求和，再对横轴 $\pm i$ 取平均，$i>0$，按下式加权求和
$$
2\pi^2\rho_*\,i^2 w(2(\rho_* i-l)-1),\qquad l=0,\ldots,63 .
$$
全程利用可分性进行一维求和，等价于在有限二维像素阵列上的读数。三个解码器都先对试探宽度拟合线性系数，再按未加权残差选择宽度。没有给拟合器点源位置，未作非负截断。

* 0 将各带图当成原点点源的响应，并对右侧振荡取均值、将横向和换成积分。它丢掉的是 $2\sin^2(\pi i/n)=1-\cos(2\pi i/n)$ 中的余弦。
* 1 保持原点点源假设，在每个整数像素按实际位置精确求和（响应函数仍用数值积分和插值）。
* 2 让上式常数与余弦分别有自由系数。这种扩充来自真实的相移，若横向点源偏移为 $x$，对 $\pm i$ 求平均时只在振荡相位中保留 $x$，得到 $1-\cos(2\pi i/n)\cos(2\pi x/n)$。它忽略了其余因子的位移，且没有强制系数兼容。

| $R$ | 0 的质量误差 | 1 的质量误差 | 2 的质量误差 | 2 的余弦系数范数 |
|---:|---:|---:|---:|---:|
| 1024 | 4.354 | 0.01957 | 0.09315 | 0.619 |
| 2048 | 2.035 | 0.01107 | 0.02968 | 0.624 |
| 4096 | 0.04347 | 0.02133 | 0.00574 | 6.55 |
| 8192 | 0.00740 | 0.00740 | 0.000539 | 139.42 |

这些是倍率 1 的五维绝对欧氏误差。不同的行同时改变窗口和过渡宽度，不能解读为同相机扩大窗口的因果实验。$R=1024$ 时，真宽度下矩阵条件数从 0 的约 3614 变为 1 的约 36。到 $R=8192$ 时两者都约 3615，2 则约 $1.98\times10^8$。若余弦系数真是各带质量加权的 $\cos(2\pi x/n)$ 积分，向量范数不可能超过质量之和 1。因此最后两行中 2 的低误差没有相应的物理解释。将位置倍率改成 4 时，$R=2048$ 下 1 的误差从 0.01107 增大到 0.20069。单靠正确离散求和仍然不能处理未知位置。

以下代码另需 SciPy 1.18.1，可单独运行。宽度搜索采用粗网格加局部求精，没有宣称得到全局极小。没有加入真实 RAW 或电子噪声。

```python
import numpy as np
from numpy.polynomial.legendre import leggauss
from scipy.interpolate import CubicSpline
from scipy.optimize import minimize_scalar
n=np.arange(9.,14.)
z=np.array([.25,0,.55,.2,0])
tau=1.67
u,w=leggauss(120)
wt=w*np.exp(-1/(1-u*u))
wt/=wt.sum()
grid=np.linspace(0,16,32001)
G=CubicSpline(grid,(np.cos(np.pi*grid[:,None]*u)@wt)**2)
# Integrate on x>y to avoid the cusp of |x-y|.
x=u/2
y=-.5+(x[:,None]+.5)*(1+u)/2
fy=np.exp(-1/(1-4*y*y))
f0=2*(wt@(((x[:,None]-y)*fy*(x[:,None]+.5))@w))/(w@np.exp(-1/(1-u*u)))
def smooth(x):
    return np.maximum(0,1-x*x)**6
def val(x):
    return (1+13*x*x)*smooth(x)
def psf(x,r,b):
    return np.sinc(x/b)**2*G(abs(x)*r/b)/b/(1-r*f0)
def observations(width,scale):
    r=tau*width
    h=width**.5/8
    axis=np.arange(-int(1/h),int(1/h)+1)
    q=np.arange(1,int(64/width)+1)
    t=width*q
    ix=np.minimum(63,t.astype(int))
    mass=0.
    bins=np.zeros(64)
    for j,b in enumerate(n):
        for x,y in [(j*.073+.05,.2*j-.35),(-.37+.02*j,.04*j)]:
            x*=scale
            y*=scale
            a=.5*z[j]*np.sum(val(h*axis)*psf(axis-y,r,b))
            mass+=a*np.sum(val(h*axis)*psf(axis-x,r,b))
            bins+=a*np.bincount(ix,weights=(psf(q-x,r,b)+psf(q+x,r,b))*.5*q*q*smooth(2*(t-ix)-1),minlength=64)
    return np.r_[mass,bins*(2*np.pi**2)*width]
xx,ww=leggauss(36)
s=np.arange(64)[:,None]+(xx+1)/2
def design(t,width,discrete):
    h=width**.5/8
    i=np.arange(-int(1/h),int(1/h)+1)
    c=val(h*i)@psf(i[:,None],t*width,n)
    if discrete==2:
        k=np.arange(1,int(64/width)+1)
        v=width*k
        ix=np.minimum(63,v.astype(int))
        u=smooth(2*(v-ix)-1)*width
        A=G(v[:,None]*t/n)*n*u[:,None]/(1-t*width*f0)
        Q=np.column_stack((A,-A*np.cos(2*np.pi*k[:,None]/n)))
        B=np.stack([np.bincount(ix,weights=j,minlength=64) for j in Q.T],axis=1)
        return np.vstack([np.r_[c*c,np.zeros(5)],B*np.tile(c,2)])
    if discrete:
        k=np.arange(1,int(64/width)+1)
        v=width*k
        ix=np.minimum(63,v.astype(int))
        r=t*width
        u=k*k*smooth(2*(v-ix)-1)*(2*np.pi**2*width)
        B=np.array([np.bincount(ix,weights=u*psf(k,r,b),minlength=64)
                    for b in n]).T
        return np.vstack([c*c,B*c])
    B=np.einsum('ijd,j->id',G(s[:,:,None]*t/n)*n,ww*smooth(xx)/2)
    return np.vstack([c*c,B*c/(1-t*width*f0)])
def fit(data,width,discrete):
    def score(t,details=False):
        B=design(t,width,discrete)
        c=np.linalg.lstsq(B,data,rcond=None)[0]
        return c if details else np.linalg.norm(B@c-data)
    ts=np.linspace(1,2,101)
    j=np.argmin([score(t) for t in ts])
    est=minimize_scalar(score,bounds=(ts[max(j-1,0)],ts[min(j+1,100)]),
                        method='bounded',options={'xatol':1.e-13}).x
    return est,score(est,True)
for width in (1/16,1/32,1/64,1/128):
    for scale in (1.,4.):
        d=observations(width,scale)
        for model in (0,1,2):
            t,c=fit(d,width,model)
            print("pixel",int(64/width),scale,model,t,np.linalg.norm(c[:5]-z),
                  np.linalg.norm(c[5:]),np.linalg.cond(design(tau,width,model)))
```
