# 同时匹配所有小分母上的共振

**第 36 轮，2026-12-14。** [上轮](035-cofactor-average.md)通过一个比较函数估计了左侧商较长的区域。这里直接对模数 $pd$ 作有限 Ramanujan 展开，把小分母投影写成[第 8 轮](008-one-small-modulus.md)可以处理的短除数和。这样即使某个分母含标记素数 $p$，也能精确匹配。左商截点可以保留。

## 全圆相关的例外数

令 $N\le n\le2N$， $L=\log(2N)$， $U_n=\lfloor n^{1/16}\rfloor$， $B_n=\lfloor n^{1/3}\rfloor$。固定 $7/16\le\rho\le 2/3$，取区间

```math
I\subseteq(n^{7/16},(2N)^\rho],\qquad
I'\subseteq(n^{7/16},n/(B_n+1)].
```

$p,q$ 均为素数。令 $J,D_0$ 为任意正整数区间， $D_0\subseteq[1,(2N)^{1/16}]$，预先指定联合系数 $|\alpha_{p,d}|\le L^K$。置

```math
\begin{aligned}
A(m)&=\sum_{\substack{pa=m\\p\in I,\ a\in J}}
\sum_{d\mid a,\ d\in D_0}\alpha_{p,d},\\ P_{I'}(m)&=\sum_{\substack{qb=m\\ q\in I',\ b>B_n}}
(\log q)\sum_{j\mid b,\ j\le U_n}\mu(j).
\end{aligned}
```

写 $\ast$ 为加性卷积。对任意固定 $T>0$，存在 $C=C(T,K)$，使

```math
\#\left\{n\in[N,2N]:
\sup_{I,I',J,D_0}|(A\ast P_{I'})(n)|>NL^{-T}\right\}
\ll_{T,K} N^{2\rho-7/8}L^C .
\qquad (1)
```

区间可逐个 $n$ 选择，例外集可依赖预先给定的系数。取 $\alpha_{p,d}=(\log p)\mu(d)$， $J=(B_n,2N]$， $D_0=[1,U_n]$，便恢复左侧原标记权。几个截点对应的例外指数如下。

| 左标记上端指数 | 例外指数 |
| --- | --- |
| $0.455$ | $0.035$ |
| $59/128$ | $3/64$ |
| $1/2$ | $1/8$ |
| $2/3$ | $11/24$ |

例如[第 26 轮式 (2)](026-shift-divisor.md)的交叉项 $D\ast T$ 即使在左边使用任意预定联合系数，例外指数也只有 $0.035$。这是对全圆相关的结论，并未把任意联合权放入原积分的宽弧归约。

## 允许每个模数有各自的区间

先说明第 8 轮式 (1) 的一个加强。给定 $E,J_0>0$，取充分大的 $H$， $D=\lfloor\sqrt N/L^H\rfloor$。若 $\beta_e(m)$ 在整数段 $1\le m\le2N$ 上的上确界与总变差之和至多 $L^{J_0}$，则

```math
\sum_{0< m< n}P_{I'}(n-m)
\sum_{\substack{e\mid m\\e\le D}}\beta_e(m)
\ll_{E,J_0} NL^{-E}.
\qquad (2)
```

分部求和后，只需让每个 $e$ 各自选择一个 $m$ 区间，并允许任意模长至多 $L^{J_0}$ 的系数。事实上可对各 $e$ 的最大前缀和选择相位再合计。

沿用第 8 轮的证明，将该轮的模数记为 $e=gr$， $g=(e,n)$，置 $b=gy$。主特征和小导子两步中，固定 $q$ 后可用的 $y$ 仍是一个区间。大导子步骤需特别处理。该轮固定 $g,h$， $r=fh$，使用乘法大筛合计原始导子 $f$。此处限制 $m=n-gqy$ 的区间因 $f$ 而异，需要将其从两个特征和中同时分开。

每个区间归结为两个 $qy\le z_f$ 的前缀， $0\le z_f\le2N$ 为整数。空前缀直接舍去。写 $W=(2N)^4$， $k(a)=\lfloor W\log a\rfloor$，则对 $z_f\ge1$，

```math
qy\le z_f\quad\Longleftrightarrow\quad
k(q)+k(y)\le k(z_f).
```

正向由向下取整，反向用 $W\log(1+1/z_f)>3$，足以覆盖两个取整误差。对右边作加性正交，写 $e(t)=\exp(2\pi i t)$，得到

```math
\int_0^1 e(k(q)t)e(k(y)t)
\sum_{\nu=0}^{k(z_f)}e(-\nu t)\,dt.
```

最后一个和有与 $f$ 无关的上界 $\min(1+WL,(2\Vert t\Vert)^{-1})$，积分 $O(L)$。提出上界后，剩余的 $f$ 权模长至多一，而两边序列的相位均与 $f$ 无关。于是第 8 轮式 (5) 仍适用，选择足够大的 $H$ 即得 (2)。

## 有限投影

固定左边的参数，取 $M=\lceil(2N)^{\rho+1/16}\rceil$。对 $u=pd\le M$，因标记大于所有短除数，分解唯一。把相应系数写为 $a_u(m)=\alpha_{p,d}\mathbf1_{m\in pJ}$，其中 $pJ$ 表示将实区间按比例放大，整数端点按原条件保留。没有符合条件的分解时置零。则

```math
A(m)=\sum_{u\mid m,\ u\le M}a_u(m),\qquad
s_r(m)=\sum_{u\le M,\ r\mid u}\frac{a_u(m)}u.
```

记 $\mathrm{BV}(w)$ 为上确界与总变差之和。有 $\mathrm{BV}(a_u)\le3L^K$， $\mathrm{BV}(s_r)\ll L^{K+1}/r$。由 $\sum_{r\mid u}c_r(m)=u\mathbf1_{u\mid m}$，得到精确恒等式

```math
A(m)=\sum_{r\le M}s_r(m)c_r(m),\qquad
G(m)=\sum_{r\le D}s_r(m)c_r(m)
=\sum_{e\mid m,\ e\le D}\beta_e(m),
\qquad (3)
```

其中

```math
\beta_e(m)=e\sum_{\substack{r\le D\\e\mid r}}\mu(r/e)s_r(m),
\qquad \mathrm{BV}(\beta_e)\ll L^{K+2}.
```

最后的界只需求一个调和和。因此 $J_0=K+4$ 足够，可先定 $H$。式 (2) 给出 $G\ast P_{I'}\ll NL^{-E}$，逐个 $n$ 成立。更重要的是

```math
\sum_{e\le D,\ r\mid e}\frac{\beta_e(m)}e
=\mathbf1_{r\le D}s_r(m).
\qquad (4)
```

固定 $v\le D$， $s_v$ 的系数为 $\sum_{r\mid e,\ e\mid v}\mu(v/e)=\mathbf1_{r=v}$。这是按倍数反演。直接截去原权中 $u>D$ 的部分通常不满足 (4)。

## 全圆上一致的上确界

记 $R=A-G$， $\widehat R(t)=\sum_{1\le m\le2N}R(m)e(mt)$。令 $w_u=a_u-\mathbf1_{u\le D}\beta_u$，未定义处取零。则

```math
\sup_t |\widehat R(t)|\ll (M+N/D)L^{K+4}.
\qquad (5)
```

取 $(c,r)=1$， $r\le4M$， $t=c/r+\xi$， $|\xi|\le1/(4Mr)$。在

```math
\widehat R(t)=\sum_{u\le M}\sum_{1\le j\le2N/u}w_u(uj)e(ujt)
```

中，对 $r\nmid u$ 用分部求和与几何和。由于 $|u\xi|\le1/(4r)$，每项的内和至多为常数乘 $L^{K+2}/\Vert cu/r\Vert$，对 $u$ 合计 $\ll (M+r)L^{K+3}$。

对 $r\mid u$，把 $w_u(m)$ 在 $(m-1,m]$ 上延成常数，仍称为 $w_u(x)$。在每个前缀上，[第 4 轮](004-arc-approximation.md)的几何和比较给出

```math
\sum_{1\le j\le z/u}e(uj\xi)
=\frac1u\int_0^z e(x\xi) dx+O(1)
\quad(0\le z\le2N).
```

因此分部求和后，内和等于 $\int_0^{2N}w_u(x)e(x\xi) dx/u+O(L^{K+2})$。合计积分时，若 $r\le D$，(4) 使被积函数逐点为零。若 $r>D$，积分绝对值至多为 $2N\sup_x |s_r(x)|\ll NL^{K+1}/D$。这就得到 (5)。

## 先使用逐点估计，再把参数固定

区间端点依赖于 $n$ 时，不能把两边直接看成一对固定的傅里叶多项式。取 $\epsilon=L^{-J_1}$，按[第 35 轮末节](035-cofactor-average.md)分块，每个坐标有 $O(L/\epsilon)$ 块。小整数用单点，其余块的调和质量至多 $\epsilon$。移动端点时只向原区间内部舍去非完整的块，保持 $p>n^{7/16}$。若空则对应和为零。

先将左边的 $p,d,a$ 三坐标取整到网格边界，保持右边完全不动。前两个坐标各自改变部分的频率绝对质量 $\ll NL^{K+2}\epsilon$。确实，固定被删去的 $p$ 时按 $d$ 求调和和，固定 $d$ 时按 $p$ 求调和和。固定 $a$ 时须额外计入 $\tau(a)$，所以在这一坐标上改用较弱的统一界

```math
\sum_{a\ {\rm changed}}\frac{\tau(a)}a
\le \left(\sum_{a\ {\rm changed}}\frac1a\right)^{1/2}
\left(\sum_{a\le 2N}\frac{\tau(a)^2}a\right)^{1/2}
\ll\epsilon^{1/2}L^2 .
```

故三个坐标均可用 $N\epsilon^{1/2} L^{O_K(1)}$。所有逐频率权由固定次对数和约数幂控制，按第 35 轮的加权柯西，相关改动至多 $N\epsilon^{1/4}L^{O_K(1)}$。

对网格左权应用 (2) 去掉 $G$，取 $E=T+2$。这一步必须仍有右边完整的莫比乌斯截点和商下端。其后才在 $R\ast P_{I'}$ 中将右侧 $q,j,b$ 的区间取整到网格边界。因为 $|R(m)|\ll L^{K+3}\tau(m)$，同样的改动估计仍然有效。取充分大的 $J_1$，总误差小于 $NL^{-T}/2$。

现在每个固定网格对的两边分别是固定的 $R,Q$，右侧 $Q$ 只需 $\sum_m |Q(m)|^2\ll NL^{O(1)}$。由 (5) 和 Parseval，

```math
\sum_{N\le n\le2N}|(R\ast Q)(n)|^2
\ll N(M+N/D)^2 L^{O_K(1)}.
```

对固定次对数多个网格对合计，以 $NL^{-T}/2$ 为阈值。因 $M\ge\sqrt N$，例外数至多为 $(M^2/N)L^{O_{K,T}(1)}$。代入 $M$ 即证 (1)。

## 严格核验范围

[MultipleProjection.lean](../lean/MultipleProjection.lean) 中 `B33.upper_kernel` 和 `B33.upper_projection` 验证倍数反演的核及 (4) 的实数形式，`B33.exponent_gain` 核验例外指数和两个低截点的值。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/MultipleProjection.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。全圆估计和例外界仍为纸面推导。低标记段的例外集没有排空，高端自相关的逐点下界也仍未解决。
