# 用短区间约数个数的最大值控制整个余权

**第 264 轮，2026-12-16。** [第 262 轮](262-two-prime-difference.md)和[第 263 轮](263-inner-window.md)在找到一个短窗口后，对剩余选择取了绝对值。现在先把剩余选择合成一个莫比乌斯和。这给出对每个整数的估计，不需要先指定它的哪一个约数落在近根区间。

## 一个约数统计量

对正整数 $m$ 定义

```math
Q(m)=\max_{\substack{T\ge2\\Z>0}}
\#\{d\mid\mathrm{rad}(m): Z/T < d\le Z,\ P^-(d)\ge T\}.
```

约定 $P^-(1)=+\infty$，故 $Q(m)\ge1$。只数平方自由约数。参数可取实数，最大值存在，因为取值属于非空有限整数集。以下记 $Q=Q(m)$， $r=1+\omega(m)$。

沿用[第 260 轮](260-smooth-cut.md)的 $m=al$ 和 $R^\sharp$，其中 $a$ 是整个 $Y$ 光滑部分， $l$ 只含大于 $Y$ 的素因子。对 $0 < m < n$ 且 $l$ 平方自由，有

```math
\boxed{|R^\sharp(m)|\ll L r^2 Q^3 .}
\qquad (1)
```

$a$ 可含任意次幂。若 $l$ 不平方自由，则 $m$ 被某个大于 $Y$ 的素数平方整除。这样的 $m$ 至多 $O(n/Y)$ 个，由固定阶约数矩和柯西，在已有各反射中有任意次对数节省。

对任意 $k\mid m$ 和实数 $t\ge0$，先有

```math
|C_t(k)|\le Q .
\qquad (2)
```

$k=1$ 时直接成立。否则取 $p=P^-(k)$，按 $d,pd$ 配对。幸存的 $d$ 平方自由， $t/p < d\le t$，所有素因子都大于 $p$。这正是 $Q$ 控制的集合。由分部求和，任一约数子区间上的 $\mu(d)$ 加一个非负单调且不超过 $L$ 的权后，绝对值至多 $2LQ$。

## 上截点和中的两次使用

设 $u\mid l$， $H,K>0$。第 262 轮的和满足

```math
\left|\sum_{\substack{w\mid u\\w\le K}}
\sum_{\substack{j\mid w\\j>H}}\mu(w/j)\log(u/j)\right|
\ll L r^2 Q^2.
\qquad (3)
```

$w=1$ 或素数时所有项合计为 $O(Lr)$。否则取 $w$ 的两个最小素因子 $x<p$，将 $j=h,xh,ph,xph$ 分成一组。令 $f(j)=\mathbf1_{j>H}\log(u/j)$。写 $w=xphk$ 时，四项之和为

```math
\mu(k)\left(f(h)-f(xh)-f(ph)+f(xph)\right).
```

由第 262 轮式 (2)，非零要求 $H/(xp)< h\le H$ 且 $P^-(h)>p$。此区间包含在 $(H/p^2,H]$ 中，分成比为 $p$ 的两段，故给定 $x,p$ 后， $h$ 至多有 $2Q$ 种选择。

这时括号与 $k$ 无关。设 $u_0$ 为 $u/(xph)$ 中大于 $p$ 的全部素因子的乘积。因为 $u$ 平方自由， $k$ 恰遍历 $u_0$ 的所有不超过 $K/(xph)$ 的约数。由 (2) 合计 $\mu(k)$ 只费一个 $Q$。再计入至多 $r^2$ 对 $x,p$，即得 (3)。特别地，第 260 轮的 $A(m,ad)$ 受 (3) 控制，取 $u=l/d$ 即可。

## 反演系数中的两次使用

对于平方自由的 $v\mid m$，有

```math
|\beta_v(m)|\ll Lr Q^2 .
\qquad (4)
```

低标记部分至多 $O(L)$，因为 $m < n$ 至多含两个标记素数。其余部分按[上轮](263-inner-window.md)写成

```math
\sum_{\substack{b\mid v\\b>B}}\mu(v/b)\log(m/b)\,C_U(b).
```

取 $p=P^-(b)$，在 $C_U(b)$ 中配对，只留下 $U/p < d\le U$ 且 $p\nmid d$ 的 $d\mid b$。给定 $p$，合计所有可能的 $b$ 后，不同的 $d$ 仍至多有 $Q$ 个，因为每个 $d$ 都是 $v$ 的约数且 $P^-(d)>p$。

固定 $p,d$，写 $b=pdj$。此时 $j$ 遍历 $v/(pd)$ 中大于 $p$ 的全部素因子所生成的平方自由约数，并满足 $j>B/(pd)$。平方自由性给出

```math
\mu(v/b)=\mu(v/(pd))\mu(j).
```

故除了固定的 $\mu(d)\mu(v/(pd))$，所余是 $\mu(j)$ 乘单调的 $\log(m/(pdj))$。由 (2) 后的加权界只费 $2LQ$，再对 $d,p$ 合计得 (4)。

## 最外层只付一份

若 $a=1$ 且 $x=P^-(m)\le U$，则 $m=l$ 平方自由。在[第 258 轮式 (1)](258-witness-weights.md)中， $U$ 和 $D$ 两段各有至多 $Q$ 个约数。第一段用 (3)，第二段用 (4)，加上 $|M(m)|\le2L$，得 (1)。若 $P^-(m)>U$，则 $\omega(m)\le15$，直接用 $|R^\sharp|\ll L\tau_4(m)$。

若 $a>1$，取 $x=P^-(a)$。第 260 轮式 (2) 中 $C_{U/d}(a)$ 的配对留下平方自由 $j\mid a$ 满足

```math
x\nmid j,\qquad U/x < dj\le U,\qquad d\mid l .
```

乘积 $dj$ 平方自由，全部素因子都超过 $x$。又因 $(a,l)=1$，乘积唯一决定 $d,j$。故所有配对合计至多 $Q$ 个，再用 (3) 即得 (1)。

估计 (1) 保留了原权的所有截点。在 $Q$ 较大时，原来的 $\tau_4$ 界仍可能更合适。下一步在带有指定近根除数的点上求 $Q^3$ 的加权平均。固定一个短区间内的一个约数作基准，其余约数与它的比值在约分后仍在一附近。需要控制分子分母的素因子跨度，避免把短区间的位置再逐一求和。尚未证明剩余反射的下界。

## 严格核验范围

[DivisorMaximum.lean](../lean/DivisorMaximum.lean) 中 `B33.bound_prefix`、`B33.two_windows`、`B33.divisors_join` 核验 (2) 所用的整数前缀界、两段覆盖和互素时的分解唯一性。`WindowBound` 只要求 $T$ 为素数、 $Z$ 为非负整数，取 $J=Q(m)$ 即满足。按[第 1 轮环境](001-signed-overlap.md)，在 `lean` 目录内执行

```sh
export LEAN_PATH=.
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -o DivisorPair.olean DivisorPair.lean
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false DivisorMaximum.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。完整的 (1)、解析估计和原命题尚未形式化。
