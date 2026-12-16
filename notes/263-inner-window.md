# 在反演系数内部再找一个短窗口

**第 263 轮，2026-12-16。** 本轮研究[第 260 轮](260-smooth-cut.md)中 $a=1$ 的支，即 $m$ 没有不超过 $Y=\exp(L^\xi)$ 的素因子。此时 $R^\sharp=R$，对更大的最小素因子应用[第 258 轮](258-witness-weights.md)的配对，除了 $U$ 窗口，还有 $D$ 窗口。后者也能用[上轮](262-two-prime-difference.md)的尺度估计。

## 结论

保持 $0 < \xi < \delta < \eta/4$，取固定 $\gamma>\xi$、 $0 < c\le0.007$，要求

```math
\gamma+c\left(1+\log\frac{2(1-\xi)}c\right)<\epsilon_0=\eta/2 .
\qquad (1)
```

记 $J$ 为下列集合的指示。

```math
Y < P^-(m)\le X_1=\exp(L^\gamma),\qquad
\#\{p\mid m:p\le U,\ p\ {\rm prime}\}\le c\log L .
```

则对充分大的偶数有 $\Re F(n)=[(1-J)R^\sharp,(1-J)R^\sharp]+o(n)$。可以同时使用上轮的删点。例如 $\xi=0.015,\delta=0.0155$ 时，最小素因子不超过 $Y$ 的点仍按上轮只限制 $(Y,U]$ 内的种数。对于最小素因子超过 $Y$ 的点，下表两行可取并集。

| 最小素因子的上限 | $c$ |
| --- | --- |
| $\exp(L^{0.016})$ | 0.0036 |
| $\exp(L^{0.020})$ | 0.003 |

分别使用 $\log(2/0.0036)<6.4$ 和 $\log(2/0.003)<6.6$ 可验 (1)。

## 反演系数内部的配对

只需看平方自由的 $m$。其余点有 $m/\mathrm{rad}(m)>Y$，按[第 257 轮](257-tolerant-sieve.md)可忽略。写 $r=c\log L+15$，则 $\omega(m)\le r$。取 $x=P^-(m)$。第 258 轮式 (1) 的第二段绝对值至多

```math
\sum_{\substack{uv=m\\D/X_1 < v\le D}}|\beta_v(m)|.
```

由[第 249 轮](249-short-interpolation.md)的定义，低标记部分至多 $O(L)$，因为 $v\le D$ 至多含一枚低标记。另一部分为

```math
\sum_{\substack{b\mid v\\b>B}}\mu(v/b)\log(m/b)\, C_U(b).
```

对每个 $b$ 取 $p=P^-(b)$，把 $C_U(b)$ 中的 $d,pd$ 配对。若 $p>n^{0.01}$，全部这样的 $b$ 至多 $2^{100}$ 个，且 $\tau(b)\le2^{100}$，这些项合计为 $O(L)$。否则在 $s\le\log p < 2s$ 中按 $s=(\log Y)/2,\log Y,2\log Y,\ldots$ 分层， $s\le0.01\log n$。置 $W=\max(Y,e^s)$。非零配对要求

```math
d\mid b,\quad p\nmid d,\quad Ue^{-2s}< d\le U,\quad P^-(d)>W.
```

写 $v=dh$。给定 $d,h,p$，除数 $b$ 由 $b/d$ 确定，而 $b/d\mid h$ 的所有素因子均不小于 $p$。即使 $p=W$，可选的 $b/d$ 也最多 $2\cdot2^{\omega_{>W}(h)}$ 个。这里 $\omega_{>W}$ 计超过 $W$ 的不同素因子。给定 $v$ 只有至多 $r$ 个 $p$。因此

```math
|\beta_v(m)|\ll L^{1+o(1)}
\left(1+\sum_s\sum_{\substack{dh=v\\ Ue^{-2s}< d\le U\\ P^-(d)>W}}
2^{\omega_{>W}(h)}\right).
\qquad (2)
```

这里的配对只在 $b$ 内进行， $v$ 的区间和 $\mu(v/b)$ 都不变。

## 先固定短除数

记 $t=c/(2(1-\xi))$。按[第 261 轮](261-rough-budget.md)估计与 $|P|$ 的反射，用 $yq=n-m$ 表示标记， $g=(n,y)\le n^{0.01}$，权至多 $L|C_U(y)|$。式 (2) 中的常数项直接筛 $u,v,q$， $v$ 的窗口需 $O(L^\gamma)$ 个倍比段。对超过 $Y$ 的筛素数，命中 $u$ 或 $v$ 都给 $t$，得到

```math
\ll nL^{\gamma-\epsilon_0+2t(1-\xi)-c\log t+o(1)} .
\qquad (3)
```

考虑其余项。固定 $s,d,y$，要求 $dhu+yq=n$。对 $v$ 的一个倍比段 $(Z,2Z]$ 取 $Z/d < h\le2Z/d$ 和 $u\le n/Z$。上轮的公因子分配用 $d$ 作固定系数，未筛主项至多 $n(d,g)/(dy)$ 乘分配数。合计 $y$ 后，除 $n/d$ 外，标记商权和公因子的代价至多 $\tau((d,n))^4 L^{1-\epsilon_0+o(1)}$。矩形边长至多 $n^{1/2+o(1)}$，因为 $Z=n^{1/2+o(1)}$， $Ue^{-2s}>n^{0.04}$。对全部 $d\le U$，两类误差的指数至多 $1/16+1.5\cdot0.5382+o(1)$ 和 $1/16+0.5+0.01+o(1)$。

仍筛到 $n^{1/(\log L)^2}$，不筛整除 $2ndy$ 的素数。不允许命中 $q$，也不允许 $\ell\le Y$ 命中 $hu$。对 $\ell>Y$，命中 $u$ 给 $t$，命中 $h$ 给 $t$，但当 $\ell>W$ 命中 $h$ 时给 $2t$。两者同时命中可给零。真解的 $d,h,u$ 两两互素，故乘积乘 $t^{\omega(d)-r}$ 控制 $2^{\omega_{>W}(h)}$。由与上轮相同的局部密度计算，整个筛乘积至多

```math
L^{-3+2t(1-\xi)+o(1)}(L/s)^t.
```

另一方面，一维筛给出

```math
\sum_{\substack{Ue^{-2s}< d\le U\\ P^-(d)>W}}
\frac{\tau((d,n))^4 t^{\omega(d)}}d
\ll s L^{-1+o(1)}(L/s)^t .
```

确实分成 $O(s)$ 个倍比段，在上轮式 (5) 的证明中，对不超过 $W$ 的筛素数给零，超过 $W$ 的给 $t$。大素数的倒数和至多 $\log(L/s)+O(1)$，即使 $W$ 已经超过筛限也成立。各段下端至少为常数倍的 $n^{0.04}$，取整误差仍可吸收。于是这两个估计额外产生的因子为

```math
\frac sL (L/s)^{2t}\le1.
```

合计 $O(\log L)$ 层和 $O(L^\gamma)$ 个外段，再计入 $t^{-r}$，仍得 (3)。

## 另一窗口与两侧合并

第 258 轮式 (1) 的第一段，先固定 $x$。此时上轮关于 $M(m)-A(m,xv)$ 的证明可直接取 $a=x$。因为 $x$ 是素数，在 $U/x < v\le U$ 上 $C_{U/v}(x)=1$。所有剩余因子都超过 $Y$，且 $x\le X_1=n^{o(1)}$，所以上轮的矩形误差和局部权不变。取整误差里允许再乘 $X_1$，主项中以

```math
\sum_{\substack{Y < x\le X_1\\ x\ {\rm prime}}}
\frac{\tau((x,n))^4}x\log x
\ll \log X_1=L^\gamma
```

代替第 261 轮式 (3) 的积分。这个界由素数对数和的初等上界分部求和得到。故第一段也满足 (3)，其指数常数部分由 (1) 严格为负。

自反射按第 257 轮用 $y=1$，只在一侧保留窗口。两侧各用 $L4^r$，筛权取 $0.01$，所得指数至多 $-1+\gamma+0.03+2c\log(400)+o(1)$。两行取并集和与旧的按全部种数删点的交叉项同理，窗口数指数取较大值，种数上限也取较大值。与上轮不限光滑部分种数的删点配对时，放上轮的点在左侧，本轮放在右侧，用第 261 轮末节的交叉项估计。按最大素因子分行的变差仍然合格，因此可以双侧删除。

式 (2) 的最小素因子是对每个 $b$ 单独选择的。下一步检查能否在整个余权中分别对 $b$ 和 $m/b$ 用此方法，直接控制带有指定近根除数的点。没有窗口条件的剩余反射仍须逐偶数估计。

## 严格核验范围

[InnerWindow.lean](../lean/InnerWindow.lean) 中 `B33.add_inner_window`、`B33.inner_window_primes`、`B33.inner_choice`、`B33.inner_lengths`、`B33.inner_sieve_logs`、`B33.inner_sieve_cost` 核验逐项配对、两因子的素因子下限、整除关系及数值余量。按[第 1 轮环境](001-signed-overlap.md)，在 `lean` 目录内执行

```sh
export LEAN_PATH=.
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -o DivisorPair.olean DivisorPair.lean
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false InnerWindow.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计与原命题尚未形式化。
