# 强斜线的比较项可以达到线性量级

**第 285 轮，2026-12-16。** [第 283 轮](283-shared-factor.md)在右端保留了一个模平均。[上轮](284-power-band.md)改变区间后能消去它。这里说明若仍用强斜线，直接丢掉比较项会在一个明确的左商子族上产生线性误差。以下为纸面推导。

## 选取同一个负值层内的子族

令 $n=2^m$ 趋于无穷， $L=\log n,\ u=1/16$。下列字母均取素数，表中为以 $n$ 为底的对数范围。

| $p$ | $q$ | $s$ | $W$ | $P$ |
| --- | --- | --- | --- | --- |
| $[0.60,0.61]$ | $[0.508,0.509]$ | $[0.002,0.003]$ | $[0.0619,0.0621]$ | $[0.28,1]$ |

写 $a=sWP,\ pa < n$。三个因子的区间不相交，故各自唯一。 $a>B$， $sW>U$， $C(a)=-1$。所有不含 $P$ 的约数只有 $1,s,W,sW$，其指数均避开两窗。第 283 轮的 $r_1=W$，没有第二枚。

记 $h=n-pa$。对素数 $r$ 和正整数 $b$，用第 283 轮式 (1) 的原条件

```math
r>n^{0.060585},\qquad b < n^{0.001915},\qquad
rb\le n^u,\qquad (Wr)^4(rb)^2>n^{0.61734}.
\qquad (1)
```

则

```math
\boxed{
\mathcal B(n)=
\sum_{p,q}\frac{(\log p)(\log q)}q
\sum_{\substack{a=sWP\\pa < n}}
\sum_{\substack{rb\mid h\\(1)}}\mu(b)
\asymp n,\qquad \mathcal B(n)>0.}
\qquad (2)
```

因 $-C(a)=1$，比较项在中心化和中实际贡献 $-\mathcal B(n)$。这里没有把比较项当作真实计数。

## 先还原整除密度

置 $x=\log_n W,\ c=(0.61734-4x)/6,\ z=\log_n b$。不等式 (1) 等价于

```math
0\le z < d=\tfrac32(u-c),\qquad n^{c-z/3} < r\le n^{u-z}.
```

事实上 $0.0013 < d < 0.001915$， $c-d/3>0.060585$。因 $a$ 为奇数且 $n$ 为二的幂，[第 277 轮式 (2)](277-fibre-density.md)中的 $\delta_{rb}(a)$ 对偶数 $b$ 为零。若 $b$ 为奇数，则所有 $b$ 的素因子均小于 $s$，且 $r$ 只可能与 $W$ 重合。因此所需密度为

```math
D(x,W)=\sum_{\substack{\log_n b < d\\b\ {\rm odd}}}
\frac{\mu(b)}{\varphi(b)}
\sum_{\substack{n^{c-z/3} < r\le n^{u-z}\\r\ne W}}
\frac1{r-1}.
\qquad (3)
```

为使左商权独立于 $j=rb$，先按 $x$ 切宽至多 $L^{-12}$ 的等分格，共 $O(L^{12})$ 个。每格的商指示满足该轮假设。对 $a=lt$、素数 $t\nmid l$，只需分别检查 $t$ 占三个位置之一，其余两枚由 $l$ 确定，每次至多一个区间。格内以 $x$ 两端分别代入 (1)，得到两个嵌套集合。先在较小集合使用带符号的系数，再在差集用绝对值。每个 $j$ 的表示唯一，故可对两个集合分别用第 277 轮。该轮允许合计 $p,j$ 的绝对误差，所需节省次数可在分格后选定。

对固定 $b$，差集的 $r$ 指数长至多 $O(L^{-12})$，因只有 (1) 的最后一条随 $x$ 变化。由[第 9 轮式 (7)](009-balanced-cutoff.md)分部求和，素数倒数和为 $O(L^{-12})$，端点也允许包含。合计 $b$ 用 $\sum_{b\le U}1/\varphi(b)\ll L^2$。故逐个 $a$ 的密度差至多 $O(L^{-10})$，各格互斥。计入 $\sum_{pa < n}\log p\ll nL$ 和 $\sum_q(\log q)/q\ll L$，总误差为 $o(n)$。于是 (2) 中的内和可以在合计意义下换成 (3)。

## 短因子的一阶对数矩

写 $w(b)=\mathbf1_{2\nmid b}\mu(b)/\varphi(b)$。有

```math
\sum_{b\le t}w(b)\ll_A(\log(2t))^{-A},\qquad
\sum_{b\ge1} w(b)\log b=-K,\qquad
K=2\prod_{\ell>2,\ \ell\ {\rm prime}}
\left(1-\frac1{(\ell-1)^2}\right)>0.
\qquad (4)
```

确实 $w$ 是奇数上的 $\mu(b)/b$ 与乘性函数 $e$ 的卷积。后者在 $2$ 的正次幂上为零，在奇素数幂 $\ell^j$ 上为 $-1/((\ell-1)\ell^j)$。逐素数相乘即得，且 $\sum |e(b)|b^{1/4} < \infty$。在卷积中按 $e$ 的变量是否超过 $\sqrt t$ 分开，用[第 8 轮](008-one-small-modulus.md)的互素卷积，得第一式。奇数上的 $\mu(b)/b$ 总和为零，一阶对数矩为 $-2$，见第 9 轮式 (6) 取模数二。因此对卷积一阶矩求和得 $-2\sum e(b)=-K$。交换极限只需原函数的两个部分和有界及 $\sum |e(b)|(1+\log b) < \infty$。

## 为何强斜线留下主项

由第 9 轮式 (7)，(3) 中的素数和为

```math
F_x(z)+O_A(L^{-A}),\qquad
F_x(z)=\log(u-z)-\log(c-z/3).
```

排除一枚 $W$ 以及把 $1/(r-1)$ 换成 $1/r$ 均只花负幂。 $F_x(d)=0$，且

```math
-F_x'(0)=16-1/(3c)\in(10,11).
```

在 $[0,d]$ 上二阶导数一致有界。以 $S(t)=\sum_{b\le t}w(b)$，按 (4) 分部求和，有

```math
\begin{aligned}
D(x,W)&=-\frac1L\int_1^{n^d} S(t) F_x'(\log_n t)\frac{dt}{t}+O(L^{-3})\\ &=-\frac{K F_x'(0)}L+O(L^{-2}).
\end{aligned}
```

这里 $\int_1^\infty S(t) dt/t=K$，由 (4) 的对数矩得到。替换导数的误差由 $\int_1^\infty |S(t)|\log t dt/t < \infty$ 支付。故每个密度都在两个正常数乘 $1/L$ 之间。第 284 轮的幂区间把这个导数变成了零。

最后对每个 $p$，固定 $s,W$ 时， $Y=n/(psW)$ 大于 $n^{0.32}$，故 $Y/2 < P < Y$ 已给出 $\gg Y/L$ 个选择，全部选择也只有 $O(Y/L)$ 个。两个短素数区间的倒数和各为常数量级，于是 $a$ 的个数为 $\asymp n/(pL)$。 $p,q$ 的加权倒数和各为 $\asymp L$。再乘密度并计入换回原同余的误差即得 (2)。

## 结论边界与核验

(2) 排除了在任意左商子族上直接删去第 283 轮比较项的办法。它未判断整个负值层的平均，未排除不同子族相消，也不反驳原命题。下一步回到第 284 轮已经消去平均的真实计数，检验其符号质量。

[SlopeBoundary.lean](../lean/SlopeBoundary.lean) 的 `B33.slope_switch`、`B33.slope_sign`、`B33.slope_derivative`、`B33.boundary_local`、`B33.boundary_primes` 核验交点与端点、导数界及导数公式、局部因子和所选素数范围。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SlopeBoundary.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。密度替换、(2) 及完整冻结命题未形式化。
