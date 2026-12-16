# 按两个标记的对数面积估计四种符号的总质量

**第 273 轮，2026-12-16。** [上轮](272-three-sieve.md)的粗数替换需要一枚标记不太大。这次先在两个商上分别提出一个短因子，使其余部分都能过筛。同时追踪每个标记区间的两个端点。

## 两个估计

令 $L=\log(2n)$， $B=\lfloor n^{1/3}\rfloor$， $U=\lfloor n^{1/16}\rfloor$， $C=C_U$， $\eta=1-\beta+\beta\log\beta$， $\beta=1/\log2$。两个素数标记都在 $(n^{7/16},n/(B+1)]$ 中。令 $\mathcal R$ 是该方形内至多 $n^{o(1)}$ 个轴平行矩形的并。可以有开闭端点或单点。记

```math
W=\iint_{\mathcal R}\frac{dp\,dq}{pq},\qquad
M(\mathcal R)=\sum_{(p,q)\in\mathcal R}(\log p)(\log q)
\sum_{\substack{pa+qv=n\\a,v>B}}|C(a)C(v)|.
```

对每个固定 $D>0$，逐个充分大的整数有纸面估计

```math
\boxed{ M(\mathcal R)\ll n W L^{-2\eta+o(1)}+O_D(nL^{-D}).}
\qquad (1)
```

若 $\mathcal R$ 内 $q\le n^{0.507}$，对每个 $p$ 选至多 $L^K$ 个区间的并 $I_p$，仅要求允许范围内选出的标记对落入 $\mathcal R$。令 $Z_{pq}$ 如上轮， $|b_q|\le1$。固定 $K$，有

```math
\boxed{\sum_p\left|\sum_{q\in I_p} b_q Z_{pq}\right|
\ll n W L^{-1-\eta+o(1)}+O_{D,K}(nL^{-D}).}
\qquad (2)
```

各行的区间并可先取成不交。按顺序逐个使用上轮的换权，预留 $K$ 次对数。换权后的主和才放宽到 $\mathcal R$，故其覆盖矩形数无须是对数幂。下文同时处理 (1) 和换权后的 (2)。

## 一个商只提出一个短因子

取 $\lambda=\log L$， $z=n^{1/\lambda^3}$， $H=n^{1/\lambda}$。把一个商写成 $Al$，其中 $A$ 是包含重数的全部 $z$ 光滑部分。可先删去任一商有 $A>H$ 的点，只费 $O_D(nL^{-D})$。事实上，包含它的整数 $pa$ 或 $qv$ 的光滑部分也大于 $H$，用[第 260 轮](260-smooth-cut.md)的 $1/\log z$ 次幂估计，例外数至多 $ne^{-\lambda^2}L^{O(1)}$。合并同一个整数的表示后，两枚标记各至多两种，按固定阶约数矩和柯西即可。若某个大于 $z$ 的素数同时整除 $n$ 与 $pa$，它也整除 $qv$。这些点共至多 $O(nL/z)$ 个整数，同样舍去。两类例外都只在整个区域上删一次。

因 $(A,l)=1$，有

```math
C(Al)=\sum_{\substack{d\mid l\\d\le U}}\mu(d) C_{U/d}(A).
```

取 $X=Ad$，定义 $w(X)=|C_{U/d}(A)|$，限 $A\le H,\ d\le U,\ P^-(d)>z,\ (d,n)=1$。分解由 $X$ 唯一确定。对两个商分别使用这一上界，写

```math
a=Xu,\qquad v=Yb,\qquad Xpu+qYb=n,\qquad P^-(ub)>z.
```

这里 $Y$ 与 $X$ 来自同一权族。约定 $P^-(1)=+\infty$。两份短权为 $w(X),w(Y)$。在 (2) 中左侧只用 $X=1$，权一， $u$ 的素因子都大于 $U$。

对任意 $g\mid n$，有

```math
\sum_{g\mid X}\frac{w(X)}X
\ll \frac{\tau(g)^2}{g}L^{1-\eta+o(1)} .
\qquad (3)
```

非空时 $g\mid A$ 且 $g\le H$。固定 $d$，对 $A$ 用[第 269 轮式 (2)](269-harmonic-tilt.md)。对其中每个 $h\mid g$，记 $R=U/h$，则 $\log R\asymp L$。还需合计

```math
\sum_{\substack{d\le R\\P^-(d)>z}}
\frac{(\log(2R/d))^{-\eta}}d\ll L^{-\eta+o(1)} .
```

$d=1$ 直接成立。对 $d>1$ 的每个倍比段，倒数和为 $L^{-1+o(1)}$ 量级的上界。确实提出一个大于 $z$ 的素因子，固定余因子后按素数个数上界只费 $O(1/\log z)$，余因子倒数和至多 $\prod_{z < p\le n}(1-1/p)^{-1}\ll L/\log z$。再按 $\log(2R/d)$ 的单位长度合计，代价为 $O(L^{1-\eta})$。这就给出 (3)，其中局部乘积和 $h$ 的个数各费至多 $\tau(g)$。

## 在细矩形中保持两个端点

沿所有端点把并集切成不交矩形，个数仍为 $n^{o(1)}$。先切成倍比段，再把 $p$ 段细分到 $s\le p\le t,\ t/s\le1+n^{-0.03}$，记 $A_0\le q\le B_0\le2A_0$。开端点在上界里可闭合。固定 $X,Y,b$，令 $v=Yb,\ g=(n,v)$。只看原来有解的情形。由已删例外有 $g$ 的所有素因子都不超过 $z$，故 $g\mid X,\ g\mid Y$ 且 $(X,v)=g$。于是 $g\le H$，模 $v/g$ 的乘积同余两边为单位。

由于 $A_0v\le n$，可以在下列矩形中对 $p,u$ 计数，

```math
s\le p\le t,\qquad
\frac{\max(0,n-B_0v)}{Xt}\le u\le\frac{n-A_0v}{Xs}.
```

按[第 252 轮的矩形筛](252-sparse-windows.md)，筛 $p,u,q=(n-Xpu)/v$，筛限改为 $z$。仍取不小于 $60\log L$ 的最小偶数作截断，模数损失 $z^{O(\log L)}=n^{o(1)}$。好密度至多 $L^{-3+o(1)}$。取整误差见下节。记 $\Delta=(t-s)/s$。矩形面积乘 $g/v$ 至多

```math
\frac gX\Delta\left(B_0-A_0+\Delta\frac nv\right).
\qquad (4)
```

事实上把下端分子放宽为 $n-B_0v$，再用 $1/s-1/t\le\Delta/s$ 处理改变分母的损失，或直接通分。第二项按 $1/v$ 调和求和，因 $g\le H$、 $Y\mid v$、各权至多 $n^{o(1)}$，且每个原倍比段上 $\sum\Delta^2\ll n^{-0.03}$，总计 $n^{0.97+o(1)}$。

在第一项中 $b\le n/(A_0Y)$，这个上界至少是 $n^{1/3-1/16-o(1)}$。如 (3) 的粗数计数，合格的 $b$ 至多 $nL^{-1+o(1)}/(A_0Y)$ 个。以 $\sum_{g\mid(X,Y,n)}g$ 放大原公因子。乘回两份对数，第一项至多

```math
n L^{-2+o(1)}\Delta\frac{B_0-A_0}{A_0}
\sum_{g\mid n}g
\left(\sum_{g\mid X}\frac{w(X)}X\right)
\left(\sum_{g\mid Y}\frac{w(Y)}Y\right).
```

由 (3) 与 $\sum_{g\mid n}\tau(g)^4/g\ll(\log L)^{O(1)}$，得到 (1) 的系数。后者见[第 249 轮](249-short-interpolation.md)。在 (2) 中仅有 $g=X=1$，少付一份 $L^{1-\eta+o(1)}$。几何因子至多四倍的 $\log(t/s)\log(B_0/A_0)$，合计即得 $W$ 的常数倍。

## 误差和应用

每个细矩形的取整误差为

```math
\ll n^{o(1)}\left(\sqrt v+\frac{(t+n/s)g}{v}\right).
```

因为 $X\le n^{1/16+o(1)}$， $Y\mid v\le n^{9/16}$， $t+n/s\ll n^{2/3}$，全部矩形的这两项分别至多

```math
n^{1/16+27/32+0.03+o(1)},\qquad
n^{1/16+2/3+0.03+o(1)} .
```

两者都有固定幂次节省。单点边界只付这些误差。至此得到 (1)、(2)。

例如在高标记区的 $L$ 个不同倍比段对内，各取相对宽度 $L^{-0.45}$ 的两个窗口，总面积至多 $O(L^{0.1})$，小于 $L^{2\eta}$ 一个固定幂次，故连绝对值也可删去。若是完整方形，(1) 只给出 $nL^{2-2\eta+o(1)}$。下一步检验固定倍比段中四种符号在真实方程下能否达到 (1) 的指数。完整带符号下界仍未证明。

## 严格核验范围

[MarkerArea.lean](../lean/MarkerArea.lean) 中 `B33.area_bound`、`B33.short_weight_gcd`、`B33.area_error`、`B33.area_exponents` 核验 (4)、共同除数、误差预算和两种主项指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/MarkerArea.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计和原命题尚未形式化。
