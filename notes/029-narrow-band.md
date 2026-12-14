# 消去平方根边界附近的标记

**第 29 轮，2026-12-14。** 取 $X=n^{7/16}$， $U=\lfloor n^{1/16}\rfloor$， $B=\lfloor n^{1/3}\rfloor$， $L=\log(2n)$。在[第 8 轮](008-one-small-modulus.md)直接应用大筛时， $XU$ 紧贴 $\sqrt n$，无法预留任意次对数。这里利用[上轮的配对](028-prime-boundary.md)证明窄段本身的相关是小量。

沿用第 8 轮的 $P_I$。设 $I\subseteq(X,n/(B+1)]$， $J\subseteq(n^{0.437},n^{0.455}]$ 为任意区间，且 $\log(\sup J/\inf J)\le L^{0.01}$。则逐整数有纸面估计

```math
|(P_I\ast P_J)(n)|\ll nL^{-0.005}(\log L)^6=o(n).
\qquad (1)
```

特别地，对任意固定 $K>0$ 可取 $J=(X/L^K,X]$。这里 $P_J$ 按同一公式向下延伸。证明用到商权 $C(b)=\sum_{d\mid b,\ d\le U}\mu(d)$ 的两个不同性质。

## 二阶矩不损失对数

以下 $n^{0.3}\le x\le n$。用 $\sum_{r\mid(d,e)}\varphi(r)=(d,e)$ 展开得

```math
\sum_{b\le x} C(b)^2
=x\sum_{r\le U}\varphi(r)S_r^2+O(U^2),
\qquad S_r=\sum_{\substack{d\le U\\r\mid d}}\frac{\mu(d)}d.
```

这里要控制普通的欧拉函数权。[第 5 轮](005-kernel-decay.md)的带 Ramanujan 和结论不能直接给出这个界。令 $M(v)=\sum_{d\le v}\mu(d)/d$， $R(k)$ 是 $k$ 的全部不同素因子之积， $R(1)=1$。由该轮的互素卷积和柯西，

```math
r^2S_r^2\ll
\sum_{\substack{k\le U/r\\ R(k)\mid r}}
\frac{|M(U/(rk))|^2}{\sqrt k}.
```

柯西另一因子用 $\sum_{k\ge1} k^{-3/2}<\infty$。非平方自由的 $r$ 左边为零。固定 $k$，在 $2^i\le U/(rk)<2^{i+1}$ 内， $R(k)\mid r$ 的 $1/r$ 和为 $O(1/R(k))$，且 $|M(U/(rk))|^2\ll(1+i)^{-2}$。先求和于 $i\ge0$，再用

```math
\sum_{k\ge1}\frac{1}{\sqrt k R(k)}
=\prod_p\left(1+\frac1{p(\sqrt p-1)}\right)<\infty .
```

因 $\varphi(r)\le r$ 且 $U^2\le x$，得到 $\sum_{b\le x}C(b)^2\ll x$。

## 两个初等计数界

下面给出所需的对数指数。用 $\sum_{p\le y}1/p=\log\log y+O(1)$。为说明精度，先由 $m< p\le 2m$ 时 $p\mid\binom{2m}m$，按二的幂求和得 $\sum_{p\le y}\log p\ll y$。再由阶乘中的素数指数至少为 $\lfloor y/p\rfloor$ 得 $\sum_{p\le y}(\log p)/p\le\log y+O(1)$，分部求和给出上界。下界由 $\prod_{p\le y}(1-1/p)^{-1}\ge\sum_{k\le y}1/k$ 即得。

**计入重数的素因子个数。** 记为 $\Omega$。对 $z=3/2,3/4$， $f(m)=z^{\Omega(m)}$，有

```math
\sum_{m\le y} f(m)\ll y(\log(2y))^{z-1}.
\qquad (2)
```

确实，调和和由欧拉乘积至多为 $O((\log(2y))^z)$。又 $\sum_{p^a\le v,\ a\ge1}z^a\log p\ll v$。其中 $a=1$ 用上面的素数界， $2\le a\le 3$ 只费 $O(\sqrt v)$， $a\ge4$ 至多 $O(v^{1/4+\log_2(3/2)}\log(2v))$。用完全乘性和 $\log m=\sum_{p^a\mid m}\log p$ 得

```math
\sum_{m\le y}f(m)\log m
=\sum_{k\le y} f(k)\sum_{p^a\le y/k}z^a\log p
\ll y(\log(2y))^z .
```

在 $m>\sqrt y$ 上除以 $(\log y)/2$，较小的 $m$ 用调和和即证 (2)。

**筛去一或两个剩余类。** 设 $2\le y\le n^{1/(\log L)^2}$，取一组素数 $\ell\le y$，每个筛去 $1\le\nu_\ell\le2$ 个不同剩余类， $\nu_\ell<\ell$。在长度 $V\le n$ 的区间中，余下整数个数至多

```math
V\left(\prod_\ell(1-\nu_\ell/\ell)+O(L^{-10})\right)+n^{o(1)}.
\qquad (3)
```

用大于等于 $40\log L$ 的最小偶数 $H$ 截断容斥。命中 $r\ge1$ 个坏条件的整数得到权 $\binom{r-1}H\ge0$，零命中的权为一。每个子集的计数按中国剩余定理，整数端点总误差至多 $\sum_{j\le H}(2y)^j=n^{o(1)}$。补全主项乘积的尾部至多 $\sum_{j>H}(3\log L)^j/j!\ll L^{-10}$，这里用到 $\sum\nu_\ell/\ell\le3\log L$ 和 $j!\ge(j/e)^j$。

## 非零支集

令 $Y=\exp(L^{0.03})$。最小素因子大于 $Y$ 的 $b\le x$，用 (3) 对每个素数筛去零类，至多 $O(xL^{-0.03})$ 个。否则取最小素因子 $p\le Y$。若 $C(b)\ne0$，由[上轮式 (3)](028-prime-boundary.md)存在

```math
b=dc,\qquad U/Y< d\le U .
```

由 (2) 取 $z=3/2$，满足 $\Omega(b)>1.5\log L$ 的个数至多 $O(xL^{0.5-1.5\log(3/2)})$。余下取 $z=3/4$，因 $\Omega(b)=\Omega(d)+\Omega(c)$，其个数至多

```math
L^{1.5\log(4/3)}
\sum_{U/Y< d\le U} z^{\Omega(d)}
\sum_{c\le x/d}z^{\Omega(c)}
\ll x L^{1.5\log(4/3)+0.03-1/2}.
```

这里 $d$ 分成 $O(L^{0.03})$ 个倍比段，每段对 $d,c$ 分别用 (2)，两个长度的对数都与 $L$ 同阶。两个指数都小于 $-0.03$。于是非零个数 $\ll xL^{-0.03}$，结合二阶矩和柯西得到

```math
\sum_{b\le x}|C(b)|\ll xL^{-0.015}.
\qquad (4)
```

## 用左边的粗数条件筛右标记

在 $P_I$ 一侧用上轮式 (1)，取 $\zeta=0.112$，代价 $O(nL^{-2})$。每个左频率 $m=pa$ 为 $n^{0.112}$ 粗数，且至多有两个不同的素因子 $p>X$，因为 $X^3>n$。所以左权至多 $2L$。这里不需要 $p>\sqrt n$。

右标记取素数 $q\in J$，按 $Q/2< q\le Q$ 分块。固定右商 $b\le 2n/Q$。取 $y=n^{1/(\log L)^2}$，充分大时 $y< n^{0.112}$。对每个 $\ell\le y$ 且 $\ell\nmid 2nb$ 的素数， $q$ 不能落在 $0,n\bar b\bmod\ell$ 两个不同剩余类中，因为 $q>y$，且 $m=n-bq$ 是粗数。由 (3)，可能的 $q$ 的个数一致至多

```math
\ll Q(\log y)^{-2}
\prod_{\ell\mid 2nb}(1-1/\ell)^{-2}
+QL^{-10}+n^{o(1)}
\ll QL^{-2}(\log L)^6 .
```

乘积只取素数。确实 $1-2/\ell\le(1-1/\ell)^2$。对 $\ell\le L$ 用素数倒数和， $2nb$ 的大于 $L$ 的素因子只有 $O(L/\log L)$ 个，故缺少的素数造成的乘数至多 $O((\log L)^2)$。

乘回两边的对数，并对 $b$ 用 (4)，每块的绝对值代价 $\ll n L^{-0.015}(\log L)^6$。共 $O(L^{0.01})$ 块，得到 (1)。若区间有固定正的指数宽度，这里可能要加 $O(L)$ 块，当前论证无法处理整个交叉项。

## 严格核验范围

[NarrowBand.lean](../lean/NarrowBand.lean) 中 `B33.totient_pair` 和 `B33.totient_square` 核验公因子二次型的欧拉函数分解，`B33.sparse_first_moment` 核验支集与一阶矩的有限不等式，`B33.truncated_hits` 和 `B33.even_sieve` 核验每个整数的截断容斥权。按[第 1 轮环境](001-signed-overlap.md)运行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/NarrowBand.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。渐近估计是纸面推导。下一步将 (1) 用在标记截点的补集上。
