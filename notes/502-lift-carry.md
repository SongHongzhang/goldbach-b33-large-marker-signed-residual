# 用两个整数商记录一次方向平移

**第 502 轮，2026-12-17。** 沿用[第 501 轮式 (1)](501-shift-triangle.md)及其全部限制，$`55.99\le s\le56`$。把非零差的相关展开。取 $`0<\Delta<H_0`$，用下标 $`1,2`$ 表示平移前后**各自的第一列**。两列的方向为 $`x,x+\Delta`$，还各有一列由仿射匹配给出。负差交换前后。记

```math
 A=k_1k'_2,\quad C=k'_1k_2,\quad
 U=w_1w'_2,\quad V=w'_1w_2 .
```

由[方向的两种表示](498-dual-ratio.md)，存在整数 $`t,h`$ 满足

```math
 \Delta k_1 k_2=A-C+tq,\qquad AU-CV=hq . \qquad (1)
```

这里 $`h`$ 只记整数商，与行坐标无关。$`K=B^{s-16}`$，$`K^2=o(q)`$，所以 $`t\ge0`$ 且 $`A\ne C`$。令

```math
 j=(k_1,k_2),\quad g=(A,C),\quad T=t/j,\quad X=(A-C)/g .
```

括号表示最大公因数。由 $`j\mid g`$ 和 $`q`$ 的素性，$`j\mid t`$ 且 $`g\mid h`$。

## 可同时移出的项

在上轮余和内逐项作以下删除，仍有该轮式 (1)。

1. 对每个 $`q,k_1,k_2`$ 预选至多 $`O(B^{13})`$ 个 $`t`$，可含零。
2. 删除 $`h=0`$，并在 $`t>0`$ 时对每个 $`q,T,X`$ 预选至多 $`O(B^{34})`$ 个非零 $`h`$。允许再依赖下述五个倍比段，不能依赖段内尚未确定的整数。

均可依赖固定的 $`N,u,v`$，不依赖比值 $`\tau`$、行、局部标量或取样参数。以下用 $`B^{o(1)}`$ 吸收约数和对数损失。记所删的两份第一列的有序对数为 $`E`$，计入方向差的限制。由于两方向不同，仿射匹配的另外两列平均至多 $`O((P/q)^2)`$ 对。舍去半圆与局部限制作上界，就对所有行和标量同时有效。按上轮开方，归一化代价至多

```math
 \ll \left(\frac{Q}{H_0P^2}\mathbb E_g E\right)^{1/2}. \qquad (2)
```

这里 $`\mathbb E_g`$ 仍表示原组平均。不同删除有交叠时对并集用上界即可。

## 第一个商

令 $`L=\max(k_1,k_2)`$，$`m=\min(k_1,k_2)`$。固定分母及 $`t`$ 后，$`\Delta`$ 在以 $`tq/(k_1k_2)`$ 为中心、半径至多 $`2K/m`$ 的区间内。每个差对应一条整数直线，两个分子中至少一个按步长 $`L/j`$ 变化。因此每个所选商合计至多

```math
 \ll K^2\sum_{k_1,k_2\le K}\frac{(k_1,k_2)}{k_1k_2}
 \ll K^2(1+\log K)^3
```

个四元组。最后按最大公因数分组。固定这些整数，令 $`b(z)`$ 为 $`w/w'=z\bmod q`$ 的表示数。$`\sum b(z)^2\ll K^2B^{o(1)}`$，因为交叉乘积相等可提升为整数等式。对 $`b(\tau^2x)b(\tau^2(x+\Delta))`$ 用柯西，平方映射至多二对一，故平均至多 $`O(K^2 B^{o(1)}/q)`$。合计 $`\mathbb E_g E\ll B^{13+o(1)}P`$，(2) 至多 $`B^{-20.48+o(1)}`$。

若 $`h=0`$，则两边四因子乘积相等。先取一边四个因子，再用约数界分解另一边，至多 $`K^4B^{o(1)}`$ 种。每种至多给出两个 $`\tau`$ 和一个正差，故平均至多 $`P B^{o(1)}`$。

## 允许第二个商随两个参数改变

设 $`t>0`$，$`h\ne0`$。将 $`L,m,Z=\max(A,C),j,g`$ 各分倍比段，估计中用同一字母表示段的下端。由 (1) 有

```math
 0<|X|\ll Z/g,\qquad 1\le T\ll H_0 Lm/(qj).
```

第二式用了 $`|A-C|=o(q)`$ 和 $`t\ge1`$。先选 $`X,T`$，再按规则选 $`h`$。此后才选确切的 $`g\mid h`$ 和 $`j\mid g`$，只有 $`B^{o(1)}`$ 种。现在

```math
 \Delta k_1 k_2=gX+jTq
```

是已知正整数，三因子分法只有 $`B^{o(1)}`$ 种。由 $`A-C=gX`$，两个带撇分子至多有 $`O(Kj/L)`$ 种。由 $`AU-CV=hq`$，两个乘积 $`U,V`$ 中至少一个按步长 $`\max(A,C)/g`$ 变化，至多有 $`O(K^2g/Z)`$ 对，再按约数界拆成四因子。故若每次至多选 $`J`$ 个商，计入比值平均后得到

```math
 \mathbb E_g E
 \ll \frac{J B^{o(1)}}q\,
 \frac Zg\,\frac{H_0 Lm}{qj}\,
 \frac{Kj}L\,\frac{K^2g}Z
 \ll \frac{J H_0 K^4}{Q^2} B^{o(1)} .
```

这一步中 $`j,g`$ 的损失同时消去。代入 (2) 得 $`B^{o(1)}\sqrt{J/P}`$，在 $`J\ll B^{34}`$ 时仍至多 $`B^{-20.48+o(1)}`$。

## 余下的相位

原三角权照留。对正差有精确分解

```math
 e_q(c\Delta)=
 e\left(\frac{ct}{k_1k_2}\right)
 e\left(\frac cq\left(\frac{k'_2}{k_2}-\frac{k'_1}{k_1}\right)\right).
```

第二因子不能仅凭分子小于 $`q`$ 就以一代替。以上删项没有估计其余商之间的抵消。下一步检验固定方向差时，第二份表示能否给出均匀的相关上界。

[LiftCarryB.lean](../lean/LiftCarryB.lean) 的 `B33.blckz_lift`、`B33.blckz_cross`、`B33.blckz_step`、`B33.blckz_count`、`B33.blckz_cost`、`B33.blckz_ranges` 核验提升后的移项、交叉乘积、相位拆分、四项计数相乘及归一化指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/LiftCarryB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
