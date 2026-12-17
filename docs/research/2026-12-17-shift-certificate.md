# 一张有限的标定图怎样担保连续位置上的五带读数？

2026-12-17 · 光谱总量、未知场景位置与一个超过 440 倍的条件性比较

[上一篇 §8](2026-12-17-soft-edges.md)暴露了一个问题。在原点标定时很好用的光谱读数，移动场景后会产生很大的偏差。把振荡的振幅交给额外的自由参数，还可能给出数学上很低的光量误差和物理上不可能的振幅。本篇把问题反过来。给定各带在原点的一幅有限参考图，能否直接证明一个像素读数对**整个连续位置集合**都有效？

本文给出两个结果。

* 对采样频带有余量的系统，有限参考图可转换为一个分块多项式。它同时给出未知物点位置下的读数、截窗误差与标定误差。再将位置消去，可计算一个与知道真实算子时的最优最坏风险相比较的保证。该比较不需要先辨识商用版图。
* 对一个具体的衍射模型，场景窗口只有 $97\times97$ 个标量样本。各带在 $[-2,2]^2$ 内任意分布，总光量归一。固定外瞳、总透过功率、采样格、空间先验和噪声。周期方孔阵列的五个光量分量最大绝对误差可保证小于 $0.00052$。均匀衰减整方孔即使已知全部光学参数，任意算法也有至少 $0.23$ 的最坏误差。两侧来自独立的上、下界，没有用拟合残差或条件数之比代替性能之比。

这是固定参数和固定目标的条件定理。面积、样本数和归一噪声都不是 Axon 20 的估计。没有证明上述比值对任意视场、任意谱宽、任意噪声、其它光圈或任意目标成立。

## 1　哪些标定误差会随着位置进入求逆

[系统 B 的模型契约](https://github.com/Mr-enthalpy/optic_system/blob/ece93e53bd5ccc8c8a1bab42bf47bc9c6793de38/docs/reports/2026-11-30-psf-model-contract.md)要求把共同的微观几何、采集特有的位移和照明、未分离的背景分别处理。以下推导从系统辨识与场景观测共享的有效响应出发。假定局部等晕，场景各物点及各离散谱线按强度相加。每带响应内部可以有任意相干交叉项。取一个标量采样格，中心间距为 1，已知固定的像素平均可以包含在响应中。记 $P_j$ 为第 $j$ 带非负、单位积分的有效强度响应。假设
$$
\operatorname{supp}\widehat P_j\subset[-b_j,b_j]^2,\qquad b_j<1/2 .
\tag{1}
$$
这可来自瞳差集的外界，不能从标称波长或一张粗标定图的观感推断。真实等晕范围、折叠、同色子阵列与视场原点需另外验证。本篇不假定系统 B 已满足 (1)。

写 $\Lambda_R=\{-R,\ldots,R\}^2$。标定与场景分别给
$$
\begin{aligned}
c_j(q)&=P_j(q)+d_j+e_j(q),\qquad q\in\Lambda_{R+L+K-1},\\
y(q)&=\sum_j\int_{[-L,L]^2}P_j(q-x)\,d\mu_j(x)+d_y+e_y(q),
\qquad q\in\Lambda_R .
\end{aligned}\tag{2}
$$
$L\ge1,K\ge1$ 为整数。$d_j,d_y$ 是每幅图自己的任意常数暗场，$\|e_j\|_2\le\eta_j$，$\|e_y\|_2\le\epsilon$。每带有效场景 $\mu_j\ge0$，$m_j=\|\mu_j\|$，$\sum m_j=1$。上界也适用于 $\sum m_j\le1$，除非明确用了总量等式。单位光量取已经吸收各带响应倍率的量。这里需要归一化的点参照，未知源尺寸、谱线混合或曝光增益不自动等于 (2) 的噪声。若有跨帧漂移，还须保证真实场景时的点响应在标定允许范围内。给出该范围本身是实验任务。

用 $\Pi$ 表示从窗口向量减去均值的正交投影。常数背景可经 $\Pi$ 完全商掉。之所以这样做，是因为在最坏比较中两套世界可以各选一个背景使差向量的均值为零，且投影后余弦、位移或其它非恒定误差并没有被消掉。

### 1.1　只使用有限参考图的平移公式

先处理一维。写 $x=l+u$，$l$ 为整数，$u\in[0,1]$。以 $1-K,\ldots,K$ 为节点取 Lagrange 基 $p_j(u)$，用
$$
(S_x c)(q)=\sum_{j=1-K}^K p_j(u)c(q-l-j).
\tag{3}
$$
整数边界处相邻两式一致，$x=L$ 取左侧段。二维按轴作张量积。标定窗口正好含全部所需位置。它保留常数，且有两个同时成立的界
$$
\begin{aligned}
\|S_x e\|_{\ell^2(\Lambda_R)}&\le\|e\|_{\ell^2(\Lambda_{R+L+K-1})},\\
\|P(\cdot-x)-S_x P\|_{\ell^2(\Lambda_R)}
&\le 4b\,\sin^{2K}(\pi b).
\end{aligned}\tag{4}
$$
这里的 $P$ 在第二项中用其格点值。第一式即使输入噪声没有频带限制也成立。这一点不能从求和权重的绝对值之和得到。居中 Lagrange 滤波器的[幅频上界](https://www.dsprelated.com/freebooks/pasp/Lagrange_Frequency_Response_Magnitude.html)已有讨论。以下给出包含余差的推导。

**证明。** 把节点中心移到 $1/2$，令 $t=u-1/2$，$z=\sin^2(\omega/2)$，$|\omega|\le\pi$。乘子去掉共同相位后，就是在半整数节点上对 $e^{it\omega}$ 的插值，变换号反过来只差共轭。对 $|\omega|<\pi$ 有
$$
e^{it\omega}
=\cos(\omega/2)\sum_{r\ge0} A_r(t)z^r
+i\,2t\sin(\omega/2)\sum_{r\ge0} B_r(t)z^r,
$$
$$
A_0=B_0=1,\qquad
\frac{A_{r+1}}{A_r}=\frac{(2r+1)^2-4t^2}{(2r+1)(2r+2)},\quad
\frac{B_{r+1}}{B_r}=\frac{(2r+1)^2-4t^2}{(2r+2)(2r+3)} .
\tag{5}
$$
递推按连乘理解，不除以零。将两项代入 $f''(\omega)+t^2 f(\omega)=0$ 并匹配初值即得，级数在 $z<1$ 收敛。在节点 $\pm(j+1/2)$ 处两级数都从 $r=j+1$ 开始为零。各取 $r<K$ 的部分后关于 $t$ 的总次数不超过 $2K-1$，故正是 (3)。

在 $|t|\le1/2$ 时两组系数非负且递减。截断后的实部和虚部绝对值分别不超过真值，因此乘子模不超过 1，端点取连续极限。又因 $A_{r+K}\le A_r$ 以及 $B$ 同理，两个余项的模分别不超过对应原分量绝对值乘 $z^K$，故复余差至多 $z^K$。噪声在标定窗口外补零，应用离散 Parseval 再裁窗，得到第一式。对实际响应，(1) 给出无折叠的 Fourier 级数表示，两轴相乘的余差至多 $2\sin^{2K}(\pi b)$，$\|\widehat P\|_2\le2b$ 因为 $\|\widehat P\|_\infty\le1$。这证明 (4)。$\square$

因此用 $A_j(x)=\Pi S_x c_j$ 表示可能点源的名义测量向量时，对每个位置有
$$
\|\Pi P_j(\cdot-x)-A_j(x)\|_2\le
\gamma_j=\eta_j+4 b_j\sin^{2K}(\pi b_j).
\tag{6}
$$
已给定参考图时无需寻找实现这个上界的实际瞳。若标定兼容集为空，任何保证都没有物理内容。§3 将构造确实兼容的周期孔阵列。

### 1.2　标定误差并非要在每个物点付一次

对权重 $w$ 要求 $\sum w=0$，令
$$
r_j(x)=\langle w,S_xc_j\rangle-\ell_j .
$$
一幅场景的标定误差在读数中恰以
$$
\sum_j\left\langle e_j,\ \int S_x^*w\,d\mu_j(x)\right\rangle
\tag{7}
$$
出现，整体符号随定义而定。同一带所有位置共用同一个误差向量。对独立的标定误差球，固定场景时 (7) 的最坏绝对值恰为 $\sum_j\eta_j\|\int S_x^*w\,d\mu_j(x)\|_2$。在不知道位置且允许所有光量集中到一点时，取最大的点源代价就足够。若有已知的几何漂移方向，可以先把积分向量投到对应误差空间；若各带来自相同扰动，要先按共同扰动的作用合并再取对偶范数。独立球的等式只描述误差球放宽，实际物理版图未必能实现每个扰动方向。

读出 $\ell\cdot m$ 时，一个无需内部参数的充分界为
$$
\left|\langle w,y\rangle-\ell\cdot m\right|
\le \max_j\{\sup_x |r_j(x)|+\gamma_j\|w\|_2\}
+\epsilon\|w\|_2 .
\tag{8}
$$
这里并未把标定误差当成独立同分布的场景噪声。$r_j$ 是每个单位方块中的双变量多项式，把它改写为 Bernstein 基，逐块系数的绝对值最大者即为可验证上界。该界覆盖连续物点、任意非负混合及不同波段的独立空间形状。

## 2　无需辨识全部参数，读数离最优恢复还有多远？

对任意固定标量目标 $\ell$，令
$$
B_\ell(s)=\inf_{\sum w=0}
\left\{\frac{\max_{j,x}r_j(x)-\min_{j,x}r_j(x)}2+s\|w\|_2\right\}.
\tag{9}
$$
这里用 $\sum m_j=1$，并允许给读数加一个常数以居中。若只知总量至多 1，在求极值时加入空场景的零读数。$r_j$ 可替换为任意连续名义点响应给出的残差。对估计五维向量、损失为最大分量绝对误差，取五个标量结果的最大值即可。

**定理 1。** 名义模型 $A$ 的最优最坏绝对误差就是 $B_\ell(s)$，即使允许非线性解码。对于任意与 (2) 兼容的真实光学算子 $P$，记知道它时的最优风险为 $B_{\ell,P}(\epsilon)$，给定参考数据但不知道真实算子时的联合风险为 $B_{\ell,\rm joint}$。设 $\gamma=\max_j\gamma_j$，$\epsilon>0$。则
$$
B_{\ell,P}(\epsilon)
\le B_{\ell,\rm joint}
\le B_\ell(\epsilon+\gamma)
\le (1+2\gamma/\epsilon)B_{\ell,P}(\epsilon).
\tag{10}
$$
最后的 $P$ 可以取兼容集内**任何一个**。因而只要 (6) 远小于场景误差预算，标定所得信息已经足以逼近逐个已知算子的最优精度。反向不成立，例如纯常数暗场再大也不贡献 $\gamma$。当 $\epsilon=0$ 时仍有中间的上界，没有最后的比值保证。

**证明。** 在窗口均值已消去的空间取
$$
\mathcal C=\operatorname{conv}\{(A_j(x),\ell_j):j,x\}.
$$
这是有限维紧凸集，恰为所有无噪输入、目标对。将 $\mathcal C$ 与其自身相减再除以 2，并给观测坐标加半径 $s$ 的球，得到中心对称紧凸集 $K$。$K$ 在目标轴的正向截距给出两世界不可分下界，因为两幅观测可加噪声后相同。对任意 $\tau$ 大于该截距，点 $(0,\tau)$ 与 $K$ 严格分离，分离法向量的末坐标必正，可归一为 1，前面写为 $-w$。支撑函数即为 (9) 的花括号。因此截距等于 (9)，而 (9) 由仿射读出达到或逼近。这里是确定性凸集下的几何论证，和[最优恢复中对仿射读数的研究](https://web.stanford.edu/dept/statistics/cgi-bin/donoho/wp-content/uploads/2018/08/SEOR.pdf)有共同背景。未使用高斯噪声假设。

由 (6) 真实数据偏离名义数据至多 $\gamma$。反过来固定任一兼容 $P$，名义数据也能用真实算子加相同大小的误差来表示。因此中间两步分别是 $B_{\ell,\rm joint}\le B_\ell(\epsilon+\gamma)\le B_{\ell,P}(\epsilon+2\gamma)$。由 (9) 可知风险对预算是非负凹函数，放大预算至多同比放大风险，得 (10)。$\square$

这不能保证任意一组手工生成的 $w$ 都接近最优。式 (10) 控制的是对名义参考图优化后的读数，任意候选 $w$ 另用 (8) 或 (9) 的目标值验证。若关心特定光谱对比，(7) 还让人看出优化时具体应当压低标定误差的哪一个方向。

## 3　同功率、同外瞳、同噪声的一次严格比较

两副瞳均由相同的轴向函数作二维乘积，瞳位移为 $n\xi$，$n=9,10,11,12,13$。采用标量 Fraunhofer 与点采样。没有把曝光模型、照度或相机 ADC 量化引入本例。

* 第一副每轴 8 个等间隔开区，节距 $7/20$，每个开区宽 $7/40$，中心关于零点对称。透射为 1 或 0。二维为 64 个方孔。每轴总透光长度 $7/5$，外宽 $21/8$。
* 第二副为相同外宽的整方孔，二维复振幅透射常数取 $(7/5)/(21/8)=8/15$。两副瞳的 $\int |F|^2$ 都是 $(7/5)^2$。均匀衰减保证通过功率相同，归一化后常数消掉。

令 $t=7x/(40n)$。由相干积分，两个归一的一维点响应为
$$
p_n(x)=\frac{7}{320n}\operatorname{sinc}^2(t)
\left[2\sum_{r\in\{1,3,5,7\}}\cos(2\pi r t)\right]^2,\qquad
q_n(x)=\frac{21}{8n}\operatorname{sinc}^2\!\left(\frac{21x}{8n}\right),
\tag{11}
$$
其中 $\operatorname{sinc}(x)=\sin(\pi x)/(\pi x)$，在 0 取 1。二维响应为相应两轴乘积。没有删去任何孔对。共同频带上界为 $b=21/(8\cdot9)=7/24$。

**定理 2。** 取 $L=2,R=48,K=44$，每带参考窗 $187\times187$，场景窗 $97\times97$。对 (2) 的五带光量，以最大分量绝对误差计，$\epsilon=10^{-6}$。

1. 第一副有一个固定线性读数，在所有上述场景及任意常数背景上误差小于 $0.00052$。甚至允许实际点响应与第一副的理想归一参考阵列在参考窗内相差每带 $\ell^2$ 至多 $10^{-7}$（扣掉任意常数），只要仍满足 (1) 及共享响应条件。这里的 $10^{-7}$ 是**总容差**。例如实测参考与名义参考的差以及测量与场景之间的误差各占 $5\times10^{-8}$ 即足够，不能把名义偏差当作已知测量精度。
2. 第二副即便光学算子和背景完全已知，任意解码器也有超过 $0.23$ 的最坏误差，仅考察 500 nm 有效光量就成立。

故两副相机在指定问题上的最优最坏误差相差超过 440 倍。这是有理数证书和连续界得到的保守比值下界。没有估计真实比值上限。相同功率不保证现实中光子噪声、饱和与动态范围相同，本比较固定的是确定性加性误差球。

### 3.1　周期孔阵列的上界

脚本用浮点线性代数**搜索**五列候选权重，随后独立取整数网格的权重与参考值验证。只要整数检验通过，搜索的最优性和浮点奇异向量的准确性均不参与证明。

权重按两轴反射及坐标交换对称。用 $(p,q)$，$0\le p\le q\le48$ 代表像素轨道，每个轨道重数为 $(1+\mathbf1_{p>0})(1+\mathbf1_{q>0})(1+\mathbf1_{p\ne q})$。每个像素的实际权重为一个有符号整数除以 $10^9$；脚本中是返回数组 $Z$ 的对应行。中心值修正确保和精确为零。逐列整数检查 $\|w\|_2<430$。

以 $10^{15}$ 为分母构造一维参考值的有理近似，误差不到 $2\times10^{-15}$，见 §3.3。两轴乘积每样本误差小于 $5\times10^{-15}$。参考窗内的 $\ell^2$ 差因此小于 $10^{-12}$。对每个带、每个输出，先算像素权重对整数位置参考的响应，减去应有的单位矩阵元素。再作 (3) 的分段插值。这与直接对标定图平移后再内积相同，因插值保常数。两个位置坐标各自只需 $[0,1]$ 和 $[1,2]$。对称性只用于名义参考，扰动项可以不对称。

记 $d=2K-1$，Lagrange 基的分子
$$
\prod_{i\ne j}(u-i)=\prod_{i\ne j}[-i(1-u)+(1-i)u].
$$
右边按 $u^r(1-u)^{d-r}$ 展开再除以 $\binom dr\prod_{i\ne j}(j-i)$ 就给出 Bernstein 系数。公分母 $d!\operatorname{lcm}_{r}\binom dr$ 足够。两轴逐一变换，脚本对全部分块、全部带与目标的系数用整数检查最大绝对值小于 $4\times10^{-5}$，实算最大约 $3.521\times10^{-5}$。Bernstein 基非负且和为 1，故这个界对整个连续区域成立。

最后 $\sin^2(7\pi/24)=(1+(\sqrt6-\sqrt2)/4)/2<0.63$。由 (8) 得误差小于
$$
4\times10^{-5}+430\left(10^{-6}+10^{-7}+10^{-12}
+\tfrac76(0.63)^{44}\right)<0.00052 .
\tag{12}
$$
若数据有常数暗场，不必估计其幅度。超出常数的空间背景未获免除，必须计入误差或重建一套消去子空间。

### 3.2　均匀整方孔的下界

取每轴 8 个位于 $[0,2]$ 的十六分之一格点，系数搜索使用它们的反射与交换轨道。每个轨道是一幅单位质量图，取全体八个像的等权平均，有重合时仍按八项计。五条谱线的带符号系数 $e_i/10^{12}$ 经整数检查，总和为零、绝对值和至多 2。正负部分分别给非负的两套场景。若质量不足 1，在两世界加上同一背景场景补足即可。质量差按带约为
$$
(-0.179685,\ 0.471589,\ -0.346916,\ -0.001303,\ 0.056315).
$$
整数检验第二个分量严格大于 0.46。

直接在全部 $97^2$ 个像素上按 (11) 第二式求和，使用同样的有理近似。在没有任何暗场差的情况下，两个窗口观测的欧氏距离算得约 $1.7481\times10^{-6}$，严格检查小于 $1.99\times10^{-6}$。函数近似的误差在两幅图之差中至多 $2\cdot97\cdot 5\times10^{-15}$，故真实距离小于 $2\epsilon$。两组读数均可在噪声预算内移到同一中点，标定相同，任何解码器的 500 nm 误差在至少一幅场景上超过 0.23。$\square$

### 3.3　计算误差怎样进入证明

用 Machin 恒等式 $\pi=16\arctan(1/5)-4\arctan(1/239)$，各取前 40 项，交错余项和小于 $10^{-54}$。代码检查所用 $40$ 位定点常数与截断值相差小于 $0.5\times10^{-40}$。对 $\pi$ 乘有理数的三角函数先按周期取 $[-\pi,\pi]$，输入误差小于 $2\times10^{-40}$。逐次定点乘法递推 Taylor 项，每次舍入误差小于 $10^{-40}$，后继绝对放大倍数之和小于 $\exp(3.15)$，一共不足 33 项。正弦最后为 63 次项、余弦 64 次，截断余项至多 $3.15^{65}/65!$。所以三角值误差小于 $10^{-35}$。非零 sinc 的原始分母绝对值大于 $0.01$，**并未将分母按周期取模**。用 $|A|\le8$ 控制余弦和可见，在最后除法前传入的一维误差远小于 $10^{-20}$。向下取整到 $10^{-15}$ 网格给出上述 $2\times10^{-15}$ 界。验证阶段的乘积矩阵用 Python 整数，有限整数类型仅在小整数索引、候选和已控大小的初值中使用。

## 4　哪些假设真正不可略去

**原点图像不一定代表其它位置。** 若撤去 (1)，同一套整数点采样可对应不同的连续响应。举一维例，令 $p(x)=a\operatorname{sinc}^2(ax)$，$0<a<1/2$，取 $p_\pm(x)=p(x)(1\pm\sin(2\pi x))$。两者非负、总量相同、在每个整数点完全相等。它们由相距 1 的两个相同矩形孔加相对相位 $\pm\pi/2$ 后归一产生。横移四分之一格后，两者在所有整数位置一副全暗，另一副加倍。乘上同一纵向核得到二维例子。这是[第十篇的精确共振机制](2026-12-17-cutoff-circles.md)。一次原点参考的误差为零，仍不能给出 (6)。需要额外的几何信息、其它采样相位或不同像素积分条件。

**恢复的是小区域内的五个总量。** 若位置范围扩大，(3) 要更多标定边距，(8) 要覆盖更多位置。若不约束位置，固定窗口上远处点源几乎不可见。若同一位置的五带光量已足够作为目标，则不需要逐像素物方重建。这里没有在未知大场景中同时为每个重叠小区做过分离，也没有把两个瞳的比较解释成实际手机的收益。对 (2) 的强归一化、抗混叠、点源、场景范围与噪声条件，系统 B 暂无对应验收。

## 5　可复算证书

Python 3.13.5、NumPy 2.5.4、SciPy 1.18.1，保留全部断言。两个证明只要求各自找到一个候选。不同数值库即使返回不同候选，也必须通过所有整数阈值。未做形式证明、设备操作或实测数据拟合。已核对插值和最优恢复的相关文献，未确认具体组合定理的首创性。

```python
import numpy as np
from scipy.linalg import svd
R,L=48,2
P,Q=np.triu_indices(R+1)
a=np.arange(R+1)
mult=(1+(P>0).astype(int))*(1+(Q>0).astype(int))*(1+(P!=Q).astype(int))
dc=np.sqrt(mult)
assert sum(map(int,mult))==(2*R+1)**2
def trial(bars,sigma):
    N=10 if bars else 8
    cs=np.cos((np.arange(N)+.5)*np.pi/(2*N))*L
    if not bars:cs=np.round(cs*16)/16
    I,J=np.triu_indices(N)
    def psf(x):
        if not bars:return (21/(8*n))*np.sinc(21*x/(8*n))**2
        t=7*x/(40*n)
        A=2*sum(np.cos(2*np.pi*i*t) for i in (1,3,5,7))
        return 7/(320*n)*np.sinc(t)**2*A**2
    bmat=[]
    for n in range(9,14):
        X=(psf(a+cs[:,None])+psf(a-cs[:,None]))/2
        bmat.append((X[I[:,None],P]*X[J[:,None],Q]+X[J[:,None],P]*X[I[:,None],Q])*(dc/2))
    C=np.vstack(bmat)
    T=np.repeat(np.eye(5),len(I),axis=0)
    if bars:
        C-=np.outer(C@dc,dc)/(dc@dc)
    else:
        C-=C.mean(axis=0)
        T-=T.mean(axis=0)
    U,d,V=svd(C,full_matrices=False)
    W=V.T@((d/(d*d+sigma*sigma))[:,None]*(U.T@T))
    if bars:
        W-=np.outer(dc,dc@W)/(dc@dc)
        Z=np.rint(W/dc[:,None]*10**9).astype(np.int64)
        Z[0]-=mult@Z
        print("bounds",np.max(abs(C@(Z*dc[:,None]*1.e-9)-T)),np.linalg.norm(Z*dc[:,None]*1.e-9,axis=0))
        return Z
    E=T-C@W
    E-=E.mean(axis=0)
    f=E/np.maximum(abs(E).sum(axis=0)/2,np.linalg.norm(C.T@E,axis=0)/(2.e-6))
    return cs,I,J,C,T,f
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
def response(n,k,bars):
    d=40*n if bars else 128*n
    r=7*k if bars else 21*k
    t=(trig(r,d,True)*d*M)//(PI*r) if r else M
    A=2*sum(trig(2*i*r,d,False) for i in (1,3,5,7)) if bars else M
    num,den=(7,320*n) if bars else (21,8*n)
    return (num*B*t*t*A*A)//(den*M**4)
def array(n,offset,bars):
    return np.array([[response(n,abs(i-u),bars) for i in range(-R,R+1)]
                      for u in offset],dtype=object)
def lower():
    x,i,j,_,_,f=trial(False,1.e-5)
    assert max(abs(16*x))<=32 and np.array_equal(x*16,np.rint(x*16))
    assert np.array_equal(i,np.triu_indices(8)[0]) and np.array_equal(j,np.triu_indices(8)[1])
    D=10**12
    e=np.rint(.99*D*f[:,1]).astype(np.int64)
    e[0]-=e.sum()
    assert sum(map(int,e))==0 and sum(abs(int(v)) for v in e)<=2*D
    assert sum(map(int,e.reshape(5,-1)[1]))*100>46*D
    den=8*D*B**2
    J=0
    for n,h in zip(range(9,14),e.reshape(5,-1)):
        # Signs and coordinate exchange give 8 points, with repeats allowed.
        a=16*np.arange(-R,R+1)
        b=np.rint(x*16).astype(int)
        X=np.array([[response(n,abs(int(v-u)),False)+response(n,abs(int(v+u)),False)
                     for v in a] for u in b],dtype=object)
        T=np.zeros((len(b),len(b)),dtype=object)
        for r,s,k in zip(i,j,h):
            T[r,s]+=int(k)
            T[s,r]+=int(k)
        J+=X.T@T@X
    norm2=sum(int(y)**2 for y in J.flat)
    print("pair",e.reshape(5,-1).sum(axis=1)/D,(norm2/den**2)**.5)
    assert norm2*(10**8)**2<199**2*den**2
lower()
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
def upper():
    U,H=bernstein()
    W=trial(True,6.e-7)
    den=10**9
    worst=0
    # Reflections reduce the support box to [0,2]^2.
    # The 2-D calibration is the product of two copies of X/B.
    for n in range(9,14):
        X=array(n,list(range(1-K,K+2)),True)
        # Use symmetry to collapse signed pixel offsets.
        X[:,R+1:]+=X[:,R-1::-1]
        X=X[:,R:]
        for j in range(5):
            w=np.zeros((R+1,R+1),dtype=object)
            for p,q,b in zip(P,Q,W[:,j]):w[p,q]=w[q,p]=int(b)
            assert sum(int(b)**2*int(c) for b,c in zip(W[:,j],mult))<(430*den)**2
            assert sum(int(b)*int(c) for b,c in zip(W[:,j],mult))==0
            Y=X@w@X.T-int(j+9==n)*den*B**2
            for x,y in ((0,0),(0,1),(1,1)):
                E=U@Y[x:x+2*K,y:y+2*K]@U.T
                top=max(abs(E.min()),abs(E.max()))
                worst=max(worst,top)
        print("checked",n,worst/(H**2*den*B**2))
    assert 25000*worst<H**2*den*B**2
upper()
```
