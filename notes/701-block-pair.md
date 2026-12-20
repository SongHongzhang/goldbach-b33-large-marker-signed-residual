# 八次迹中非相邻乘子重复的代价

**第 701 轮，2026-12-20。** [第 698 轮](698-base-gram.md)的同乘子块有界，相邻乘子不同。非相邻位置若共用乘子，保留两段乘积可以省下一次谱幂。这个节省不能一般地换成八次迹的严格低次幂。

## 两段乘积

写 $`P_a`$ 为乘子块投影，$`C=\|D\|_{\rm op}`$，$`W=F^*F-D`$，$`T=\mathrm{tr}(W^8)`$。令 $`U=|W|`$。对 $`k=2,3,4`$ 有

```math
 R_k=\sum_a\mathrm{tr}(P_aW^kP_aW^{8-k}),\qquad
 |R_k|\le 4C\,\mathrm{tr}(U^7). \qquad (1)
```

因为 $`W\ge-CI`$ 且 $`P_a W P_a=0`$，由 $`U=W+2(-W)_+`$ 得 $`P_a U P_a\le 2C P_a`$。取 $`W`$ 的标准正交特征基 $`e_i`$，对应特征值绝对值为 $`x_i`$。两段在此基下展开，取绝对值得

```math
 |R_k|\le\sum_{i,j} c_{ij} x_i^k x_j^{8-k},\qquad
 c_{ij}=\sum_a|\langle e_i,P_a e_j\rangle|^2,\qquad
 \sum_j c_{ij} x_j=\sum_a\langle e_i,P_a U P_a e_i\rangle\le2C .
```

两个变量按大小比较，混合幂至多 $`x_i^7x_j+x_ix_j^7`$。用 $`c_{ij}=c_{ji}`$ 得 (1)。此界没有块秩因子。若再插值，$`\mathrm{tr}(U^7)\le(\mathrm{tr}\,U)^{1/7}T^{6/7}`$，但 $`\mathrm{tr}\,U\le 2\,\mathrm{tr}(F^*F)`$ 仍带规模损失。

## 三块共用方向

取中心参数，$`g=1`$。行数 $`K\asymp B^{40}`$，把 $`N\asymp B^{14.1}`$ 个块分成三元组，不足三个的尾块置零。每组取 $`J`$ 个正交单位向量，不同组也正交，可取 $`K`$ 点傅里叶基。每个向量在组三个块里各放 $`b=\lceil B^4\rceil`$ 个副本，每列乘 $`b^{-1/2}`$。可以取 $`J=1`$，也能取 $`J=\lfloor B^{13}\rfloor`$。后一种选择下

```math
 \#\text{列}\ll B^{31.1},\quad
 |F(r,\eta)|^2\ll B^{-44},\quad
 \sum_\eta |F(r,\eta)|^2\ll B^{-12.9},\quad
 \mathrm{tr}(F^*F)\ll B^{27.1}.
```

因此两者都满足第 698 轮的一般尺寸上界，$`C=1`$。在每束副本内部取常数单位向量和正交补。补空间给零，每个原方向在三个块的常数空间上给出 $`W_0=\mathbf1\mathbf1^*-I_3`$，特征值为 $`2,-1,-1`$。边界情形 $`J=1`$ 的每个非零块秩只有一。

$`W_0^k`$ 的对角元均为 $`d_k=(2^k+2(-1)^k)/3`$。每个方向给 $`T`$ 贡献 $`258`$，给 $`R_k`$ 贡献 $`3d_k d_{8-k}`$，依次为 $`132,60,108`$。全异乘子循环的和为零，因为非零乘积不能离开这一组。因此一般界不能推出任何固定 $`\delta>0`$ 下的 $`|R_k|\ll_\circ(1+T)^{1-\delta}`$。即使另对外部指标作单位质量平均，也可以重复取同一例子。

## 频率分离后

对每块取独立均匀正负号，合成酉矩阵 $`V=\sum_a s_aP_a`$。则 $`R_k=\mathbb E\,\mathrm{tr}(VW^kVW^{8-k})`$。在[第 700 轮](700-row-split.md)的八个因子之间同样插入两个 $`V`$。固定这些符号，该轮的随机矩阵差估计不变，左乘酉矩阵保持八次 Schatten 范数，插值余项的绝对值和界也不变。再平均符号，故频率筛选前后的 $`R_k`$ 相差至多 $`O_\circ((1+T)^{59/64})`$。例中三个固定比例仍然保留。

例子没有实现原核与算术相位，只否定从一般矩阵上界推出该节省的步骤。例中 $`\|FF^*\|_{\rm op}=3`$ 已经合格。下一步改在频率空间保留两端向量，检验矩阵乘积中全部乘子重复的合计，避开按方向累加的代价。

[BlockPairB.lean](../lean/BlockPairB.lean) 的 `B33.bblockpair_mixed`、`B33.bblockpair_row`、`B33.bblockpair_step`、`B33.bblockpair_counts`、`B33.bblockpair_center` 核验混合幂支配、单行权重合计、三块递推、三个间距的计数和中心尺度。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/BlockPairB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
