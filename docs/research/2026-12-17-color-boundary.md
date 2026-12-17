# 颜色在分界线哪一边？从五带总量到空间归属

2026-12-17 · 连续非负场景、有限窗口、标定原点与一条可计算的分辨率曲线

[上一篇](2026-12-17-shift-certificate.md)给出一个衍射阵列，在固定误差预算下，五个波段的总量都可读到 $0.00052$ 以内。在完全相同的相机、物方范围、噪声下，把问题改成读出 450 nm 与 650 nm 的左右对比。即使提前给解码器**每带总量和逐点总亮度**，即使保证所有光点离分界线至少四分之一个采样间距，最坏误差仍超过 $0.325$。不给这两项额外信息，也能把误差压到 $0.394$ 以下。

这里控制分辨率的空间先验是**有多少光量能靠近问题指定的边界**。一个更意外的结果出现在标定阶段。如果不确定性来自全场共享的原点，逐点放宽成同样大小的位置误差会把某些风险趋于零的问题变成风险趋于最大值的问题。§6 给出两个方向的构造。在同一共享原点模型上，§6.3 进一步证明，存在单条仿射读数的最优误差趋于 1，而四条仿射读数通过最大、最小运算组合后误差趋于 0 的区间。

## 1　观测与目标

沿用[上一篇 §3 的两副瞳](2026-12-17-shift-certificate.md)，简称 P（周期方孔阵列）、Q（均匀衰减整方孔）。用 $k_n=p_n$ 或 $q_n$ 表示该文 (11) 的一维强度，二维强度为两轴乘积，$n=9,\ldots,13$ 对应 $50n$ nm。以下先给出已知算子结论。采样为
$$
y_{ij}=\sum_n\int k_n(i-2t)k_n(j-v)\,d\mu_n(t,v)+b+e_{ij},
\qquad |i|,|j|\le R,\quad \|e\|_2\le\epsilon .
\tag{1}
$$
$\mu_n$ 是 $[-1,1]\times[-2,2]$ 上任意非负测度，总和 $\mu$ 的质量为 1。横向物理坐标是 $2t$，纵向为 $v$，以采样格距为单位。$b$ 是任意常数暗场。没有将五个波段绑到同一空间形状。目标为
$$
T=\int\operatorname{sgn}(t)\,d(\mu_9-\mu_{13}),\quad |T|\le1.
\tag{2}
$$
它读出短波右减左、再减去长波右减左。光量按有效探测响应归一，$\operatorname{sgn}(0)=0$。考虑两种条件。

* 空带条件为 $t\in E_g=[-1,-g]\cup[g,1]$，$0<g\le1/2$。最近光点可离界线 $2g$ 个格距。
* 边界质量条件为 $\mu\{|t|\le s\}\le A s^\beta$，$0<s<1$，$A\ge1,\ \beta>0$。允许光点无限接近边界。

用 $\mathcal R$ 表示对所有解码器取下确界的最坏绝对误差。给定读数时取所有兼容世界目标上下端的中点，说明风险等于同数据两世界目标差上确界的一半。只要求任意精度逼近端点。也可将该比较限制到额外提供的边缘分布相同的世界。

本文是条件数学。采用等晕、独立物点和谱线强度叠加、有限矩形复瞳、相干瞳内传播、无折叠点采样等条件。没有从 Axon 20 峰位推断其瞳是 P 或 Q，也没有把倾转次级像、带宽和位置漂移混入常数暗场。没有使用系统 A 的数据。

## 2　先看固定相机上的数

P，$R=48$，$\epsilon=10^{-6}$。下界给出完全已知瞳、完全已知背景且两种边缘分布已知时的困难。上界允许不知道边缘分布，允许未知常数暗场，甚至允许每带真实点响应在 $187\times187$ 参考窗内相对名义参考有 $10^{-7}$ 的总 $\ell^2$ 偏差（去常数后），保持同一频带上界 $7/24$ 和共享平移条件。

|最近允许距离 $2g$（格距）|严格下界|严格上界|
|---:|---:|---:|
|1/16|0.759|1（平凡，含等号）|
|1/8|0.576|1（平凡，含等号）|
|1/4|0.325|0.394|
|1/2|0.106|0.159|
|3/4|0.036|0.159（由包含关系）|
|1|0.012|0.027|

**下界的物理构造。** §7 每一行整数对 $(u_i,w_i)$ 给出一个符号测度
$$
\nu=\sum_i\frac{w_i}{2\cdot10^9}
(\delta_{(u_i/256,0)}-\delta_{(-u_i/256,0)}).
$$
世界一的第 9、13 带分别放 $\nu^+,\nu^-$，世界二交换，质量不足 1 的部分都在第 11 带 $(1,0)$ 补足。两世界每带总量相同，逐点光量都是 $|\nu|$ 加同一补项，目标却为 $\pm\sum w_i/10^9$。代码直接验算两幅图像距离小于 $2\epsilon$，都能移到中点。系数由对欧氏球逐次加入线性支撑约束搜索，只保留了可独立检查的有理见证。

**上界的读法。** 用横奇纵偶的像素权重，暗场自动为零。搜索在横向 $[2g,2]$、纵向 $[0,2]$ 的若干位置进行。检验则按[上一篇 (3)–(8)](2026-12-17-shift-certificate.md)用 $K=44$ 插值，覆盖全部连续位置。每带正半区目标为 $1,0,0,0,-1$ 中对应的数。把读数减目标后，记分块 Bernstein 系数最大绝对值为 $M$。横向第一块只需 $[2g,1]$，旧系数 $c_j$ 换成
$$
c'_i=\sum_{j=i}^m {m-i\choose j-i}(2g)^{j-i}(1-2g)^{m-j}c_j,
\qquad m=87.
$$
这是在区间端点处细分，$2g=1$ 时只取右端值。最终用整数平方比较验证 $M+1.11\cdot10^{-6}\|w\|_2$ 小于表内界。余量含场景噪声、标定偏差、参考舍入和插值尾项。两个有理见证的任务不同，表里没有将搜索网格当作连续证书。

## 3　窗口和噪声到底买到多少空间信息

令 $L=\log(1/\epsilon)$，用实数 $B>1$ 解 $B\log B=L$，零噪声取 $B=\infty$，令 $D=\min(R,B)$。以下为 $D$ 充分大时的定理，常数依赖固定光学系统，不依赖 $g,R,\epsilon$。有限尺寸的数值用 §2，不能用这些渐近常数替代。写
$$
E_d(g)=\inf_{\deg p\le d}\max_{E_g}|p-\operatorname{sgn}|.
$$
集合 $E_g$ 与误差 $E_d(g)$ 以是否带参数区分。

**定理 1。** 对 P、Q 各自成立。即便把全部五带总量与整个 $\mu$ 额外给出，下列渐近结论不变。

1. 空带下有 $c e^{-C gD}\le\mathcal R\le C e^{-c gD}$。因此一致可读当且仅当 $gD\to\infty$。若 $gD\to0$ 则 $\mathcal R\to1$。无空带且没有边界质量约束时，有限窗口或正噪声下风险恰为 1。
2. 边界质量条件下 $\mathcal R\asymp D^{-\beta}$，常数可依赖 $A,\beta$。
3. 若 $B\to\infty,\ R\ge C_0 B$，对某个固定充分大的 $C_0$，则当 $gB\to\infty$ 时
$$
-\log\mathcal R\sim B\operatorname{arctanh}g .
\tag{3}
$$
若 $gB\to a<\infty$，则 $\mathcal R\to\mathcal E(a)$。这里 $\mathcal E(a)$ 是用奇整函数 $f$ 在实轴 $|x|\ge a$ 上逼近符号函数的最佳一致误差，要求 $f$ 在实轴取实值并满足 $|f(z)|\le C_f e^{|\Im z|}$。特别地 $\mathcal E(0)=1$。

这两副瞳的有限精度表现可相差很大。但在以上尺度极限中连临界曲线也相同。证明分三步，分别控制可读的多项式、不可读的扰动和符号逼近本身。

### 3.1　从有限像素读多项式

先取两套兼容同一读数的世界，测度差记 $\Delta_n$。Fourier 约定为负号和 $2\pi$，强度频响记 $H_n$。两世界理想数据差是
$$
Y(\xi,\zeta)=\sum_n H_n(\xi,\zeta)X_n(\xi,\zeta),\quad
X_n=\int e^{-2\pi i(2t\xi+v\zeta)}d\Delta_n
$$
在单位频率方形上的 Fourier 系数（允许指标反号）。频带在方形内部。把 $X_n$ 按两个变量各自截到 $m$ 次的 Taylor 多项式 $X_{n,m}$，得 $Y_m$。由有界支撑和总变差，$\|Y-Y_m\|_\infty\le (C/m)^m$。由 Parseval，窗口系数扣均值后的范数至多 $2\epsilon+(C/m)^m$，这里说的是 $Y_m$ 的系数。

**有限窗口引理。** 若 $F$ 在固定矩形分割上逐块为各轴至多 $m+1$ 次多项式，则
$$
\|F\|_\infty\le e^{Cm}\|\Pi(\widehat F|_{\Lambda_R})\|_2,\qquad R\ge C_1m,\quad m\ge1 ,
\tag{4}
$$
范数取本质上确界，$\Pi$ 去掉系数数组的均值。

证明先看圆周上一维实函数。在相邻非零符号改变处取根 $r_i$，中间有整段零则任选过渡点。绕一圈根数为偶，至多 $O(m)$，包括跳跃。取
$$
S(u)=\pm\sin^2(\pi u)\prod_i\sin\pi(u-r_i).
$$
它是次数 $O(m)$、模不超过 1、在 0 消失的三角多项式，可以让 $SF\ge0$。在达到最大模的一段 $I$ 上，每个正弦的对数绝对值平均都有固定下界，因为对数奇点可积且段长固定。多项式模除以段上最大模后，对数平均至少 $-Cm$。逐根分解即可看到，对远根，距离与最大距离之比有正下界，对近根则用到实部的距离作下界并积分对数。故 Jensen 不等式给 $\int SF\ge e^{-Cm}\|F\|_\infty$。复数情形先旋转使一个接近峰值的值为实，再取实部。二维先在接近峰值的一条横切线上选 $S$，横向积分后仍为纵向分段多项式，再选纵向测试。测试乘积在原点为零，故 Fourier 系数之和为零，且其二范数至多 1。Cauchy–Schwarz 即给 (4)。$\square$

每个 $H_n$ 都是有限个矩形孔对的重叠长度乘积之和，逐块双线性，使用共同的固定分割。在第 9 带最外侧选一个小矩形，其余带为零且该带模有正下界。这样的矩形存在，因为各带外宽 $21/(8n)$ 严格递减，最外孔对在截止以内有正重叠。用 (4) 控制该块 $X_{9,m}$ 后，其所有幂系数和全方形取值至多再损失 $e^{Cm}$ 倍。事实上在固定子区间作等距 Lagrange 插值，基分母为 $(|I|/m)^m j!(m-j)!$ 的模，分子系数绝对值和至多 $C^m$，两轴相乘即可。扣除该带，依次处理后四带。带数固定，所以总损失仍为 $e^{Cm}$。

因此对任意次数 $d\le m$、在 $[1/2,1]$ 上模不超过 2 的多项式 $p$，
$$
\left|\int p(t)d\Delta_n\right|
\le e^{Cm}d!\left(\epsilon+(C/m)^m\right).
\tag{5}
$$
这里再作一次固定区间插值控制 $p$ 的系数。从 $X_{n,m}$ 的 $\xi^j\zeta^0$ 系数取矩付出 $j!/(4\pi)^j$。这就是阶乘出现的位置。半直径法给
$$
\mathcal R\le E_d(g)+e^{Cm}d!\left(\epsilon+(C/m)^m\right),\qquad R\ge C_1m.
\tag{6}
$$
第一项没有系数 2，因为每个世界的两带合计质量至多 1。这一步也适用于横向范围扩到 $|t|\le2$，只改常数。

### 3.2　即使知道两个边缘分布也避不开的下界

对 $E_g$ 上含常数的有限维实函数空间 $V$，存在总变差为 1、消去 $V$ 的符号测度 $\nu$，使 $\int\operatorname{sgn}\,d\nu$ 等于符号函数到 $V$ 的一致距离（距离为正时）。这是距离的 Hahn–Banach 对偶和 Riesz 表示，也可由最优残差极值点上带符号的评价向量凸包包含原点得到。把它放在 $v=0$，用 §2 的交换构造。正负质量各半。

取 $V$ 为次数不超过 $d$ 的多项式。Taylor 余项与 Parseval 给出两世界**全格**图像距离至多 $(C/d)^d$。因此
$$
\mathcal R\ge E_d(g)\quad\text{若}\quad (C/d)^d\le2\epsilon .
\tag{7}
$$
为处理精确有限窗口，改取
$$
V_R=\operatorname{span}_{\mathbb R}\{1,k_n(i-2t): n=9,13,\ |i|\le R\}.
$$
消去它使窗口每一行精确相同。还须排除这个空间能以远高于 $R$ 次多项式的精度逼近符号函数。

**有限瞳引理。** 对任一固定非退化实子区间 $I\subset[-1,1]$，若 $F\in V_R$ 在 $I$ 上模至多 2，则
$$
\max_{|z|\le r}|F(z)|\le e^{C_I(R+1)},\qquad r=33/4 .
\tag{8}
$$
同样适用于只保留第 9 带的空间。

证明。乘以
$$
D_R(z)=(2z)^2\prod_{i=1}^R(1-(2z/i)^2)^2.
$$
此乘积在任一固定圆盘内有统一上界，圆周 $|z|=r$ 上有统一正下界，因为没有零点落在圆周，尾项由 $\sum i^{-2}$ 控制。由 sinc 平方和有限余弦展开，$G=D_RF$ 是有限和 $\sum_\alpha P_\alpha(z)e^{i\alpha z}$，频率属于一个与 $R$ 无关的固定实集合，多项式次数至多 $4R+2$。取 $M$ 为各项次数上界加一之和，$M=O(R+1)$。

对固定 $T>r$，有 $\|G\|_{|z|\le T}\le e^{C_T M}\|G\|_{|z|\le r}$。只需重复有限次倍圆。对 $|z|\le 2s$ 取序列 $G(jz/(2M))$，前 $M$ 个值由半径 $s$ 的盘控制。其生成函数分母可取 $\prod_\ell(1-\lambda_\ell w)$，共 $M$ 项，$\lambda_\ell=e^{i\alpha z/(2M)}$ 按次数加一重复。这由几何级数反复作用 $w\partial_w$ 得出。分子次数小于 $M$，由初值卷积分母得系数至多 $(1+e^{C s/M})^M$ 倍初值上界。分母倒数的 $j$ 次系数模至多 $\binom{j+M-1}{j}e^{C s j/M}$。取 $j\le2M$ 就给出倍圆所需的指数界，包括频率碰撞情形。

将 $G$ 在原点截到次数 $l$，在半径 $r$ 上的余差至多 $2(r/T)^{l+1}e^{C_T M}\|G\|_{|z|\le r}$，取 $T\ge2r$。该截断多项式从 $I$ 到半径 $r$ 的放大至多 $e^{A_I l}$，仍由等距插值。先固定 $T/r>2e^{2A_I}$，再取 $l$ 为 $M$ 的足够大固定倍数，余项连同放大可吸收到左边的一半。因 $G$ 在 $I$ 上有界，得 $\|G\|_{|z|\le r}\le e^{C_I M}$。在圆周除以 $D_R$ 再用最大模原理即得 (8)，$F$ 的表观奇点均可去。$\square$

取 $I=[1/2,1]$。最佳逼近函数在此模至多 2。由 Cauchy 估计，其 $d$ 次截断误差至多 $C e^{C(R+1)} r^{-d}$。于是
$$
\mathcal R\ge E_d(g)-C e^{C(R+1)} r^{-d}.
\tag{9}
$$
此外对任意固定有限 $R$，当 $g\downarrow0$ 时，(8) 给出统一导数界，故 $V_R$ 的最佳误差趋于 1。在没有空带条件时取这些子集，风险即为 1。正噪声时也可直接交换无限靠近界线的两个异色点。

## 4　符号逼近怎样决定光学分辨率

固定间隙的精确渐近与整函数问题见 [Eremenko 与 Yuditskii，定理 1、2](https://arxiv.org/pdf/math/0604324)。这里需要间隙随噪声缩小，给出一项直接的统一余差估计，连同光学误差一起比较。没有确认下述逼近证明或组合结论的首创性。

**引理。** 令 $d=2m+1$（偶数次数降一），$\rho=(1-g)/(1+g)$，$N=m+1$。当 $Ng\to\infty$ 时，一致有
$$
E_d(g)=\frac{2\rho^N}{\sqrt{\pi N(1-\rho^2)}}
\left(1+O((Ng)^{-1})\right).
\tag{10}
$$
而 $d\to\infty,\ dg\to a<\infty$ 时，$E_d(g)\to\mathcal E(a)$。

证明。取奇部后只需在 $[g,1]$ 上以 $x q_m(x^2)$ 逼近 1。令 $z=e^{i\theta}$，$x=(1+g)|1-\rho z|/2$。问题变成以次数 $m$ 的余弦多项式逼近 $1/|1-\rho z|$，误差乘权 $|1-\rho z|$，因为 $x^2$ 对 $\cos\theta$ 为仿射。设 $b_j=4^{-j}\binom{2j}j$，正频率的复系数为
$$
a_k=\rho^k\sum_{j\ge0}b_{j+k}b_j\rho^{2j}.
$$
截断余弦级数。乘权后的残差与
$$
2a_N\cos\big(N\theta-\arg(1-\rho z)\big)
$$
的一致距离至多 $2\sum_{k>N}|\rho a_{k-1}-a_k|$。这是将正频尾乘 $1-\rho z$ 再除以该因子的相位。由 $b_{l+1}/b_l=1-1/(2l+2)$ 可知，和中各项至多 $a_N\rho^{k-N}/(2N)$。主项相位从 0 连续走到 $N\pi$，依次至少有 $N+1$ 个交替峰。若有更好逼近把误差压到主峰减余差以下，两逼近之差须有至少 $N$ 个根，超过 $m$。故上下界一致至相对 $O(1/(N(1-\rho)))$。最后
$$
0\le1-b_{N+j}/b_N\le j/(2N),\quad
\sum b_j u^j=(1-u)^{-1/2}.
$$
对后式求导控制带 $j$ 的和，再用 Stirling 公式即得 (10)。固定 $g$ 时恰给已知的 $(1-g)\rho^m/\sqrt{\pi mg}$。

为证明第二部分，先注意奇最佳多项式 $p$ 满足 $1-p(x)^2=Q(x^2)$，$\deg Q\le d$，且 $[g^2,1]$ 上 $|Q|\le3E_d(g)$。Chebyshev 外推到 0 给
$$
1\le3 E_d(g)\cosh(2d\operatorname{arctanh}g).
\tag{11}
$$
同一上界控制整段 $[0,g^2]$ 上的 $|Q|$。当 $dg$ 有界时 $p$ 在 $[-1,1]$ 上一致有界。对 $p(z/d)$ 用 Joukowski 变换的多项式增长界，取 $w+w^{-1}=2z/d,\ |w|\ge1$，则模至多 $C|w|^d$，因为 $w^{-d}p((w+w^{-1})/2)$ 在圆外含无穷远解析。固定紧集上 $d\log|w|\to|\Im z|$。于是存在局部一致收敛子列，取下极限子列得到容许整函数，对 $|x|>a$ 有相应误差界，再由连续性处理端点。$a=0$ 时两侧极限强迫误差至少 1。

反过来对任一容许 $f$，取固定 $0<\delta<1$，将 $f((1-\delta)d x)$ 截到 $d$ 次 Chebyshev 级数。在椭圆 $|w|=e^s$ 上模至多 $C_f\exp((1-\delta)d\sinh s)$，Laurent 系数估计给截断误差 $O_s(\exp(d((1-\delta)\sinh s-s)))$，小固定 $s>0$ 时趋零。实轴上只需照顾从 $(1-\delta)dg$ 到 $a$ 的可能短缺，先取极限再令 $\delta\downarrow0$，由 $f$ 连续即可。$\square$

**合并。** 在 (6) 中取 $m$ 为 $D$ 的小固定比例，$d=\lfloor m/2\rfloor$，第二项为 $e^{-\Omega(D\log D)}$。在噪声主导时用 (7) 取 $d=\lceil 2B\rceil$，窗口主导时用 (9) 取 $d=\lceil C_2(R+1)\rceil$。由 (11) 及 $2\operatorname{arctanh}(1/2)=\log 3<\log r$，只需 $C_2$ 足够大，(9) 的扣项就相对可忽略。(10)、(11) 与有界 $dg$ 时的平凡上界给出定理 1 第一项。

更精确地，在 $R\ge C_0 B$ 时令 $d_\pm$ 为 $B\pm K B/\log B$ 取整。取固定充分大的 $K$，(7) 用 $d_+$，(6) 用 $m=\lceil B\rceil,d=d_-$，得到
$$
E_{d_+}(g)\le\mathcal R\le E_{d_-}(g)+e^{-2B}.
\tag{12}
$$
这是因为 $d_\pm\log d_\pm=L\pm(K+o(1))B$，足以吸收所有固定指数损耗。由引理得到 (3) 与临界曲线。甚至在 $1\ll gB\ll\log B$ 时有 $\mathcal R\sim\sqrt{2/(\pi gB)}e^{-gB}$，因为次数差乘 $g$ 趋零。

## 5　允许光一直延伸到分界线上

在边界质量条件下，取 $g=1/D$ 的交换下界，整体乘 $D^{-\beta}$，其余质量在 $t=1$ 补足。由 (11) 和前述次数选择得 $\Omega(D^{-\beta})$。

上界需要一个同时在所有距离都有效的多项式。令 $t=\cos\theta$，将 $\operatorname{sgn}(\cos\theta)$ 与归一为积分 1 的核
$$
\left(\frac{\sin(Mu/2)}{M\sin(u/2)}\right)^{2l}
$$
作圆周卷积，$2l-1>\beta$ 固定，$M=\lfloor d/l\rfloor$。所得偶三角多项式即 $t$ 的 $d$ 次以内多项式，模不超过 1。未归一核在 $|u|\le1/M$ 有正下界，且在 $[-\pi,\pi]$ 至多 $\min(1,(\pi/(M|u|))^{2l})$。离跳点的角距离至少 $|t|$，故误差至多 $C_l(1+d|t|)^{1-2l}$。对 $|t|\le1/d$ 及其外逐个二倍环带积分，得 $O_{A,\beta}(d^{-\beta})$。再用 (5) 与 §4 的小比例次数，证明定理 1 第二项。$\square$

这个先验没有指定整幅图像的稀疏度或可微性。若目标边界穿过亮点簇，它可能完全不成立。若边界附近的横向边缘密度有界，则可用 $\beta=1$，其它地方仍允许任意原子。

## 6　同一标定误差怎样改变整个问题

现在假定标定图与场景共享一个未知横向偏移 $u$，用归一化坐标 $t$ 计。用 $s=t+u$ 代入 (1)，点源参考还带有未知的标定点放置误差 $a$，故只依赖 $u+a$。考察给定标定结果 $u+a=0$、$|a|\le\delta$ 的条件风险。其余光学形状已知。这是具体的标定退化例子，位置分量存在精确等价关系，并不声称手机的标定图确实只剩这一项不确定性。目标边界在物方坐标中固定。若边界本来就相对于同一参考定义，需先改变目标，不能照搬下界。

作为比较，把同一个标定相容区间独立赋给每个物点，允许以任意联合分布取 $(t,v,s)$，仅要求 $|s-t|\le\delta$。称两种风险为 $\mathcal R_{\rm shared},\mathcal R_{\rm point}$。本节不给额外边缘信息。取 $0<g\le1/8$。若 $\delta\ge g$，两个模型风险都为 1。只需在第 9 带把 $t=\pm g$ 分别移到 0，标定点放置误差抵消各自的原点。以下取 $0\le\delta<g,\ h=g-\delta$。

**定理 2。** 对上述 P、Q，存在正的固定常数使
$$
\begin{aligned}
\mathcal R_{\rm shared}
&\le \min\{1,C(g/h)e^{-c Dg}\},\\
\mathcal R_{\rm shared}
&\ge \max\{0,(1-M)/(1+M)\},\qquad M=C(h/g)e^{C Dg},\\
\mathcal R_{\rm point}&\longrightarrow 1\qquad (Dh\to0,\ D\to\infty).
\end{aligned}
\tag{13}
$$
因而当 $g$ 固定而 $h=D^{-2}$，共享原点的风险指数趋零，逐点放宽的风险却趋于 1。只有当剩余间距足够小时，连共享偏移也会失效。上、下界在 $\log(g/h)$ 与 $Dg$ 的量级上相遇，没有求出临界常数。

**共享上界。** 取任意两套同数据世界 A、B。用两偏移的中点重新定横坐标 $z$，使两偏移为 $-a_0,+a_0$，$0\le a_0\le\delta$。先按这个顺序编号。各自 $\operatorname{sgn}t=\operatorname{sgn}z$，且 $|z|\ge h$。关键在于
$$
0<z<g\ \Longrightarrow\ \text{只可能是 A},\qquad
-g<z<0\ \Longrightarrow\ \text{只可能是 B}.
\tag{14}
$$
比较时允许使用这对世界的中点，实际解码取兼容范围的中点即可。(5) 对 $z$ 的矩仍有效，因为绝对坐标 $s$ 有界，有限平移后的多项式幂系数仍至多指数增长。

取 $d$ 为 $D$ 的小固定比例，设 $dg$ 足够大。存在模不超过 1 的奇多项式 $p$ 和 $0\le K\le1$ 的偶多项式（区间均为 $[-2,2]$，次数至多 $d-1$），满足
$$
\begin{aligned}
|p(z)-\operatorname{sgn}z|&\le C e^{-cdg} &&(|z|\ge g/2),\\
K(z)&\ge1/2 &&(|z|\le g/2),\\
K(z)&\le C(g/|z|)e^{-cdg} &&(|z|\ge g).
\end{aligned}
$$
具体用 §5 核，$z=2\cos\theta$，分别卷积符号和 $\mathbf1_{|z|\le3g/4}$，取 $M_0=\lceil 64\pi/g\rceil$ 替代核中的 $M$，$l=\lfloor(d-1)/M_0\rfloor$。在 $|u|\le1/(M_0\sqrt l)$ 上未归一核有统一正下界（用 $\sin x/x\ge1-x^2/6$），故距跳点 $b\ge g/8$ 的尾概率至多
$C\sqrt l(\pi/(M_0 b))^{2l-1}$，取 $b=g/8$ 或 $b=|z|/8$ 即得所需估计。

定义 $q(z)=4(z/h)K(z)$。对第 $n$ 带的符号系数 $\sigma_n=1,0,0,0,-1$，用
$$
P_n(z)=\sigma_n p(z)+q(z).
$$
在 A 支撑上它不低于真目标减 $C(g/h)e^{-cdg}$，在 B 支撑上它不高于真目标加同一余量。因为内侧 $h\le |z|\le g/2$ 上修正量模至少 2 且方向恰好由 (14) 决定，过渡区仍方向正确，外侧模已足够小。反向比较只需把 $q$ 改成 $-q$。在固定区间 $[1,2]$ 上各多项式模至多 $C g/h$，故 (5) 的系数代价至多再乘 $C g/h$。取 §4 的 $m,d$ 比例，读数误差被吸收。小 $Dg$ 用平凡界。这证明上界。这里单侧近似可以在短间距处大幅超过 1，若要求同一多项式在所有可能位置双侧逼近，便失去这个自由。

**共享下界。** 世界 A、B 分别取偏移 $-\delta,+\delta$，全用第 9 带且 $v=0$。A 先在观测坐标 $s=h$ 放一点，B 在 $s=-h$ 放一点。两世界均能放置校正质量的公共区域包含
$$
J=\{s:2g\le|s|\le1/2\}.
$$
要在 $J$ 上补偿这对点的观测，考察线性泛函 $\lambda(F)=F(h)-F(-h)$。若 $B\le R$（这里 $B$ 为噪声次数），用 $d=\lceil 2B\rceil$ 次多项式空间。对 $J$ 上模至多 1 的函数取奇部 $sQ(s^2)$，在 $[4g^2,1/4]$ 有 $|Q|\le1/(2g)$。Chebyshev 外推到 $h^2$ 的放大至多 $\exp(Cdg)$，故 $|\lambda(F)|\le (h/g)\exp(Cdg)$。

若 $R<B$，用常数与 $k_9(i-2s)$ 张成的空间。将 (8) 用于固定区间 $[1/4,1/2]$，Taylor 截到足够大固定倍数的 $R+1$ 次。多项式在 $J$ 上模至多 2，余差在 $[-1/2,1/2]$ 上连同一阶导数至多 $e^{-R}$，由圆盘尾项逐项求导即得。因取的是两点评价之差，余差仅贡献 $2h e^{-R}$。所以两种情形都有 $\|\lambda\|\le M$。

于是 $J$ 上存在总变差至多 $M$ 的符号测度 $\tau$，表示这个泛函。因含常数，$\tau$ 总质量为零。在 A 加 $\tau^-$，B 加 $\tau^+$，再将两世界各除以 $1+\|\tau\|_{\rm TV}/2$。有限窗口分支精确同像，多项式分支因消去前 $d$ 次矩且归一后差测度变差至多 2，由 (7) 的余项估计可加噪同像。初始目标差为 2，补偿至多损失 $\|\tau\|_{\rm TV}$，给出 (13) 的下界。

**逐点放宽。** 在观测坐标中，$h\le |s|\le1$ 的每一点都能由合法物点实现，取 $t=\operatorname{sgn}(s)\max(g,|s|)$ 即可。目标符号不变。用定理 1 的 $h$ 空带下界便得结论。$\square$

这条差别只由联合观测关系中的量词产生。每个点可能的位置区间完全相同。把标定阶段未识别的原点保留为一份共享未知量，便保留了 (14)；只传递每个物点的最大位移，则丢掉 (14)。另一方面，若实际误差来自空间变化的畸变，(14) 可能没有物理依据，需要重新检验。两种情形不能用同一份残差预算互换。

### 6.1　把噪声主导时的临界指数算出来

在 (12) 的窗口条件下，令 $Bg\to\infty$，允许 $g$ 随 $B$ 缩小，定义
$$
\Theta(g)=\operatorname{arctanh}\frac{2g}{1-g},
\qquad \lambda_B=\frac{\log(g/h)}{B\Theta(g)} .
$$
**定理 3。** 共享原点模型满足
$$
\limsup\lambda_B<1\ \Longrightarrow\ \mathcal R_{\rm shared}\to0,
\qquad
\liminf\lambda_B>1\ \Longrightarrow\ \mathcal R_{\rm shared}\to1 .
\tag{15}
$$
等号附近的过渡函数尚未求出。小 $g$ 时 $\Theta(g)\sim2g$。分母里的 $1-g$ 来自另一条边界，即物方支持的外缘。

**下界。** 对 §6 的极端偏移，用完整公共区间 $G\le |s|\le U$，$G=g+\delta,\ U=1-\delta$。在 (12) 取 $d_+$。奇部除以 $s$ 后在 $[G^2,U^2]$ 模至多 $1/G$。外推到零得到
$$
\|\lambda\|\le (2h/G)\exp(d_+\operatorname{arctanh}(G/U))
\le (2h/g)\exp(d_+\Theta(g)).
$$
这里 $\lambda$ 是两点评价差泛函。若 $\liminf\lambda_B>1$，右边趋零。沿用 §6 的校正构造即得。

**上界。** 任取同数据世界，在中点坐标下令 $a_0$ 如 (14)，写 $H=g-a_0,\ G=g+a_0,\ U=1-a_0$。有 $h\le H$。取足够小的固定 $\kappa>0$。若 $H\ge\kappa g$，只需在 $|z|\ge\kappa g$ 用 §6 的符号近似，误差趋零。否则 $G>(2-\kappa)g$。此时有两条单侧约束。

* $0<z<G$ 只可能有 A，$z>U$ 只可能有 B。
* 负半轴的对应区域恰好相反。

设 $d=d_-$，取奇整数 $m_0\in[1/g,1/g+2]$，令
$$
J(z)=\left(\frac{\sin(m_0\arcsin(z/2))}{m_0 z/2}\right)^2,\qquad
w(z)=\frac{U^2+G^2-2z^2}{U^2-G^2}.
$$
$J(0)=1$，它是 $2(m_0-1)$ 次偶多项式。在 $|z|\le2$ 上 $0\le J\le\min(1,4g^2/z^2)$，且 $|z|\le\kappa g$ 时有固定正下界。取最大偶数 $l$ 使 $2l+2(m_0-1)+3\le d$。于是 $2l/B\to1$。用第一类 Chebyshev 多项式 $T_l$ 取
$$
q(z)=C\frac{z}{H}(U^2-z^2)J(z)
\frac{T_l(w(z))}{T_l(w(\kappa g))}.
\tag{16}
$$
它在 $H\le z\le\kappa g$ 至少为 2（取固定大 $C$），在 $0<z<G$ 非负，在 $U<z\le2$ 非正，最后一点用到了 $l$ 为偶数。因而在外缘即使变得很大，仍然是正确方向。在两世界都能有质量的 $G\le |z|\le U$ 上，
$$
|q(z)|\le C'(g/h)
\exp\left[-2l\operatorname{arctanh}
\sqrt{\frac{G^2-\kappa^2 g^2}{U^2-\kappa^2 g^2}}\right].
$$
这是 $\cosh(2\operatorname{arctanh}x)=(1+x^2)/(1-x^2)$ 的直接代入。平方根内外各量给出的反双曲正切至少为 $(1-O(\kappa))\Theta(g)$，对 $0<g\le1/8$ 一致，因为 $G\ge(2-\kappa)g$ 且 $U\le1-g+\kappa g$。若 $\limsup\lambda_B<1$，可先选小 $\kappa$ 使这个上界趋零。

最后取 $d$ 次以内、模至多 1、在 $|z|\ge\kappa g$ 一致误差趋零的符号近似 $p$。再用 $\sigma_n p\pm q$ 作两个方向的单侧比较。这次用公共区间内固定的 $[1/3,1/2]$ 控制幂系数，因为 (16) 在外缘未必小。该区间总在 $[G,U]$ 内。于是 (5) 的固定指数常数可以预先选好，在 (12) 中相应增大固定 $K$ 即可。两世界目标差一致趋零。$\square$

例如固定 $0<g\le1/8$，令 $h=g e^{-\lambda B\Theta(g)}$，任意 $0<\lambda<1$ 都给出共享风险趋零、逐点风险趋 1。此处关于偏移能否随点变化的选择，比把同一误差预算缩小一个固定倍数更重要。

### 6.2　什么时候线性读数必然失败？一个不需要先估计原点的解码器

**推论。** 在 §6 的同一共享原点物理模型上，固定仿射读数的最优最坏误差**恰等于** $\mathcal R_{\rm point}$。这里允许读数权重依赖整个标定结果。相反，下面的非线性读数可以任意逼近 $\mathcal R_{\rm shared}$。因此两者的误差差值可趋于 1，这是本目标所允许的最大差值。

先投影掉常数暗场。记 $C_u$ 为原点固定在 $u$ 时所有可行的（含噪投影数据 $y$，目标 $T$）对。它是紧凸集，等于该原点下单色单位点源生成的凸包加数据误差球。共享原点给出 $\bigcup_u C_u$，逐点放宽给出其凸包。后者等式两边都由允许自由选择原点的单位点源凸组合再加同一个球得到，有限维下紧性保证无须额外闭包。仿射误差的绝对值在凸包上取上确界与在原集合上相同。凸包上的标量最优风险则由仿射读数任意逼近，见[上一篇定理 1 的分离证明](2026-12-17-shift-certificate.md)。这证明第一句。改变的只是如何处理共享未知量，真实装置并未允许逐点偏移。

给出达到第二句的显式变分公式。对每一对**有序**候选原点 $u,v$ 求
$$
a_u(w)=\max_{(y,T)\in C_u}(T-w\cdot y),\qquad
b_v(w)=\min_{(y,T)\in C_v}(T-w\cdot y),
\quad r_{uv}=\tfrac12\inf_w(a_u(w)-b_v(w)).
$$
各极值只要在单色单位点源上计算，再分别加、减 $\epsilon\|w\|_2$。求 $w$ 是凸优化。设 $r=\sup_{u,v}r_{uv}$。取任意 $\eta>0$，每对选一个使半差不超过 $r+\eta$ 的 $w_{uv}$，构造
$$
L_{uv}(y)=w_{uv}\cdot y+
\tfrac12(a_u(w_{uv})+b_v(w_{uv})),\qquad
\widehat T(y)=\sup_u\inf_v L_{uv}(y).
\tag{17}
$$
每条 $L_{uv}$ 只负担两项单向保证。它在 $C_u$ 上不低于 $T-r-\eta$，在 $C_v$ 上不高于 $T+r+\eta$。若真实原点是 $s$，外层取 $u=s$ 便有下界，每个内层取 $v=s$ 便有上界。可以把输出裁到 $[-1,1]$。

为证 $r=\mathcal R_{\rm shared}$，对 $C_u-C_v$ 考虑数据差为零时目标差的最大值。二者投影有公共数据时，该最大值恰为 $2r_{uv}$。任意权重都给上界，反向则把目标轴上高于该值的点与差集严格分离。分离法向量末坐标为正，因为差集已有一个数据差为零的点。若数据投影不相交，严格分离两数据集并放大权重可得 $r_{uv}=-\infty$，不影响上确界。对有序对取上确界恰为两世界半直径。$\square$

式 (17) 也有有限版本。$a_u(w),b_v(w)$ 对固定 $w$ 随原点连续，因此每个选好的权重连同截距在该原点对的一个邻域内仍以 $r+2\eta$ 满足两项单侧界。对紧方形取有限子覆盖，再按覆盖的 Lebesgue 数把原点轴切成有限小段。每个段对选一条覆盖它的仿射读数，外内层改成段上的最大、最小即可。这里证明有限逼近存在，没有给出段数的最优复杂度。若要直接给定分段，可将每段内的 $C_u$ 取并再凸化，用同一对偶式验证风险。只设一段恰好退回到逐点放宽的代价。这个构造允许只在数学上保留原点的相容关系，输出无需包含原点估计。

关于方法渊源，[Juditsky 与 Nemirovski](https://arxiv.org/abs/1804.00355)已研究有限个凸集之并上的统计恢复，用有序对估计量和行列极值作聚合。这里用确定性误差球直接计算精确的半直径，并将连续原点作为共享参数。成对比较、极值聚合本身不作首创主张。下面进一步利用支撑两端的几何给出与精度无关的读数条数。

### 6.3　跨过整个可恢复区间只需四条仿射读数

**定理 4。** 在定理 3 的 $\limsup\lambda_B<1$ 情形，每个窗口和预算可预先选好四条仿射像素读数 $L_0,R_0,C_0,D_0$，以
$$
\widehat T=\max\{\min(L_0,C_0),\ \min(R_0,D_0),\ \min(L_0,R_0)\}
\tag{18}
$$
达到最坏误差趋零。这里 $C_0$ 表示一条读数，与前面的窗口常数无关。读数条数不随原点区间细分精度、像素数和噪声而增长。没有证明四条最少，也没有声称它在每个固定窗口上达到最优常数。

**证明。** 取足够小的固定 $\kappa>0$。若 $h\ge\kappa g$，则用一个符号逼近，四条取同一个读数即可。以下 $h<\kappa g$。把允许偏移分成左端段 $I_-=[-\delta,-\delta+\kappa g]$、右端段 $I_+=-I_-$ 和中段 $I_0=[-\delta+\kappa g,\delta-\kappa g]$。每段分别把所有数据、目标对取凸包。这样允许段内逐点偏移，但仍保留全场属于同一段的约束。

在 $I_-\cup I_0$ 上，负半场的观测坐标 $s\le-h-\kappa g$，正半场 $s\ge h$。因此用 $\operatorname{sgn}(s+\kappa g/2)$ 即可读目标，离新界线至少 $\kappa g/2$。由 §5 的核近似与 (5) 可知，对这两段的联合凸包，最坏误差趋零。由凸集仿射恢复结论，存在一条 $L_0$ 在两段上都满足 $|L_0-T|\le o(1)$。对称地有 $R_0$ 在 $I_0\cup I_+$ 上准确。

单独比较 $I_-,I_+$ 两个凸包。在 (16) 中用
$$
H=h,\qquad G=g+\delta-\kappa g,\qquad U=1-\delta+\kappa g .
$$
不需要再平移坐标。对所有左端段点源，正半轴只到 $U$，负半轴不进入 $(-G,0)$。右端段对称。因此 (16) 的单侧方向在两个凸包上仍然有效。这里 $G\ge(2-2\kappa)g,\ U\le1-g+2\kappa g$，临界指数只损失 $1-O(\kappa)$ 的因子。按 (15) 的严格余量先选 $\kappa$，两凸包同数据时目标差为 $o(1)$。使用 (17) 的有序对分离，可以取 $C_0$ 在左端段满足 $C_0\ge T-o(1)$、右端段满足 $C_0\le T+o(1)$。调换次序得到 $D_0$。四条读数都可由上述凸包的单位点源极值问题定义，不依赖本次图像。

若真实原点在左端段，第一项给下界，第一、三项由 $L_0$ 控制上界，第二项由 $D_0$ 控制上界。右端段对称。中段由第三项给下界，三项上界都来自 $L_0,R_0$。这证明 (18)。$\square$

在 $h=g e^{-\lambda B\Theta(g)},\ 0<\lambda<1$ 的例子里，单条仿射读数即使最优也趋于最大误差，四条的上述组合则趋于零。非线性在此承担的是保持跨物点共享的标定约束。它无需先给一幅完整光谱图，也无需辨识一个唯一原点。

## 7　可复算的有限尺寸证书

脚本只检验 §2。渐近定理由正文证明。Python 3.13.5、NumPy 2.5.4、SciPy 1.18.1，保留断言。浮点奇异值分解和重加权只用于寻找像素权重。上界在整数化后重新算，算法无需达到最优。下界使用固定整数，不依赖搜索器。

三角值沿用[上一篇 §3.3](2026-12-17-shift-certificate.md)的定点余差证明。这里 sinc 的最小非零分母仍大于 $0.0003$，所以三角值 $10^{-35}$ 量级的误差经除法后仍远小于 $10^{-20}$。一维响应误差小于 $2\cdot10^{-15}$，二维小于 $5\cdot10^{-15}$。下界验算距离小于 $1.99\cdot10^{-6}$，剩余误差至多 $2\cdot97\cdot5\cdot10^{-15}$。上界的参考误差至多 $187\cdot5\cdot10^{-15}<10^{-12}$。没有用硬件、实测拟合或形式证明核验本篇。

```python
import numpy as np
from scipy.linalg import svd
R=48
def p(n,x):
    t=7*x/(40*n)
    A=2*sum(np.cos(2*np.pi*i*t) for i in (1,3,5,7))
    return 7/(320*n)*np.sinc(t)**2*A**2
a=np.arange(R+1)
def C(n,x,y):
    X=(p(n,a[1:]-x[:,None])-p(n,a[1:]+x[:,None]))/(2**.5)
    Y=(p(n,a-y[:,None])+p(n,a+y[:,None]))/(2**.5)
    Y[:,0]/=2**.5
    return np.einsum('ij,kl->ikjl',X,Y).reshape(len(x)*len(y),-1)
def design(g,N=11):
    xs=(1+g)+(1-g)*np.cos(np.arange(N)*np.pi/(N-1))
    ys=2*np.cos(np.arange(N)*np.pi/(2*N-1))
    A=np.vstack([C(n,xs,ys) for n in range(9,14)])
    T=np.repeat([1,0,0,0,-1],N**2)
    u,d,v=svd(A,full_matrices=False)
    h=d>1.e-10
    V=v[h]
    D=u[:,h]*d[h]
    e=1.12e-6
    P=np.ones(len(T))
    best=2.
    for i in range(60):
        a=P/sum(P)
        lam=1 if i==0 else max(.05,np.sqrt(a@(r*r))/max(1e-9,F))
        L=np.sqrt(a)[:,None]*D
        Q,S,W=svd(L,full_matrices=False)
        z=W.T@((Q.T@(T*np.sqrt(a)))*S/(S**2+lam*e**2))
        F=np.linalg.norm(z)*e
        r=D@z-T
        P=a*np.maximum(abs(r),1e-9)**.7
        cost=max(abs(r))+F
        if cost<best:
            best=cost
            w=V.T@z
    W=w.reshape(R,R+1)/2
    W[:,0]*=2**.5
    return np.rint(W*1.e9).astype(np.int64)
from math import factorial as fac, comb, prod
from functools import lru_cache
from fractions import Fraction as F
# Rational enclosures. Verify pi via Machin's identity, then use 40 decimal places.
def atan(q):
    return sum(F((-1)**i,(2*i+1)*q**(2*i+1)) for i in range(40))
M=10**40
PI=31415926535897932384626433832795028841972
assert abs(16*atan(5)-4*atan(239)-F(PI,M))<F(1,2*M)
B=10**15
def trig(k,d,sine):
    z=PI*((k+d)%(2*d)-d)//d
    term=z if sine else M
    S=term
    for i in range(2+int(sine),65,2):
        term=(-term*z*z)//(M*M*i*(i-1))
        S+=term
    return S
@lru_cache(None)
def response(n,k):
    d=40*n*128
    r=7*k
    t=(trig(r,d,True)*d*M)//(PI*r) if r else M
    A=2*sum(trig(2*i*r,d,False) for i in (1,3,5,7))
    num,den=(7,320*n)
    return (num*B*t*t*A*A)//(den*M**4)

pairs=[
[(8,852679477),(90,-111478185),(204,26922559),(256,-8909779)],
[(16,743321290),(88,-198573354),(196,17360392),(197,27800170),(256,-12934794)],
[(32,594965191),(86,-324406671),(178,67769326),(250,-7751502),(251,-5097309)],
[(64,431550280),(102,-422540502),(174,60238569),(175,61252931),(235,-24407718)],
[(96,350773031),(125,-441671523),(184,164320284),(236,-40204003),(256,3021159)],
[(128,318533728),(150,-450740522),(198,187932121),(242,-10224016),(243,-32559613)]]
D=10**9
for line,l in zip(pairs,[759,576,325,106,36,12],strict=True):
    assert all(line[0][0]<=u<=256 for u,w in line)
    assert sum(abs(w) for u,w in line)<=D
    T=sum(w for u,w in line)
    assert 1000*T>l*D
    def image(n):
        j=range(-R,R+1)
        x=[sum(w*(response(n,abs(128*i-u))-response(n,abs(128*i+u)))
               for u,w in line) for i in j]
        return np.outer(np.array(x,dtype=object),
                        np.array([response(n,abs(128*i)) for i in j],dtype=object))
    Q=sum(int(t)**2 for t in (image(9)-image(13)).flat)
    den=2*D*B**2
    print('pair',line[0][0],T/D,(Q/den**2)**.5)
    assert Q*10**16 < 199**2*den**2
from math import lcm
K=44
def bernstein():
    # Coefficients on [0,1] of cardinal interpolation on 1-K,...,K.
    grid=range(1-K,K+1)
    m=2*K-1
    L=lcm(*(comb(m,r) for r in range(m+1)))
    H=fac(m)*L
    cols=[]
    for j in grid:
        c=[1]
        for i in grid:
            if i==j:continue
            p,q=[0]+c,c+[0]
            c=[(1-i)*x-i*y for x,y in zip(p,q)]
        d=prod(j-i for i in grid if i!=j)
        cols.append([(H//d)*v//comb(m,k) for k,v in enumerate(c)])
    A=np.array(cols,dtype=object).T
    assert all(A.sum(axis=1)==H)
    return A,H
U,H=bernstein()
def upper(k,limit):
    W=design(k/256)
    assert W.shape==(R,R+1)
    S=sum(int(W[i,j])**2*(4 if j else 2)
          for i in range(R) for j in range(R+1))
    m=2*K-1
    h=F(k,128)
    b,c=h.numerator,h.denominator
    # Lagrange to Bernstein on [h,1] by de Casteljau subdivision.
    A=[[comb(m-i,j-i)*b**(j-i)*(c-b)**(m-j)*c**i if j>=i else 0
        for j in range(m+1)] for i in range(m+1)]
    V=np.array(A,dtype=object)@U
    top=0
    den=H**2*D*B**2*c**m
    for n in range(9,14):
        X=np.array([[response(n,128*abs(i-u)) for i in range(-R,R+1)]
                    for u in range(1-K,K+2)],dtype=object)
        left=X[:,R-1::-1]
        hor=X[:,R+1:]-left
        ver=X[:,R:].copy()
        ver[:,1:]+=left
        Y=hor@W.astype(object)@ver.T-({9:1,13:-1}.get(n,0))*D*B**2
        for y in (0,1):
            J=Y[:,y:y+m+1]@U.T
            for E in (V@J[:-1],(U@J[1:])*c**m):
                top=max(top,abs(E.min()),abs(E.max()))
    print('upper',k,top/den,S**.5/D,top/den+S**.5/D*1.11e-6)
    slack=F(limit,1000)-F(top,den)
    assert slack>0 and slack**2>F(S,D**2)*F(111,10**8)**2
assert F(1,10**6)+F(1,10**7)+F(1,10**12)+F(7,6)*F(63,100)**44<F(111,10**8)
for k,limit in [(32,394),(64,159),(128,27)]:upper(k,limit)
```
