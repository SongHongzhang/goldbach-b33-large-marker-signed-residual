# 宽弧主项的算术因子一致衰减

**第 5 轮，2026-12-14。** 下列估计对每个充分大的整数 $n$ 成立。解析部分为纸面证明，有限欧拉乘积不等式经过 Lean 核验。用[第 4 轮](004-arc-approximation.md)的记号，任取常数 $A>0$，有

```math
|K(U,n)|\le \sum_{r\le U}|c_r(n)|\,S_r^2\ll_A(\log n)^{-A}.
```

因为 $Z_{pq}\le n$ 且 $\sum_{p\le n}(\log p)/p\ll\log^2 n$，这就消去了第 4 轮两个范围内的宽弧主项，即使逐对取绝对值也成立。仍需处理大素数与较大分母同时出现的情形，以及全圆带符号和。

## 互素限制的代价

先用一个经典估计，文末给出推导。

```math
M(x)=\sum_{j\le x}\frac{\mu(j)}j
\ll_D (\log(2x))^{-D}\qquad(x\ge 1,\ D>0).
\qquad (1)
```

若 $r$ 有平方因子，则 $S_r=0$。其余情况下令 $V=U/r$，有

```math
r S_r=\mu(r)\sum_{\substack{m\le V\\(m,r)=1}}\frac{\mu(m)}m
=\mu(r)\sum_{\substack{k\le V\\p\mid k\Rightarrow p\mid r}}\frac{M(V/k)}k.
```

限制中的 $p$ 仅指素数。最后一步是有限卷积。对每个 $m$，把 $\mu(m/k)$ 对满足限制的因子 $k\mid m$ 求和。若某素数同时整除 $m,r$，该素数的局部和为 $1-1=0$。互素时只允许 $k=1$。

当 $r\le\sqrt U$ 时， $k\le\sqrt V$ 部分由 (1) 得 $O_D((\log n)^{1-D})$。其余 $k$ 写成 $ab^2$，其中 $a$ 无平方因子，故 $a\mid r$。用 $|M|\ll 1$，尾部至多

```math
\ll V^{-1/8}\sum_{a\mid r}a^{-3/4}\sum_{b\ge1}b^{-3/2}
\ll V^{-1/8}\tau(r).
```

这比任意固定负次对数都小。现在用 $|c_r(n)|\le r$ 求调和和，取 $2D>A+3$ 即可。

当 $r>\sqrt U$ 时，用 $|S_r|\ll(\log n)/r$。由约数和反演， $|c_r(n)|\le\sum_{j\mid r,\ j\mid n}j$。于是

```math
\sum_{r>\sqrt U}\frac{|c_r(n)|}{r^2}
\le\sum_{j\mid n}\frac1j\sum_{b>\sqrt U/j} b^{-2}
\ll\frac{\tau(n)}{\sqrt U}.
```

这也有幂次节省，用到的约数界见[第 3 轮](003-sparse-removal.md)。

## 只在绝对收敛区证明 (1)

作为文献对照，[Huang 引言式 (1.1)](https://arxiv.org/pdf/1412.2237#page=1) 回顾了 Davenport 的估计。取线性相位为零即有未加权的任意对数节省。这里直接处理带 $1/j$ 权的和，避免另外假定其极限值。

把 $x$ 换为 $\lfloor x\rfloor+1/2$，和不变。以下设 $x$ 充分大， $L=\log x$， $\delta=1/L$， $T=L^{D+3}$。用 $\zeta(s)=\sum_{j\ge1}j^{-s}$，仅在 $\Re s>1$ 工作。先证对任意固定非负整数 $b$，

```math
F(t)=\frac1{(\delta+it)\zeta(1+\delta+it)},\qquad
|F^{(b)}(t)|\ll_b \frac{(\log(2T))^{C_b}}{1+|t|}\quad (|t|\le T).
\qquad (2)
```

这里 $C_b$ 是仅依赖 $b$ 的有限常数。对正整数 $R$，把尾和分部求和得

```math
\zeta(s)=\sum_{m\le R}m^{-s}
+\frac{R^{1-s}}{s-1}-s\int_R^\infty\{u\}u^{-s-1}\,du .
```

取 $R=1$，得到 $z\zeta(1+z)=1+O(|z|)$，在 $\Re z>0$ 且 $|z|$ 充分小时各固定阶导数有界，因为 $\int_1^\infty (\log u)^j u^{-2}du=j!$。这给出 $|t|\le c$ 的 (2)，其中 $c>0$ 为充分小的绝对常数。对 $1<\sigma\le2$， $c\le|t|\le 2T$，取 $R=\lceil 2T\rceil$ 并逐项求导，给出

```math
|\zeta^{(j)}(\sigma+it)|\ll_j(\log(2T))^{j+1}.
```

还需要下界。令 $\rho=p^{-\sigma}$， $\theta=t\log p$， $D_j=|1-\rho\exp(ij\theta)|^2$。由

```math
3D_0+4D_1+D_2=8(1+\rho^2)-4\rho(1+\cos\theta)^2
```

和算术几何平均不等式， $D_0^3D_1^4D_2\le (1+\rho^2)^8$。取平方根并乘遍素数，右边至多 $\exp(4\sum_{m\ge2}m^{-2})\le\exp(4)$。绝对收敛的欧拉乘积遂给出

```math
\zeta(\sigma)^3|\zeta(\sigma+it)|^4|\zeta(\sigma+2it)|\ge\exp(-4).
```

令 $J=\log(2T)$， $\sigma=1+h$， $h=c_1J^{-9}$。因 $\zeta(1+h)\le 1+1/h$，在 $c\le |t|\le T$ 上得 $|\zeta(1+h+it)|\gg h^{3/4}J^{-1/4}$。由 $\delta\le h$ 和一阶导数界，移至 $1+\delta+it$ 的代价至多 $O(hJ^2)$。两者之比至多常数倍的 $c_1^{1/4}$，故取充分小的固定 $c_1$ 可保留一半下界。于是倒数及其各固定阶导数都只损失 $J$ 的固定次幂，这就证明了 (2)。

## 在实变量上截断

由拉普拉斯积分，交换绝对收敛的积分后有

```math
Q(u)=\frac1{2\pi}\int_{-T}^T\frac{\exp(itu)}{\delta+it}\,dt
=\frac{\exp(-\delta u)}{\pi}
\int_{-u}^{\infty}\exp(-\delta v)\frac{\sin(Tv)}v\,dv.
```

对 $u<0$，单调尾积分给 $Q(u)\ll 1/(T|u|)$。对 $0 < u\le L$，有

```math
Q(u)=c_T\exp(-\delta u)+O(1/(Tu)),\qquad
c_T=\frac2\pi\arctan(T/\delta)\ge\frac12.
```

事实上，正半轴上的积分等于 $\arctan(T/\delta)$，可将 $\sin(Tv)/v$ 写成 $\int_0^T\cos(tv)dt$ 后积分。负半轴反射后与正半轴比较，截去的尾部为 $O(1/(Tu))$。余下的差是 $\sin(Tv)$ 乘以单调递增的 $\int_{-\delta}^{\delta}\exp(sv)ds$ 在 $[0,u]$ 上的积分，该权至多 $2\exp(1)\delta$，故差为 $O(\delta/T)$。

令 $u=\log(x/m)$，乘上 $\mu(m)m^{-1-\delta}$ 求和。误差中

```math
\sum_{m\ge1}\frac{m^{-1-\delta}}{|\log(x/m)|}\ll L,
```

因为 $x/2 < m < 2x$ 内可逐项用 $O(1/|m-x|)$，其余由 $\zeta(1+\delta)$ 控制。利用绝对收敛的逆级数即得

```math
c_T M(x)=\frac{\exp(1)}{2\pi}\int_{-T}^T\exp(itL)F(t)\,dt+O(L/T).
```

分部积分整数次 $b>D+1$。由 (2)，端点项合计 $O_b(J^{C}/(LT))$，剩余积分为 $O_b(J^{C}/L^b)$，其中 $C$ 取足够大的固定值。由于 $J=O_D(\log L)$，这就给出 (1)。

## 核验范围

[EulerEight.lean](../lean/EulerEight.lean) 中 `B33.pair_bound`、`B33.weighted_eight` 证明八项平均不等式所需的特例，`B33.distSq_nonneg`、`B33.euler_local`、`B33.euler_finite` 证明上述余弦表达式的非负性、局部不等式和有限乘积界。使用[第 1 轮环境](001-signed-overlap.md)运行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/EulerEight.lean
```

公理只有 `propext`、`Classical.choice`、`Quot.sound`。无穷乘积、积分、对数衰减及其在宽弧上的应用还没有形式化。
