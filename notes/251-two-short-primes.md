# 两枚短素因子，哪一类正项必须有近根除数

**第 251 轮，2026-12-16。** 用[第 249 轮](249-short-interpolation.md)的 $H_{-1}$ 和[上轮](250-rough-compensation.md)的 $S,W=D/B$。以下假定 $m$ 没有超过 $n/D$ 的素因子，其余点上 $H_{-1}=0$。

先固定充分大的 $K,T$，再取 $H$ 足够大。只看 $n/L^K < m < n$，且若素数幂 $x^j\mid m$、 $j\ge2$，则 $x^j\le L^T$。删去的整数至多 $O(nL^{-K}+nL^{-T/2})$。确实 $x>L^{T/2}$ 用平方倒数和，更小的每个 $x$ 只取首次超限幂。用上轮的矩估计，在反射中可忽略。特别地 $m>L^{2T}D^2$，超过 $U$ 的素因子都只出现一次。对每个低标记 $q\mid m$， $qB < m$ 自动成立。

短素因子按不同素数计。至多一枚时 $H_{-1}\le0$。粗数情形见上轮。若唯一的短素因子 $x\le U$，则 $C(b)$ 和 $C_{D/b}(m/b)$ 都非负，低标记的差权非正，近根标记乘 $C(m)=0$。下面处理恰有两枚且至少一枚不超过 $U$ 的情形。

## 一枚不超过 U

设 $x\le U < r\le W$，写 $X=x^k$ 为整除 $m$ 的最大 $x$ 幂， $m=XrA$。于是 $X\le U$。在 $S$ 中只有 $b=a,ar$、 $a\mid A$ 可能有贡献，因为 $x\mid b$ 时 $C(b)=0$。低标记差权为 $-\mathbf1_{qx>D}$，近根项仍为零。

当 $a\le B$ 时只有 $ar$ 可能进入窗口，贡献非负。当 $B < a\le D$ 时，这一组等于

```math
S_a=\mathbf1_{ax>D}\log(m/a)-\mathbf1_{ar\le D < axr}\log r.
```

确实 $a$ 处的截断和是 $1-\mathbf1_{ax\le D}-\mathbf1_{ar\le D}+\mathbf1_{axr\le D}$，而 $ar$ 项系数为 $\mathbf1_{ar\le D < axr}$。

若有负项，置 $v=A/a$。由 $axr>D$ 得 $v < n/D$。若 $k\ge2$，则 $X\le L^T$， $v\ge m/(XD)>D$。若 $k=1$，则 $vx=m/(ar)>D$，故 $vr>D$ 且 $v>D/x>B$。当 $v\le D$ 时， $S_v=\log(m/v)>\log r$，足以补回。互补映射单射，接收补偿的组与供给补偿的组不交。

因此 **正值必有除数 $D < v < n/D$**。更精确地，对这一类点有

```math
H_{-1}(m)\le L\sum_{\substack{Xuv=m,\ D < v < n/D\\X\le U\ {\rm prime\ power}\\P^-(uv)>U}}1 .
\qquad (1)
```

每个未补偿组取 $u=ar$， $r$ 由 $m$ 唯一确定。约定 $P^-(1)=+\infty$。式 (1) 给出可以从余权中再减去的候选，必须另证对反射的影响。

## 两枚均不超过 U

写 $x < y\le U$， $m=cxyA$， $c=x^{k-1}y^{l-1}$， $k,l$ 是相应重数。记

```math
z=\mathbf1_{xy>U},\qquad
c_a=1-\mathbf1_{ax\le D}-\mathbf1_{ay\le D}+\mathbf1_{axy\le D}.
```

对 $a\mid A$，若存在 $1\le i\le k$ 使 $ax^iy\le D$，令 $b_a$ 为其中最大的 $ax^iy$，否则略去。就有精确公式

```math
\begin{aligned}
H_{-1}(m)={}&-\sum_{\substack{a\mid A\\B < a\le D}}
\left(c_a\log(m/a)+(z+c_a)\ell(a)\log a\right)\\ &+z\sum_{\substack{a\mid A\\B < b_a\le D}}\log(m/b_a)
+z\sum_{\substack{p\mid A,\ p\ {\rm prime}\\D < p\le n/D}}\log p .
\end{aligned}
\qquad (2)
```

只含 $x,y$ 之一的 $b$ 有 $C(b)=0$，两者都含则 $C(b)=-z$。当 $z=1$ 时 $y>\sqrt U$，故 $l=1$。此时若 $i < k$ 且 $ax^{i+1}y\le D$，余商截断和为零。最后一个可用的 $i$ 给出一。两者都不含的 $b=a$ 处余商截断和正是 $c_a$。再用 $C(m)=-z$ 计算两段标记，即得 (2)。

在第一行， $c_a=-1$ 恰在 $ay\le D < axy$。令 $v=A/a$，则 $v < n/D$， $vx=m/(cay)>D$，从而 $v>B$。当 $v\le D$ 时 $c_v=1$，两组第一行净值为

```math
\log(v/a)+(1-z)\ell(a)\log a-(1+z)\ell(v)\log v .
```

所以 $v$ 为低标记总能补回这一对。尤其当 $xy\le U$ 时，第二行消失，第一行除这些负系数组外都非正。若 $H_{-1}(m)>0$，必有一个这样的 $v$ 为合数或落在 $(R_0,n/D)$。这里用到 $x\le\sqrt U$ 给出 $v>D/x>n^{0.4618}$。若另有 $x\le\exp(L^\delta/2)$，则 $v>R_0$，合数也在近根段内。

## 三个单点检验

仍按[上轮](250-rough-compensation.md)取渐近于 $N^\alpha$ 的不同素数， $n=2m$。下表列出 $m$ 的全部素因子指数。最后两行没有任何与平方根同指数的除数。

| 指数 | $H_{-1}/L$ 的极限 | 产生正值的项 |
| --- | --- | --- |
| $0.02,0.13,0.35,0.25,0.25$ | $0.13$ | $a$ 的指数是 $0.35$， $ar\le D < axr$，两枚四分之一次幂的乘积为近根除数 |
| $0.025,0.03,0.465,0.239,0.241$ | $0.48$ | $z=0$， $a$ 是低标记，指数 $0.48$ 的 $v$ 是合数，净值 $\log v$ |
| $0.05,0.06,0.28,0.29,0.32$ | $1.78$ | $z=1$，第二行有三项，合计 $2\log A$ |

第一行其余可用的 $ar$ 仍可乘 $x$，故对应截断和为零。第二行只有这对互补组进入第一行的窗口。第三行没有 $a$ 进入第一行，三个 $b_a$ 分别用后三枚素数中的一枚。由此只靠近根除数不能消去所有两短素因子正值。这些例子不判断整条反射和的符号。

下一步检验式 (1) 的上界与原标记、反演权及自身的三种反射。若均为 $o(n)$，便能在两侧同时扣去这份上界。

## 严格核验范围

[TwoShortPrimes.lean](../lean/TwoShortPrimes.lean) 中 `B33.mixed_account`、`B33.mixed_partner`、`B33.mixed_repeated`、`B33.small_pair_net`、`B33.low_partner`、`B33.short_values` 核验混合组收支、两种重数下的互补界、双小组净值、低标记补偿与例中的数值等式。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/TwoShortPrimes.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。完整分类与反射估计尚未形式化。
