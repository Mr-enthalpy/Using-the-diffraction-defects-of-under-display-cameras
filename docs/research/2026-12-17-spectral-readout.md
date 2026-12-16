# 从衍射读数直接提取光谱对比

2026-12-17 · 条件定理、解码公式与数值复核

[第三篇](2026-12-17-spectral-gain-quotient.md)证明了一副理想相机存在一条线性消元会丢掉的光谱方向。现在把这个缺口用作解码入口。我们不再指定光谱必须在一条已知直线上，也不要求知道逐带增益。下面的读出直接作用于图像。

* 空间变化由不超过两个独立模式组成时，求一个实对称 5 × 5 矩阵的中位特征值，就能取回五个带权强度。在矩阵层，它有最优的最坏噪声常数 1。
* 有三、四个模式时，上一种统一保证失效。保留线性变换的另外四列，就能逐图检查更强的保证。一般位置下，四个模式也可解。四列中即使只有一个独立方向，也可能足够。
* 两幅或多幅场景的五带谱可以任意不同。对严格正的光谱，在共同未知增益和各自未知亮度下，仍可读出全部可辨识的跨场景光谱对比。
* 将噪声计在原始读数上，另有一个最坏风险恰好最优的解码公式。它的连续子空间优化代价较高。前述 5 × 5 公式计算简单，两者不能混用噪声常数。

## 1　把四列有用信息留在读数里

以下固定第三篇的 14 × 14 数学相机。每幅图由五个 7 × 7 非负亮斑系数阵列生成，每带行列和为 7，另乘该带未知总权重 $q_b$。二维响应来自周期瞳面、相干衍射、有限像素和已知的交错滤色增益形状。读数按两轴交换对称化后取上三角，共 105 个实数。**只有理想例证已经证明以下代数结构。** 没有对实际系统 B 假定这些等式成立。

写 $y=Vq+UZ$。$Z$ 为 5 × 21 实矩阵，每行是该带从均匀亮度偏离的对称零边际坐标，已乘带权。这里允许 $q$ 为任意严格正五维向量。$U$ 作用于逐行展平的 $Z$。第三篇的定理 1、定理 4 及有理数证书给出以下事实。

1. 存在 $k_{550}=1$ 的向量 $k$ 和 5 × 21 矩阵 $W$，满足 $UW=Vk$。线性解出 $q^0,Z^0$，使 $q^0_{550}=0,\ y=Vq^0+UZ^0$。对真实 $a=q_{550}$ 有
   $q=q^0+ak,\ Z^0=Z+aW+H,\ UH=0$。
2. 所有这种 $H$ 的各行均在一个已知的 12 维空间 $\mathcal L$ 中。取其基行矩阵 $L$。堆叠 $L$ 与 $W$ 得到满行秩的 17 × 21 矩阵。

因此可构造矩阵 $T$ 与 $N$，满足

$$
LT=0,\quad WT=I_5,\qquad
LN=0,\quad WN=0,\qquad \operatorname{rank}N=4.
$$

$T$ 有五列，$N$ 的四列是堆叠矩阵的核基。$[T,N]$ 的九列恰张成 $\ker L$。对读数作固定线性运算，保留

$$
M=Z^0T=aI_5+ZT,\qquad B=Z^0N=ZN.
$$

上篇只使用 $M$。$B$ 与光谱缺口 $aW$ 完全解耦，它直接显示哪些带间变化已经在数据里留下了方向。下文的秩上限 $r$ 是对 $Z$ 的假设。若只关心读出公式，也可将它放宽为 $\operatorname{rank}(Z[T,N])\le r$。

## 2　不需求解特征多项式的重根

记 $\operatorname{sym}M=(M+M^\top)/2$。记 $\lambda_i$ 按实对称矩阵的特征值降序排列。对 $r\le2$，有

$$
\boxed{\quad q=q^0+k\,\lambda_3(\operatorname{sym} M).\quad}
$$

**证明。** 对 $R=ZT$，$\ker R$ 的维数至少为 3。在其上 $x^\top\operatorname{sym}(R)x=0$。任一三维正定子空间都必与该核有非零交，故不存在这种子空间。负定情形同理。因此 $\operatorname{sym}R$ 至多有两个正特征值、两个负特征值。中位数恰为零。加 $aI$ 即证。直接把对称部分当成秩二是错误的，它可以有秩四。

**噪声最优性。** 若 $M$ 上加任意扰动 $E$，中位读出的误差由对称矩阵极值原理界为 $\|\operatorname{sym}E\|_2\le\|E\|_2$，这里是谱范数。允许 $ZT$ 取零时，两个纯量阵 $(a\pm\epsilon)I$ 在半径 $\epsilon$ 下共用中点，故只观察这个矩阵的模型上，常数 1 不能改进。若 $R$ 仅近似秩二，误差至多 $\|E\|_2+\sigma_3(R)$，由截断奇异值分解即得。更直接地，无噪时真正的偏差恰是 $\lambda_3(\operatorname{sym}R)$。例如任意大小的斜对称项完全消失。这个条件允许某些高秩扰动。

对任意读出 $C_\ell=\ell^\top q$，也可直接构造矩阵

$$
M_\ell=(\ell^\top q^0)I+(\ell^\top k)\operatorname{sym} M.
$$

它的中位特征值就是 $C_\ell$，负倍率只反转次序。无需预先解出 $q$ 的全部分量。这里 $C_\ell$ 是带权光谱的线性泛函，未消除未知增益。

### 固定变换中的可优化部分

任意 $T'=T+NF$ 都合法，故 $M'=M+BF$。已知每个像素的协方差时，可以直接最小化 $\mathbb E\|\operatorname{sym}(\Delta M+\Delta B F)\|_F^2$。这只是 20 个系数的线性最小二乘。即使没有噪声统计，也可按单位坐标扰动的平方和优化。它不需要训练场景，不改变无噪恒等式。该准则优化的是矩阵误差上界的平方和，未证明使实际标量风险达到最优。第 5 节单独解决最坏标量风险。

## 3　用观测自己揭示的空间方向继续消元

某些秩三、秩四的场景比最难的秩二场景还容易解。计算

$$
\mathcal C=\operatorname{span}\{B,MB,M^2B,M^3B,M^4B\},\qquad c=\dim\mathcal C .
$$

这里取所有列的张成空间。它是包含 $B$ 列空间的最小 $M$ 不变子空间，由 Cayley–Hamilton 定理闭合。可以用正交迭代扩充基，避免显式取高次幂。$M$ 换成 $M+BF$ 不改变 $\mathcal C$，因为包含 $B$ 的子空间对二者的不变性等价。减去未知的 $aI$ 同样不改变它。令 $E$ 为 $\mathcal C^\perp$ 的正交列基。

**定理 1。** 对无噪合法读数，$c\le r$。若 $2r<5+c$，则

$$
\boxed{\quad a=\operatorname{median}\operatorname{eig}
\left(E^\top\operatorname{sym} M\,E\right).\quad}
$$

偶数维时两个中央特征值相等。也可只取 $\mathcal C_0=\operatorname{im}B$，届时用 $c_0=\operatorname{rank}B$ 替代 $c$。只要维数已经足够，无需再扩充。

**证明。** $\mathcal C$ 包含在 $\operatorname{im}[ZT,ZN]$ 中，因为 $B=ZN$ 且 $M=aI+ZT$。投到正交补后，$E^\top ZT E$ 的秩至多 $r-c$。矩阵大小为 $5-c$，所以 $2(r-c)<5-c$ 时用第 2 节证明即可。换成 $\operatorname{im}B$ 也满足同一维数估计。$\square$

| 假定的变化秩上限 | 仅由读数验证的充分条件 | 剩下的矩阵 |
|---|---|---|
| 2 | 无需额外条件 | 5 × 5 |
| 3 | 至少暴露两个独立方向 | 至多 3 × 3 |
| 4 | 暴露四个独立方向 | 1 × 1 |

在 $Z$ 的秩恰为 $r\le4$ 时，$\operatorname{rank}(ZN)=r$ 在一般位置成立。把 $Z=AB_0$ 写成满列秩与满行秩之积。$B_0N$ 的 $r$ 阶子式不同时恒零，因为 $N$ 满列秩，可选择左逆的前 $r$ 行。失败集合是因子空间中的真代数子集。把扰动缩小即可满足基准场景附近的正性。这里没有给真实场景指定概率。

**一列就能给出四维信息的例子。** 令 $S e_i=e_{i+1}$ 对 $i=1,2,3$ 成立，其余基向量映为零。令 $ZT=\delta S,\ ZN=\delta[e_1,0,0,0]$，$\delta\ne0$。由 $[T,N]$ 满列秩，可以右乘其左逆构造秩四的 $Z$，并用足够小的 $\delta$ 保持非负。此时 $\operatorname{rank}B=1$，但 $\mathcal C$ 由 $e_1,\ldots,e_4$ 张成。第五个方向直接读出 $a$。当 $\delta$ 很小时，这个代数事实会很难从含噪数据里确认。

### 条件不通过时，保留有限候选

对简化后的矩阵观测，$u$ 可作为标量且剩余项秩不超过 $r$ 的充要条件是

$$
\operatorname{rank}[M-uI,B]\le r .
$$

这是因为右乘 $[T,N]$ 可以实现任意 5 × 9 矩阵且不增加指定因子的秩。条件只对矩阵层充要，原始读数、非负性和其它物理约束可以排除更多候选。每个候选至少有 $5-r$ 个独立左特征向量同时消去 $B$，因此也消去 $\mathcal C$。不同特征值的空间为直和，故 $r<5$ 时

$$
\#\{\text{候选}\}\le \left\lfloor\frac{5-c}{5-r}\right\rfloor .
$$

在基 $[\mathcal C,E]$ 下也可直接检验 $E^\top M E-uI$ 的左核维数，因为 $\mathcal C$ 不变。这是控制论中 [PBH 检验的左特征向量形式](https://ee363.stanford.edu/lectures/inv-sub.pdf)在此处的应用。

**含噪时不直接数秩。** 若矩阵对的联合谱范数误差界为 $\eta$，则

$$
\{u:\sigma_{r+1}([\widehat M-uI,\widehat B])\le\eta\}
$$

给出合法标量的外包。对只保留矩阵层及该误差球的放宽问题，这是精确集合，由最佳低秩逼近即得。即使 $\widehat B$ 数值满秩，也不能据此断言无噪 $c=4$。

## 4　不指定光谱曲线时，究竟读出了什么

令场景 $j$ 的总谱份额为任意正向量 $p_j$，各分量和为 1。允许逐带不同空间分布，仍要求上述读出前提。令

$$
q_{jb}=\alpha_j g_b p_{jb},\qquad \alpha_j,g_b>0.
$$

同一 $g$ 跨场景共享。指定一个参考场景 0、一个参考带 $b_0$，对其余场景和波段计算

$$
\boxed{\quad C_{jb}=\log\frac{q_{jb}q_{0b_0}}{q_{jb_0}q_{0b}}
=\log\frac{p_{jb}p_{0b_0}}{p_{jb_0}p_{0b}}.\quad}
$$

把第 2 或 3 节的输出代入，即可从多幅衍射图像直接求 $C$。若 $b_0=550$ nm，$C_{jb}>0$ 表示相对于参考场景，波段 $b$ 相对 550 nm 的份额比上升。它并不意味着 $p_{jb}$ 自身一定变大。

**定理 2。** 在允许全部正的逐带增益、各场景任意正亮度、且标定不另限这些尺度的模型里，若 $q_j$ 已可读，则 $C$ 是总谱份额的最大不变量。它包含所有普遍可恢复的纯光谱关系。

**证明。** 设两组光谱给出同一 $C$。对每个 $j,b$ 记 $D_{jb}=\log p'_{jb}-\log p_{jb}$。则 $D_{jb}=D_{jb_0}+D_{0b}-D_{0b_0}$，所以 $p'_{jb}=u_jv_bp_{jb}$，其中两组因子均正。令 $\alpha'_j=\alpha_j/u_j,\ g'_b=g_b/v_b$，保持空间分布不变，所有 $q$ 和所有原始像素完全相同。这里采用的场景约束只需在这次变换下保持不变。对第三篇的标定模型同时令主臂未知因子乘 $v_b$ 即可。反向直接代入。$\square$

两场景五带时有四个独立数，选不同参考带只是换坐标。若只要一个表示变化大小的量，取 $C_{jb_0}=0$ 后的极差就得到两条总谱在正锥上的 [Hilbert 射影距离](https://proceedings.mlr.press/v221/nielsen23a/nielsen23a.pdf)。不要从这种距离单独推断材料身份。若存在已知零带，必须先限定共同正支撑或使用图上的环比值，不能直接对零取对数。

若每个直接读出的 $q$ 都有正的区间 $[l,u]$，对交叉比的分子取下端、分母取上端得到下界，交换端点得上界。上下界同号才能在这套误差界内确定变化方向。共享误差可使这个区间偏宽。

## 5　直接在原始读出中取得精确最坏噪声常数

上一节的比值以单图带权读出为基础。这里解决单图任一线性目标 $\ell(q)$ 的最坏误差。第 2 节常数 1 使用的是变换后的矩阵噪声。本节的范数直接定义在测量空间，允许像素误差不等方。

**一般设定。** 设有限维线性观测 $y=Vq+UZ+e$，$Z$ 有 $n$ 行、任意有限列，$\operatorname{rank}Z\le r$，$2r<n$。先在无界代数模型中取任意 $q,Z$，$\|e\|\le\epsilon$。对每个 $n-2r$ 维子空间 $S\subset\mathbb R^n$，求最小对偶范数的行 $w_S$，满足

$$
w_S V=\ell,\qquad w_S UZ=0\quad
\text{对每个满足}\quad S\subseteq\ker Z^\top\quad\text{的 }Z .
$$

这是一个普通的线性约束最小范数问题。定义 $\kappa=\sup_S\|w_S\|_*$，约束无解时记无穷。对五带秩二，$S$ 只是一条方向。取其单位向量 $v$，设 $J_v$ 的列张成 $v^\perp$，则解码权重须消去 $U(J_v X)$ 的所有列，同时读出 $V$ 上的目标。欧氏范数下取最小二乘伪逆即可。

**定理 3。** 若 $\kappa<\infty$，以下公式无噪时恰好给出 $\ell(q)$，含噪时最坏误差恰为 $\epsilon\kappa$，任何非线性规则都无法改进。定义

$$
\begin{aligned}
D_-(y)&=\sup_{\dim H=n-r}\ \inf_{\substack{S\subset H\\\dim S=n-2r}} w_S y,\\
D_+(y)&=\inf_{\dim H=n-r}\ \sup_{\substack{S\subset H\\\dim S=n-2r}} w_S y .
\end{aligned}
$$

取任一式或两者的平均。它们均为 $\kappa$-Lipschitz。若 $\epsilon>0$ 且 $\kappa=\infty$，无界模型最坏风险无穷大。

**上界。** 任何两个这样的 $H$ 至少相交 $n-2r$ 维。把一个公共的 $S$ 放入内层，立得 $D_-\le D_+$。真实 $\ker Z^\top$ 中含一个 $H_*$，其中每个 $S$ 的读出均在 $\ell(q)\pm\epsilon\kappa$ 内。故 $D_-$ 不低于区间下端，$D_+$ 不高于上端。所有行的范数有共同上界，取上、下确界不破坏该 Lipschitz 界。无须假定最优行随方向连续。

**最优下界。** 固定 $S$，在子空间 $S\subseteq\ker Z^\top$ 上，最小对偶范数等于

$$
\sup_{\|Vq+UZ\|\le1,\ S\subseteq\ker Z^\top}|\ell(q)|.
$$

事实上目标若在观测核上不为零，两边都是无穷。否则它在观测像上定义线性泛函，按 Hahn–Banach 等范数延拓即可。任何这里的 $Z$ 都具有秩至多 $2r$，所以可写为两个秩至多 $r$ 的矩阵之差。将 $q$ 同样分成差，整体乘 $2\epsilon$，得到两个合法解释，其读出相距至多 $2\epsilon$。在共同中点任一解码器最坏误差至少是目标差的一半。对每个 $S$ 取上确界得到所需下界。$\square$

这个分解也说明为什么在设计方向读数时要消去至多 $2r$ 维的空间变化，虽然每个场景只允许 $r$ 维。它精确对应两个场景可以共同制造的差。

### 光学算例中的含义和限制

对本例取 $n=5,r=2$，$\ell(q)=q_{550}$。每个 $v$ 已有一个可行行，即 $v^\top M(y)v$ 对 $y$ 的线性系数。因此 $\kappa$ 有限。若统一使用这些行而不逐方向求最小范数，两个子空间公式由 Courant–Fischer 原理恰好退化为第 2 节的中位特征值。允许逐方向独立选择权重，就不再要求方向函数是同一矩阵的二次型。

本例若不设总亮度上界且 $q$ 可任意取正，原始 105 维对称读出上的最优下界仍可实现。给两幅场景的 $q$ 同时加足够大的相同正向量，使带权足以容纳所需的两个空间变化。变化除以带权后可在全 1 基准附近实现，不改变目标差和观测差。选择对称场景也使完整图中没有额外反对称信息。如果传感器有饱和上限，可以在正基准有严格余量时先固定一个任意逼近最优的有限差，再令 $\epsilon$ 足够小。由此得小噪声一阶常数，不能径称有限大噪声下仍然最优。真实像素噪声若与亮度相关，须另处理。

还可从 $D_-(y)-\epsilon\kappa$ 和 $D_+(y)+\epsilon\kappa$ 取得保守区间。更窄的有效区间为 $[D_+(y)-\epsilon\kappa,D_-(y)+\epsilon\kappa]$，因为两者各自均有误差保证。此结论不要求区间内每一点都有真实场景实现。

这里的连续子空间优化给出解析最优值和存在公式。下列程序未穷尽所有方向，也未计算 $\kappa$ 的精确数值。有限方向抽样没有自动继承子空间必相交的保证。

## 6　数值复算与已有工具

使用第三篇的带积分矩阵。以下结果为浮点现象，未参与上述定理证明，未作 Lean 验证。第三篇的 Lean 文件只证明那里指明的代数分界。数值例证没有读取手机原始数据或保留波段。

* 对每个变化秩 1、2、3、4 生成 64 个算例，输入两条不受前文一参数族限制的正谱，交替使用不同的亮度与共同的未知增益。每个 6 × 6 对称系数块的元素绝对值除以带权后至多 0.02，乘相邻差分后每格变化至多 0.08，故都满足正性。使用简化的 $\operatorname{im}B$ 投影，256 例中最大带权绝对误差约 $1.04\times10^{-8}$。秩三、四算例采用已知秩上限，未从含噪数据估计真实秩。
* 两幅场景相对 550 nm 的对数交叉比，按波长排序为 $(1.080913,-0.305382,0,1.049164,-0.240843)$。它们和直接使用场景谱计算的结果吻合。
* 按 105 个坐标的单位扰动优化 $T$ 后，读出到对称矩阵的线性映射的 Frobenius 范数由 332.33 降至 79.44。输入欧氏范数、输出矩阵展平欧氏范数下的算子范数由 331.81 降至 71.34。单一试探方向的最小行范数约 1.2584。最后一个数仅是 $\kappa$ 下界的数值线索，前面的范数是上界的数值线索，两者差距不能解释为已获得同等去噪提升。
* 额外核对一条可见方向经重复作用生成四个方向的例子。没有用浮点近零来证明严格的维数结论。

对称中位数使用经典[特征值交错与惯性理论](https://www.cambridge.org/core/books/abs/matrix-mathematics/interlacing-and-inertia/3F70EDC2AB6370725A6D81D86839600A)。空间信息的利用也与[由已知行列还原矩阵的 CUR 分解](https://arxiv.org/abs/1907.12668)有关。本文的作用是从特定衍射算子的消元中找到相应的可见矩阵，以及给出作用于原始数据的方向读出公式。检索不能证明首创性。

下面代码接续同一版本的[第三篇附录](2026-12-17-spectral-gain-quotient.md)，在同一 Python 命名空间执行。使用 Python 3.8 与 NumPy 1.24.4。

```python
# Continue in the namespace of the preceding spectral-gain certificate.
from numpy.linalg import svd, inv, norm as size2, eigvalsh
D0=np.linalg.pinv(real(C).T)[:,12:]
N0=svd(real(C).T,full_matrices=True)[2][17:].T
R0=inv(real(A))
G=np.zeros((105,105))
G[cols]=R0[:101]
G=G.reshape(5,21,105)
k0=np.array(k,float)
Q0=np.zeros((5,105))
Q0[[0,1,3,4]]=R0[-4:]
def sym(X):
    return (X+X.swapaxes(0,1))/2
def op(T):
    return np.einsum('abi,bc->aci',G,T)
J0=op(D0)
basis=np.stack([sym(op(N0@e.reshape(4,5))).ravel() for e in np.eye(20)],axis=1)
delta=np.linalg.lstsq(basis,-sym(J0).ravel(),rcond=None)[0].reshape(4,5)
T1=D0+N0@delta
J1=op(T1)
for Jt in (J0,J1):
    print('sym F,2',size2(sym(Jt)),size2(sym(Jt).reshape(25,-1),2))
print('Q',size2(Q0,2))
def form(y):
    return (Q0@y, np.einsum('abi,i->ab',J1,y), np.einsum('abi,i->ab',op(N0),y))
def decode(y,r):
    h,M,Bs=form(y)
    if r<=2:
        E=np.eye(5)
    else:
        left,vals,_=svd(Bs,full_matrices=True)
        assert vals[r-1]>1e-10
        E=left[:,r:]
    return h+k0*np.median(eigvalsh(E.T@sym(M)@E))
rng=np.random.default_rng(20261217)
us=real(U)
vs=real(V)
qp=np.array([[.28,.06,.19,.31,.16],[.14,.12,.28,.16,.3]])
gains=np.array([1.3,.5,1.8,1.1,.9])
true=qp*gains*np.array([[1.4],[.7]])
result=[]
for r in (1,2,3,4):
    err=[]
    for it in range(64):
        qq=true[it%2]
        zz=rng.standard_normal((5,r))@rng.standard_normal((r,21))
        zz*=.02/abs(zz).max()
        # Normalize each spatial block by its physical brightness budget.
        zz*=qq[:,None]
        y=vs@qq+us@zz.ravel()
        got=decode(y,r)
        if r==2 and it<2:result.append(got)
        err.append(abs(got-qq).max())
    print('rank',r,'max error',max(err))
    assert max(err)<1e-7
def contrast(pair):
    x,y=pair
    z=np.log(x/y)
    return z-z[2]
print('contrast',contrast(result))
assert size2(contrast(result)-contrast(qp))<1e-7
# One side direction can generate the other three.
H=np.zeros((5,5))
H[1,0]=H[2,1]=H[3,2]=1
B1=np.eye(5)[:,:1]
given=np.column_stack([H,B1,np.zeros((5,3))])
z4=given@np.linalg.pinv(np.column_stack((T1,N0)))
z4*=.02*min(true[0])/abs(z4).max()
h,M,Bs=form(vs@true[0]+us@z4.ravel())
# Check reachability in the exact small-block model separately from float formation.
Mref=true[0,2]*np.eye(5)+z4@T1
Bref=z4@N0
assert size2(M-Mref)<1e-7 and size2(Bs-Bref)<1e-7
print('synthetic block formation errors',size2(M-Mref),size2(Bs-Bref))
Rmat=np.column_stack([np.linalg.matrix_power(H,i)@B1 for i in range(5)])
assert np.linalg.matrix_rank(Rmat)==4
# A fixed direction gives a numerical lower bound candidate for the raw noise problem.
v=np.array([-.2749832,.44637002,.7434461,.24915264,-.33218805])
Left=svd(v[None,:])[2][1:].T
F0=np.column_stack((vs[:,[0,1,3,4]],us@np.kron(Left,np.eye(21))))
res=vs[:,2]-F0@np.linalg.lstsq(F0,vs[:,2],rcond=1e-13)[0]
print('single direction',1/size2(res))```
