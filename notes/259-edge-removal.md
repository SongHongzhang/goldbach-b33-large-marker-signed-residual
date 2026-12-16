# 两侧消去极小素因子带来的整个 D 窗口

**第 259 轮，2026-12-16。** 在[上轮式 (1)](258-witness-weights.md)中，第二行的完整系数允许再次反演。以下操作不限制不同素因子数。关键是给最小素因子的筛留出模数空间。

## 调整截点与结论

取 $0 < \xi < \delta < \eta/4$，其中 $\eta/4=0.0215178\ldots$ 见[第 54 轮](054-rough-support.md)。令

```math
Y=\exp(L^\xi),\quad R_0=\sqrt n\exp(-L^\delta),\quad
D=\left\lfloor\sqrt n\exp(-L^\delta/4)\right\rfloor.
```

沿用[第 249 轮](249-short-interpolation.md)的定义，用这里的 $D$ 构造 $\beta,V,P=P^{-1},R=P-V$。若 $x=P^-(m)\le Y$，置

```math
W(m)=\sum_{\substack{v\mid m,\ x\nmid v\\D/x < v\le D}}\beta_v(m).
```

其余点取 $W(m)=0$。定义 $\widetilde V=V-W,\ \widetilde R=P-\widetilde V$。则逐个充分大的偶数有

```math
\boxed{\Re F(n)=[\widetilde R,\widetilde R]+o(n).}
\qquad (1)
```

若 $x\le Y$，上轮式 (1) 因而只剩

```math
\widetilde R(m)=\sum_{\substack{d\mid m,\ x\nmid d\\U/x < d\le U}}
\mu(d)\big(M(m)-A(m,xd)\big).
\qquad (2)
```

这里 $M,A$ 见上轮。若 $m$ 有素因子 $p>n/D$，仍有 $\widetilde R(m)=0$。确实第 249 轮的插值仍成立，而 $W$ 中的每个 $v$ 都有 $xv\mid m$， $p\nmid xv$ 且 $xv>D$，这与 $m < n$ 矛盾。

第 249 轮对标记的改动仍在 $[\sqrt n\exp(-L^\delta),\sqrt n\exp(L^\delta)]$ 内，用第 54 轮式 (1) 即得 $[P,P]=\Re F(n)+o(n)$。现在需要证明 $\widetilde V$ 的混合反射与自反射均小。

## 把选择最小素因子的条件写进短模数

固定任意所需的对数节省 $A_0>0$。取 $k=\lceil C\log L\rceil$，其中 $C$ 足够大。对素数 $x\le Y$，将 $x=P^-(m)$ 的指示换成

```math
\mathbf1_{x\mid m}\sum_{\substack{f\mid m,\ P^+(f)< x\\\omega(f)\le k}}\mu(f)
```

并约定 $P^+(1)=1$。在 $W$ 中由此得到 $W'$。若 $\omega(m)\le k$，完全容斥给出精确值。误差点满足 $\tau(m)\ge2^k$。新旧权的绝对值均受固定次约数幂和对数幂控制，次数与 $C$ 无关。由[第 8 轮](008-one-small-modulus.md)的固定阶矩和柯西，任一侧换回原权的反射误差为 $O(nL^{-A_0})$。这里另一侧可为任意预先规定次数的约数、对数幂控制的权，先定次数再选 $C$。

置 $a=xf$。只计平方自由 $f$，则 $x$ 是 $a$ 的最大素因子。把 $W'$ 写为 $\sum_{e\mid m}\alpha_e(m)$，其中

```math
\alpha_e(m)=
\sum_{\substack{a=xf,\ v\\e=[a,v]\\D/x < v\le D,\ x\nmid v}}
\mu(f)\beta_v(m).
```

沿用上面关于 $x,f$ 的限制，此处 $[a,v]$ 为最小公倍数。因 $a,v\mid e$，有 $\mathrm{BV}(\alpha_e)\ll L\tau(e)^4$。且

```math
a\le Y^{k+1},\qquad e\le D Y^{k+1}\le D_1=\sqrt n\exp(-L^\delta/8).
\qquad (3)
```

## 先对窗口中的系数求和

取固定 $\xi<\zeta<\zeta'<\delta$。对 $j\le\exp(L^{\zeta'})$，任意固定 $N>0$，一致有

```math
\left|\sum_{\substack{D/x < v\le D\\ j\mid v}}\frac{\beta_v(m)}v\right|
\ll_N \frac{\tau(j)^2}j L^{-N}.
\qquad (4)
```

对两个前缀 $D'=D,D/x$ 分别用第 249 轮式 (3) 的证明。说明其余量。写 $v=bl$。对 $b\le R_0$，有 $D'/(bj)\ge\exp(L^\delta/2)$。受限莫比乌斯和中的尾界 $O(\exp(-L^\delta/16)\tau(j))$ 仍胜过任意对数幂。对 $b>R_0$，仍然只有 $C_U(b)\log(m/b)$，按 $l$ 固定后对 $b$ 的指定倍数计数，取整项用 $jU/R_0$ 的幂次节省。这也给出 $\beta$ 自身的同阶前缀界。

## 合并模数时保留整段素数幂

设 $r\le\exp(L^\zeta)$。我们要估计 $\rho_r(\alpha;m)=\sum_{r\mid e}\alpha_e(m)/e$。固定 $a=xf$，定义

```math
s=\prod_{\nu_p(r)>\nu_p(a)}p^{\nu_p(r)} .
```

则 $r\mid[a,v]$ 等价于 $s\mid v$。例如 $r=p^2,a=p$ 时必须 $p^2\mid v$，只要求 $p\mid v$ 会遗漏一层约束。展开

```math
\frac1{[a,v]}=\frac{(a,v)}{av}
=\frac1{av}\sum_{h\mid a,\ h\mid v}\varphi(h).
```

令 $q=[h,s]$。条件 $x\nmid v$ 通过模 $q$ 与 $[q,x]$ 两个倍数和相减实现。两模数均不超过 $arx\le\exp(L^{\zeta'})$。注意

```math
rh\le(r,a)q .
\qquad (5)
```

因为 $r\mid[a,q]$，故 $[r,a]\mid[a,q]$，且 $h\mid(a,q)$。于是 $[r,a]h\le aq$，乘 $(r,a)/a$ 得 (5)。

现在对两份倍数和用 (4)，用 $\varphi(h)\le h$、 $\tau([q,x])\le2\tau(a)\tau(r)$。每个 $a$ 的贡献至多

```math
\ll_N L^{-N}\frac{\tau(r)^2}r\frac{\tau(a)^3(r,a)}a .
```

由 $\sum_{a\le n}\tau(a)^3(r,a)/a\ll\tau(r)^4 L^8$，再增大 $N$ 即得

```math
|\rho_r(\alpha;m)|\ll_N \frac{\tau(r)^6}r L^{-N}
\qquad (r\le \exp(L^\zeta)).
\qquad (6)
```

这里最后的调和和只需按 $d\mid r,\ d\mid a$ 展开公因子上界，再写 $a=dl$。把 $[a,v]$ 直接换成 $av$ 会破坏这个估计所需的整除条件。

## 两侧反射与先前删点

对 $V-W'$ 的系数，(3) 给出长度，(4) 的前缀版和 (6) 给出小分母消去。

* 与 $P$ 配对，用[第 36 轮式 (2)](036-multiple-projection.md)。同第 249 轮先去掉约数个数大于充分高次对数的模数，(3) 小于任何固定次对数缩短后的平方根。
* 与自身配对，用第 249 轮的中国剩余定理展开。取整误差为 $D_1^2 L^{O(1)}$。在 $r\le\exp(L^\zeta)$ 用 (6) 和 $\beta$ 的前缀界，其余用 $|\rho_r|\ll\tau(r)^4 L^{O(1)}/r$ 和该轮末节的约数尾估计。后者有 $\exp(-L^\zeta/\log L)$ 的节省。

故两种反射都达到 $O(nL^{-A_0})$。换回 $W$，即得 (1)。

[第 256 轮式 (1)](256-short-rows.md)的 $V$ 也可换成 $\widetilde V$。事实上[第 253 轮](253-conductor-reassembly.md)先按大约数个数截断时，用 $\tau(e)^4$ 代替平方，只需在其式 (3) 的截断误差中把约数幂换为五，并把固定的对数幂相应增大。小导子重组中把该轮的 $Y$ 换成 $\exp(L^\zeta)$，(6) 的约数幂六仍可由欧拉乘积吸收。中导子用 $\tau(f)^4\ll f^{1/2}$，大导子截后变差至多 $O(L^{1+4J})$，其中 $J$ 是约数截点指数。末项 $D_1\sqrt n$ 足以抵消这些固定损失。第 256 轮的两个短因子下限及公因子尾界不变。

例如取 $\xi=0.015$， $\delta=0.0155$。第 257、258 轮的两类删点仍可一起使用，但近根区间 $[R_0,n/D]$ 现在需 $O(L^{0.0155})$ 个倍比段。近根支的不同小素因子数上限仍可取 $0.003\log L$，因为

```math
0.0155+0.003(1+\log(8/0.003)) < 0.043 .
```

极小素因子支仍可用 $0.0034\log L$。并集的自反射取较大的区间数和较大的素因子数上限，指数仍为负。确实 $|\widetilde R|\ll L\tau_4(m)$，极小素因子支只需上轮式 (2) 第一项。在最大素因子行 $m=sp$， $s> \exp(4(\log L)^3)$ 时最小素因子由 $s$ 决定， $v$ 取 $d,pd$， $d\mid s$。所以 $W$ 也只有约数次分段，段上仍为 $\log p$ 的仿射函数。短商例外仍按第 256 轮处理。

式 (2) 本身对任意数目的不同素因子都成立。下一步需要控制 $U$ 窗口中余下的带符号和。没有极小素因子的点仍以原来的 $R$ 计入。

## 严格核验范围

[EdgeRemoval.lean](../lean/EdgeRemoval.lean) 中 `B33.full_prime_test`、`B33.density_charge`、`B33.upper_gap`、`B33.lcm_over_factor`、`B33.transformed_pair` 核验最小公倍数的逐素数条件、公因子收支、大素因子处的排除、倒数恒等式和双侧展开。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/EdgeRemoval.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计与原命题尚未形式化。
