# 同一场景只有一种光谱，有限视窗仍能使它消失吗？

2026-12-17 · 条件数学结果与计算机辅助证明 · 无硬件操作

[第一篇](2026-12-17-reversed-image-quotient.md)曾允许各带图像独立变化，并考虑强度未知的反向次像。本篇把这两个条件同时拿掉。相机完全固定、所有标定相同、只有一次场景曝光。采用五条离散谱线，整幅场景各点的**光谱比例完全相同**。明暗图平滑，横纵两个边际分布都可以事先告诉解码器。仍有以下现象。

| 同一衍射图的中心读出 | 对同一场景族证明的结果 |
|---|---|
| 6 × 6 | 两幅场景严格同像，500 nm 光谱份额分别为 0.02 和 0.38 |
| 8 × 8 | 单一光谱参数在整个允许集上稳定可恢复，但任何统一仿射读出都失败 |
| 10 × 10 | 同一参数已有统一仿射读出 |

三行是同一个数学相机、同一副周期孔径、同一像素及滤色片阵列的嵌套裁剪。行数没有一般性的阈值意义。这是一个存在性例证，没有将理想孔径、谱响应、采样间距或场景族拟合到 Axon 20。最重要的区别是第二行和第三行之间改变的是解码方式，第一行和第二行之间改变的是信息本身。

## 1　把未知量减少到一个光谱参数

令 $x_b(\xi)=(s_b+t d_b)\rho(\xi)$，$\xi$ 是二维场景位置。谱份额非负，和为 1。$t$ 在有正长度的闭区间 $I$ 上变化。$\rho$ 可以描述均质表面在消色差的非均匀照明下产生的亮度，或各点光谱相同、辐亮度不同的自发光源。它不是逐波段的独立纹理。

设相机固定，非相干场景的期望读出满足

$$
y_p=\sum_b\int K_{pb}(\xi)(s_b+t d_b)\rho(\xi)\,d\xi
     =[(T+tD)\rho]_p .
$$

$K$ 可随视场、像素和波段改变，内部光场可包含相干交叉项。这里尚未假设平移、反向、鬼影、周期阵列或完整标定的可得性。讨论下界时甚至把准确的 $K$ 告诉解码器。所有同像对都共用同一 $K$，故任何只依赖该相机和固定标定管线的标定记录也相同。无噪结果讨论均值，同均值只在噪声律也相同的前提下才推出同分布。

**精确的成对恒等式。** 取两场景 $(t\pm a,\rho\pm v)$，则

$$
\tfrac12(y_+-y_-)=(T+tD)v+aD\rho .
$$

二次项完全相消。只要两端合法，这一式子就是严格等像的充要条件，不需要以一阶近似替代真实前向过程。即使每次测量还允许范数不超过 $\epsilon$ 的任意加性误差，两者能共用一次观测也恰好等价于右侧范数不超过 $\epsilon$。取两幅无噪读出的中点即可。

## 2　全局稳定性可以在每个单独的光谱上检验

令 $\rho$ 的允许集为有限维紧凸集 $\mathcal P$，其仿射包是 $\rho_0+\operatorname{im}B$。写 $F=TB,\ H=DB,\ K_t=F+tH$，并令

$$
\beta=\inf_{t\ne t',\ \rho,\rho'\in\mathcal P}
\frac{\|y(t',\rho')-y(t,\rho)\|_\infty}{|t'-t|}.
$$

**定理 1。** 有精确公式

$$
\begin{aligned}
\beta
&=\inf_{t\in I}\min_{\rho\in\mathcal P}
\operatorname{dist}_\infty(D\rho,\operatorname{im}K_t)\\
&=\inf_{t\in I}\max_{\|w\|_1\le1,\ w K_t=0}
\min_{\rho\in\mathcal P} wD\rho .
\end{aligned}
$$

**证明。** 用一个端点的 $t$ 展开差，得到 $(T+tD)(\rho'-\rho)+(t'-t)D\rho'$。第一项在 $\operatorname{im}K_t$ 中，故商至少为右边的距离下界。反向固定 $t,\rho,v$，先取 $\rho$ 为相对内点。让 $t'=t+h,\ \rho'=\rho+hBv$，在区间端点用可行的单侧极限，商趋于 $\|D\rho+K_tv\|_\infty$。边界点可由相对内点逼近。对 $v$ 取下确界得到等号。第二式由商空间的对偶范数和有限维紧凸集上的双线性极小极大互换得到。等价地，把 $D\mathcal P$ 投到模掉 $\operatorname{im}K_t$ 的商空间，在它离原点最近的等距球处取分离超平面。若距离为零取 $w=0$。$\square$

$\beta>0$ 当且仅当光谱参数在观测像集上有全局 Lipschitz 逆。$\beta=0$ 本身不能证明有两个不同参数同像。若零距离在 $t$ 的内点和 $\mathcal P$ 的相对内点取到，则第 1 节的中心差直接给严格碰撞。

给定任意一族证书 $w(t)$，满足 $w(t)K_t=0$ 且 $\min_{\rho\in\mathcal P} w(t)D\rho>0$，可不求 $\rho$ 而解 $t$。对真实观测 $y=y(t_*,\rho_*)$ 有

$$
w(t)[y-(T+tD)\rho_0]=(t_*-t)w(t)D\rho_* .
$$

因此二分时只需检验左侧符号。无需假设该函数单调。含噪时若左侧绝对值小于等于 $\|w(t)\|_1\epsilon$，则参数误差至多 $2\|w(t)\|_1\epsilon/\min_\rho w(t)D\rho$。否则符号可靠。

## 3　同一周期孔径的三个有限窗口

以下是一副完全指定的理想数学相机。单位按光瞳相位无量纲化。它保留有限周期结构、波长相关的衍射、级次间交叉项、像素面积积分和交错的光谱响应。

### 光学和光谱

一维瞳面为 $[-1,-3/5]\cup[-1/5,1/5]\cup[3/5,1]$ 的指示函数。二维瞳面取两轴乘积，即 $3\times3$ 个等间隔方孔。设 $U,V$ 在一维开口上独立均匀分布，$\omega_b=600/\lambda_b$，波长以 nm 计。标量 Fraunhofer 模型的单轴强度为

$$
h_b(z)=\omega_b|\mathbb E\exp(i\omega_b zU)|^2
=\omega_b\mathbb E\cos(\omega_b z(U-V)).
$$

二维核为两轴乘积。这个表达式保留不同开口之间的干涉。前因子使不同波长的全轴积分相等，公共单位因子省略。可由变量代换直接验证。采用空间非相干场景、不同谱线强度相加、无噪线性探测和局部等晕成像，没有次像和标定误差。实际单色仪线宽、像差和 OLED 复透射未代入。

按 450、500、550、600、650 nm 排列，取

$$
s=\tfrac15\mathbf1,\quad d=(-56,106,-69,3,16)^\top/106,\quad
I=[-1/5,1/5].
$$

三种像素的相对增益为

$$
C=\begin{pmatrix}1&2&4&8&6\\2&6&8&4&1\\8&6&3&1&1\end{pmatrix}.
$$

可把公因子 8 归入电子增益。$\mathbf1^\top d=0,\ Cd=0$，故整个光谱族在无空间编码、等通量的三路积分下同色。这里特意消除了直接颜色差异。增益仅用于构造例子，不是手机的实测光谱响应。

### 几何和场景

中心窗口边长 $m=6,8,10$，像素索引为 $p,q=-m/2,\ldots,m/2-1$，中心坐标为 $(5/2)(p+1/2,q+1/2)$。每个像素对半宽 1 的正方形求均值。零起算的增益行号是 $((p+3)\bmod 2)+((q+3)\bmod 2)$。因此裁剪不改变任何已有像素的相位。

用 49 个非负亮斑表示 $\rho$。中心为 $(5/2)(i-3,j-3)$，$0\le i,j\le6$，单轴形状为归一化到积分 1 的 $(1-(x/2)^2)_+^4$，二维取乘积。亮斑在边界有三阶连续导数，相邻亮斑重叠。系数矩阵 $P\ge0$ 每行每列之和为 7，总量 49。因而两轴的整条边际曲线、质心及全部纯单轴矩都完全相同。取 $\rho_0$ 的系数全部为 1。以下把 $P$ 按行展平后直接用作 $\rho$ 的坐标。令

$$
J=\begin{pmatrix}I_6\\-\mathbf1_6^\top\end{pmatrix},\qquad B=J\otimes J .
$$

$B$ 的像是所有零行和、零列和的变化，左上角 $6\times6$ 可任取，其余由边际唯一确定。

令 $X$ 服从亮斑单轴密度，$Y$ 在 $[-1,1]$ 上均匀，二者独立。定义 $L_b(z)=\mathbb E h_b(z+X+Y)$。由偶性，单轴响应只需 $z=5(2k+1)/4,\ k=0,\ldots,7$。对像素 $(p,q)$ 和亮斑 $(i,j)$，第 $b$ 带矩阵元为

$$
C_{\mathrm{row},b}\, L_b((5/2)(p+1/2-i+3))\, L_b((5/2)(q+1/2-j+3)).
$$

按 $s$ 和 $d$ 分别加权即得 $T,D$。行数等于 $m^2$，列数始终为 49。上述公式给出精确实数算子，下面的结论针对它成立。

### 6 × 6　同一相机下的直接反例

附录证明 $F$ 可逆并且 $\|BF^{-1}D\rho_0\|_\infty<2.2$。令

$$
t_\pm=\pm0.18,\qquad \rho_\pm=\rho_0\mp0.18 BF^{-1}D\rho_0 .
$$

所有亮斑系数均在 $(0.604,1.396)$ 内。边际不变，两组光谱份额非负且各和为 1。代入第 1 节，两幅观测完全相等。500 nm 份额之差为 0.36，任意解码器的最坏绝对误差至少 0.18，即 18 个百分点。不存在通过改变同一设备的标定精度消除这对歧义的办法。改变读出或收缩场景类可以消除它。

### 8 × 8　统一线性读出失败，非线性解码成功

附录证明 $[F,H]$ 满行秩 64。若有 $wy+b=t$ 恒成立，在 $\rho_0$ 附近独立改变 36 个系数并让 $t$ 取两个不同值，必有 $wF=wH=0$。于是 $w=0$，矛盾。相同证明排除读出任意非恒定的纯光谱标量的仿射规则。

另一方面，对每个 $t\in I$，附录构造 $w(t)$ 使

$$
w(t)K_t=0,\quad \|w(t)\|_1<1.1,\quad
\min_{\rho\in\mathcal P}w(t)D\rho>0.09 .
$$

所以 $\beta\ge 0.09/1.1$，可按第 2 节直接求解。此处没有把“存在若干局部拟合”当作全域逆。另由 $K_t$ 有左逆，取得 $t$ 后连这 36 个自由度也可以还原。

### 10 × 10　可直接线性消元

附录证明 $[F,H,D\rho_0]$ 满列秩 73。取一个左逆的最后一行 $w$。因 $y-T\rho_0=Fv+tHv+tD\rho_0$，故 $w(y-T\rho_0)=t$。这里不需要把 $v$ 和 $tv$ 当作独立真实场景。只是扩大的线性系统已经足够解出目标。

## 4　主动破坏刚才的正面结果

把 49 个亮斑的固定形状作为物理事实会怎样？下述结论表明，这一选择直接决定了上面的可恢复性。

**定理 2（单块内部的补偿）。** 设图像平面是 $\mathbb R^2$，只有有限个读出。对某个光谱 $t_0$，记读出对共用亮度图的响应函数为 $k_p(\xi)=\sum_b(s_b+t_0 d_b)K_{pb}(\xi)$。若它们是实解析、可积且线性无关的函数，则在任意开矩形 $R$ 中，映射

$$
\phi\longmapsto
\left(\int k_p\,\partial_1\partial_2\phi\right)_p,\qquad
\phi\in C_c^\infty(R)
$$

满射到全部读出空间。因而在任何亮度有严格正余量的内部小块，可以只改动这块，同时保持横纵两条完整边际曲线，使邻近光谱给出与原场景严格相同的读出。

**证明。** 若有非零权重消去这些变化，则 $k=\sum_p w_p k_p$ 的混合偏导在矩形内为零。实解析延拓给出全平面为零。于是其连续傅里叶变换在两坐标轴外恒零，由连续性在轴上也为零。这与线性无关矛盾。每个扰动的两条边际都由分部积分严格为零。

选出与读出数相同的有限组扰动 $\psi_i$，使矩阵 $M(t_0)=[(T+t_0D)\psi_i]_i$ 可逆。由连续性，附近 $M(t)$ 也可逆。取

$$
\rho(t)=\rho(t_0)-(t-t_0)\sum_i \psi_i [M(t)^{-1}D\rho(t_0)]_i .
$$

直接代入，$y(t,\rho(t))=y(t_0,\rho(t_0))$。扰动在任意预先指定的有限阶 $C^k$ 范数下都趋零。只要取小到足够，非负性、局部正性和有严格余量的有限阶光滑度上限都可保留。没有要求归一化后各个光谱通道独立变化。$\square$

**去掉平移假设。** 这个证明不要求任何平移。一种产生解析性的条件是有限入口平面上的入射平面波相位为 $\exp(i\kappa_b u\cdot\xi)$，其中 $\xi$ 为横向方向余弦。设到读出 $p$ 内各探测模式的反向场为 $a_{pbj}(u)$，共同支撑有界，平方积分范数之和有限。则

$$
K_{pb}(\xi)=\sum_j\left|\int a_{pbj}(u)\exp(i\kappa_b u\cdot\xi)\,du\right|^2 .
$$

展开平方得到有限基线 $u-v$ 上的积分，系数绝对可积，故实解析。Plancherel 等式给出可积性。模式也可换成有同样界的连续积分。这允许任意固定的瞳后线性传播和同一探测模式内的相干干涉。不同像素无须互为平移。只需该延拓模型在改动的小块成立，未在物理视场外构造光源。若前置散射、角度权重、偏振、场景相干性或其它因素不能归入该表示，解析性须另证。**有限入口不保证行独立**，例如共址分光的测量可以对固定光谱成比例。

### 第 3 节同一副相机满足行独立

这一步只为具体算例验证定理 2 的假设。有限瞳的强度传递函数是瞳自相关的缩放，直接由 $U-V$ 的分布得到。每轴最远支撑为 $2\omega_b$，紧邻边缘内侧有开区间非零。像素方窗的变换只添离散零线。因此最短有效波长存在一个开频区，只有该带有响应。设若干读出加权为零，在此开区消去共同非零传递函数，得到

$$
\sum_p w_p C_{\mathrm{row}(p),b}\exp(-i p_{\mathrm{phys}}\cdot\nu)=0 .
$$

$p_{\mathrm{phys}}$ 为各不相同的二维像素中心。有限指数和在开集为零必恒零，像素增益均正，故各权重都为零。这个论证不要求所有波段的通带互不相交。对区间端点若有谱份额为零，只选当前最短非零带即可。

**直接后果。** 保留上述孔径、所有光谱参数、像素、裁剪和原边际，从中间的全 1 场景出发，只允许一个正亮斑内部有微小的零边际形状误差，8 × 8 及 10 × 10 都会重新出现严格同像对。如果在同一基准图周围允许任意小的此类扰动，对区间中每个 $t_0$ 都可作同样构造。任何对全族精确成立的纯光谱函数都在区间上局部常值，故全局常值。这里直接给出了邻近光谱的同像对，不仅是基于核空间链的限制。

甚至可以要求 49 个亮斑**共用一个未知形状**。固定各中心系数为 1，把同一 $\partial_1\partial_2\phi$ 平移后加到每个亮斑。定理中各响应函数随之替换为 49 个平移的和。其傅里叶变换只是再乘一个非零有限指数和，它不能抹去整个开频区，故满射结论仍成立。这样每个亮斑的两条边际也分别固定。

这个下界没有给出手机上的误差大小。满射的右逆可能极大，小块能吸收的光谱变化可能极微小。不能将 6 × 6 反例的 18 个百分点移植到这个局部证明。对确定的有限形状误差集，要回到第 1 节的有限幅度判据。

### 反向检验　同一光学系统若有连续读出

在第 3 节理想模型下，假如可在非空开集内连续、无噪地读出**同一类**像素对任意平移位置的卷积值，且输入各带空间支撑紧，则所有带甚至可以独立变化并仍然唯一可辨。两组解之差的输出带限，因而实解析，开集为零推出全域为零。从最短波长独占的开频区可知该带输入差的傅里叶变换在那里为零。输入紧支撑，变换也是实解析函数，所以该带差恒零。依次剥离其余波段即可。此为唯一性论证，没有证明稳定性。无限精度连续读出和解析延拓都不能当成实际 RAW 操作。

由此，有限衍射带宽本身推不出这里的多谱非唯一性。有限采样与哪一类亮度变化可实现共同决定结论。反过来，准确写出孔径和 PSF 也没有消除这些严格同像对。

## 5　算术证据及误差传播

附录用量纲统一的公共单位，矩阵范数为最大绝对行和，向量范数为最大分量，行向量用绝对和。

1. 展开余弦到 221 阶。最大偏移为 $75/4$，相位绝对值不超过 $2(4/3)(75/4+3)=58$。含前因子的余项不超过 $2\cdot58^{222}/222!<5.41\times10^{-35}$。所有偶矩由有理数算出。亮斑的偶矩递推来自对 $(1-(x/2)^2)^4$ 积分，比值为 $4(2j-1)/(2j+9)$。奇矩由对称性为零。非零偏移与对称变量相加时只须展开后者的偶次项。
2. 单轴响应按 $10^{-17}$ 取整，单项误差小于 $6\cdot10^{-18}$。由 $|L_b|\le4/3$、增益至多 8、$\sum|d_b|=250/106$，再将 $T,D$ 按 $1/S=10^{-12}$ 取整，逐项误差均小于 $1/S$。$F,H$ 每项只组合四项，误差至多 $4/S$。$g=D\rho_0$ 每项误差至多 $49/S$。若希望亮斑无穷光滑，可各轴与半径 $10^{-15}$ 的非负偶光滑单位质量核卷积。由 $|h_b'|\le2(4/3)^2$，矩阵元变化至多 $8(250/106)4(4/3)^3\,10^{-15}<0.18/S$，与原舍入、截断合计仍小于 $1/S$。两条已知边际随之统一更新。
3. 对要求满列秩的矩阵 $A$，浮点只提议有理矩阵 $Q$。用整数计算并加上第 2 步的矩阵元误差后，若 $e=\|QA-I\|_\infty<1$，则 $(QA)^{-1}Q$ 是准确左逆，范数不超过 $\|Q\|_\infty/(1-e)$。满行秩用转置。在 6 × 6 例，对近似 $v$ 的残差 $\|Fv-g\|_\infty$ 乘此逆范数再乘 $\|B\|_\infty=36$，加到 $\|Bv\|_\infty$ 上，所得上界小于 2.19902。
4. 8 × 8 例用一次矩阵多项式 $A(t)$ 和六次行多项式 $W(t)$。每个系数分别计算残差上界后乘 $(1/5)^i$ 求和，覆盖整个参数区间。验证 $\|A(t)K_t-I\|_\infty<0.2$。置 $Q_t=(A(t)K_t)^{-1}A(t)$ 和 $w(t)=W(t)-W(t)K_tQ_t$，精确满足 $w(t)K_t=0$。校正行的 1 范数小于 $9.22\times10^{-7}$。
5. 因 $P/7$ 双随机，线性函数的极值在置换矩阵上达到。逐项枚举 $7!=5040$ 个置换，常数项取最小值，余项减绝对最大值乘对应区间幂，再减舍入误差及校正量乘 $7\|D\|_\infty$。得到 $\min_{\rho,t}w(t)D\rho>0.10142$ 和 $\sup_t\|w(t)\|_1<1.05480$。正文使用略宽松的有理阈值。8 × 8 的拼接矩阵及 10 × 10 的增广矩阵的逆残差界均小于 $3\times10^{-6}$。

这是一份可独立执行的计算机辅助证明，未用形式化证明器。实数积分靠显式余项控制，秩结论不依赖浮点奇异值阈值。算例是搜索后选择的存在性见证，没有将搜索当作对实际相机的独立预测验证。

## 5.1　亮斑形状变化要多大才有影响？

定理 2 的局部构造没有说明需要多大的扰动。这里把自由度限制到可以算出上下界的程度。**固定每个亮斑的能量为 1**，仅改变内部的明暗。保留整幅图的横纵边际。单个亮斑的局部坐标 $x,y\in[-2,2]$，记

$$
l_\pm(x)=(1\mp x/2)/2,\qquad
r_{ij}(x,y)=\sum_{\sigma,\tau=\pm} z_{i\sigma,j\tau}l_\sigma(x)l_\tau(y).
$$

考虑相反的两种相对明暗乘子 $1\pm r_{ij}$。$z$ 为 14 × 14 数组。双线性插值保证每个亮斑的最大相对变化由四角值控制，所有亮斑的上确界恰为 $\|z\|_\infty$（按展平向量计）。边界上原亮度为零，取内侧极限。重叠后的总场景相对变化也不超过这个量。

施加以下 63 个等式。每个亮斑的四个角值之和为零，锁定 49 个分量的能量。再令数组中前七行及前七列各自和为零，其中正号先排列。其余行和列由四角和推出也为零。因 $l_\pm$ 对归一化偶亮斑各自积分为 $1/2$，所以两条完整边际均不变。这里允许不同亮斑的内部变化不同，与第 4 节共用形状的局部结论分开。

把 $T$ 对这些角值产生的亮度变化的作用记为 $T_c$，上面的约束矩阵为 $C_0$。定义

$$
A=\begin{pmatrix}T_c\\ C_0\end{pmatrix},\qquad
b=\begin{pmatrix}D\rho_0\\0\end{pmatrix},\qquad
\gamma_m=\min_{Az=b}\|z\|_\infty .
$$

若光谱参数是 $\pm a$，对应明暗乘子取 $1\mp a r_{ij}$，第 1 节的恒等式给出**恰好**的最小相对形变 $|a|\gamma_m$。因此在形变预算 $\eta<1$ 下，以基准图和 $t=0$ 为中点的该类同像对，500 nm 份额最大间隔是 $2\min(1/5,\eta/\gamma_m)$。

| 窗口 | $\gamma_m$ 的保守有理包围 | $\eta=0.10$ 时最大间隔，百分点 |
|---|---|---|
| 6 × 6 | $(5.11,5.13)$ | 约 3.91 |
| 8 × 8 | $(50.47,50.50)$ | 约 0.396 |
| 10 × 10 | $(639.10,639.25)$ | 约 0.0313 |

这里 6 × 6 的间隔小于第 3 节的 36 个百分点，因为本节不允许 49 个能量重新分配。间隔的一半是所有解码器最坏误差的一个下界。表中上界只约束指定中点、指定双线性形变类的成对间隔，不能当作任意场景的误差上界。每一档都有严格同像对，代价却相差两个数量级。

**证书。** 附录后半段计算带 $X/2$ 权的单轴矩。位移用“像素中心减亮斑中心”，积分内 $X$ 对应实际亮斑局部坐标的负值，故正号角模板的单轴响应为 $(L+O)/2$，$O=\mathbb E[(X/2)h_b(z+X+Y)]$ 为奇函数。因 $|X/2|\le1$，余项界和逐元素取整上界沿用第 5 节。以下矩阵范数取最大绝对行和。对有理候选 $p,R,y$（$y$ 为行），若 $e=\|AR-I\|_\infty<1$，则

$$
\frac{yb}{\|yA\|_1}\ \le\ \gamma_m\ \le\
\|p\|_\infty+\frac{\|R\|_\infty}{1-e}\|Ap-b\|_\infty .
$$

左边对任何可行 $z$ 用 $yb=yAz$ 即得，分母须为正。右边用 $p-R(AR)^{-1}(Ap-b)$ 构造严格可行点。程序中 $A$ 的每项误差计 $1/S$，$b$ 计 $49/S$。给出的下界以正的分子下界和分母上界计算，右逆证书及正分子也排除了分母为零。浮点平滑目标仅用于寻找候选，未将其收敛性作为证明。

## 6　证据归属和文献核对

[装置登记](https://github.com/Mr-enthalpy/optic_system/blob/ece93e53bd5ccc8c8a1bab42bf47bc9c6793de38/docs/reports/2026-11-30-apparatus-register.md)区分了历史 OAP 光路和后续重建。这里沿用历史五个波长作算例标签，未使用真实图像、未知商用版图或任何一套光路的强度作为模型系数。[模型契约](https://github.com/Mr-enthalpy/optic_system/blob/ece93e53bd5ccc8c8a1bab42bf47bc9c6793de38/docs/reports/2026-11-30-psf-model-contract.md)要求分开检查视场、入射条件、谱宽、测量响应和暗场。当前证据不保证第 4 节所需的行独立，也没有为 49 个已知模板提供物理依据。没有改变 T1/T2/T3、系统 A 协议或任何实验状态。

- [Wyant 的光学传递函数讲义](https://wp.optics.arizona.edu/jcwyant/wp-content/uploads/sites/13/2016/08/OpticalTransferFunction.nb_.pdf)给出瞳自相关的光学背景。[Peng 等的衍射成像研究](https://www.cs.ubc.ca/labs/imager/tr/2016/DiffractiveAchromatImaging/DiffractiveAchromat_Peng2016_high-res.pdf)讨论空间模糊与同色异谱的关系。
- [Kech 与 Krahmer](https://epubs.siam.org/doi/10.1137/16M1067469)研究双线性逆问题的单射性。[Balan 与 Zou](https://home.cscamm.umd.edu/publications/conm13030_CS-16-10.pdf)研究相位恢复的 Lipschitz 逆。这里仅要求恢复一个光谱参数，允许明暗图有歧义。
- [Birkhoff–von Neumann 定理](https://lblume.economics.cornell.edu/econ6100/Papers/A_Short_Proof_of_the_Birkhoff_Von_Neumann_Theorem.pdf)用于把连续亮度集合的线性极值化为有限检查。[超振荡数学综述](https://oro.open.ac.uk/71945/1/Rogers2020b.pdf)讨论有限插值与代价的区别。定理 2 的满射性同样不能替代幅度分析。

这些来源帮助核对已知工具。没有检索到与这组嵌套窗口和固定边际反例完全相同的论证，不据此申报首创。

## 附录　可执行的有理数证书

以下为独立算例，使用 Python 3.8 和 NumPy 1.24.4。以常规模式运行，保留断言。浮点运算只提议证书，接受条件由整数和有理数判定。不同浮点库可能提议不同近似矩阵，断言失败意味着没有验证成功。

```python
from fractions import Fraction as R
from math import comb, factorial
from itertools import permutations
import numpy as np
S = 10**12
N = 110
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
# Degree 221, |argument| <= 2*(4/3)*(75/4+3) = 58.
assert R(58**222, factorial(222))*2 < R(1,10**18)
waves = [450,500,550,600,650]
L = []
for k in range(8):
    offset = R(5*(2*k+1),4)
    z = plus(b,[offset**(2*j) for j in range(N+1)])
    row = []
    for nm in waves:
        a = R(600,nm)
        f = a*sum((-a*a)**j*h[j]*z[j]/factorial(2*j) for j in range(N+1))
        row.append(round(f*10**17))
    L.append(row)
print('first row',L[0])
colors = [[1,2,4,8,6],[2,6,8,4,1],[8,6,3,1,1]]
c = [-56,106,-69,3,16]
assert sum(c)==0 and all(sum(i*j for i,j in zip(v,c))==0 for v in colors)
def maps(m):
    t,d = [],[]
    for i,j in np.ndindex(m,m):
        p,q = i-m//2,j-m//2
        gain = colors[(p+3)%2+(q+3)%2]
        tr,dr = [],[]
        for r,s in np.ndindex(7,7):
            l1 = L[abs(2*(p-r+3)+1)//2]
            l2 = L[abs(2*(q-s+3)+1)//2]
            f = [a*b*g for a,b,g in zip(l1,l2,gain)]
            tr.append(round(R(S*sum(f),5*10**34)))
            dr.append(round(R(S*sum(i*j for i,j in zip(f,c)),106*10**34)))
        t.append(tr)
        d.append(dr)
    return np.array(t,dtype=object),np.array(d,dtype=object)
J = np.array([[int(i==j)-int(i==6) for j in range(6)] for i in range(7)],dtype=object)
B = np.kron(J,J)
def real(A):
    return np.array(A,float)/S
def rnd(X):
    return np.array([[round(float(e)*S) for e in row] for row in X],dtype=object)
def norm(M):
    return int(max(abs(M).sum(axis=1)))
def inv_test(A,eps):
    # A/S has max entry error eps/S, test the smaller side for full rank.
    if A.shape[0]<A.shape[1]:
        A=A.T
    P=rnd(np.linalg.pinv(real(A)))
    n=A.shape[1]
    err=R(norm(P@A-S*S*np.eye(n,dtype=object))+norm(P)*n*eps,S*S)
    assert err < R(1,1000)
    return P,err
for m in (6,8,10):
    T,D=maps(m)
    F,H=T@B,D@B
    g=D.sum(axis=1,keepdims=True)
    assert all(type(a) is int for a in F.flat)
    if m==6:
        P,err=inv_test(F,4)
        v=rnd(np.linalg.solve(real(F),real(g)))
        res=R(norm(F@v-S*g)+4*36*norm(v)+49*S,S*S)
        bound=R(norm(B@v),S)+36*R(norm(P),S)*res/(1-err)
        print('6',float(err),float(bound),float(res))
        assert bound < R(11,5)
    if m==8:
        M=np.column_stack((F,H))
        _,err=inv_test(M,4)
        print('8 full row',float(err))
        # Approximate polynomial left inverse of F+t H, |t| <= 1/5.
        Q=np.linalg.pinv(real(F))
        A=[rnd(Q),rnd(-Q@real(H)@Q)]
        def residual(W,identity):
            tot=R(0)
            for i in range(len(W)+1):
                z=np.zeros_like(W[0]@F)
                delta=0
                if i<len(W):
                    z+=W[i]@F
                    delta+=norm(W[i])
                if i>0:
                    z+=W[i-1]@H
                    delta+=norm(W[i-1])
                if identity and i==0:
                    z-=S*S*np.eye(36,dtype=object)
                tot+=R(norm(z)+delta*4*36,S*S*5**i)
            return tot
        def size(W):
            return sum(R(norm(w),S*5**i) for i,w in enumerate(W))
        e=residual(A,True)
        assert e<R(1,5) and size(A)<13
        # Row polynomial approximately killing F+t H.
        w=real(g)-real(F)@Q@real(g)
        w=w.T/abs(w).sum()
        W=[rnd(w)]
        for _ in range(6):
            w=-w@real(H)@Q
            W.append(rnd(w))
        correction=residual(W,False)*size(A)/(1-e)
        lo=R(0)
        perms=list(permutations(range(7)))
        for i,wi in enumerate(W):
            vals=(wi@D).reshape(7,7)
            a=[7*sum(vals[j,p[j]] for j in range(7)) for p in perms]
            lo+=R((min(a) if i==0 else -max(map(abs,a)))-49*norm(wi),S*S*5**i)
        lo-=correction*7*R(norm(D)+49,S)
        hi=size(W)+correction
        print('8 uniform',float(e),float(correction),float(lo),float(hi))
        assert lo>R(9,100) and hi<R(11,10)
    if m==10:
        A=np.column_stack((F,H,g))
        P,err=inv_test(A,49)
        print('10 full column',float(err),float(R(norm(P[-1:]),S)))

# E[(X/2) (offset+X+Y)^(2*j)], X symmetric, Y uniform.
odd=[sum(comb(2*j+1,2*i+1)*x[i+1]*R(1,2*(j-i)+1)
         for i in range(j+1))/2 for j in range(N)]
O=[]
for k in range(8):
    z=R(5*(2*k+1),4)
    pol=[sum(comb(2*j,2*i+1)*odd[i]*z**(2*j-2*i-1)
             for i in range(j)) for j in range(N+1)]
    def tilt(a):
        return a*sum((-a*a)**j*h[j]*pol[j]/factorial(2*j) for j in range(N+1))
    O.append([round(tilt(R(600,nm))*10**17) for nm in waves])

def tilted(m):
    def line(p,i):
        a=2*(p-i%7+3)+1
        k=abs(a)//2
        sign=(1 if a>0 else -1)*(1 if i<7 else -1)
        return [v+sign*u for v,u in zip(L[k],O[k])]
    out=[]
    for i,j in np.ndindex(m,m):
        p,q=i-m//2,j-m//2
        gain=colors[(p+3)%2+(q+3)%2]
        out.append([round(R(S*sum(a*b*g for a,b,g in zip(line(p,r),line(q,v),gain)),
                            20*10**34)) for r,v in np.ndindex(14,14)])
    E=np.eye(14,dtype=object)
    one=np.ones(14,dtype=object)
    A=np.tile(np.eye(7,dtype=object),(1,2))
    A=np.vstack((np.array(out,dtype=object),S*np.kron(A,A),
                 S*np.kron(E,one)[:7],S*np.kron(one,E)[:7]))
    g=maps(m)[1].sum(axis=1,keepdims=True)
    return A,np.vstack((g,np.zeros((63,1),dtype=object)))

def optimize(A,g):
    R=np.linalg.pinv(A)
    h=R@g
    Q=np.linalg.qr(A.T)[0]
    y=Q.T@h
    y/=y@y
    U=Q@np.linalg.qr(y[:,None],mode='complete')[0][:,1:]
    x=Q@y
    for eps in [max(abs(x))*0.2**i for i in range(1,9)]:
        for _ in range(50):
            z=np.hypot(x,eps)
            grad=U.T@(x/z)
            if max(abs(grad))<1e-8:break
            step=U@np.linalg.solve((U.T*(eps**2/z**3))@U,grad)
            scale=1.
            while np.hypot(x-step*scale,eps).sum()>z.sum() and scale>1e-7: scale*=.5
            x-=scale*step
    dual=x@R
    p=x/np.hypot(x,eps)
    p/=p@x
    p+=R@(g-A@p)
    return R,p,dual
for m in (6,8,10):
    A,b0=tilted(m)
    rf,pf,yf=optimize(real(A),real(b0).ravel())
    R0,p,y=rnd(rf),rnd(pf[:,None]),rnd(yf[None,:])
    assert all(type(a) is int for a in (A@R0).flat)
    e=R(norm(A@R0-S*S*np.eye(len(A),dtype=object))+196*norm(R0),S*S)
    assert e<1
    res=R(norm(A@p-S*b0)+196*norm(p)+49*S,S*S)
    up=R(norm(p),S)+R(norm(R0),S)*res/(1-e)
    low=R(int((y@b0)[0,0])-49*norm(y),norm(y@A)+196*norm(y))
    print(m,float(low),float(up),float(e))
    a,bnd={6:(511,513),8:(5047,5050),10:(63910,63925)}[m]
    assert R(a,100)<low<=up<R(bnd,100)
```
