# 用完全乘性权恢复截断和的全部支集指数

**第 269 轮，2026-12-16。** [第 181 轮](181-tilted-moment.md)在长区间的普通平均中已经取得 $\eta$ 的节省。[第 266 轮](266-moving-window.md)需要另一种平均，要求带倒数权，且只取某个整数的倍数。以下直接计算光滑数上的二次型，允许截点在整个范围内移动。

## 结论

设 $L=\log(2n)$， $1\le T\le n$， $H=\log(2T)$。令

```math
\beta=1/\log2,\quad u=\beta/2,\quad
\eta=1-\beta+\beta\log\beta,\quad
C_T(a)=\sum_{d\mid a,\ d\le T}\mu(d).
```

对 $T\ge2$，在全部 $T$ 光滑数上有

```math
\sum_{P^+(a)\le T}\frac{|C_T(a)|}a\ll H^{1-\eta}.
\qquad (1)
```

对 $1\le T\le n$ 和 $1\le g\le n$，一致有

```math
\sum_{\substack{a\le n\\g\mid a}}\frac{|C_T(a)|}a
\ll \frac Lg\prod_{p\mid g}(1-1/p)^{-1}
\sum_{\substack{d\mid g\\d\le T}}(\log(2T/d))^{-\eta}.
\qquad (2)
```

特别是 $T=U$、 $g\le n^{0.01}$ 时，右端至多常数倍的 $\tau(g)^2 L^{1-\eta}/g$。这把[第 54 轮](054-rough-support.md)在倒数和上的 $\eta/2$ 提高到 $\eta$。

## 精确的加权二次型

令 $\Omega$ 计入重数， $f(m)=u^{\Omega(m)}/m$ 完全乘性。对 $T$ 光滑的 $d,e$，所有光滑公倍数的 $f$ 权恰为 $f([d,e])$ 乘全部光滑数的 $f$ 权。因此

```math
\sum_{P^+(a)\le T}f(a)C_T(a)^2
=\prod_{p\le T}(1-u/p)^{-1}\mathcal Q_T,\quad
\mathcal Q_T=\sum_{d,e\le T}\mu(d)\mu(e)f([d,e]).
```

乘积为 $O(H^u)$。沿第 181 轮的二次型展开，有

```math
\mathcal Q_T=\sum_{r\le T}\mu^2(r) f(r)
\prod_{p\mid r}(1-f(p))\left|M_r(T/r)\right|^2,\qquad
M_r(X)=\sum_{\substack{m\le X\\(m,r)=1}}\mu(m)f(m).
```

这里只需 $\rho_p=u$ 对所有素数成立的情形。给出消去额外对数损失的细节。记 $R(k)=\mathrm{rad}(k)$， $\ell(X)=\log(2X)$。有

```math
|M_1(X)|\ll\ell(X)^{-u},\qquad
|M_r(X)|^2\ll\sum_{\substack{k\le X\\ R(k)\mid r}} k^{-1/2}\ell(X/k)^{-2u}.
```

第一式将 $\mu(m)f(m)$ 写成 $\mu(m)/m$ 与 $c(m)/m$ 的卷积， $c(p^j)=1-u$， $j\ge1$， $c$ 乘性。由第 181 轮式 (3)， $\sum_{m\le X}c(m)\ll X\ell(X)^{-u}$。在 $m\le\sqrt X$ 和 $m>\sqrt X$ 上分别按该轮使用[第 5 轮](005-kernel-decay.md)的模一估计及倍比求和。第二式按 $R(k)\mid r$ 补上所缺的局部逆因子，再用柯西与 $\sum k^{-3/2}<\infty$。

同一初等平均给 $\sum_{j\le X}jf(j)\ll X\ell(X)^{u-1}$。这里没有筛限外的权重变更。对 $j\le\sqrt X$ 用调和和 $O(\ell(X)^u)$，余下按 $X/j$ 的倍比段求和，因 $2u>1$，

```math
\sum_{j\le X} f(j)\ell(X/j)^{-2u}\ll\ell(X)^{u-1}.
```

令 $r=R(k)j$，故

```math
\mathcal Q_T\ll
\sum_{kR(k)\le T}\frac{\ell(T/(kR(k)))^{u-1}}{\sqrt k R(k)}
\ll H^{u-1}.
```

末步对 $kR(k)\le\sqrt T$ 直接合计，其余有 $k>T^{1/4}$，用 $\sum k^{-0.4}/R(k)<\infty$。遂得

```math
\sum_{P^+(a)\le T}\frac{u^{\Omega(a)}}a C_T(a)^2\ll H^{2u-1}.
\qquad (3)
```

## 利用整数性

设 $h=\beta\log H$。对任意整数 $C$ 和非负整数 $j$，有

```math
|C|\le u^{j-h}C^2+\beta^{j-h}.
```

若 $j\le h$，由 $|C|\le C^2$ 即得。若 $j>h$，两系数的乘积为 $(u\beta)^{j-h}\ge1$，用算术几何平均。故不必再为有偏的非零支集单独分层。

代入 $C=C_T(a),j=\Omega(a)$。由 (3) 及 $\prod_{p\le T}(1-\beta/p)^{-1}\ll H^\beta$，得到 (1)，因为

```math
2u-1-\beta\log u=\beta-\beta\log\beta=1-\eta .
```

关键是 $1 < u\beta$ 且 $\beta < 2$，后一条保证连素数二的局部级数也收敛。

## 指定倍数

先令 $g=1$。写出整个 $T$ 光滑部分，余因子对 $C_T$ 没有影响，倒数和至多 $\prod_{T < p\le n}(1-1/p)^{-1}\ll L/H$。结合 (1) 即得 $O(LH^{-\eta})$， $T < 2$ 直接成立。一般地，写 $a=gkm$，其中 $k$ 是 $a/g$ 中由 $g$ 的素因子生成的全部部分， $(m,g)=1$。于是

```math
C_T(a)=\sum_{\substack{d\mid g\\d\le T}}\mu(d)C_{T/d}(m).
```

取绝对值后放宽 $m$，合计所有 $k$ 的倒数，得到 (2)。

## 对余权的影响

在[第 266 轮式 (1)](266-moving-window.md)和[上轮式 (1)](268-smooth-integral.md)中都可把右端的 $\epsilon_0$ 改为 $\eta$。混合项直接使用 (2)，指定倍数的约数幂还有余量。自反射仍有 $-1+\eta+0.2+0.18\log20 < 0$，这里用 $\eta < 0.09$ 和 $\log20 < 3.1$。后者由 $2.7^3\cdot1.1>20$ 即得。

取 $\xi=0.015,\delta=0.0155$，有两个例子。

* 对[第 265 轮](265-window-moment.md)的指定近根窗口，取 $t=0.005$。由[第 267 轮](267-sharp-moment.md)的三次矩，用 $2t=0.01$ 的局部权，故上限可取 $\omega(A)\le0.010\log L+O(1)$。行条件沿用原证明，自反射改按第 266 轮。
* 对含小素因子的点，取上轮 $\rho=\xi,t_1=1/2,t_2=0.005$，可取 $c_1=0.0035,c_2=0.010$，不要求有近根约数。

两例均用 $\log200 < 5.4$，由 $2.7^5\cdot1.2^2>200$ 得到，且 $\eta>0.084$ 如第 181 轮。两类可取并集。下一步在移动截点上积分 (2)，并通过补除数检验[第 53 轮](053-root-band.md)的近根宽度。仍须证明剩余反射的逐偶数下界。

## 严格核验范围

[HarmonicTilt.lean](../lean/HarmonicTilt.lean) 中 `B33.tilt_kernel`、`B33.tilt_local`、`B33.integer_tilt_bound`、`B33.normalized_exponents`、`B33.smooth_shift`、`B33.new_budget` 核验二次型换序、卷积局部计算、整数性所用的实不等式、指数恒等式、截点比较及参数预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/HarmonicTilt.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。完整的解析论证和原命题尚未形式化。
