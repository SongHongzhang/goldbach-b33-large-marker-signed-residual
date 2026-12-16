# 按约数个数排序，删去调和质量小的整族

**第 254 轮，2026-12-16。** 沿用[第 249 轮](249-short-interpolation.md)的反射、标记和反演权。记 $X(m)$ 为 $m$ 的所有不超过 $U$ 的素因子的乘积，计重数。取 $0 < \alpha < 0.4618$， $0\le\gamma < 0.015$，设 $\mathcal E$ 是一族不超过 $n^\alpha$ 的正整数，对每个固定正整数 $j$ 满足

```math
\sum_{X\in\mathcal E}\frac{\tau(X)^j}X\le L^{-1+\gamma+o(1)} .
\qquad (1)
```

不要求对除数封闭。令 $Q_0(m)=2^{50}L\tau(X(m))^3\mathbf1_{X(m)\in\mathcal E}$，另取[第 252 轮](252-sparse-windows.md)的 $Q$，参数记作 $\kappa,\gamma',b$。两族可以重叠。置

```math
G(m)=H_{-1}(m)\mathbf1_{Q_0(m)+Q(m)=0}.
```

则逐个充分大的偶数有 $\Re F(n)=[G,G]+o(n)$。单独删新族时取 $Q=0$ 即可。

## 两个线性筛条件

为控制 $[Q_0,|P^{-1}|]$ 和 $[Q_0,Q_0]$，写

```math
Xw+yq=n,\qquad X=X(m),\qquad P^-(w),P^-(q)>U.
```

前者右侧取标记素数 $q$ 和商 $B < y\le n^{0.5382}$，去掉 $L$ 后的权至多 $|C(y)|$。后者取 $y=X(n-m)$。约定一的最小素因子为无穷。像第 252 轮一样删去 $g=(n,y)>n^{0.01}$ 的点，代价 $n^{0.99+o(1)}$。真解必有 $(X,y)=g$，因为 $g$ 与 $w$ 互素。

固定 $X,y$，令 $w$ 走模 $y/g$ 的唯一许可类。此时 $w,q$ 关于整数参数的斜率为 $y/g,-X/g$。对每个 $\ell\le n^{1/(\log L)^2}$ 且 $\ell\nmid 2nXy$ 的素数，斜率可逆，两根不同，否则 $\ell\mid n$。由[第 29 轮式 (3)](029-narrow-band.md)两类同时筛，解数至多

```math
\ll \frac{ng}{Xy}L^{-2}(\log L)^{O(1)}+n^{o(1)}.
\qquad (2)
```

两种总取整误差的指数分别至多 $\alpha+0.5382+o(1)$ 和 $2\alpha+o(1)$，均小于一。两份对数抵消 (2) 中的 $L^{-2}$。

对标记权，按 $g\mid X$ 合计。由[第 53 轮式 (5)](053-root-band.md)及第 252 轮对长度范围的核对，

```math
\sum_{\substack{B < y\le n^{0.5382}\\ g\mid y}}\frac{g|C(y)|}y
\ll \tau(g)^3 L^{1-0.015}.
```

结合 (1) 的七阶界，得 $[Q_0,|P^{-1}|]\ll nL^{\gamma-0.015+o(1)}$。

## 自反射中较小的一侧

两侧交换后，只需估 $\tau(y)\le\tau(X)$ 的一半，平局允许算两次。写 $y=gk$。对任意固定正整数 $a$ 有

```math
\tau(X)^3\tau(y)^3
\le\frac{\tau(X)^{6+a}}{\tau(k)^a},\qquad
\sum_{k\le n}\frac{1}{k\tau(k)^a}\ll_a L^{2^{-a}}.
```

第一式用 $k\mid y$，第二式的欧拉乘积逐素数至多为 $1+2^{-a}/p+O(p^{-2})$。因 $g/y=1/k$，对 $g\mid X$ 再付 $\tau(X)$，由 (1) 得

```math
[Q_0,Q_0]\ll_a n L^{-1+\gamma+2^{-a}+o(1)} .
```

取 $a=1$ 已够。这里可以放弃 $gk\in\mathcal E$，无须控制集合除以 $g$ 后的调和质量。

## 与另一族的交叉反射

把 $Q$ 放左边，写 $X'uv+Xw=n$。用第 252 轮式 (3)，其 $y$ 取这里的 $X$， $g=(n,X)=(X',X)$，仍先删大公因子。平方根误差的总指数至多 $\kappa+3\alpha/2+o(1)<1$。两条边的误差仍至多 $n^{1-1/16+0.01+o(1)}$。主项先固定 $X$，再对 $g\mid X$ 求和。只在原来对除数封闭的左族上使用

```math
\sum_{X'\in\mathcal X,\ g\mid X'}\frac{g\tau(X')^{3+b}}{X'}
\le \tau(g)^{3+b} L^{o(1)} .
```

于是 $[Q,Q_0]\ll nL^{-2+\gamma+\gamma'+o(1)}$，其中两个对数、三重筛、左区间数和右调和质量依次给出 $2,-3,\gamma',-1+\gamma$。这一步使两批点可以同时去掉。

## 一次删去并集

记 $R=H_{-1}-G$。因大于 $U$ 的素因子计重数最多十五枚， $|R|\le Q+Q_0$。由上面的估计及第 252 轮， $[R,P^{-1}],[R,R]=o(n)$。

对 $[R,V]$，先忽略 $m\le nU/D$，按逐点约数界只费 $n^{9/16+o(1)}$。其余命中点有素因子 $p>U$，因为 $X(m)\le n^{\max(\alpha,\kappa)}$。取最大者，只需考虑 $p\le n/D$，否则 $H_{-1}=0$。故 $s=m/p>U$。在[第 253 轮式 (2)](253-conductor-reassembly.md)的第 $s$ 行，新增条件 $X(sp)\in\mathcal E$ 只依赖 $s$，并集指示仍满足变差界。故 $[R,V]=o(n)$。展开 $[G,G]$ 得结论。

下一步把极小素因子同截断和中的除数配对，检验非零项能否只落在这两种集合中。

## 严格核验范围

[SparseParts.lean](../lean/SparseParts.lean) 中 `B33.sparse_order`、`B33.two_sieve_reserve`、`B33.sparse_exponents`、`B33.sparse_cofactor`、`B33.sieve_distinct` 核验约数排序不等式、长度与对数预算、余商下限和两个零点互斥。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SparseParts.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计与原命题尚未形式化。
