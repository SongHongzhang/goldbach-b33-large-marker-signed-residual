# 五个近邻网格给出单端插值的范数下界

**第 356 轮，2026-12-16。** [上轮](355-row-action.md)固定了每个平移的系数。这里允许重选全部系数，只在离散网格上指定取值。只要第一端仍须独自排除其他分母，就有很大的范数代价。以下是纸面下界。

## 测试的范围

取[第 354 轮](354-grid-filter.md)允许的子情形 $j$ 为素数， $w=1$。写

```math
M=j^6,\quad P=j^3,\quad L=QD/P,\quad K=\lfloor B^{175.9}\rfloor .
```

取 $h=\lfloor D/P\rfloor$，若 $j\mid h$ 就减一。设

```math
F_r(z)=\sum_{|k|\le K} a_r(k)e(kz),\qquad r\bmod M .
```

代价 $\mathcal N$ 取上轮式 (1) 的最小值。给定 $S$ 个不同的目标分数 $x=y/u$，其中 $u$ 是允许素数， $1\le y < u$。只作以下要求。

- 在 $V=hu$ 时， $|F_{V\bmod M}(x)|\ge 1/2$。
- 对 $L/2\le V'\le4L$ 中每个整数，若 $c/V'$ 的既约分母不在 $(Q,2Q]$，则 $|F_{V'\bmod M}(c/V')|\le B^{-1}$。

第二项由单端逐网格选出允许素数的构造满足。未规定其余点的值。则有

```math
\boxed{\mathcal N\gg j^4\sqrt{S/K}.} \qquad (1)
```

例如取全部允许素数上第 354 轮保留的分子，且在这一层赋单位权，则 $S=Q^{2+o(1)}$。这里用通常的倍比段素数计数，去掉整除 $n$ 的素数只损失 $O(1)$ 个，删去的分子占比趋零。中心下界为 $B^{41.05+o(1)}$。上轮只开一个分母时计算的是另一种支集的代价。

## 在低导子上保持同一剩余类

令 $R=j^3,\ N=\lfloor V/(10R)\rfloor$。对每个目标用抽屉原理取整数 $1\le l\le N$ 和 $b$，使 $|lRx-b|\le1/N$。设 $a=lR$。因 $N < u$ 且 $u\nmid R$，有 $ub-ya\ne0$。取五点

```math
V_s=V+sa,\qquad x_s=\frac{hy+sb}{V_s},
\quad 1\le s\le5 .
```

它们的网格都在要求范围，且 $V_s\equiv V\bmod R$。有

```math
x_s-x=\frac{s(ub-ya)}{u V_s},\qquad
x_s-x_t=\frac{(s-t)h(ub-ya)}{V_sV_t}.
```

六点互异，且 $|x_s-x|\le\Delta=C R/L^2$，其中 $C$ 为固定常数。因 $\Delta=o(Q^{-2})$，若某个 $x_s$ 的既约分母不超过 $2Q$，它和 $x$ 至少相距 $1/(4Q^2)$，矛盾。故五个邻点都必须取小值。

在五点作四次插值，求 $x$ 处的值。权 $w_s=\prod_{t\ne s}(x-x_t)/(x_s-x_t)$ 一致有界，因为每个因子的绝对值是 $t V_s/(|s-t| V)$。对包含剩余类的函数定义

```math
\mathcal D_x F=F_{V\bmod M}(x)-\sum_{s=1}^5 w_s F_{V_s\bmod M}(x_s).
```

由要求，充分大时 $|\mathcal D_x F|\ge1/3$。

## 对全部目标同时估计

设 $G$ 是频率绝对值至多 $K$ 的三角多项式， $z_x$ 是任意满足 $|z_x-x|\le\Delta$ 的取样点。对每个固定非负整数 $i$，

```math
\sum_x|G^{(i)}(z_x)|^2\ll_i K^{2i+1}\sum_k|\widehat G(k)|^2. \qquad (2)
```

确实以 $z_x$ 为中心取长度 $1/K$ 的区间，因原分数的圆周间隔至少 $1/(4Q^2)$ 且 $K/Q^2$ 趋于无穷，区间不交。对 $g=G^{(i)}$，每个点值平方由 $2K\int |g|^2+2K^{-1}\int|g'|^2$ 控制，积分在对应区间上。求和后用 Parseval 即得。这允许逐个选取局部最大值点。

沿用上轮 $b_{m,\chi}(k)$，写

```math
G_{m,\chi}(z)=\sum_k b_{m,\chi}(k)e(kz),\quad
T_{m,\chi}(r)=\sum_{s\in U_m}\chi(s)e_m(sr).
```

两次反演把 $F_r$ 写成 $T_{m,\chi}(r)G_{m,\chi}$ 之和。这里所有 $V,V_s$ 都是模 $M$ 单位，因 $j\nmid hu$ 且 $j\mid a$。故 $|T_{m,\chi}|\le\sqrt m$，由上轮的加性正交可知。又因 $m$ 为 $j$ 的幂，

```math
\sqrt{J_2(m)\varphi(m)}\asymp m^{3/2}.
```

分两类估计每个分量经过 $\mathcal D_x$ 后在 $x$ 上的二范数。

- 当 $m\mid R$，六处的 $T_{m,\chi}$ 相等。对 $G_{m,\chi}$ 在 $x$ 作四阶泰勒展开，插值消去前五项，误差至多为常数倍的 $\Delta^5$ 乘邻域内五阶导数的上确界。用 (2) 得上界 $O(\sqrt{mK}(K\Delta)^5\lVert b_{m,\chi}\rVert_2)$。
- 其余 $m\ge j^4$。由 (2) 在六组点分别估计，得 $O(\sqrt{mK}\lVert b_{m,\chi}\rVert_2)$。

现在 $(K\Delta)^5\ll j^{-4}$，中心左边指数为 $5(175.9+33-220)=-55.5$，右边为 $-44$。高导子处 $\sqrt m\le m^{3/2}/j^4$。故两类相加，用上轮 (1) 得

```math
\sqrt S/3\le\left(\sum_x|\mathcal D_x F|^2\right)^{1/2}
\ll \sqrt K\, j^{-4}\mathcal N .
```

这就证明了本轮 (1)。

## 边界

这排除了在上述支集上要求单端逐网格选分母，同时把其表示范数直接压到 $B^{2.95}$ 的方案。这个数是第 354 轮整个和的中心预算。矩阵系数范数大不意味着和本身大。若允许两端联合消去错误配对，第二个取值要求可能不再必要。下一步是核对两处近邻是否能出现在同一细分层。

[GridBarrier.lean](../lean/GridBarrier.lean) 的 `B33.gb_cross`、`B33.gb_offset`、`B33.gb_ratio`、`B33.gb_unit`、`B33.gb_sums`、`B33.gb_budget` 核验近邻差、插值因子、单位乘积、标量合并与中心邻域指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/GridBarrier.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。取样不等式、表示范数下界及解析归约未形式化，完整命题未证。
