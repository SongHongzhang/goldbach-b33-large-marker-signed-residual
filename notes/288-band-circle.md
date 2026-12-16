# 在同一个频率上合计完整右权的分块

**第 288 轮，2026-12-16。** [上轮](287-witness-differences.md)在三因子商上估计了真实符号。现在保留[第 284 轮](284-power-band.md)的整个右权，利用其自由余因子，直接在全圆作比较。下文是纸面估计。

## 允许的左商与右标记

置 $N\le n\le2N,\ L=\log(2N),\ B=\lfloor n^{1/3}\rfloor,\ X=n^{1/16}$。两枚标记均为素数，

```math
n^{7/16} < p\le n/(B+1),\qquad n^{7/16} < q\le n^s,\qquad 1/2\le s < 2/3 .
```

预给三组复权，记 $\mathcal V(u)=|u_N|+\sum_{N < n\le2N}|u_n-u_{n-1}|$。假设对固定的 $K$ 有

```math
\mathcal V(w_\bullet(p)),\ \mathcal V(\gamma_\bullet(q))\le L^K,\qquad
\mathcal V(f_\bullet(a))\le L^K\tau(a)^K.
```

可预先对每个 $p$ 和每个 $a$ 分别给定一个区间 $H_p,D_a$，要求 $q\in H_p\cap D_a$。例如 $q < p$。再令 $p\in I,\ q\in J$。令 $T_n$ 取以下任一种，

```math
C_X(v)=\sum_{j\mid v,\ j\le X}\mu(j),\qquad
T_{\lambda,k}(v)=-\sum_{\substack{rb\mid v,\ b\le n^\lambda\\ (X/b)^k < r\le X/b,\ r\ {\rm prime}}}\mu(b),
```

其中 $0.001915\le\lambda\le0.010,\ 0.9\le k\le0.96936$。设

```math
S(n)=\sum_{\substack{pa+qv=n\\ a,v>B}}
 w_n(p)f_n(a)\gamma_n(q)(\log p)(\log q)T_n(v).
```

对任意固定 $A>0$，有 $C=C(A,K)$ 使

```math
\boxed{\#\{n\in[N,2N]:\sup_{I,J,T_n}|S(n)|>NL^{-A}\}
\ll_{A,K,s} N^{2s-7/8}L^C .}
\qquad (1)
```

区间 $I,J$ 以及右权的类型、两参数都可逐目标决定。左侧可选[第 281 轮](281-edge-slopes.md)的粗数、非粗数、两窗未命中、 $C_X(a)$ 的任一符号或某个给定值。对每个固定 $a$，每个约数只在常数个端点处改变归属，总变差满足假设。不能对每个目标任意重选所有左标记相位。

## 比较项逐个目标估计

先去 $v>B$，只费 $O(N^{s+1/3+o(1)})$，因为正整数 $h=qv$ 不超过 $n^s B$ 的部分按约数界合计即可。写 $T_n(v)=\sum_{j\mid v}c_j$。有 $j\le X < q$ 且 $|c_j|\le1$，在幂区间中 $r>N^{0.04725}$ 为 $j$ 的唯一最大素因子。于是实际项在 $h=n-pa>0$ 上用的权为 $\sum_j c_j\mathbf1_{qj\mid h}$。分成中心项与比较项，

```math
\sum_j c_j\left(\mathbf1_{qj\mid h}-q^{-1}\mathbf1_{j\mid h}\right)
\quad\text{与}\quad q^{-1}T_n(h).
```

比较项先固定 $q$。此时 $q\in H_p$ 与 $q\in D_a$ 分别放入两组左权。按第 284 轮式 (3) 或[第 275 轮式 (3)](275-sign-fibres.md)，对 $p,a$ 的和可任意省对数。允许约数幂是因为在 $P < p\le2P$ 上作柯西时第一因子平方只须 $\sum_{a\le n/P}|f_n(a)|^2\ll(n/P)L^{O_K(1)}$，第二因子不含 $f_n$。合计 $\sum_q(\log q)/q$ 和其余的对数幂仍有任意精度。这一步不把权分成时间块。

## 一致的绝对和

记 $M=\lceil(2N)^{s+1/16}\rceil$， $e(t)=\exp(2\pi it)$。对 $N^{7/16}< q\le(2N)^s,\ j\le(2N)^{1/16}$ 设

```math
K_{qj}(\theta)=\sum_{h\le2N}
  (\mathbf1_{qj\mid h}-q^{-1}\mathbf1_{j\mid h})e(h\theta),\qquad h\ge1 .
```

[第 35 轮](035-cofactor-average.md)的近似给出更便于切块的形式，

```math
\sup_\theta\sum_{q,j}|K_{qj}(\theta)|\ll ML^3.
\qquad (2)
```

取既约 $c/d$， $d\le4M,\ |\theta-c/d|\le1/(4Md)$。对 $l=qj$ 或 $l=j$，若 $d\nmid l$，相应的倍数和绝对值为 $O(\Vert cl/d\Vert^{-1})$。在第一组中 $qj$ 唯一决定 $q,j$，故按模 $d$ 合计至多 $O((M+d)L)$。第二组先对 $j$ 同样求和，再付 $\sum_q1/q$。若 $d\mid l$，依该轮将倍数和换成

```math
\frac1l\int_0^{2N}e(x(\theta-c/d))\,dx+O(1).
```

离散误差合计可接受。 $d\mid j$ 时两个积分在单个 $K_{qj}$ 内恰好抵消。仅余 $d\mid qj,\ d\nmid j$，强迫 $q\mid d$。这至多涉及 $O(L)$ 枚标记，每枚的积分代价 $\ll (N/q)L\ll ML$，因 $1-7/16\le s+1/16$。得到 (2)。

## 固定斜率时的平方平均

先按[第 47 轮](047-row-intervals.md)分离 $q\in H_p\cap D_a$。在长度大于 $2N$ 且至多 $4N$ 的循环群上展开该区间截至 $[1,2N]$ 的指示，第 $t$ 个系数取最短代表后不超过 $O(1/(1+|t|))$。提出这个合计至 $O(L)$ 的包络，余下的是固定的有界 $(p,a)$ 联合系数与 $q$ 上的相位。只在中心项中这样做。

固定 $k$。左侧以 $p$ 和时间作二进分块。将每对 $p,a$ 的权写为从 $N$ 到 $n$ 的增量和，首值也计一次。 $a>B$ 本身单调， $p$ 的两个截点可并入 $I$，无需假设 $n/(B+1)$ 单调。右边按 $q$、 $\gamma$ 的增量时间、 $j$ 分块。幂区间情形再按 $b$ 和 $b r^{1/k}$ 的秩分块，因为下端严格等价于 $X < b r^{1/k}$。并列值一起取舍。每一坐标按排序后的位置分割，每个区间每层至多两块。两组时间分别处理。每层所有块的权都已与 $n$ 无关。

固定各坐标的层数。左块 $i$ 按 $m=pa\le2N$ 合并，记其傅里叶和为 $P_i$。同层全部左块在 $m$ 的系数绝对和至多 $L^{O_K(1)}\tau(m)^{O_K(1)}$，由乘积总变差及表示数界即得。右块 $l$ 对应的和为 $Q_l=\sum_{q,j}a_{l,q,j}K_{qj}$，每对 $q,j$ 有 $\sum_l|a_{l,q,j}|\ll L^{K+1}$。故

```math
\sum_i\int_0^1 |P_i|^2\ll NL^{O_K(1)},\qquad
\sup_\theta\sum_l|Q_l(\theta)|\ll ML^{O_K(1)}.
```

第二式在同一频率上用 (2)。于是 $P_i Q_l$ 的第 $n$ 个系数 $Z_{il}(n)$ 满足

```math
\sum_{n,i,l}|Z_{il}(n)|^2
\le\int_0^1\sum_i|P_i|^2\left(\sum_l|Q_l|\right)^2
\ll NM^2 L^{O_K(1)}.
```

按[第 34 轮](034-box-energy.md)用柯西合计选中块和所有层数组合，区间上确界只花固定次对数。恢复行区间的有限傅里叶和时，在平方和范数中用三角不等式。除以 $N^2L^{-2A}$ 即得固定 $k$ 的指数。

## 斜率跳点

只须对 $k$ 作间距至多 $L^{-D-1}$、点数 $O(L^{D+1})$ 的均匀网格。对每个 $b$，换到相邻网格点改变的 $r$ 位于对数长度 $O(L^{-D})$ 的区间。即使计入两个端点并放宽到所有整数，倒数和仍只有 $O(L^{-D}+N^{-0.04725})$。因此改变的 $j$ 的倒数和为 $O(L^{1-D})$。

对中心项在 $h$ 处的改变，用相应的两种倍数指示的正和作上界，计入右系数的模长，记为 $W(h)$。放宽所有行限制后有

```math
\sum_{h\le2N}W(h)\ll NL^{O_K(1)-D},\qquad
W(h)\ll L^{O_K(1)}\tau(h)^2 .
```

若左侧绝对权合计为 $Z(m)$，则 $\sum Z^4\ll NL^{O_K(1)}$。按第 35 轮，两次柯西给出

```math
\left(\sum_{0 < h < n}W(h)Z(n-h)\right)^2
\le \left(\sum W\right)\left(\sum W^2\right)^{1/2}
                 \left(\sum Z^4\right)^{1/2}
\ll N^2L^{O_K(1)-D}.
```

取 $D$ 足够大，再合并网格例外集即可。比较项始终在真实参数处估计。这证明了 (1)。

## 用途与核验

$s=0.510$ 时例外指数为 $0.145$。与[第 36 轮](036-multiple-projection.md)相比，同一标记上限的指数相同，这里让一侧采用非线性的左商选择，另一侧允许完整幂区间，并能同时保留预给的标记权。第 284 轮将原计数替换成两个商权的估计仍只用到 $s=0.510$。若要按 $C_X(a)$ 的值逐层取绝对值后求和并带固定次多项式权，先截到 $|C_X(a)|\le L^E$，对这固定次对数个层提高精度后合并。尾部用 $\mathbf1_{|C_X(a)|>L^E}\le\tau(pa)L^{-E}$ 和两侧固定阶约数矩，取 $E$ 充分大即可。

[BandCircle.lean](../lean/BandCircle.lean) 的 `B33.band_kernel`、`B33.band_square`、`B33.band_residue`、`B33.band_turn`、`B33.band_count` 核验块权绝对和、共同频率的平方界、积分配对代数、严格截点的等价及指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/BandCircle.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化。下一步检查[第 217 轮](217-above-root.md)的移位内积能否保留这些新权。逐偶数下界未证。
