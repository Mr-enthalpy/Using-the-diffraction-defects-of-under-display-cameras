# 一幅宽带衍射图能否同时给出未知线型和逐波长响应？

2026-12-17 · 有限重复孔径的条件定理 · 未知几何、连续谱、原子谱及有限传感器

[第七篇 §8](2026-12-17-delay-spectrum.md)读出谱导数时给定了线型及各像素的光谱权重。这里改问从**一幅二维积分图**本身能读出什么。光源谱任意，各孔的复振幅也可随波长任意变化。没有给算法孔坐标、孔数、光程模型或归一化的入射线型。

在一类有限圆孔阵列中，完整无噪图唯一确定以下对象。

* 进入读数的**有效谱测度**，即入射谱、共同探测响应与瞳面总透射的乘积。
* 该谱实际覆盖处的单色归一化衍射图，对有效谱几乎处处成立。
* 所有有贡献的孔对位移，以孔直径为单位。多对孔共享一个位移时，只确定相应的交叉项之和。

这些量以“孔直径乘波数”为谱坐标。尺度和逐波长的公共倍率各有严格不可消除的自由度。连续谱与离散线谱可混合。不同孔对的响应可以重叠、共线、相切，阵列不必非冗余。

除此之外，可以量化精度。对于几何分离有统一裕量的相机族，**即使比较两副版图都未知且彼此很接近的相机**，数据的 $L^2$ 距离仍控制一个负 $5/2$ 阶谱范数。若目标处线型有正密度下界、单色形状随对数波数 Lipschitz 连续，最优最坏单点形状误差恰为图像噪声的 $1/4$ 次方。更一般的精确指数见 §6。

## 1　物理约束和要恢复的量

系统 B 的[模型契约](https://github.com/Mr-enthalpy/optic_system/blob/ece93e53bd5ccc8c8a1bab42bf47bc9c6793de38/docs/reports/2026-11-30-psf-model-contract.md)明确要求保留相干交叉项，区分几何与完整强度图。现有二维有序衍射阵列提供了动机，**没有证据证明手机由下述圆孔构成**。此处研究一个能支持强结论也能暴露失败条件的等效瞳分支。未采用系统 A 的孔径或光谱核。

取直径 1、$L^2$ 范数为 1 的均匀圆孔函数 $g$，采用带 $2\pi$ 的 Fourier 变换。真实共同孔直径记为 $D$，用直径作瞳面单位。在已知的方向坐标 $v$ 下，令 $q=D/\lambda>0$，$z=\log q$。用 $x_j$ 表示各孔中心，$\|x_i-x_j\|>1$ 对不同孔成立。固定成像方向和显示状态，采用标量 Fraunhofer 模型。单个谱分量在孔间完全相干，不同谱分量按强度相加。每孔内部复振幅空间均匀，各孔系数 $a_j(z)$ 允许不同、消失、色散和相互抵消。消去共同的总透射后，在有信号处令 $\sum_j |a_j(z)|^2=1$。定义

$$
\begin{aligned}
P_z(v)&=q^2|\widehat g(qv)|^2
  \left|\sum_j a_j(z)e^{-2\pi i qv\cdot x_j}\right|^2,\\
Y(v)&=\int P_z(v-\delta)\,d\rho(z).
\end{aligned}
$$

各孔不交保证 $\int P_z=1$。$\rho$ 是未知有限正测度，支撑在固定紧区间内，质量正。若总曝光未知，可只比较总质量归一的图像。暂允许一次采集有共同平移 $\delta$，不允许按波长任意移动。空间非相干扩展光源、孔内相位梯度、独立鬼影、遮挡裁剪、强度非线性、未知视场变形和不同像素各自任意的谱响应均可能使公式失效。起初假定整幅连续图可得，§7 再讨论采样。

对每个不同的位移 $b=x_j-x_i$，把相同位移的孔对合并，

$$
c_b(z)=\sum_{x_j-x_i=b} a_i(z)\overline{a_j(z)},\qquad
d\chi_b=c_b\,d\rho,\qquad d\gamma_b=e^z\,d\chi_b .
$$

$c_0=1,\ c_{-b}=\overline{c_b},\ |c_b|\le1$。零测度的非零位移略去。将图像 Fourier 变换记作 $Z$，先取 $\delta=0$。由展开模平方和孔的自相关得

$$
Z(\xi)=\int\sum_b H(|e^{-z}\xi-b|)\,d\chi_b(z),\qquad
H(r)=
\begin{cases}
\dfrac2\pi(\arccos r-r\sqrt{1-r^2}),&0\le r<1,\\
0,&r\ge1 .
\end{cases}\tag{1}
$$

这里积分号与有限求和可交换。这是[圆孔相交面积给出的光学传递函数](https://bpb-us-w2.wpmucdn.com/blogs.iu.edu/dist/e/267/files/2021/11/Fourier-Analysis-for-Beginners.pdf#page=174)。使用这个变换的原因是它把每一对实体孔送到位移 $b$ 的同一个实局部函数，所有谱依赖都保留在测度和几何缩放中。

**平移可先消去。** 在原点的某个开圆盘中只有 $b=0$ 项，且为正实径向函数。实际有平移时再乘 $e^{-2\pi i\delta\cdot\xi}$，故在该盘上相位唯一确定 $\delta$。若所有非零位移长度至少 $1+\Delta$、$q$ 有正下界、$\rho$ 总量有统一正下界且平移有界，则消去平移对 $L^2$ 扰动局部 Lipschitz。取足够小的共同圆盘让相位差不绕回。两正径向因子 $A,B$ 乘相位后的差平方为 $(A-B)^2+2AB(1-\cos\Delta\phi)$，在盘上积分控制 $\|\delta-\delta'\|^2$。若位移长度和 $q$ 另有统一上界，则全部 $Z$ 有共同紧支撑，有限总量上界使重新移回的附加误差也被控制。

## 2　将每个谱频率上的问题变成一圈角函数

记 $e_\theta=(\cos\theta,\sin\theta)$，取对数半径 $t$。二维面积元自然给出一个等距变换

$$
F(t,\theta)=e^t Z(e^t e_\theta),\qquad
\|F\|_{L^2(dt\,d\theta)}=\|Z\|_2=\|Y\|_2 .
$$

以下沿 $t$ 或 $z$ 取核为 $e^{-i\omega t}$ 的一维变换。此处 $\omega$ 是对数尺度上的频率，与物理波数 $q$ 无关。由 (1)，

$$
\widehat F(\omega,\theta)=\sum_b K_b(\omega,\theta)\widehat\gamma_b(\omega),
\qquad K_b(\omega,\theta)=\int_0^\infty r^{-i\omega} H(|r e_\theta-b|)\,dr .
\tag{2}
$$

公式对原子谱同样成立。$K_0$ 与角度无关，分部积分给出

$$
K_0=\frac{2}{\pi(1-i\omega)}
\mathrm B(1-i\omega/2,3/2)\ne0,
\qquad |K_0|\asymp(1+|\omega|)^{-5/2}.
$$

最后一步由 Gamma 函数比的 Stirling 渐近式得到。这里对数坐标将缩放送到平移的做法与 [Langker 等关于衍射图谱信息的预印本](https://arxiv.org/abs/2610.41092)有直接联系。[未知探测谱的宽带衍射成像](https://www.nature.com/articles/s41377-024-01581-4)也已有实验与计算工作。以下需要解决的困难是许多**不同的未知谱测度**同时出现在 (2)，而且连列的标签 $b$ 都未给定。本文未确认首创性。

## 3　同向的孔对为何可以分开

**定理 1。** 对任意固定实 $\omega$，任取有限个互异的非零向量 $b$，$|b|>1$。常数列 $K_0$、各 $K_b$ 以及每个 $K_b$ 关于 $b$ 两个分量的一阶导数列，在角变量的复 $L^2$ 空间中线性独立。

证明从一个角度上的对数项入手。写 $b=B e_\varphi$，$s=1-i\omega$。当 $\alpha=\theta-\varphi$ 靠近 0 时，取 $u=\sin\alpha$。在积分中以 $r=B(\cos\alpha+y)$ 代换，得到中心附近的局部表达

$$
B^s\int(\sqrt{1-u^2}+y)^{s-1}
H(B\sqrt{y^2+u^2})\,dy .
$$

保留 $y=0$ 附近一个小的对称固定区间。其它部分在 $u=0$ 附近光滑到任意阶，因为两个外边界横向相交，可将移动端点固定后提出端点距离的 $3/2$ 次幂。由 $H'(r)=-(4/\pi)\sqrt{1-r^2}$，原点展开为 $1+\sum_{m\ge0}h_m r^{2m+1}$，每个 $h_m\ne0$。

**对数项引理。** 对每个 $n\ge1$，在 $u^{2n}\log|u|$ 前的系数为

$$
\sum_{m=0}^{n-1} d_{nm}(s) B^{s+2m+1},
\qquad
d_{n,n-1}(s)=-2h_{n-1}\binom{n-1/2}{n}\ne0 .
\tag{3}
$$

只需对称积分中的 $y^{2l}$ 项。令 $v=u^2$。对
$\int_{-a}^a y^{2l}(y^2+v)^{m+1/2}\,dy$
求 $l+m+1$ 次 $v$ 导数，得到常数乘
$\int_{-a}^a y^{2l}(y^2+v)^{-l-1/2}\,dy$，
主项为 $-\log v$。也可代换 $y=|u|\sinh t$，把偶次双曲函数乘积展开，积分上限为 $\operatorname{arsinh}(a/|u|)$。后者只有一个 $-\log|u|$ 项，其余关于 $v$ 解析。因而此单项只在 $n=l+m+1$ 产生对数，再乘解析的 $u^2$ 系数只会升阶。取 $l=0,m=n-1$ 给出 (3) 的对角元。任意有限阶都可先将两处解析因子截到更高阶，余项具有足够多的连续导数。具体地，去掉所有 $r^{2m+1}$ 至 $m=N$ 后的余项为 $r^{2N+3}$ 乘 $r^2$ 的解析函数，前 $2N+2$ 阶空间导数连续。对 $y$ 权重的高阶余项同样用 $|y|\le\sqrt{y^2+u^2}$ 控制。故提取有限阶系数以及再作一次参数微分均合法。

其他方位的列在该角度不会产生对数项。特别地，若恰巧有另一列的支撑端点碰到这里，令 $a=\sqrt{1-B^2\sin^2\alpha}$。在有支撑一侧，令 $r=B\cos\alpha+a v$，$-1\le v\le1$。被积函数的边界因子与 $dr$ 一起给出 $a^4(1-v^2)^{3/2}$，剩余部分解析。奇次 $v$ 积分消失，故是 $a^2$ 的单侧解析函数，一阶参数导数也无对数项。另一侧为零。只需在正的一侧读取对数系数即可，无须区分叠在一起的切线。

**完成证明。** 同一方向各列的偶对数系数经可逆三角消元变成 $(B^{s+1}(B^2)^m)_{m\ge0}$。不同 $B$ 给出不同几何序列，故可分。径向参数导数列给出对 $B$ 的导数，与原列合并后仍独立。因为任意有限组不同正节点的函数值和一阶导数泛函在多项式上独立，可用 Hermite 插值逐一指定。角向参数导数为 $-\partial_\alpha$，对数系数只落在奇次幂，且由原偶次系数到奇次系数的三角变换对角为 $-2n$，故角向导数也独立。最后剩下的常数列不为零。所有列连续，角域几乎处处等式足以作上述比较。$\square$

**推论 1。** 一幅完整图唯一确定全部非零 $\gamma_b$ 及其向量标签。比较任意两副相机，将位移取并集。对每个 $\omega$ 应用定理 1，再用有限测度 Fourier 变换的唯一性。无法因为某一频率恰好相消而漏掉一个有贡献的位移，因为该测度的变换不恒为零。

也有一个只在无噪极限使用的构造。在固定 $\omega$ 的每条中心射线上，取 (3) 的系数并三角消元，得到有限指数和序列。其生成函数为
$\sum_B B^{s+1}\widehat\gamma_b(\omega)/(1-B^2 t)$。
约成最简有理函数，极点给出 $B^2$ 的倒数。遇到零系数可换频率，所有非零测度的变换为非恒零整函数。这个高阶求导构造没有数值稳定性保证，以下直接对整圈数据作估计。

$\rho=e^{-z}\gamma_0$。由 $\chi_b$ 对 $\rho$ 的 Radon–Nikodym 导数得到 $c_b$，它们决定全部单色形状。可辨识对象到此为止。相同孔对位移之和没有拆开。共同的波长相关非零振幅乘子可由入射谱作反向补偿。若同时将物理孔径和全部物理波长乘同一个常数，$q$ 不变。已知一条能在有效谱中定位的波长或独立的孔径尺度才可把横轴换回 nm。不能从数据单独宣称恢复了单色仪本征线型。

## 4　高频损失从哪里来

接下来固定三项几何界。每副相机的不同非零位移落在 $1+\Delta\le |b|\le B_{\max}$，同一副相机内不同标签的距离至少为 $\Delta>0$，个数有共同上界。两副相机之间不要求分离。写 $W=1+|\omega|$。所有角域范数若不另说均为 $L^2(d\theta)$。

**引理 2。** 对非零位移，一致地有

$$
\|K_b\|\le C W^{-5/2},\qquad
\|\nabla_b K_b\|\le C W^{-3/2}.
\tag{4}
$$

对远离中心射线和支撑切线的闭角区间，在有支撑时还有

$$
K_b=\sum_{\pm}W^{-5/2} A_\pm(b,\theta,\operatorname{sign}\omega)
 e^{-i\omega\log r_\pm}+O(W^{-7/2}),\qquad
r_\pm=b\cdot e_\theta\pm\sqrt{1-|b|^2+(b\cdot e_\theta)^2}.
\tag{5}
$$

两振幅光滑且不为零。余项作一次 $b$ 微分后为 $O(W^{-5/2})$。

**证明。** 在支撑内 $r$ 一致远离 0 且有上界，故 $t=\log r$ 为一致光滑坐标。低频由积分直接估计。高频分三部分处理。

1. 普通端点。$H(d)$ 在 $d\uparrow1$ 时为 $(1-d)^{3/2}$ 乘非零解析因子。横截时，改用到对数端点的内向距离 $x$，被积函数成为 $x^{3/2}$ 乘光滑截断因子。其变换首项为端点值乘 $\Gamma(5/2)e^{\pm i\,\operatorname{sign}(\omega)5\pi/4}|\omega|^{-5/2}$。可减去端点值乘 $x^{3/2}e^{-x}$ 并显式变换，余项在 0 附近为 $x^{5/2}$ 乘光滑函数，分到 $x\le|\omega|^{-1}$ 直接积分，其余用光滑截断分部积分四次得 $O(|\omega|^{-7/2})$。在端点坐标中参数微分仍有同样估计，移回时相位微分至多多一项 $O(W)$。内部光滑部分反复分部积分。得到 (5)。
2. 近切线。用 §3 的 $a,v$ 代换，$a$ 小。提走 $a^4$ 后，相位 $\log(B\cos\alpha+a v)$ 的变化为 $a$ 乘导数有一致正下界的光滑函数。与第一步相同的端点估计给出 $C a^4(1+|\omega|a)^{-5/2}$。对 $b$ 微分时先在原积分中微分 $H$，边界值为零，没有端点质量。$H'$ 把边界指数改成 $1/2$，上界为 $C a^2(1+|\omega|a)^{-3/2}$。二者均满足所需界。
3. 近中心射线。远端点仍归第一步。局部取 $y=r-B\cos\alpha,\ d=B|\sin\alpha|$，尖点为 $\sqrt{y^2+d^2}$ 乘光滑函数加光滑项。对 $d>0$，该平方根在固定小区间的二阶导数的 $L^1(dy)$ 范数一致有界，三阶的范数为 $O(1/d)$。这是由二阶导数 $d^2/(y^2+d^2)^{3/2}$ 直接积分得到。对 $b$ 微分后多出的基本项是 $y/\sqrt{y^2+d^2}$ 与 $d/\sqrt{y^2+d^2}$，它们的一阶导数 $L^1$ 一致有界，二阶为 $O(1/d)$，令 $y=d v$ 即得。用光滑截断，转入对数半径分部积分，原列和导数列分别受
$$
C W^{-2}\min(1,(Wd)^{-1}),\qquad
C W^{-1}\min(1,(Wd)^{-1})
$$
控制。单条正中射线可略。平方后在角度上积分，因 $d$ 与角距可比，额外得到 $O(W^{-1})$。这一步是全角域仍有 $5/2$ 阶的原因。在正中一条射线上硬取最坏值会损失半阶。$\square$

## 5　版图未知时仍有一致的稳定界

取固定配对半径 $0<d_0<\min(\Delta/3,1/2)$。两相机间距离小于 $d_0$ 的非零标签配对，最多一一对应。零标签总与零配对。其余为单列。对一组复系数，在每对 $(b,b')$ 上记两值为 $u_b,v_{b'}$，定义

$$
\mathcal D_\omega^2=
\sum_{\rm 单列}|u|^2+
\sum_{\rm 配对}\left[|u_b-v_{b'}|^2+
\min(1,W|b-b'|)^2 |v_{b'}|^2\right].
$$

单列的 $u$ 表示任一侧相应系数。交换左右只改变等价常数。重合标签的第二项为零。

**定理 2。** 存在与两副具体版图和 $\omega$ 无关的 $0<c<C$，使

$$
c W^{-5/2}\mathcal D_\omega
\le \left\|\sum_b u_b K_b-\sum_{b'}v_{b'} K_{b'}\right\|
\le C W^{-5/2}\mathcal D_\omega.
\tag{6}
$$

**证明。** 上界直接由 (4)、中值估计与个数上界得到。下界等价于考察每对的两列

$$
K_b,\quad \frac{K_b-K_{b'}}{\min(1,W|b-b'|)} .
$$

重合时只保留第一列。单列原样保留。假如不存在统一下界，取归一化系数平方和为 1、乘上 $W^{5/2}$ 后的图像范数趋零的序列。抽子列固定列数、配对类型、频率符号，并让全部标签、系数和近对的差方向收敛。不同组的极限标签不会重合。若频率有界，重合极限处的差商收敛到方向导数的非零倍数。$H$ 为 Lipschitz 且除中心外可微，紧支撑与支配收敛给出这里所需的连续 $L^2$ 参数导数。定理 1 排除这种情形。

现令 $|\omega|\to\infty$。选有限个闭角区间，避开所有极限中心与切线，使每个极限非零标签在至少一个区间内部有支撑。只在这些区间积分就足以证明下界。由 (5)，每个圆的入、出两条边界给两项振荡。不同极限边界的对数相位之差不可能在一段上恒定。否则两段圆弧沿原点作固定比例缩放后重合，半径都为 1 迫使比例为 1、圆心相同、分支相同。零标签的端点相位为常数，它与其它端点也不会重合。

这些不同相位之间的积分交叉项趋于零。具体地，极限相位差为实解析非恒定函数，去掉其导数零点的任意小邻域，剩余部分的相位导数有统一正下界，可分部积分一次。去掉的部分用一致有界的振幅及长度控制。对随子列在 $C^2$ 中收敛的相位差同样成立。

只需处理两个标签趋于同一点的情形。记 $b'=b+d n$，$d\downarrow0$，$n$ 为单位向量，取极限 $n_*$。对同一分支令 $\phi_b=\log r_\pm$，隐式微分 $|r e_\theta-b|=1$ 得

$$
\partial_{n_*}\phi_b=
\frac{n_*\cdot N}{1+b\cdot N},\qquad N=r e_\theta-b .
$$

这在任何所取内区间上都不恒定。若等于 $a$，则 $(n_*-ab)\cdot N=a$ 在单位圆弧上成立，会推出 $a=0$ 和 $n_*=0$。

* 若 $Wd\to\infty$，同分支交叉项也趋零。用 $(\phi_{b'}-\phi_b)/d$ 的非恒定极限和发散频率 $|\omega|d$ 即得。此时差列相当于两个独立列的普通差。
* 若 $Wd\to l\in(0,\infty)$，提出第一列的振荡和非零振幅后，第二列的剩余因子趋于
$(1-\exp(-i\,\operatorname{sign}(\omega) l\,\partial_{n_*}\phi_b))/\min(1,l)$。
它与常数 1 独立。
* 若 $Wd\to0$，同一剩余因子趋于 $i\,\operatorname{sign}(\omega)\partial_{n_*}\phi_b$，仍非常数。此处要用 (5) 的参数微分余项界，分别取两个渐近式的绝对误差再除以 $Wd$ 不够。

以上极限可在所选区间取一致收敛。有限 $l$ 的交叉项先把振幅换成极限，误差趋零，再使用不同边界的相位分离。于是每个极限非零系数组在至少一个区间上贡献严格正的极限能量。零标签由 $K_0$ 的显式公式也有正贡献，与归一化和总能量趋零矛盾。$\square$

### 从图像距离直接控制单色响应

为避免把近重合的位移强行拆开，定义随 $z$ 变化、取值于二维函数空间的测度

$$
d\mathcal P(z,u)=\sum_b H(|u-b|)\,d\gamma_b(z)
=S_z(u)d\gamma_0(z),\qquad
S_z(u)=\sum_b c_b(z)H(|u-b|).
$$

$S_z$ 就是归一化坐标下的单色光学传递函数。对任意两副允许相机，

$$
\begin{aligned}
\|Y_1-Y_2\|_2^2
&\asymp \int W^{-5}\mathcal D_\omega^2\,d\omega,\qquad
(u,v)=(\widehat\gamma^{(1)},\widehat\gamma^{(2)}),\\
\|\gamma_0^{(1)}-\gamma_0^{(2)}\|_{H^{-5/2}}
+\|\mathcal P_1-\mathcal P_2\|_{H_z^{-5/2}(L^2_u)}
&\le C\|Y_1-Y_2\|_2 .
\end{aligned}\tag{7}
$$

第一行使用已消去共同平移的图像，$H^{-5/2}$ 范数指变换后用 $W^{-5}$ 加权积分再开方，常数包含 Fourier 规范。第二行在 §1 的有界平移条件下也可以直接用未对齐图像的距离。第一行来自 (2)、(6) 和 Plancherel。第二行只需注意 $H$ 的二维空间梯度在 $L^2$，故每对平移的 $L^2$ 差至多为常数倍 $\min(1,|b-b'|)$，比 (6) 中所控制的量还小。

对固定已知版图，每个频率直接用整圈角函数的 Gram 矩阵求解。未知版图时，(7) 允许**任取一套数据误差范围内的可行模型**再读出 $\mathcal P$，没有要求版图估计最优，也没有给非凸搜索的时间复杂度保证。若某孔对的贡献趋零，不能由此声称该孔的坐标仍能稳定估计。

## 6　单个波长上的最坏精度

固定 $z_*$，令 $0<\alpha\le1,\ d\ge0$。只要求在附近满足

$$
\gamma_0([z_*-h,z_*+h])\ge c h^d,\qquad
\|S_z-S_{z_*}\|_{L^2_u}\le C|z-z_*|^\alpha,\quad 0<h<h_0 .
\tag{8}
$$

第二项在谱测度几乎处处要求。无需线型的点值、可微性或任何上密度界。$d=1$ 包括在目标附近有正下界的密度，$d=0$ 要求一个质量有下界的原子。无谱覆盖时，单色响应可以任意重定义而不动宽带观测。

**定理 3。** 对上述有界相机族，数据误差以整幅图 $L^2$ 范数计，至多 $\epsilon$。取允许任意满足上述约束的波长相关孔系数及有效谱的类别，包含下文的双孔实例并有足够的质量和连续性常数余量。则最优最坏 $L^2_u$ 单点误差为

$$
\boxed{\quad\Theta\big(\epsilon^{\alpha/(\alpha+d+2)}\big).\quad}
\tag{9}
$$

在已确定的 $q$ 上，换回真实方向的单色 PSF 时只多一个已知的尺度因子。若给定固定的有限条已分离谱线，不适用这里用邻近谱质量变化给出的最坏下界。

**上界与读出。** 选光滑紧支撑的非负函数 $\phi$，在 $[-1,1]$ 为 1，在 $[-2,2]$ 外为 0。写 $\phi_h(z)=\phi((z-z_*)/h)$。对一套误差范围内的可行模型取

$$
\frac{\int \phi_h\,d\mathcal P}{\int\phi_h\,d\gamma_0}.
\tag{10}
$$

分母至少为 $ch^d$，真值的这个比值距 $S_{z_*}$ 至多 $O(h^\alpha)$。由 Fourier 缩放，$\|\phi_h\|_{H^{5/2}}\le C h^{-2}$。对两套兼容模型，(7) 使分子和分母差均至多 $C\epsilon h^{-2}$。真值比值本身有界，所以两比值的差至多 $C\epsilon h^{-2-d}$，只损失一次分母。取 $h=\epsilon^{1/(\alpha+d+2)}$。若只知道真值满足质量下界，也可对任意符合几何条件的相容模型使用 (10)，因分母差最终小于真值分母一半。

**下界，保持物理系数可实现。** 取同一副双孔，中心相距 $B>1$。令两孔系数为 $\cos t(z),\sin t(z)$，则非零位移的实系数为 $\sin(2t)/2$。可在严格小于 $1/2$ 的固定正基值附近指定任意小的实扰动，并由局部光滑反函数实现。零位移系数始终为 1，两个世界共用同一 $\gamma_0$。

对 $d>0$ 取 $\gamma_0$ 在目标附近密度为常数倍 $|z-z_*|^{d-1}$。取光滑紧支撑函数 $b$，$b(0)=1$ 且
$\int t^j b(t)|t|^{d-1}dt=0$ 对 $j=0,1,2$。可从一个中心小包中减去三个远离 0 的小包，后者的矩阵经质量归一后趋于三个互异节点的 Vandermonde 矩阵。两世界非零位移系数之差取小常数倍 $h^\alpha b((z-z_*)/h)$。这保持统一的 Hölder 界，目标差为常数倍 $h^\alpha$。每个非零测度差的变换至多为

$$
C h^{\alpha+d}\min\{(|\omega|h)^3,1\}.
$$

前三个矩的消去由指数 Taylor 余项给出。由 (6) 上界，

$$
\|Y_1-Y_2\|_2^2\le
C h^{2\alpha+2d}\int (1+|\omega|)^{-5}
 \min\{(|\omega|h)^6,1\}\,d\omega
\le C' h^{2\alpha+2d+4}.
$$

$d=0$ 时取四个同质量原子，位置为 $z_*+jh,\ j=0,1,2,3$。两世界在这些点的系数差按 $(1,-3,3,-1)h^\alpha$ 乘一个小常数，仍消去前三个矩，满足相同连续性约束，可用缩放的光滑函数延拓。该构造允许谱随误差尺度变化，且两世界在每个尺度上共享它。取 $h$ 为上界所用值的小常数倍，数据中点使两者不可分。$\square$

### 直接对求逆的意义

在该模型中，若要预报的是一个平滑谱权重下的响应，(7) 可直接用其 $H^{5/2}$ 范数给出线性噪声界，无须先辨识每条单色曲线。若要求单点响应，(9) 说明局部的谱质量也进入精度。对于局部等晕、不同谱线按强度叠加的场景，已知形状核误差 $e_b$ 的 $L^2$ 上界后，期望图像差由 $\sum_b\|x_b\|_1\|e_b\|_2$ 控制。用趋向点源的单位质量单带场景可逼近单带界。这是算子预测误差，未保证任意多光谱场景有唯一逆。标定中未定的逐带总透射仍会进入场景光谱权重。

## 7　有限传感器能继承什么

在 §1 的紧尺度与几何界下，$Z$ 支撑于半径至多 $q_{\max}(1+B_{\max})$ 的圆盘。考虑单位已知的方形像素平均，像素间距为 $a$，有效边长不超过 $a$，全阵列谱响应相同且已并入 $\rho$。若

$$
q_{\max}(1+B_{\max})<1/(2a),
$$

则无混叠。像素平均的两个 sinc 乘子在此支撑上绝对值有正下界。把完整数组当作 Nyquist 方形中带限函数的 Fourier 级数系数，先按已知支撑截频再除乘子即可恢复 $Y$，像素误差用 $a\|\cdot\|_{\ell^2}$ 计。这个界无需重建单个孔的复振幅。

若只读半径 $T$ 内的像素，外侧补零。由圆孔变换 $\widehat g(v)$ 是常数乘 $J_1(\pi|v|)/|v|$ 及大参数 $J_1(t)=O(t^{-1/2})$，$Y(v)\le C(1+|v|)^{-3}$，有界平移、固定孔数和尺度界不改变该阶。故遗漏样本的加权 $\ell^2$ 范数为 $O(T^{-2})$，由对 $(1+|v|)^{-6}$ 的二维求和得到。于是 (9) 的上界可用 $C(\epsilon_{\rm pix}+T^{-2})$ 代替 $\epsilon$。这里没有给有限窗口项匹配下界。上限固定的真实有限读数不等于连续观测，不能据此要求零噪声时仍能严格分离任意谱。

若只有按周期交错的不同光谱响应，可分别在同类型子阵列上检验更粗采样间距的条件，且所得 $\rho$ 不再是同一条谱。若光学带宽超界、中心饱和、黑电平不明、背景含结构或图像经过未知处理，本节结论不自动成立。没有对系统 B 的原始阵列宣称满足这些条件。

### 7.1　谱由有限条分开的线组成时，足够大的有限阵列已有精确逆

这里给出比补零上界更强的结论。仍取 §7 的同色无混叠像素条件。假设有效谱是有限原子之和，每条的质量有共同正下界，任意两条的对数坐标距离有共同正下界，总质量和谱区间有共同上界。线数可以未知，两副相机之间的谱线也允许任意接近。

**定理 4。** 存在有限 $T_0$，只依赖上述统一界、几何界及采样参数。当 $T\ge T_0$ 时，对任意两套解释，半径 $T$ 内的像素平均差的加权 $\ell^2$ 范数与两幅完整连续图的 $L^2$ 距离等价。因而有限读数已经唯一确定 §3 的可恢复对象。充分小的有界噪声下，谱线数确定，线的位置、质量及线上各自的归一化单色形状都有一致 Lipschitz 误差界。形状用 $L^2$ 计，坐标和总量按 §1 的规范给出。定理不提供实用的最小视场尺寸。

**证明。** 记 $E=\|Y_1-Y_2\|_2$。配对半径仍按 §5。由 (6) 积分，每一对测度的差的 $H^{-5/2}$ 范数至多 $CE$，未配对测度本身也满足此界。又因 $d_0<1$，每个近对还有

$$
|b-b'|\ \|\gamma_{b'}^{(2)}\|_{H^{-5/2}}\le CE .
$$

先看 $b=0$。取谱线最小间隔的四分之一为半径。若一条线没有另一侧的邻线，用紧支撑在该半径内、中心为 1 的固定光滑小包平移后配对，所得差至少为统一的最小加权质量，故 $E$ 不能充分小。当 $E$ 小时两侧一一匹配。以一侧线 $z_j$ 为中心，取在该半径内为 1、在半个最小间隔外为零的小包，以及它乘 $z-z_j$。两者的 $H^{5/2}$ 范数一致有界。配对两零位移测度之差可知加权线质量之差和线位置之差均至多 $CE$。对各非零位移重复第一个测试，得到配对线上各复系数质量差至多 $CE$，未配对列的每个质量也至多 $CE$。单边小包还给出 $|b-b'|$ 乘第二侧各线系数质量的模至多 $CE$。这些估计不需要任何非零孔对自身的能量下界。

将上述不等式代回 §1 的单色展开，使用 $H$ 在 $L^2$ 中对平移的 Lipschitz 性和谱线质量下界，即得每条线的归一化形状误差界。更关键的是，像面上有**相对尾界**

$$
|Y_1(v)-Y_2(v)|\le CE(1+|v|)^{-2}.
\tag{11}
$$

确实，每条线每列在像面由系数乘 $q|\widehat g(qv)|^2 e^{2\pi i qv\cdot b}$ 给出，此处系数取 $\gamma_b$ 原子质量。对 $z$ 或 $b$ 求一次导数至多损失一个 $1+|v|$ 因子，因 $J_1$ 和 $J_1'$ 在大参数下均为 $O(t^{-1/2})$。配对中按系数差、线位置差及位移差依次展开，应用前述估计。若存在有界共同图像偏移，再用 §1 的偏移估计及空间导数界。$E$ 不小时由单幅尾界直接调整常数。

由 (11)，半径 $T$ 外像素平均差的加权 $\ell^2$ 范数至多 $CE/T$。另一方面完整数组的差由无混叠和像素乘子的正下界至少为 $cE$。取足够大但固定的 $T$，便可把尾项吸收。上界由完整数组的上界立即得到。$\square$

这个尾项吸收依赖分开的谱线与正质量下界。允许无限多条任意接近的线时，同样的光滑测试函数不再有统一范数。定理 4 与 [第七篇 §8 的有限积分同像对](2026-12-17-delay-spectrum.md)涉及的允许谱类及读出任务不同，亦没有给非零带宽中的任意目标波长作有限观测保证。

## 8　未知椭圆孔也可消去，但要检验中心区域

假定所有孔由同一个圆经同一个可逆线性变换得到，仍允许各自的中心及复系数未知。把面积尺度并入等面积直径 $D$，旋转并入孔位置的坐标系。则实际传递函数具有形式

$$
Z_{\rm obs}(\xi)=e^{-2\pi i\delta\cdot\xi} Z(S\xi),
\qquad S=S^\top>0,\quad\det S=1,
$$

其中 $Z$ 满足 (1)。这也涵盖共同的线性坐标畸变，二者在此表达下不能归因。假设 $S$ 和 $S^{-1}$ 的范数有已知上界，变换后的圆孔版图满足 §4 的统一条件。§7 的采样半径界相应要乘 $\|S^{-1}\|$。

取一个充分小的公共圆盘 $|\xi|\le R$，那里 $|Z_{\rm obs}|=f(|S\xi|)$，$f(r)=\int H(r e^{-z})d\rho(z)$。在所需半径内 $-f'$ 有统一正下界 $m$ 和上界 $M$，由 $H'$、尺度界和总量界得到。记 $l,u$ 为 $S$ 的最小和最大奇异值的统一下、上界。取 $A=mlR/4$。用更小盘上的模长均值减去 $A$ 作阈值 $\tau$，小盘半径至多 $\min(R,A/(Mu))$。于是 $A\le f(0)-\tau\le2A$。在大盘内，超过阈值的区域是严格包含于盘内、面积有共同正下界的椭圆。

直接计算

$$
C=\int_{|\xi|\le R} (|Z_{\rm obs}(\xi)|-\tau)_+\,\xi\xi^\top d\xi .
$$

换元 $\zeta=S\xi$，由径向对称性 $C=c S^{-2}$，且 $c$ 有共同正下界。因此 $S=(C/\sqrt{\det C})^{-1/2}$。模长、均值、取正部和积分对盘内 $L^2$ 误差 Lipschitz，矩阵取逆平方根只在远离奇异的紧集上使用。相位仍按 §1 处理。因 $H$ 空间 Lipschitz 且总量与尺度有界，两副相容模型的坐标校正差在共同紧支撑内引入的 $L^2$ 误差至多为常数倍的数据差。故 (7)、(9) 仍成立。下界可直接选 $S=I$。

这同时给出可否决条件。消去共同平移后，原点附近应为正实函数，模长等值线应共享同一椭圆形状，多个可用阈值给出的行列式归一矩阵应相同。还可由 $H$ 在零点的展开读出一个常数和一串奇次径向幂，二次项必须为零。这些要求针对完整连续传递函数。有限裁剪会在变换域卷积，甚至把原点尖点磨平，验证前须计入该效应。通过这些必要条件也不能确证版图。

**几何分离的极限。** 若同一副相机内几乎相同的不同位移数量增多，§4 的 $\Delta$ 会变小。对两列相减，(4) 已给出在低频能量可随间距趋零的例子。若孔相切，§1 的中心纯径向盘可能消失，§4 又用到了支撑内 $r$ 的正下界。若每孔函数不同，则相同 $b$ 的交叉相关也不必一致。这些变化需要新证明。

## 9　合成检验和一次失败

只做数学与数值检验，没有操作硬件、读取新采集、调用保留数据或验收系统 B。下述浮点检验不替代证明，本文也未作形式验证。

**整圈条件数。** 取 $3\times2$ 阵列，孔距 1.27，合并重复位移得到 15 列。再在 $b=(1.27,0)$ 旁加一个方向 $(0.8,0.6)$、距离 $10^{-4}/W$ 的近邻，按 (6) 换成差商列。各列乘 $W^{5/2}$，角度范数取均方根。以 960 个角度、每半弦 256 个节点检验，以下为近似奇异值。

| $\omega$ | 原列最小 | 原列最大 | 加差商后最小 |
|---:|---:|---:|---:|
| 0 | 0.02165 | 0.50738 | 0.02153 |
| 8 | 0.38325 | 24.42790 | 0.38156 |
| 32 | 1.37269 | 19.98886 | 1.02958 |
| 64 | 1.47245 | 13.57228 | 1.04694 |
| 128 | 1.53470 | 14.50741 | 1.07153 |

代码同时运行 480 角、每半弦 128 点的对照。条件数随频率仍有起伏，特别是低频列很接近。理论给出渐近阶与统一界，没有说缩放后各频率性能相同。

**一幅混合图的回读。** 另取孔距 1.2743，不在初搜格点上。五个 $q$ 取 $550/\lambda_i$，合成谱权重为 $(0.11,0.19,0.32,0.23,0.15)$，孔振幅和相位各自随谱线改变。解码器已知 $3\times2$ 方格、轴向、圆孔模型和已对齐的原点，只搜索公共孔距。先用 $\omega=8$ 的整圈数据拟合孔距，再在 $\omega=0,8,\ldots,96$ 解出每列的谱变换。中心列形成 $7\times7$ Hankel 矩阵，由相邻两段信号子空间的平移关系估计谱线。假设谱线数至多 6、对数坐标在 $(-\pi/8,\pi/8)$ 内以避免绕回。最后用估计的谱线重新解复权重。没有把合成谱线位置、数目、质量、孔相位或真实孔距传给解码器。前向使用 (1) 的对数半径直接积分，解码矩阵由 (2) 的半弦 Gauss–Legendre 积分生成。

| 对数半径步长 | 相对阈值 $10^{-4}$ 判出的线数 | 最大 $z$ 误差 | 最大谱质量误差 | 最大 $c_b$ 误差 |
|---:|---:|---:|---:|---:|
| 0.004 | 6 | 错误维数 | 同左 | 同左 |
| 0.002 | 5 | $1.47\times10^{-5}$ | $2.48\times10^{-5}$ | $4.76\times10^{-5}$ |
| 0.001 | 5 | $1.67\times10^{-6}$ | $3.91\times10^{-6}$ | $8.74\times10^{-6}$ |
| 0.0005 | 5 | $3.17\times10^{-7}$ | $9.34\times10^{-7}$ | $1.54\times10^{-6}$ |

第一行第六个相对奇异值约 $2.11\times10^{-4}$，超过判据。尽管没有加随机噪声，离散误差也足以制造额外谱线。在后三行，孔距绝对误差均小于 $10^{-8}$。这些数字是一次合成计算，未界定可保证的误差。

**从像面重新开始。** 第三段代码不用 (1) 生成数据，而用 Airy 振幅与六个孔的相干和，直接对方形像素做面积平均。间距 0.09，半 Nyquist 宽度 $1/(2a)\simeq5.56$，合成传递函数最大半径小于 4.71。图像补零至双倍边长后 Fourier 变换，以三次样条查各射线并除以像素 sinc。128、256、512 三个边长上，原阈值均判出 7，超过解码器允许数目。再以相邻奇异值最大比值的位置估计线数，得到 6、6、5。这个替代判据是看到失败后加入的探索对照，不是独立验证。

512 边长下，用每轴 3 点和 5 点像素积分都得到五条，最大 $z$ 误差约 0.00128，最大谱质量误差约 0.00128，最大复系数误差约 0.00625。提高单个像素的积分精度并未消除误差。这里同时存在视窗截断、变换插值、半径离散与解码误差，尚不能唯一归因。512 不是最小边长定理，合成图也不是 Bayer RAW。定理 4 讨论可行解释之间的距离，未证明这段具体程序总能找到可行解释。

### 复算

Python 3.13.5、NumPy 2.5.4、SciPy 1.18.1。单个代码段独立运行。

```python
import numpy as np
from numpy.polynomial.legendre import leggauss
from scipy.special import loggamma
from scipy.optimize import minimize_scalar
from numpy.linalg import norm,svd,lstsq

def disk(x):
    r=np.clip(x,0.,1.)
    return 2/np.pi*(np.arccos(r)-r*np.sqrt(1-r*r))
def rays(n):
    a=2*np.pi*(np.arange(n)+.371)/n
    return np.array([np.cos(a),np.sin(a)]).T
def labels(pitch):
    return np.array([(i,j) for i in range(-2,3) for j in range(-1,2)])*pitch
def kernel(b,e,om,N=128):
    if norm(b)==0:
        z=1-.5j*om
        return np.full(len(e),2/(np.pi*(1-1j*om))*np.exp(
            loggamma(z)+loggamma(1.5)-loggamma(z+1.5)))
    m=e@b
    d=np.abs(e[:,0]*b[1]-e[:,1]*b[0])
    ok=(m>0)&(d<1)
    half=np.sqrt(1-d[ok]**2)
    out=np.zeros(len(e),complex)
    for sg in [-1,1]:
        dx=half[:,None]*nodes[N][0]
        r=m[ok,None]+sg*dx
        val=disk(np.hypot(dx,d[ok,None]))
        out[ok]+=half*((val*np.exp(-1j*om*np.log(r)))@nodes[N][1])
    return out
def design(bs,e,om,N=128):
    return np.stack([kernel(b,e,om,N) for b in bs],axis=1)
nodes={n:tuple((v+i)/2 for v,i in zip(leggauss(n),(1,0))) for n in [64,128,256]}
def conditioning(N,angles):
    e=rays(angles)
    bs=labels(1.27)
    j=10
    print("angles and half-chord nodes",angles,N)
    for w in [0,8,32,64,128]:
        W=1+w
        U=design(bs,e,w,N)*W**2.5/np.sqrt(angles)
        b=bs[j]
        step=1e-4/W
        v=kernel(b+step*np.array([.8,.6]),e,w,N)*W**2.5/np.sqrt(angles)
        both=np.column_stack([U,(v-U[:,j])/(W*step)])
        s=svd(U,compute_uv=False)
        print(w,round(s[-1],5),round(s[0],5),
              round(svd(both,compute_uv=False)[-1],5))
conditioning(128,480)
conditioning(256,960)

def generate(e,w,dt):
    pitch=1.2743
    pos=np.array([(i,j) for i in range(3) for j in range(2)])
    q=550/np.array([450.,500.,550.,600.,650.])
    rho=np.array([.11,.19,.32,.23,.15])
    c=np.zeros((15,5),complex)
    for k,f in enumerate(q):
        a=(1+.29*np.cos(f*(1+np.arange(6))))*np.exp(
            1j*(f*np.array([.6,2.,1.,-1.,.35,-.22])+f*f*np.arange(6)*.21))
        a/=norm(a)
        for i,x in enumerate(pos):
            for j,y in enumerate(pos):
                h,l=y-x
                c[3*(h+2)+l+1,k]+=a[i]*a[j].conjugate()
    # Integrate the summed broadband OTF on a uniform log-radius mesh.
    t=np.arange(-24,2,dt)
    r=np.exp(t)
    data=np.zeros((len(t),len(e)),complex)
    for b,g in zip(labels(pitch),c):
        for f,weight,amp in zip(q,rho,g):
            k=np.flatnonzero(np.abs(r/f-norm(b))<1)
            u=r[k,None]/f
            x=u*e[:,0]-b[0]
            y=u*e[:,1]-b[1]
            data[k]+=disk(np.hypot(x,y))*(weight*amp)
    out=(dt*r*np.exp(-1j*w[:,None]*t))@data
    return out,pitch,np.log(q),rho,c

def decode(data,e,w,gap=False):
    def residual(p):
        K=design(labels(p),e,w[1],64)
        z=lstsq(K,data[1],rcond=None)[0]
        return norm(data[1]-K@z)
    grid=np.linspace(1.07,1.63,29)
    j=np.argmin([residual(x) for x in grid])
    assert 0<j<len(grid)-1
    p=minimize_scalar(residual,bounds=(grid[j-1],grid[j+1]),
                      method='bounded',options={'xatol':1e-11}).x
    m=np.stack([lstsq(design(labels(p),e,u),row,rcond=None)[0]
                for u,row in zip(w,data)],axis=1)
    h=m[7]
    rows=np.arange(7)
    hank=h[rows[:,None]+rows]
    left,s,_=svd(hank,full_matrices=False)
    rank=np.sum(s>1e-4*s[0])
    if gap:rank=1+np.argmax(s[:-1]/s[1:])
    if rank==7:return p,None,None,None,s/s[0]
    sub=left[:,:rank]
    rot=lstsq(sub[:-1],sub[1:],rcond=None)[0]
    roots=np.linalg.eigvals(rot)
    z=np.sort(-np.angle(roots)/w[1])[::-1]
    weights=lstsq(np.exp(-1j*w[:,None]*z),m.T,rcond=None)[0].T
    return p,z,weights[7].real/np.exp(z),weights/weights[7],s/s[0]
def demo(dt):
    e=rays(112)
    w=8.*np.arange(13)
    data,p,z,r,c=generate(e,w,dt)
    pp,zz,rr,cc,s=decode(data,e,w)
    assert zz is not None
    print('mesh and inferred rank',dt,len(zz),'rank test',s)
    if dt==.004: return
    assert len(zz)==5
    errors=[abs(pp-p),max(abs(zz-z)),max(abs(rr-r)),np.max(abs(cc-c))]
    print("errors",dt,errors)
    assert max(errors)<1.e-3
demo(.004)
demo(.002)
demo(.001)
demo(.0005)

# Independent image-domain simulation, square pixel averages.
from scipy.special import j1
from scipy.ndimage import map_coordinates

def frame(n,quad):
    a=.09
    x=a*(np.arange(n)-n//2)
    nodes,weights=leggauss(quad)
    Y=np.zeros((n,n))
    for q,rho in zip(550/np.array([450.,500.,550.,600.,650.]),[.11,.19,.32,.23,.15]):
        c=(1+.29*np.cos(q*(1+np.arange(6))))*np.exp(
            1j*(q*np.array([.6,2.,1.,-1.,.35,-.22])+q*q*np.arange(6)*.21))
        c/=norm(c)
        def amplitude(u,l):
            return np.exp(-2j*np.pi*1.2743*q*np.outer(u,np.arange(l)))
        for r,wr in zip(nodes,weights):
            X=x+a*r/2
            U=amplitude(X,3)@c.reshape(3,2)
            for s,ws in zip(nodes,weights):
                Z=x+a*s/2
                V=amplitude(Z,2)
                arg=np.pi*q*np.hypot(X[:,None],Z)
                Airy=np.sqrt(np.pi)*np.divide(j1(arg),arg,out=np.full_like(arg,.5),where=arg>0)
                A=U[:,0:1]*V[:,0]+U[:,1:2]*V[:,1]
                Y+=wr*ws*rho*q*q/4*(Airy*np.abs(A))**2
    return a,Y
def read(a,Y,e,w):
    n=len(Y)
    R=2*n
    pad=(R-n)//2
    K=np.fft.fftshift(np.fft.fft2(np.fft.ifftshift(np.pad(Y,pad))))*a*a
    t=np.arange(-19,np.log(4.95),.001)
    r=np.exp(t)
    # Interpolate each Fourier ray. Array axes match physical x,y.
    data=[]
    from scipy.ndimage import spline_filter
    K=spline_filter(K.real)+1j*spline_filter(K.imag)
    for rows in np.array_split(e,8):
        x=r[:,None,None]*rows[None,:,:]*a
        Z=map_coordinates(K,(R/2+R*x).transpose(2,0,1),prefilter=False)
        Z/=np.prod(np.sinc(x),axis=-1)
        data.append((.001*r*np.exp(-1j*w[:,None]*t))@Z)
    return np.column_stack(data)
def sensor(n,quad):
    e=rays(112)
    w=8.*np.arange(13)
    raw=read(*frame(n,quad),e,w)
    pp,zz,rr,cc,s=decode(raw,e,w,gap=True)
    print('sensor n,quad,rank_fixed,rank_gap,pitch',n,quad,sum(s>1e-4),len(zz),pp)
    if len(zz)==5:
        _,p,z,r,c=generate(e[:1],w[:1],.01)
        print('errors',max(abs(zz-z)),max(abs(rr-r)),np.max(abs(cc-c)))
for n in (128,256,512):
    sensor(n,3)
sensor(512,5)
```
