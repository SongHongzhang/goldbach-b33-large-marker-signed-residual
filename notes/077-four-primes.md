# 四个素因子与两个除数的联合限制

**第 77 轮，2026-12-15。** 将两个标记各换成两个素数的乘积。把其中最小的素数放进内和，再按两个模数的实际大小选择完成求和的方向。这样能同时限制四个素因子和两个除数的乘积。裁剪后的比较项需要重新估计。以下为纸面推导。

## 剩下的整数和

用[第 65 轮](065-row-spectrum.md)的 $Z_{pq},U,B,L$。在 $n^{0.5039} < q < p\le n^{0.5234}$ 内取区域 $\Omega$，允许附加固定有限个乘积比较的布尔组合，指数为固定有理数。例如可去掉[第 72 轮](072-tilted-region.md)已控的区域。设 $r_1,r_2,r_3,r_4$ 是有序的四个素数，允许相等。等式右端重新定义 $p=r_1r_2,\ q=r_3r_4$。置

```math
\alpha=\log_n p,\quad \rho=\log_n q,\quad
\xi=\log_n d,\quad i=\log_n j,\quad u=\min_k\log_n r_k,
\qquad
S=\frac{\alpha+\rho+\xi+i}2+u+\frac{\max(0,u-1/4)}2 .
```

对每个充分大的整数 $n$ 及任意固定 $A>0$，有

```math
\begin{aligned}
\sum_{\substack{(p,q)\in\Omega\\p,q\ {\rm prime}}}Z_{pq}
&=\frac14\sum_{\substack{r_1,r_2,r_3,r_4\ {\rm prime}\\  (r_1r_2,r_3r_4)\in\Omega}}
(\log p)(\log q)
\sum_{\substack{d,j\le U\\S>0.82030}}\mu(d)\mu(j)
\sum_{\substack{k,l\ge1\\pdk+qjl=n}}1\\ &\quad+O_A(nL^{-A}).
\end{aligned}
\qquad (1)
```

右端必有

```math
u>0.2344,\qquad
\xi+i>1.89060-\alpha-2.5\rho\ge0.05870 .
\qquad (2)
```

当 $\alpha\le0.51$ 时，更有

```math
r_k>n^{0.2478}\quad(1\le k\le4),\qquad
dj>n^{0.1056},\qquad \min(d,j)>n^{0.0431}.
\qquad (3)
```

因此只看 $\alpha+2.5\rho\le1.76560$ 的部分，右端为空。第 72 轮第二块用的是 $1.765575$ 和 $\rho\le0.50445$。这里略微扩大了该边界，但只对所述区域的总和成立，未保留任意逐行系数。

## 两次换标记

依[第 69 轮](069-twin-marker.md)式 (2)，取对称平滑权 $\psi$，先保留

```math
E(x,y)=\sum_{\substack{k,l\ge1\\xk+yl=n}}\psi(xk/n)
-\mathbf1_{g\mid n}\frac{ng}{xy}\int_0^1\psi,\qquad g=(x,y).
```

将 $x=pd,\ y=qj$ 代入。商下截点的代价至多 $n^{0.5234+1/3+o(1)}$，平滑两端省固定幂次。原来的完整密度用末节的完整区间估计。令 $P$ 表示素数对数权， $T$ 表示[第 71 轮](071-paired-factors.md)的双素数权 $S_t$，取 $t=0.23436$。用恒等式

```math
P(p)P(q)-T(p)T(q)
=P(p)(P(q)+T(q))-T(q)(P(p)+T(p)).
```

每个标记截面都是有界个区间，按顺序拆成区间即可。两项分别用第 71 轮式 (1) 和它的交换式，后者用到 $E(x,y)=E(y,x)$ 且对侧可为合数。误差省固定幂次。展开 $T(p)T(q)$ 有四个有序素因子及系数 $(\log p)(\log q)/4$，暂时 $u>t$。

## 用实际长度选择方向

只需消去 $S\le0.82030$ 的中心化项。最小素因子并列时用原序中首个。将 $\alpha+\xi,\rho+i$ 从大到小写成 $a,y$，较大者在左，等长时保持原序。仅选中的一个素因子入内和。若在右，令 $v=u$，否则 $v=0$。按[第 60 轮](060-swap-means.md)对数分离所有乘积比较，包括最小者、方向及 $S$ 的两支。指数清分母后整数乘积之比的不同取值间距至少为 $n^{-O(1)}$，故只损失固定次对数。每一外组的表示数为约数级。这一步需要对展开后的四个素数分离，单有原标记的区间截面并不足够。

令 $h=a+y-1$。用第 71 轮的分组证明，保留第 72 轮式 (3) 中 $u>1/4$ 的分支。由于 $y\le a\le0.5859$，三个相对指数满足

```math
\begin{aligned}
h-u&< -0.06256,\\ 2h-y+v&\le1.5a+0.5y+S-2\le-0.00790,\\ \frac{\max(a,y)+y}2+u+\frac{\max(0,u-1/4)}2-0.8203125
&=S-0.8203125\le-0.0000125 .
\end{aligned}
```

这里用零频估计时已经限制了 $S$，无需它在保留区也为负。取相交倍比块、分配公因子及平滑截频的损失充分小，就得到统一的幂次节省。余下若 $u\le0.2344$，则 $S\le0.5859+0.2344$，矛盾。因此可以去掉初始的 $u>t$。再由 $2u\le\rho$ 及 $\rho>1/2$ 得到 (2)。若 $\alpha\le0.51$，用 $a,y\le0.5725$ 及 (2) 便得 (3)。

## 裁剪后的密度

对 $S>0.82030$ 的部分不能直接套用完整除数和。按 $\xi\ge i$ 与 $\xi < i$ 分开，固定四个素数与较小除数。较大除数在一个区间内，且由 (2) 其指数严格大于 $0.02935$。可以显式把这个下端加入区间。以下令较大者为 $j$，另一种情况交换两侧。

按第 69 轮用 Ramanujan 和将 $g\mathbf1_{g\mid n}$ 写成 $\sum_{r\mid pd,\ r\mid qj}c_r(n)$。若 $r\le n^{0.001}$，因标记素因子够大，条件就是 $r\mid d,\ r\mid j$。对任意固定 $K$，在刚得到的区间 $I$ 上，

```math
\sum_{\substack{j\in I\\r\mid j}}\frac{\mu(j)}j
=\frac{\mu(r)}r\sum_{\substack{rv\in I\\(v,r)=1}}\frac{\mu(v)}v
\ll_K \frac{\tau(r)^{O(1)}}r L^{-K}.
```

这里 $\tau$ 是约数个数。用[第 47 轮](047-row-intervals.md)所用的受限莫比乌斯和估计，两个端点除以 $r$ 后都至少为 $n^{0.02835}$，取整只损失常数。空区间直接略去。原始完整区间 $j\le U$ 只用上端。对 $r\mid d$ 求绝对值花 $O(L/r)$，四个素因子的倒数权及对数只花固定次对数。最后用第 69 轮的 $\sum_r |c_r(n)|\tau(r)^C/r^2$ 估计。大 $r$ 时全部取绝对值、放宽裁剪，直接沿用该轮尾界，因四个素因子重组为两个标记后表示数至多为约数级。故新旧密度均有任意次对数节省。去掉平滑即得 (1)。

## 核验范围

[FourPrimes.lean](../lean/FourPrimes.lean) 中 `B33.four_swap` 核验双侧替换的符号，`B33.four_direction`、`B33.four_budget` 核验方向与三项指数，`B33.four_cut`、`B33.four_small`、`B33.four_edge` 核验长度限制。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/FourPrimes.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计与 (1) 尚未形式化。即使满足 (3)， $\mu(d)\mu(j)$ 仍可能为负，逐偶数下界仍未证。
