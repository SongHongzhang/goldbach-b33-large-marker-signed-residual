# 一侧模数接近平方根时的全区间估计

**第 8 轮，2026-12-14。** 本轮保留另一侧的整个素数区间。下面的纸面估计逐个整数成立，可把[全圆问题](006-large-denominators.md)中一侧的小模数部分一次删去。另一侧的素数可以一直取到原上限。

## 估计的陈述

设 $L=\log(2n)$， $B=\lfloor n^{1/3}\rfloor$， $U=\lfloor n^{1/16}\rfloor$， $X=n^{7/16}$， $Y=n^{59/128}$。令 $C(b)=\sum_{d\mid b,\ d\le U}\mu(d)$。若 $I$ 是 $(X,n/(B+1)]$ 内任意区间，定义

```math
P_I(m)=\sum_{\substack{q\in I,\ q\ {\rm prime}\\qb=m,\ b>B}}\log q C(b).
```

给定 $A,J>0$，存在 $K=K(A,J)>0$，取 $D=\sqrt n/L^K$。则任意复系数 $|\alpha_u|\le L^J\tau(u)^J$ 满足

```math
\left|\sum_{0 < m < n}P_I(n-m)\sum_{\substack{u\mid m\\u\le D}}\alpha_u\right|
\ll_{A,J} n L^{-A}.
\qquad (1)
```

这里 $\tau$ 为正约数个数。特别地，可对每个模数选择相位，先取剩余类和的绝对值再求和。这个结论利用了 $C$ 的符号。

## 初步截断

任意固定正整数 $k$ 都有 $\tau(a)^k\le\tau_{2^k}(a)$，右侧数有序乘积表示。在素数幂上，将 $k$ 个介于零与指数 $j$ 之间的数，按高度 $1,\ldots,j$ 记录哪些坐标达到这一高度。各子集出现的次数之和为 $j$，并能恢复每个坐标。由此得不等式，再用乘法性。直接求和给出 $\sum_{a\le x}\tau(a)^k\ll_k x\log^{2^k-1}(2x)$。

可先删去 $\tau(u)>L^T$ 的项。此时 $\tau(m)>L^T$，用 $\tau(m)/L^T$ 放大其指示函数。因 $|P_I(n-m)|\le L\tau(n-m)^2$，柯西与上述矩界表明选足够大的 $T=T(A,J)$ 后误差 $\ll nL^{-A}$。余下只需证 $|\alpha_u|\le L^{J_0}$ 的情形，其中 $J_0=J(1+T)$。

固定 $\kappa=1/100$，置 $g=(u,n)$。因 $g\mid m,n$，删去 $g>n^\kappa$ 的总代价至多

```math
n^{o(1)}\sum_{\substack{g\mid n\\g>n^\kappa}}n/g
\le n^{1-\kappa+o(1)}.
```

## 化为既约类

写 $u=gr,n=gz$，则 $(r,z)=1$。要求 $qb\equiv n\bmod u$。由于 $q>X>g$ 为素数，必有 $b=gy$，且条件恰化为

```math
qy\equiv z\bmod r,\qquad gy>B,\qquad qgy < n .
\qquad (2)
```

此时两因子都是模 $r$ 单位。对模 $r$ 的全部特征用正交，原和成为

```math
\sum_{\substack{g\mid n\\g\le n^\kappa}}
\sum_{\substack{r\le D/g\\(r,z)=1}}\frac{\alpha_{gr}}{\varphi(r)}
\sum_{\chi\bmod r}\overline{\chi(z)}
\sum_{\substack{q\in I,\ gy>B\\qgy < n}}
(\log q)\chi(q)C(gy)\chi(y).
\qquad (3)
```

以下 $q$ 始终为素数。包括模一的主特征。记 $\chi$ 的原始导子为 $f$， $r=fh$。

## 主特征和小导子

对主特征先固定 $q$。让 $y$ 遍历 (2) 的实区间，长度为 $V\le n/(gq)$，空区间取零。对 $d\le U$ 写 $e=(d,g),d=ea$，则 $d\mid gy$ 等价于 $a\mid y$。当 $\mu(d)\ne0$ 时 $(a,g)=1$。若 $(a,r)>1$ 则无单位，否则区间中 $a$ 的倍数且与 $r$ 互素者有 $V\varphi(r)/(ar)+O(\tau(r))$ 个。因此

```math
\sum_y C(gy)\chi_0(y)
=V\frac{\varphi(r)}r
\sum_{e\mid g}\mu(e)
\sum_{\substack{a\le U/e\\(a,gr)=1}}\frac{\mu(a)}a
+O(U\tau(r)).
\qquad (4)
```

这里 $U/e\gg n^{1/16-\kappa}$。内和为 $O_E(L^{-E})$，任意 $E>0$ 一致成立。确切地，令 $x=U/e,k=gr$。按[第 5 轮的互素卷积](005-kernel-decay.md)，用所有素因子都整除 $k$ 的整数 $j$ 展开为 $\sum M(x/j)/j$，其中 $M(v)=\sum_{a\le v}\mu(a)/a$。当 $j\le\sqrt x$ 时直接用该轮式 (1)。其余部分至多 $O(x^{-1/8}\tau(k))$，因为写成 $j=ab^2$ 时平方自由部分 $a$ 整除 $k$。这个估计只需 $k$ 有多项式上界。

将 (4) 的首项代入 (3)，总量至多

```math
\ll_E nL^{J_0+3-E}\sum_{g\mid n}\frac{\tau(g)}g
\ll_E nL^{J_0+5-E}.
```

第二步用 $\sum_{g\le n}\tau(g)/g\le(1+\log n)^2$。故可任取所需的对数节省。这里保留了 $1/g$，避免用 $\tau(n)$ 去乘一个仅有对数节省的量。

若 $1 < f\le n^\kappa$，仍先固定 $q$，对同一 $a$ 取 $y=av$。当 $(a,r)=1$ 时，在 $v$ 上展开 $1_{(v,h)=1}$，每个约数项留下原始非主特征在一个区间上的和乘以模长至多一的常数。按周期求和至多为 $f$。故 $y$ 和为 $O(U\tau(h)f)$。导子 $f$ 的特征数至多 $f$，每个 $r$ 的候选导子至多 $\tau(r)$ 个。用 $r/\varphi(r)\le\tau(r)$，并计入 (4) 的误差，合计至多

```math
n^{2/3+1/16+2\kappa+o(1)}.
```

这里对 $r$ 作调和求和，素数个数直接用 $n^{2/3}$ 控制。

## 大导子

按 $F < f\le 2F$， $Q < q\le 2Q$， $R < y\le2R$ 分块。只计 $F\gg n^\kappa$， $F\le D/(gh)$， $QR\le n/g$， $Q,R\le n^{2/3}$ 的块。两段长度均大于一。固定 $g,h$ 时，诱导所需的额外互素条件分别为 $(q,h)=1,(y,h)=1$。

为精确分离 $qgy < n$，令 $k(q)=\lfloor(n-1)/(qg)\rfloor$。在 $0\le t\le1$ 上将 $e(yt)$ 乘以 $\sum_{1\le j\le k(q)}e(-jt)$ 并积分，就得到 $y\le k(q)$ 的指示函数。把后一个和除以 $V(t)=\min(n,1/(2\Vert t\Vert))$，其中 $\Vert t\Vert$ 为到最近整数的距离，在整数处取 $V=n$。几何和给出模长至多一，且 $\int_0^1 V(t) dt\ll L$。

在每个 $t$，对原始特征用柯西不等式及乘法大筛。所需形式为

```math
\sum_{F < f\le2F}\sum_{\chi^*\bmod f}^{*}
\left|\sum_{j\le W}b_j\chi^*(j)\right|^2
\ll (W+F^2)\sum_{j\le W}|b_j|^2.
```

这就是[第 6 轮式 (3) 证明](006-large-denominators.md)中固定短区间的那一步。由原始 Gauss 和展开与特征正交，控制为既约分数处加性多项式的平方和。点间距至少 $1/(4F^2)$，在不交邻域取平均并加上平方模导数的积分，用正交与柯西即得。

素数端系数平方和 $\ll QL^2$，余因子端 $\ll R\tau(g)^2 L^3$，后者用 $|C(gy)|\le\tau(g)\tau(y)$。又有 $r/\varphi(r)\ll\sum_{d\mid r}1/d\ll L$，因为各素因子的额外比值至多 $(1-p^{-2})^{-1}$。于是固定 $g,h$ 的一个块至多为

```math
\begin{aligned}
&\ll \frac{L^{J_0+5}\tau(g)}{Fh}
\sqrt{(Q+F^2)Q(R+F^2)R}\\ &\ll\frac{L^{J_0+5}\tau(g)}h
\left(\frac{QR}F+\sqrt{QR}(\sqrt Q+\sqrt R)+F\sqrt{QR}\right).
\end{aligned}
\qquad (5)
```

前两项括号内至多 $O(n^{1-\kappa}+n^{5/6})$，故可对 $h$ 作调和求和，再用约数界处理 $g$。最后一项连同括号外的 $1/h$ 至多为

```math
\frac{D\sqrt n}{g^{3/2}h^2}.
```

这时 $\sum_g\tau(g)/g^{3/2}$ 和 $\sum_h 1/h^2$ 均收敛。再计三次倍比分块，取 $K>A+J_0+10$ 即证 (1)。

## 原题中的应用

令 $P_Z$ 表示取 $I=(Z,n/(B+1)]$ 的函数， $Z=X$ 或 $Y$。令 $T_Z(m)$ 由 $P_Z(m)$ 展开 $C$ 后只保留 $qd\le D$ 的项。若 $m>BD$，则

```math
T_Z(m)=\sum_{\substack{qd\mid m,\ q>Z\\q\ {\rm prime},\ d\le U,\ qd\le D}}\log q \mu(d).
```

一对 $q,d$ 由 $qd$ 唯一确定。 $m\le BD$ 的改动对全圆和至多 $n^{5/6+o(1)}$。记 $S*T=\sum_{0 < m < n} S(m)T(n-m)$。由 (1) 和[第 6 轮的全圆归约](006-large-denominators.md)，

```math
F(n)=(P_Y-T_Y)*(2P_X-P_Y)+o(n).
\qquad (6)
```

同样可以只在第二因子删去相应部分。若同时在两侧删除，需另算 $T_Y*(2T_X-T_Y)$，因为截过的另一侧不再是 (1) 中的完整 $P_I$。下一步将直接处理这一项。

## 严格核验的范围

[ReducedClass.lean](../lean/ReducedClass.lean) 的 `B33.reduced_product`、`B33.product_units`、`B33.reduced_divisor` 分别核验同余类约化、两因子为单位和除数约化。`B33.sieve_lengths` 核验 (5) 的第二步。按[第 1 轮环境](001-signed-overlap.md)运行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ReducedClass.lean
```

公理均在 `propext`、`Classical.choice`、`Quot.sound` 内。特征正交、大筛、渐近估计与原题归约仍属纸面证明。
