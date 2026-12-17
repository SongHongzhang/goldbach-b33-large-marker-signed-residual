# 整批移出两个倒数系数的稀疏关系

**第 532 轮，2026-12-17。** 在[第 531 轮](531-affine-rectangle.md)中，给定行、前三对小模数和斜率 $`(W-Z)/(X-Y)`$ 就能确定第四对。但若逐项取模，仍要付两份频率长度。本轮保留频率合计，直接移出整批斜率，无需再指定相位。

## 结论

取[第 529 轮](529-row-rectangle.md)的未取样矩形和第 531 轮的四处行。记

```math
 A=X-Y,\qquad D=W-Z \pmod q.
```

对每个 $`q,\rho,m,m'`$ 及四处行，选任一矩阵 $`P=(P_{A,D})`$，两指标均为模 $`q`$ 的非零剩余类。它可随上述参数变化，在合计小模数和 $`k,l`$ 前固定。若 $`\|P\|_{\rm op}\le B^{7.4}`$，把每项乘 $`P_{A,D}`$ 后得到的矩形 $`U_P`$ 满足

```math
 \boxed{\mathbb A_i |U_P|\ll_\circ
 C^2 B^{-2p-0.07}/J_i,\qquad i=s,b .}\qquad (1)
```

这里 $`C=K n_0^2`$，$`J_s=r_0^2,J_b=r_0`$。特别是每行每列至多 $`B^{7.4}`$ 个位置的指示矩阵都适用。两系数均非零，故每个指定非零斜率给出一个置换。可以移出任意 $`B^{7.4}`$ 个斜率，或有理高度至多 $`B^{3.7}`$ 的全部斜率，后者只多绝对常数。与第 531 轮的指定相位同时删除时，先删斜率，交集按该轮的逐项绝对值界处理。

## 固定两行，系数会重复多少次

取 $`h^2w\ne h'^2w'`$ 且二者模 $`q`$ 相同。对第一系数

```math
 A=(v/u)/h-(j/i)/h'
```

用 $`N(A)`$ 计四元组 $`(u,v,i,j)`$ 的表示数。每个小分数既约。下式对所有有序行对求和，每对只在所属原像中出现。设 $`T=\sqrt{Q/K}`$，则

```math
 \mathbb A\sum_{\rm rows}\sum_A N(A)(N(A)-1)
 \ll_\circ r_0^2 L^8\left(\frac1Q+\frac1{HT}\right). \qquad (2)
```

比较两个不同四元组。若一个小分数相同，另一侧因模 $`q`$ 相同且 $`L^2=o(Q)`$ 也相同，矛盾。把两侧小分数的差乘同一个公分母，得到非零整数 $`\alpha,\beta`$，绝对值均为 $`O(L^4)`$，并有

```math
 \alpha h'\equiv\beta h,\qquad q\mid\alpha^2w-\beta^2w'.
```

第二个整数差必非零。否则把 $`\beta/\alpha`$ 约为 $`b/a`$，则 $`a^2w=b^2w'`$，故 $`|a|,|b|\ll\sqrt K`$。因 $`H\sqrt K=o(Q)`$，第一式提升为 $`a h'=b h`$，会推出原整数乘积相等。固定两个四元组与 $`w,w'`$ 后，只有约数级个 $`q`$。

对每个这样的 $`q`$，考虑 $`\alpha h'\equiv\beta h`$ 定义的行格。其行列式为 $`q`$。若存在合格的行对，最短非零向量的最大坐标模长 $`M\gg T`$。否则取短向量 $`(a,b)`$，两坐标都非零。由 $`a^2w\equiv b^2w'`$，在 $`M`$ 小于充分小常数乘 $`T`$ 时这是整数等式。又由 $`HT=o(Q)`$ 可把 $`a h'\equiv b h`$ 提升为等式，仍矛盾。放宽截频时下界允许任意小幂损失。

最短向量与盒内格点的行列式是 $`q`$ 的倍数，故至多 $`O(1+HM/q)`$ 条平行线，每条至多 $`O(1+H/M)`$ 个点。存在行对时 $`M\ll H`$，因此只付 $`O_\circ(H^2/Q+H/T)`$。把它乘 $`L^8K^2/Q^2`$ 即得 (2)。此处先固定第二列频率再选素数，避免逐个素数计两组小分数的最大重数。

## 同系数内先合计第一列

固定四处行。对前两处的小模数组 $`s`$，令 $`f_s(k)`$ 为该组在 $`\overline{y_m(k)}y_{m'}(k)`$ 中的项，$`F_s=\sum_k f_s(k)`$。设 $`a_A=\sum_{s:\,A(s)=A} F_s`$，则

```math
 \sum_A|a_A|^2
 \le\sum_s|F_s|^2+O_\circ\left(K^2\sum_A N(A)(N(A)-1)\right).
```

平均第一项，用 $`|F_s|^2\ll_\circ K|F_s|`$，再用[第 518 轮式 (1)](518-row-difference.md)。具体地，展开两份局部平均后，第一列为该轮的带权短和，第二列权及相位可在 $`k`$ 和外取模。该轮第一处绝对值估计的归一化恰为 $`\mathbb A/(K n_0^2)`$，按公因子段求和给出

```math
 \mathbb A\sum_{\rm rows}\sum_s |F_s|^2
 \ll_\circ K^2 n_0^2 \sqrt Q/K^{3/2} .
```

第二系数 $`D`$ 的向量 $`b_D`$ 同理。给定前两行后，另两行只有约数级种整数表示，反向亦然。因此先允许 $`k=l`$，对双线性和 $`\sum_{A,D}a_A P_{A,D}b_D`$ 用算子范数和柯西，所得平均模长至多

```math
 B^{7.4+o(1)} K^2
 \left(n_0^2\sqrt Q/K^{3/2}
 +r_0^2 L^8(1/Q+1/(HT))\right).
```

还要减去 $`k=l`$。对每个 $`k`$ 用同一范数比较，向量各项改由 $`f_s(k)`$ 构成，模长逐小模数组只付任意小幂。由 (2) 及行对二次矩，这部分至多

```math
 B^{7.4+o(1)} K
 \left(n_0^2+r_0^2 L^8(1/Q+1/(HT))\right).
```

除以 $`C^2 B^{-2p}/J_i`$，用 $`J_i\le r_0^2`$。四个主要指数分别为

```math
 \begin{aligned}
 2p+7.4-4\ell+x/2-3\kappa/2 &< -0.07,\\[2pt]
 2p+7.4-x &< -20,\\[2pt]
 2p+7.4-d-(x-\kappa)/2 &< -11,\\[2pt]
 2p+7.4-4\ell-\kappa &< -20 .
 \end{aligned}
```

这里保留了 (2) 的两项。只把碰撞数写成 $`O_\circ(r_0^2L^2)`$ 会在较大的内部公因子处损失余量。(1) 由此成立。

剩余的是许多系数之间同时发生的相关。下一步检验能否用带权的同系数平方和代替 $`K|F_s|`$，先对列比值的本原高度分段，找出第一次丢掉第二份短和的地方。

[SlopeFibreB.lean](../lean/SlopeFibreB.lean) 的 `B33.bdiflat_elim`、`B33.bdiflat_line`、`B33.bdiflat_pairs`、`B33.bdiflat_scale`、`B33.bdiflat_budget` 核验同余消元、整数等式回代、二次比较、行格计数归一化和邻域预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SlopeFibreB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。矩阵与解析推导未形式化，完整命题未证。
