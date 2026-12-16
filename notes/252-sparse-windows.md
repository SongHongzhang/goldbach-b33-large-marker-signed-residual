# 在可移动的除数区间上同时筛三个整数

**第 252 轮，2026-12-16。** [上轮式 (1)](251-two-short-primes.md)的近根除数可以放宽。这里先证明两个绝对估计。第三个需要反演权的符号，留待单独处理。

## 一族非负权

沿用[第 249 轮](249-short-interpolation.md)的反射记号、 $P^\lambda,V,L,U$。固定 $1/8\le\kappa<1/7$ 和 $0\le\gamma<0.015$。取一族对正除数封闭的整数 $X\le n^\kappa$，所有素因子均不超过 $U$，并要求对每个固定正整数 $j$ 有

```math
\sum_{X\in\mathcal X}\frac{\tau(X)^j}X\le L^{o(1)}.
\qquad (1)
```

例如取满足上述大小与素因子限制、不同素因子数至多 $h=o(\log L)$ 的全部整数即可。对每个素数 $p$，所有正指数的权重和 $\sum_{a\ge1}(a+1)^j/p^a\ll_j1/p$。故左侧至多 $\sum_{i\le h}(C_j\log L)^i/i!=L^{o(1)}$。

对每个 $X$ 可任取至多 $\tau(X)^b L^\gamma$ 个区间， $b\ge0$ 固定，各区间 $I$ 分别包含于某个 $(Z,2Z]$。定义

```math
Q(m)=2^{50}L\sum_{X\in\mathcal X}\tau(X)^3
\sum_{I\in\mathcal I_X}
\sum_{\substack{Xuv=m,\ u,v>1\\P^-(uv)>U,\ v\in I}}1 .
```

即 $X$ 是 $m$ 中所有不超过 $U$ 的素因子的乘积，计重数。称余下的 $u,v$ 为粗因子。任一这样的 $m$ 有 $\tau(m)\le 2^{15}\tau(X)$，因为 $16$ 枚超过 $U$ 的素因子的乘积大于 $n$。因此只要 $Q(m)>0$ 就有 $Q(m)\ge |H_{-1}(m)|$，这里用 $|H_{-1}|\le4L\tau(m)^3$。

对任一固定有界 $\lambda$，逐整数有

```math
\boxed{[Q,|P^\lambda|]\ll nL^{\gamma-0.015+o(1)},\qquad
[Q,Q]\ll nL^{-1+2\gamma+o(1)}.}
\qquad (2)
```

证明将区间个数与它们所在的位置分开计费。

## 同一个乘积同余

写 $Xuv+qy=n$。右侧为标记时， $q$ 是标记素数， $B < y\le n^{0.5382}$，去掉一个对数后的右权至多为常数乘 $|C(y)|$。右侧为另一份 $Q$ 时写

```math
y=X'\min(u',v'),\qquad q=\max(u',v'),\qquad
y\le\sqrt{nX'}\le n^{(1+\kappa)/2}.
```

此时 $X'$ 由 $y$ 唯一确定。固定一个右区间和大小次序后，给定 $y,q$ 最多一种表示，右权去掉对数与常数后是 $\tau(X')^3$。两种情形均有 $P^-(q)>U$。先删去 $qy < n/L^K$， $K$ 足够大。因 $Q\ll L^{1+\gamma}\tau(m)^{b+4}$，用[第 8 轮](008-one-small-modulus.md)的约数矩，代价可小于 $nL^{-10}$。

再删 $(n,y)>n^{0.01}$。此时 $qy$ 为 $n$ 的某个大于 $n^{0.01}$ 的约数的倍数，逐点权为 $n^{o(1)}$，故代价至多 $n^{0.99+o(1)}$。余下设

```math
g=(n,y)=(X,y),\qquad (n_0,y_0,X_0)=(n,y,X)/g
```

其中右边表示三项分别除以 $g$。等号来自 $(uv,(n,y))=1$。于是 $X_0,n_0$ 均为模 $y_0$ 的单位。固定 $X,y,I$，其中 $I\subseteq(Z,2Z]$。把 $v$ 放宽到此倍比段， $1\le u\le M=n/(XZ)$。只计原来非空的盒，故 $M,2Z>U$ 且 $Z\le n/(XU)$。

## 三个筛条件

令 $z=n^{1/(\log L)^2}$。要求 $X_0uv\equiv n_0\bmod y_0$，令 $q=(n_0-X_0uv)/y_0$。对每个 $\ell\le z$ 且 $\ell\nmid 2nXy$ 的素数，筛去 $\ell\mid uvq$。放宽后 $q$ 可取任意整数。

先记一个矩形估计。若 $(a,c)=1$，在边长 $M_1,M_2\le 2n$ 的实区间中计整数对 $ij\equiv a\bmod c$， $c\le n$，个数为

```math
M_1M_2\frac{\varphi(c)}{c^2}
+O\left(n^{o(1)}\left(\sqrt c+\frac{M_1+M_2}c\right)\right).
```

用有限 Fourier 展开，零频给主项及取整误差。非零频的归一化区间系数至多 $O(1/|h|)$， $0<|h|\le c/2$。由 [Pascadi 引理 3.7](https://arxiv.org/pdf/2304.11696#page=10)，两频非零用 $O(\tau(c)\sqrt{c(h,k,c)})$，一频为零用 $(h,c)$。前者把 $\sqrt{(h,k,c)}$ 放大到 $\sum_{d\mid(h,k,c)}\sqrt d$，两次调和和留下 $\sum_{d\mid c}d^{-3/2}$。后者一次调和和只损失约数因子。模一直接计数。

对选定的筛素数作局部容斥，要求 $d_1\mid u,d_2\mid v,d_3\mid q$，三个模数均平方自由。若 $(d_1d_2,d_3)>1$ 就无解。否则提出 $d_1,d_2$，得到模 $y_0d_3$ 的单位乘积同余。矩形估计的主项为

```math
MZ\frac{\varphi(y_0)}{y_0^2}
\frac{\varphi(d_3)}{d_1d_2d_3^2}.
```

故每个坏事件的密度为 $2/\ell-1/\ell^2+(\ell-1)/\ell^2$。好密度为 $(1-1/\ell)(1-2/\ell)$。按[第 29 轮](029-narrow-band.md)的偶数截断容斥，取不小于 $60\log L$ 的最小偶数。坏密度之和至多 $4\log L$，补全主项的尾部由指数级数尾界得 $O(L^{-10})$。所有交集及其局部展开共 $n^{o(1)}$ 项，所有 $d_i\le n^{o(1)}$。用素数倒数和估计，漏掉整除 $2nXy$ 的素数只费 $(\log L)^{O(1)}$。每盒上界遂为

```math
\ll \frac{ng}{Xy}L^{-3}(\log L)^{O(1)}
+n^{o(1)}\left(\sqrt y+(M+Z)g/y\right).
\qquad (3)
```

取 $s=\max(0.5382,(1+\kappa)/2)$。全部平方根误差连权至多 $n^{\kappa+3s/2+o(1)}$，有幂次节省。另一项用 $M+Z\ll n/(XU)$、 $g\le n^{0.01}$ 和两个调和和，至多 $n^{1-1/16+0.01+o(1)}$。右侧为 $Q$ 时对每个 $y$，右区间和次序至多给出 $n^{o(1)}$ 倍。

## 分别合计右侧

标记情形，对 $g\le n^{0.01}$ 有

```math
\sum_{\substack{B < y\le n^{0.5382}\\g\mid y}}\frac{|C(y)|}y
\ll \frac{\tau(g)^3}g L^{1-0.015}.
```

这由[第 53 轮式 (5)](053-root-band.md)的证明逐倍比段使用。其一般一阶矩要求长度至少 $n^{0.3}$。在本范围内提出 $g$ 和不超过 $n^{0.01}$ 的辅助因子后，长度仍至少 $n^{1/3-0.02}$，截点仍至少 $n^{0.04}$。较大辅助因子的尾界不变。按 $g\mid X$ 合计，式 (3) 中的 $g$ 消掉。再计入两份对数及左区间个数，由 (1) 得第一项。

右侧为 $Q$ 时， $g\mid X'$，因为右粗因子与 $g$ 互素。对固定 $X'$ 和右区间 $I'\subseteq(Z',2Z']$，若较小者为 $v'$，则 $y/X'$ 落在一个倍比段。若较小者为 $u'$，则

```math
\frac{n}{2X'Z'L^K}\le y/X'\le\frac{n}{X'Z'} .
```

因此 $1/y$ 的和至多 $O((\log L)/X')$。对固定 $g\mid X$，在 $g\mid X'$ 下写 $X'=gj$。由除数封闭性 $j\in\mathcal X$。于是对任意固定正整数 $a$，

```math
\sum_{X'\in\mathcal X,\ g\mid X'}\tau(X')^a\frac g{X'}
\le\tau(g)^a\sum_{j\in\mathcal X}\frac{\tau(j)^a}j
\le\tau(g)^a L^{o(1)}.
```

再对 $g\mid X$ 求和，用 (1) 吸收所有固定次约数因子。两边的区间个数各费 $L^\gamma$，乘回 $L^2$，得到 (2) 的第二项。

## 如何覆盖近根除数

若 $X\le U^2$ 且 $m>n/L^K$，一个除数 $d\in[R_0,n/D]$ 可写为 $d=ev$，其中 $e\mid X$， $v$ 为粗因子。此时 $v$ 及 $u=m/(Xv)$ 都大于一。按每个 $e\mid X$ 覆盖区间 $[R_0/e,n/(De)]$，所需倍比段数 $O(\tau(X)L^\delta)$，可取 $\delta<\gamma<0.015$。特别地这覆盖上轮混合组的全部未补偿项。要在两侧扣除 $Q$，还须证明 $[Q,V]=o(n)$。

## 严格核验范围

[SparseWindows.lean](../lean/SparseWindows.lean) 中 `B33.three_bad_events`、`B33.smaller_box`、`B33.exponent_reserve`、`B33.sparse_log_saving`、`B33.rough_gcd` 核验局部密度代数、较小因子的界、两种指数预算及公因子归约。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SparseWindows.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。筛估计、指数和输入与原命题尚未形式化。
