# 两步路径中随中点变化的关系

**第 595 轮，2026-12-17。** 在[第 594 轮](594-two-labels.md)取长度二。给定素数和完整中点 $`z=(l,m,n)`$ 后，任意指定两张零一矩阵 $`C_z(k,k'),D_z(\rho,\rho')`$。只须满足

```math
 \sup_z\|C_z\|_{\rm op}\le B^{0.95},\qquad
 \sup_z\|D_z\|_{\rm op}\le B^{0.02}.
```

例如，每行和每列的非零项数分别不超过各自的上限即可。矩阵不必对称。记 $`P`$ 为从 $`Y^2`$ 展开后只留下首尾行绝对值不同且两张表都未命中的路径。相邻行绝对值本已不同，因为列频率短且整数相等的乘积已移出。则

```math
 \boxed{\left\langle\|Y\|_{\rm op}\right\rangle
 \ll_\circ\left\langle\|P\|_{\rm op}^{1/2}\right\rangle
 + U B^{-0.005}.}
```

## 直和中的中间点

对一族厄米矩阵 $`A_i`$，取 $`(Vx)_{z,i}=(A_i x)_z`$。令 $`E`$ 在每个 $`z`$ 上以 $`E_z`$ 作用于标签。带中间系数的路径矩阵恰为

```math
 V^* E V=\sum_{i,j} A_i \mathrm{diag}_z(E_z(i,j)) A_j,\qquad
 \|V^* E V\|_{\rm op}\le
 \sup_z\|E_z\|_{\rm op}\left\|\sum_i A_i^2\right\|_{\rm op}.
```

对单张表分别取 $`A_i=Y_k`$ 或 $`Y_\rho`$。因为另一列完全自由，可以先把它合计到矩阵中。按上轮记号，右边分别至多为 $`B^{0.95}L_1^2,B^{0.02}L_2^2`$。

## 交集

改取 $`A_i=Y_{k,\rho}`$，无效组合填零。对各乘积余类取独立实符号，得到

```math
 S=\sum_{k,\rho}Y_{k,\rho}^2
 =\mathbb E\sum_k\left(\sum_\rho\epsilon_\rho Y_{k,\rho}\right)^2
 \preceq L_1^2 I.
```

用的是[第 587 轮](587-square-path.md)在第二列任意共用符号下的同一上界。第二列的[平方和估计](593-fibre-operator.md)没有用到随第一列变化的支集。交集取 $`E_z=C_z\otimes D_z`$，由奇异值乘法，费用至多为 $`B^{0.97}L_1^2`$。

设 $`\Pi M=\sum_i Q_i M Q_i`$ 为按行绝对值取主块，它在算子范数下收缩。先对两表取并，用上面三项控制，再作用 $`I-\Pi`$ 至多加倍。另有 $`\|\Pi Y^2\|_{\rm op}=\sigma^2`$。故

```math
 \|Y\|_{\rm op}^2\le\|P\|_{\rm op}+\sigma^2+
 2(B^{0.95}L_1^2+B^{0.02}L_2^2+B^{0.97}L_1^2).
```

开根再平均，由第 594 轮的三个一次平均即得结论。还可按每个中点的实际支集把标签表压缩。尤其在 $`l`$ 上可直接用 $`w=\rho/l^2`$ 编号，因有符号盒的直径小于素数。

两列表是分开的。一般的联合表只有 $`L_1`$ 给出的余量，尚不足以处理真实相位的碰撞。下一步在 $`S`$ 内保留第一列的整段向量。

[MidGraphB.lean](../lean/MidGraphB.lean) 的 `B33.bmidgraph_split`、`B33.bmidgraph_sign`、`B33.bmidgraph_union`、`B33.bmidgraph_cost` 核验两侧度数控制的双线性界、符号平均、容斥与指数余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/MidGraphB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
