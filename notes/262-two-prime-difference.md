# 用两个素因子的差分消去三因子代价

**第 262 轮，2026-12-16。** 在[上轮](261-rough-budget.md)的记号下，可将式 (1) 的 $4$ 降到 $2$。具体地，取固定 $0 < c\le0.007$ 满足

```math
(2-\epsilon_0)\xi+
c\left(1+\log\frac{2(1-\xi)}c\right) < \epsilon_0.
\qquad (1)
```

对含有不超过 $Y$ 的素因子且 $(Y,U]$ 中至多有 $c\log L$ 种素因子的点，上轮式 (2) 的双侧删点成立。取 $\delta=0.0155$，两组可用参数为

| $\xi$ | 上轮的例子 | 现在可取的 $c$ |
| --- | --- | --- |
| 0.015 | 0.0015 | 0.00165 |
| 0.005 | 0.004 | 0.0046 |

分别用 $\log(2/0.00165)<7.2$ 和 $\log(2/0.0046)<6.2$ 即可，由 $e>2.7$ 和 $e^{0.2}\ge1.2$ 得到。两组都能保留上轮所列旧删点。

## 先固定上截点中的乘积

仍按上轮先取 $1 < a\le X$ 且 $l$ 平方自由， $\omega(l)\le r=c\log L+15$。写 $uv=l$， $U/X < v\le U$。在[第 260 轮式 (2)](260-smooth-cut.md)中令

```math
H=B/(av),\qquad K=D/(av),\qquad
A(m,av)=\sum_{\substack{w\mid u\\w\le K}}
\sum_{\substack{j\mid w\\j>H}}\mu(w/j)\log(u/j).
```

上式固定了原来 $j$ 和莫比乌斯变量的乘积 $w$。若 $w$ 有至少两个素因子，记最小的两个为 $x<p$。对每个 $h\mid w/(xp)$，把 $j=h,xh,ph,xph$ 放在一起。令 $f(j)=\mathbf1_{j>H}\log(u/j)$。除去共同符号，这四项为

```math
f(h)-f(xh)-f(ph)+f(xph).
```

当 $h>H$ 时常数项和两个对数增量都抵消。当 $xph\le H$ 时没有贡献。因此非零必须满足

```math
H/(xp) < h\le H,\qquad P^-(h)>p.
\qquad (2)
```

在 $\log p\le 0.01\log n$ 内按 $b\le\log p < 2b$ 分层，从 $b=(\log Y)/2$ 起逐次翻倍，层数 $O(\log L)$。若 $b < \log Y$，下面的素数下限用 $Y$ 代替 $e^b$。置 $W_b=\max(Y,e^b)$，以 $\omega_{>W_b}$ 计超过此界的不同素因子。设 $u=hk$。给定 $x,p,h$ 后， $w/(xph)$ 是 $k$ 的一个仅含大于 $p$ 的素因子的约数。可能的 $x,p$ 至多 $r^2$ 对。于是

```math
|M(m)-A(m,av)|
\ll L^{1+o(1)}
\left(1+\sum_b
\sum_{\substack{hk=u,\ H e^{-4b} < h\le H\\ P^-(h)>W_b}}
2^{\omega_{>W_b}(k)}\right).
\qquad (3)
```

确实 $xp\le e^{4b}$，每组绝对值至多 $4L$。式中常数项还包括 $w=1$、素数 $w$ 以及 $p>n^{0.01}$ 的情形。后一类 $w$ 至多含一枚不超过 $n^{0.01}$ 的素因子，其余可选素因子不足一百枚，故全部这样的 $w,j$ 至多 $O(1+r)$ 对，常数允许依赖固定的 $0.01$。对 $p=e^b$ 的端点仍有 $P^-(h)>p$。

## 常数项的筛

设 $t=c/(2(1-\xi))$。在 $auv+yq=n$ 上沿用上轮的标记筛，主项保留各段的实际长度。对 $\ell>Y$ 命中 $u$ 或 $v$ 都给 $t$，不再给 $3t$。较小的筛素数仍不许命中， $q$ 仍是标记素数。由上轮式 (3) 至 (6)，常数项给出

```math
\ll n L^{(2-\epsilon_0)\xi-\epsilon_0+2t(1-\xi)-c\log t+o(1)} .
\qquad (4)
```

以下证明 (3) 中的所有分层合计也受此界控制。

## 固定窗口除数，改筛另外两个因子

固定 $a,v,y$ 和 $b$，计 $avhk+yq=n$。仍取 $g=(n,y)\le n^{0.01}$。上轮的公因子分配用 $av$ 代替 $a$，即提出 $h_0=(av,g)$，把 $g/h_0$ 分配给 $h,k$。因 $h_0=(av,y)$，剩余系数是模 $y/g$ 的单位。

每层 $h$ 用 $O(b)$ 个倍比段 $(Z,2Z]$ 覆盖，取 $k\le n/(avZ)$。每段未筛主项至多 $nh_0/(avy)$ 乘分配数。对不整除 $2navy$ 的筛素数 $\ell\le n^{1/(\log L)^2}$，命中 $q$ 一律给零，命中 $h,k$ 按下表。表中可用提出公因子后的变量判断。真解上 $h,k$ 互素，放宽后若同时命中，可给零。

| 范围 | 命中 $h$ | 命中 $k$ |
| --- | --- | --- |
| $\ell\le Y$ | 零 | 零 |
| $Y < \ell\le W_b$ | 零 | $t$ |
| $\ell>W_b$ | $t$ | $2t$ |

真解上 $v,h,k$ 两两互素，因而筛权乘 $t^{\omega(v)-r}$ 控制 $2^{\omega_{>W_b}(k)}$。即使省去某些素数，因 $2t < 1$ 仍然成立。按[第 257 轮](257-tolerant-sieve.md)偶数阶容斥，局部因子依次为

```math
1-\frac3\ell,\quad 1-\frac{3-t}\ell,\quad 1-\frac{3-3t}\ell
```

各自带 $O(1/\ell^2)$ 误差。先给 $k$ 从 $Y$ 往上的 $t$，再对超过 $W_b$ 的两侧各加 $t$。所以总筛乘积至多

```math
L^{-3+t(1-\xi)+o(1)} (L/b)^{2t}.
```

当 $W_b$ 超过筛限时最后一段为空，该上界仍可用。区间数与最后一个因子相乘至多为常数倍的 $L$，因为 $b(L/b)^{2t}\le L$。

用上轮指定倍数界合计 $y$ 及分配，去掉 $1/(av)$ 后的权至多为

```math
L^{1-\epsilon_0+o(1)}
\tau((av,n))^4
\le L^{1-\epsilon_0+o(1)}
\tau((a,n))^4\tau((v,n))^4 .
```

矩形误差仍有幂次节省。具体地， $Z\ge n^{1/3-1/16-0.04+o(1)}$， $k$ 的上限至多 $n^{2/3+0.04+o(1)}$。在[第 252 轮](252-sparse-windows.md)的矩形界中计入至多 $n^{1/16}$ 个 $v$，平方根项与边长项合计的指数分别至多

```math
1/16+1.5\cdot0.5382+o(1),\qquad
1/16+2/3+0.04+0.01+o(1),
```

均小于一。所有 $a$、分配、层数、权及局部容斥展开均已吸收在 $n^{o(1)}$ 中。

## 收回多用的一次对数

还须把 $v$ 的权合计。对 $V < v\le2V$ 中任一长度为 $\Delta$ 的子区间 $I$，其中 $V=n^{1/16+o(1)}$，有

```math
\sum_{\substack{v\in I\\P^-(v)>Y}}
\frac{\tau((v,n))^4 t^{\omega(v)}}v
\ll \frac{\Delta}V L^{-1+t(1-\xi)+o(1)}+\frac{n^{o(1)}}V .
\qquad (5)
```

用 $\sum_{d\mid n,\ d\mid v}\tau(d)^4$ 放大约数权。对固定 $d$，在 $v/d$ 上筛不整除 $2n$ 的素数，筛限同前。命中不超过 $Y$ 的素数给零，较大的给 $t$。对真解这给出 $t^{\omega(v)}$ 的上界。按相同偶数阶容斥，主项为 $\Delta/d$ 乘至多 $L^{-1+t(1-\xi)+o(1)}$，每个交集的取整误差至多一。合计用 $\sum_{d\mid n}\tau(d)^4/d\ll L^{o(1)}$，故得 (5)。

按上轮在 $|C_{U/v}(a)|$ 不变的子段用 (5)，错误项合计仍有幂次节省。主项的 $\Delta/V$ 仍给出上轮式 (3) 的积分。现在合计 $h$ 的段数、双变量筛和 (5) 得

```math
L\cdot L^{-3+t(1-\xi)}\cdot L^{-1+t(1-\xi)}
=L^{-3+2t(1-\xi)}.
```

恢复 $L^{o(1)}$、 $t^{-r}$ 和两侧原权即得 (4)。所选 $t$ 使 (4) 的指数常数部分为 (1) 左边减去 $\epsilon_0$。自反射和与旧点的交叉项直接用上轮的估计，取 $c_0\le0.007$ 仍有 $4\xi+0.03+2c_0\log(400)<1$。行条件未变，故双侧删点成立。

这次用相同的 $t$ 处理窗口除数和它的商。还未利用不同 $v$ 之间的符号。没有极小素因子的点也没有套用本轮结论。下一步检查能否对更大的最小素因子也使用差分，特别是靠近 $D$ 的另一段反演系数。

## 严格核验范围

[TwoPrimeDifference.lean](../lean/TwoPrimeDifference.lean) 中 `B33.second_difference`、`B33.cutoff_bracket`、`B33.scale_cost`、`B33.layer_errors`、`B33.difference_budget` 核验四项消去、截点换元、尺度不等式、长度及指数余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/TwoPrimeDifference.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计与原命题尚未形式化。
