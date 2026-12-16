# 由大素数的商反演两侧的权

**第 249 轮，2026-12-16。** 从[第 76 轮](076-full-threshold.md)的整个矩形出发，不排序。目标是让两侧都在含有大于 $n/D$ 的素因子的整数上精确消失。同时保留与短除数和配对时的抵消。以下解析估计为纸面推导。

## 反演公式

记 $L=\log(2n)$， $B=\lfloor n^{1/3}\rfloor$， $U=\lfloor n^{1/16}\rfloor$， $J=(n^{0.4618},n/(B+1)]$。固定 $0 < \delta < 0.0075$，取充分大的固定 $H$，令

```math
D=\lfloor\sqrt n/L^H\rfloor,\quad R_0=\sqrt n\exp(-L^\delta),\qquad
C_t(a)=\sum_{u\mid a,\ u\le t}\mu(u),\quad C=C_U.
```

以 $P_I$ 表示第 76 轮在区间 $I$ 的素数标记权，以下所有标记区间均与 $J$ 相交。对固定有界实数 $\lambda$，定义

```math
P^\lambda=P_{(0,R_0]}+P_{(n/D,n]}+\lambda P_{(D,n/D]}.
```

记 $[F,G]=\sum_{0 < m < n}F(m)G(n-m)$。两侧可用不同的 $\lambda,\lambda'$。由[第 53 轮式 (1)](053-root-band.md)，改变任一侧的这段标记仅费 $o(n)$。确实 $R_0 < D < n/D < \sqrt n\exp(L^\delta)$，展开差后把改动区间放到内层，另一边只剩有界行权。因此 $\Re F(n)=[P^\lambda,P^{\lambda'}]+o(n)$。这里用到第 76 轮对原式的归约。

在每个 $m$ 上给定下列目标值和相应的短除数和。记 $\ell(b)$ 为 $b$ 是 $J$ 中不超过 $R_0$ 的素数的指示函数。

```math
\begin{aligned}
T(m,b)&=\mathbf1_{b>B}C(b)\log(m/b)+\ell(b)\mathbf1_{bB < m}\log b,\\ \beta_d(m)&=\sum_{b\mid d}\mu(d/b)T(m,b),\\ V(m)&=\sum_{d\mid m,\ d\le D}\beta_d(m),\qquad H_\lambda=P^\lambda-V .
\end{aligned}
```

若 $p\mid m$ 是素数且 $p>n/D$，则 $a=m/p < D$。不超过 $D$ 的除数正好是 $a$ 的所有除数。故 $V(m)=T(m,a)$。其中首项就是标记 $p$ 的贡献，若 $a>B$ 则 $p\le n/(B+1)$。其他标记 $q$ 必须整除 $a$，且 $a/q\le D/n^{0.4618} < U$。于是 $C(m/q)=C(a/q)=\mathbf1_{a=q}$。这正给出次项，故 **所有 $H_\lambda(m)$ 在这里都为零**。

## 两个估计和一侧的自由度

给定固定 $A,K>0$，取 $H$ 充分大。令 $W(m)=\sum_{d\mid m,\ d\le D}w_d(m)$，各 $w_d$ 在整数段 $[1,n)$ 的上确界与总变差之和至多 $L^K\tau(d)^K$。则

```math
[P^\lambda,W],\quad [V,W]\ll_{A,K,\delta} nL^{-A}.
\qquad (1)
```

特别地 $\mathrm{BV}(\beta_d)\ll L\tau(d)^2$，因为对数项单调且绝对值不超过 $L$，指示项只跳一次，最后按 $b\mid d$ 合计。因此取 $K\ge 3$ 可用 $W=V$。由双线性和对称性，

```math
\boxed{\Re F(n)=[H_\lambda,H_{\lambda'}-W]+o(n).}
\qquad (2)
```

$W$ 只需加在一侧。任意两份这样的 $W$ 之间未必有小相关。式 (1) 的任意次对数节省也没有用于代替第 53 轮的 $o(n)$。

先证第一项。增大 $K$ 为正整数。在 $W$ 中删去 $\tau(d)>L^M$ 的部分，损失至多

```math
L^{K+1-M}\sum_{0 < m < n}\tau(m)^{K+2}\tau(n-m)^2
\ll_K n L^{O_K(1)-M}.
```

这里用了 $|P^\lambda|\ll L\tau^2$ 及[第 8 轮](008-one-small-modulus.md)的约数矩与柯西不等式。先选 $M$，再取变差指数 $K(1+M)$。取 $N=n$，将系数在右端常值延伸到 $2N$，分别对三个标记区间用[第 36 轮式 (2)](036-multiple-projection.md)。每个模数都可有自己的变差和截点，且对侧保留了完整的 $C$ 和商下限。于是得到所需估计。

## 反演权在小分母上的消去

对系数族 $w$ 记 $\rho_r(w;m)=\sum_{d\le D,\ r\mid d}w_d(m)/d$。总有

```math
|\rho_r(w;m)|\ll_K \tau(r)^K L^{K+2^K}/r.
```

对 $\beta$ 要证明更强的结论。令 $Y=\exp(L^{\delta/2})$，则对任意固定 $E>0$，

```math
|\rho_r(\beta;m)|\ll_{E,\delta} \tau(r)^2 L^{-E}/r\qquad(r\le Y).
\qquad (3)
```

按[第 5 轮](005-kernel-decay.md)的互素卷积，若 $t\le Y$， $\exp(L^\delta/2)\le x\le n$，则

```math
M_t(x)=\sum_{j\le x,\ (j,t)=1}\frac{\mu(j)}j\ll_{E,\delta} L^{-E}.
```

确实小因子段的代价为 $O_F(L(\log x)^{-F})$，可任取 $F$。尾部 $O(x^{-1/8}\tau(t))$ 也足够。

将 $d=bk$ 代入 $\rho_r(\beta;m)$。对 $b\le R_0$ 固定 $b$，令 $t=r/(r,b)$。内和为

```math
\sum_{k\le D/b,\ t\mid k}\frac{\mu(k)}k
=\frac{\mu(t)}t M_t(D/(bt)).
```

这里 $D/(bt)\ge\exp(L^\delta/2)$ 对充分大的 $n$ 成立。用 $|T(m,b)|\ll L\tau(b)$ 和

```math
\sum_{b\le D}\frac{\tau(b)(r,b)}b
\le\sum_{a\mid r}a\sum_{a\mid b,\ b\le D}\frac{\tau(b)}b
\ll \tau(r)^2 L^2
```

即得这一段。这个论证对 $b\le R_0$ 根本不要求 $T$ 有抵消。

对 $b>R_0$ 只剩 $C(b)\log(m/b)$。改为先固定 $k\le D/R_0$，令 $t=r/(r,k)$。计倍数给出

```math
\sum_{b\le x,\ t\mid b} C(b)
=\frac{x}{t}\sum_{u\le U}\frac{\mu(u)(u,t)}u+O(U),\qquad
\sum_{u\le U}\frac{\mu(u)(u,t)}u
=\sum_{a\mid t}\frac{\varphi(a)\mu(a)}a M_a(U/a).
```

后式展开最大公因数即可，系数和为 $O_F(\tau(t)L^{-F})$。在 $(R_0,D/k]$ 上以 $\log(m/b)/b$ 分部求和，所得界为 $O_F(\tau(t)L^{2-F}/t+UL/R_0)$。乘 $1/k$ 合计，用 $\sum_{k\le D}(r,k)/k\ll\tau(r)L$。因 $YU/R_0$ 有幂次节省，增大 $F$ 就得到 (3)。

## 反射的密度与取整

如[第 37 轮式 (4)](037-bilateral-projection.md)，对 $d\mid m,e\mid n-m$ 用中国剩余定理。任一前缀的计数误差至多一。分部求和及 $\sum_{d\le D}\mathrm{BV}(\beta_d)\ll DL^4$ 给出

```math
[V,W]=\sum_{0 < m < n}\sum_{r\le D}c_r(n)
\rho_r(\beta;m)\rho_r(w;n-m)+O_K(D^2 L^{4+K+2^K}).
```

取 $2H>A+4+K+2^K$，同时满足混合项的要求。用 Ramanujan 和的素数幂公式得 $|c_r(n)|\le(r,n)$。当 $r\le Y$ 时用 (3) 和 $(r,n)\le r$，只损失一个固定阶调和约数矩，增大 $E$ 即可。

对 $r>Y$，置 $\eta=1/\log L$。任意固定正整数 $j$ 都有

```math
\sum_{r>Y}\frac{\tau(r)^j(r,n)}{r^2}
\le Y^{-\eta}\sum_{r\ge1}\frac{\tau(r)^j(r,n)}{r^{2-\eta}}
\ll_j Y^{-\eta}L^{O_j(1)}.
```

在欧拉乘积中， $p\nmid n$ 的部分一致有界。对 $p\mid n$，局部因子至多 $1+O_j(p^{-1+\eta})$。在 $p\le L^2$ 用 $p^\eta\le e^2$ 并求调和和，更大的素因子至多 $O(L)$ 个。于是尾部也有任意次对数节省，证毕。

下一步取 $W=0$，比较 $\lambda=0,-1$ 两种余权的正负支撑。即使两边都消去了最大素因子，仍须逐偶数证明剩余反射的下界。

## 严格核验范围

[ShortInterpolation.lean](../lean/ShortInterpolation.lean) 中 `B33.lower_kernel`、`B33.short_interpolate`、`B33.large_prime_interpolate`、`B33.bilateral_expansion` 核验反演核、插值、大素数处的插值和两侧展开。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ShortInterpolation.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计与原命题尚未形式化。
