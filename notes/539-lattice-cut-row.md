# 先移出短方向，再分开两列倒数差

**第 539 轮，2026-12-17。** 用[第 534 轮](534-weighted-rectangle.md)的加权矩形和[第 538 轮](538-cross-merge.md)的公因子 $`G_s=(uv,ij)`$。本轮在形成矩形之前再移去两类项，之后两个倒数差分别不再有重复表示。

## 高度至多三十次方的行方向

记 $`M=B^{30}`$。若存在非零整数 $`a,b`$ 满足 $`|a|,|b|\le M`$ 和 $`ah'\equiv bh\bmod q`$，称此方向为短方向。仍要求 $`q\mid h^2w-h'^2w'\ne0`$。因 $`HM=o(Q)`$，方向等式可提升为整数等式。取本原 $`a,b`$，最大绝对值在 $`V`$ 段，故给定方向后至多有 $`O_\circ(H/V)`$ 个行坐标对。

在短方向上，[第 518 轮](518-row-difference.md)的列对数满足

```math
 \frac1Q\sum_{q,h,h'}^{\rm short} C_q(h,h')^2
 \ll_\circ \frac{HMK^2}{Q}. \qquad (1)
```

确实，平方中的两列比值因 $`K^2=o(Q)`$ 相等为有理数。共有 $`O_\circ(K^2)`$ 个列四元组。给定 $`a,b,w,w'`$，素数须整除非零整数 $`a^2w-b^2w'`$，非零性由行等式回代可知。按 $`O(V^2)`$ 个方向求和即得 (1)。

对未作任何四元组删项的行对，使用第 518 轮式 (1) 的证明，第一次柯西中的列对平方和按 (1) 缩小，其他两矩不变。因此对第 517 轮归一化平方的贡献至多

```math
 O_\circ\left(\sqrt{M/H}\,\sqrt Q/K^{3/2}\right)
 \ll_\circ B^{-p-0.9}.
```

以下仅保留其余行对。第 538 轮的大公因子估计和加权二矩的非负上界都可限制在这批行上。

## 任一列重复的四元组

令 $`X=x/h,Y=y/h'`$，$`x=v/u,y=j/i`$。若四元组 $`s`$ 与另一不同的四元组有相同的

```math
 A_s=X-Y\quad\text{或}\quad D_s=X^{-1}-Y^{-1}\pmod q,
```

则把 $`s`$ 放入集合 $`E`$。已移出的行对上令该集合为空。记 $`\mathbb E`$ 为第 534 轮的行对求和及平均。则

```math
 \mathbb E\sum_{s\in E} G_s
 \ll_\circ r_0^2 L^8/(HM). \qquad (2)
```

对第一列沿用[第 532 轮](532-slope-fibre.md)的消元。固定两个四元组，碰撞给出 $`\alpha h'\equiv\beta h`$，其中 $`\alpha,\beta`$ 是 $`x-\tilde x,y-\tilde y`$ 乘共同的公分母，大小至多 $`O(L^4)`$。若一个差为零，另一个差也为零，原四元组相同。因此两者都非零。素数须整除

```math
 \alpha^2w-\beta^2w'.
```

此整数若为零，$`w/w'`$ 为有理平方。约分后其平方根高度至多 $`O(\sqrt K)`$，由 $`H\sqrt K=o(Q)`$ 可将行比值提升为整数关系，推出 $`h^2w=h'^2w'`$，矛盾。故给定列对后只有约数级个素数。

相应行格的最短向量长度大于 $`M`$，长度用最大坐标模长。第 532 轮的平行线计数至多为 $`O_\circ(H^2/Q+H/M)=O_\circ(H/M)`$。对第二列，将 $`D_s`$ 除以 $`hh'`$，正好得到 $`x^{-1}/h'-y^{-1}/h`$。交换两行及两列，再将两个小分数各自取倒数，仍用相同计数。这里可以放宽单位条件，只保留正既约分数和原行列盒。

最后对第一份四元组用 $`\sum_s G_s\ll_\circ L^4`$，第二份只按 $`O(L^4)`$ 计。乘 $`K^2H/(Q^2M)`$ 即为 (2)。

## 两种损失均可吸收

在形成矩形之前直接取模，第一列合计至多付 $`O_\circ(K)`$。除以 $`C=Kr_0^2 L^4`$，(2) 给出至多 $`O_\circ(L^4/(HM))`$。在矩形的同频率项中，删去部分的平方和至多 $`O_\circ(K L^4\mathbb E|E|)`$，因 $`|E|\ll L^4`$ 且 $`W\ge1`$。相对 $`K r_0^2 L^8`$ 的比值至多 $`O_\circ(L^4/(HM))`$，再乘 $`L^4\le B^{44}`$ 仍小于第 534 轮允许的 $`B^{24.9}`$ 倍数。

此外，若 $`\Delta F_s`$ 是被移出的第一列和，则

```math
 \mathbb E W^{-1}\sum_s G_s|\Delta F_s|^2
 \ll_\circ K^2r_0^2L^8/(HM)
 \ll_\circ B^{-1.9} H^2L^4K/Q .
```

这个比较也适于以后只在部分频率删项的场合，只要逐频率计数有同样的平均界。上述四处指数分别为

```math
 \begin{aligned}
 p+x/2-3\kappa/2+(30-d)/2 &<-0.9,\\[2pt]
 p+4\ell-d-30 &<-9,\\[2pt]
 4\ell-d-30 &<-36,\\[2pt]
 3\kappa+4\ell-x-d-30 &<-1.9 .
 \end{aligned}
```

现在两个坐标 $`A_s,D_s`$ 各自单射。由第 534 轮，每对行可单独指定 $`B^{24.9}`$ 个 $`\lambda=A_s/A_{s'}`$ 值，或同样多个 $`\mu=D_s/D_{s'}`$ 值，因为每个值给出至多一个偏置换矩阵。也可同时移出第 537、538 轮中指定的 $`\lambda\mu`$ 和 $`\lambda/\mu`$，分别取 $`B^{24.9},B^{46.7}`$ 个值。这些非负矩阵上界允许再限制支持，交集无需多付重数。剩余带符号和仍待估计。

下一步检查两列合成的实际参数 $`A_s/k+D_s/\rho`$。即使两处单射，合成后仍可能碰撞。

[LatticeCutRowB.lean](../lean/LatticeCutRowB.lean) 的 `B33.bltcro_lift`、`B33.bltcro_swap`、`B33.bltcro_weight`、`B33.bltcro_slope`、`B33.bltcro_window` 核验短方向整数回代、第二列交换、两项归一化、斜率交叉积与全范围预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/LatticeCutRowB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
