# 两个大素因子与逐行估计

**第 59 轮，2026-12-14。** [第 58 轮](058-split-modulus.md)找出了右除数上的一个大素因子。回到原来的莫比乌斯权，在左边也能找到这样一个因子。以下是纸面归约。

## 留下哪些项

沿用[第 55 轮](055-four-corners.md)的 $Z_{pq},B,U,L$。素数 $p,q$ 满足

```math
n^{7/16} < q < p,\qquad q\le n^{0.494},\qquad pq\le n^{1.00005}.
```

下文 $I_p$ 已与上述条件给出的区间相交，可以逐行任取， $|\lambda_p|\le1$。固定 $0 < \delta\le0.00001$，令

```math
D=n^\delta,\qquad S=n^{0.04885},\qquad J=n^{0.05055}.
```

从 $J$ 向下二分，取 $T=J/2^i>S$， $i$ 为非负整数。定义两组正整数对

```math
\begin{aligned}
\mathcal D_T&=\{(\ell,a):\ell\text{ 为素数},\ \ell>S,\ a < D,\quad
                 \max(S,T/2) < \ell a\le T\},\\ \mathcal J_T&=\{(r,k):r\text{ 为素数},\ r>Tn^{0.0119},\ rk\le U\}.
\end{aligned}
```

写 $d=\ell a,\ j=rk,\ y=n-pdh$。对任意固定 $A>0$，逐个充分大的整数有

```math
\begin{aligned}
\sum_p\lambda_p\sum_{q\in I_p}Z_{pq}
={}&\sum_T\sum_p\sum_{q\in I_p}\lambda_p(\log p)(\log q)
\sum_{(\ell,a)\in\mathcal D_T}\sum_{(r,k)\in\mathcal J_T}
\mu(a)\mu(k)\\ &\quad\cdot\sum_{\substack{h\ge1,\ y>0\\ j\mid y}}
\left(\mathbf1_{q\mid y}-\frac1q\right)+O_{A,\delta}(nL^{-A}).
\qquad (1)
\end{aligned}
```

两个大素因子都唯一， $\ell\le T$， $k < n^{0.00175}$。即使两边的余因子都是一，括号仍可取负值。

## 先处理左侧

展开左商 $u$ 上的权 $C(u)$，写 $u=dh$。左商下截点可先删去，因为 $p\le n^{0.56255}$，受影响的左频率至多 $n^{0.56255+1/3}$ 个。每个频率的总权至多 $n^{o(1)}$。在其余推导中保留 $pdh < n$。

* 对 $d < D$，把 $x=pd$ 的指数记为 $a_0$，标记指数为 $\alpha,\rho$。由 $a_0\le\alpha+0.00001$，有 $5a_0/2+\rho < 31/16$， $8a_0+29\rho < 147/8$， $28a_0+61\rho < 355/8$，均有固定余量。中间一条至少留出 $0.00052$。因此可用[第 57 轮式 (6)](057-six-cycle.md)的小除数证明，这部分用不到该轮另设的短段衔接条件。这里只对 $x,q,j$ 作倍比切分，仍按原行取区间。
* 对 $D\le d\le S$ 用[第 56 轮式 (2)](056-inner-divisors.md)，因为 $2(0.494)+6(0.04885)=1.2811 < 41/32$。对 $J < d\le U$ 用[第 48 轮式 (1)](048-moving-short.md)，因为 $2(0.494)+1/16=1.0505 < 1.05055$，另两条上端限制也有余量。两处均取 $t=d,m=ph$。

在 $S < d\le J$ 内只需考虑平方自由的 $d$。以下两步用第 56 轮消去仍有短因子的项。

1. 若存在属于 $[D,S]$ 的素因子，取其中最小的 $t$，写 $d=tw$。条件是 $t$ 为该区间内的素数，且小于 $w$ 的所有不小于 $D$ 的素因子。
2. 否则，若小于 $D$ 的全部素因子之积至少为 $D$，按升序取乘积首次达到或超过 $D$ 的前缀 $t$，仍写 $d=tw$。要求 $w$ 无 $[D,S]$ 中的素因子，且 $P^+(t) < D$， $t/P^+(t) < D\le t$， $P^+(t) < P^-(w)$。这里 $P^+,P^-$ 分别为最大和最小素因子，空集的最小值取正无穷。由此 $t < D^2 < S$。

两步都由严格的素因子次序保证 $(t,w)=1$，所以 $\mu(d)=\mu(t)\mu(w)$。把 $w$ 与 $p,h$ 合并成 $m=pwh$。比较素因子大小、限制 $S < tw\le J$ 及 $q\in I_p$，均可按[第 47 轮](047-row-intervals.md)用区间几何和分离。每个 $m$ 的分解数至多 $\tau(m)^2$，只产生固定次对数损失。于是每步都符合第 56 轮的系数条件。

剩下的 $d$ 必有大于 $S$ 的素因子，否则 $d < D$。因 $S^2>J$，这个素因子 $\ell$ 只出现一次，其余部分 $a < D$。反过来 $\mathcal D_T$ 中每一项的分解也唯一，允许把 $\mu(a)=0$ 的项写回去。

## 右侧只中心化一次

固定 $T$，以 $t=d,\ m=ph$ 对余下的完整右除数和应用第 58 轮的证明。左侧选择条件全都可以放在 $d$ 的权中。先分离 $q\in I_p$，再在完整的 $j\le U$ 上减去素数模平均，最后才筛选 $j$ 的最大素因子。右商下截点的删除及被减平均的估计仍分别用该轮第一步和[第 19 轮式 (4)](019-fixed-divisor.md)。

把第 58 轮的阈值改成 $Z=Tn^{0.0119}$。令 $\xi=\log_n T$，用该轮末节的符号，新的约束为

```math
\begin{gathered}
7/16\le\rho\le0.494,\quad 0.04885\le\xi\le0.05055,\quad
l+i\le1/16,\quad j_0\le1/16,\\ 0\le l\le\xi+0.0119,\qquad i=0\ \text{或}\ 2l\ge\xi+0.0119.
\end{gathered}
```

这里以 $j_0$ 表示第二个内除数的指数。移出全部因子、最大素因子或最短前缀的规则没有变化。碰撞指数为 $2\rho+l-1-\xi\le-0.0001$，四个谱指数也均至多 $-0.0001$。因此小公因子损失和倍比误差可以吸收。只剩 $r>Z$，由 $Z>n^{0.06075}$ 得 $k < n^{0.00175}$。此时 $\mu(d)=-\mu(a)$， $\mu(j)=-\mu(k)$。恢复逐行区间即得 (1)。

## 核验范围

[PrimePair.lean](../lean/PrimePair.lean) 中 `B33.pair_wedge`、`B33.pair_cofactors`、`B33.pair_spectrum` 核验三段拼接、余因子上界与谱指数，`B33.large_prime_unique` 和 `B33.pair_moebius` 核验大素因子的唯一性与符号。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/PrimePair.lean
```

公理仅有 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化。式 (1) 尚未将第 57 轮的逐行消去范围推过 $221/448$，高乘积区整体的下界仍未证。
