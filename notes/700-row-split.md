# 八个频率之间可以同时禁止任意稀疏关系

**第 700 轮，2026-12-20。** [第 699 轮](699-clean-walk.md)只允许按同组关系排除重复。本轮允许八个位置之间分别指定关系，既不要求传递性，也不要求事先规定同一个排列。随机选择会给有共同邻点的项多算一份权。用几个不同抽取概率的结果作插值，可以恢复原权。

## 结论

在[第 698 轮](698-base-gram.md)的每个基点上，固定全部先前选择。仍记 $`W=\sum_r W_r,\ T=\mathrm{tr}(W^8),\ L_*=1+T^{1/8},\ M=B^{p+0.10},\ \epsilon=M/K`$。在八层顶点 $`(j,r)`$ 之间任给一张图，只连接不同层。将所有禁用关系按两端连边，有向关系按所指定的两个位置放置。要求最大次数至多 $`d_*`$，其中

```math
 d_*\ge1,\qquad (d_*\epsilon)^4 M\ll_\circ1 .
```

令 $`C`$ 为下列八重和，星号表示八个顶点之间没有边。则

```math
 C=\sum_{r_1,\ldots,r_8}^{*}
       \mathrm{tr}(W_{r_1}\cdots W_{r_8}),\qquad
 \boxed{|T-C|\ll_\circ(1+T)^{59/64}.} \qquad (1)
```

因此只需 $`\mathcal B\,\Re C\le O_\circ(1)`$。对 (1) 取平均，用赫尔德吸收低次幂，再接第 698 轮。中心每端的次数可达 $`B^{6.125}`$。例如对任意给定的频率排列，可同时排除任两处距离不超过 $`B^{6.125}`$ 的情形，固定常数倍不影响结论。这里没有假定剩余和为正。

## 抽取与共同邻点

固定 $`1/4\le u_0\le1/2`$，令 $`\pi=1-\exp(-u_0/d_*)\asymp1/d_*`$。在所有顶点独立取参数 $`\pi`$ 的伯努利变量 $`X_v`$。记 $`Z_v=(1-X_v)/(1-\pi)`$，邻集为 $`N_v`$。取

```math
 G_v=\prod_{i\in N_v} Z_i,\qquad
 Y_j=\sum_r \frac{X_{(j,r)}}{\pi}G_{(j,r)} W_r .
```

有 $`0\le G_v\le e^{1/2}`$。相邻两顶点不可能同时保留。对无边元组，八个选中变量与所有邻点变量独立，故

```math
 \mathbb E\,\mathrm{tr}(Y_1\cdots Y_8)
 =\sum_{r_1,\ldots,r_8}^{*} e^{u_0 m/d_*}
     \mathrm{tr}(W_{r_1}\cdots W_{r_8}),\qquad
 m=\sum_v |N_v|-\left|\bigcup_v N_v\right|,
```

此处 $`v`$ 只遍历这八个顶点。特别地 $`0\le m\le8d_*`$。先证一个与图和参数选择无关的估计，

```math
 \mathbb E\|Y_j-W\|_8^8\ll_\circ L_*^3 . \qquad (2)
```

这里 $`\|\,\cdot\,\|_8`$ 是八次 Schatten 范数。固定一层，把差拆成选中变量的中心化部分与邻点的中心化部分。以下反复使用第 699 轮式 (1)。对独立中心化系数，可以先减去一份独立副本，由凸性只增大上界。两份之差的联合分布在每项独立换号下不变，所以能先固定差，再对额外的符号使用该式。

## 本层选中变量

先固定层外变量。对 $`W_r=P_r-D_r`$ 的两个正矩阵部分分别处理。令 $`A_r`$ 表示其中之一乘 $`G_{(j,r)}`$，于是

```math
 0\le A_r,\quad \|A_r\|_{\rm op}\ll_\circ\epsilon,\quad
 \left\|\sum_r A_r\right\|_{\rm op}\ll_\circ L_*,\qquad
 \sum_r\mathrm{tr}(A_r)\ll_\circ M .
```

设 $`U=\sum_r (X_r/\pi) A_r`$，$`U'`$ 是独立副本，省略层号。置 $`H_8=\mathbb E\|U-\mathbb EU\|_8^8`$。对称化后的平方和矩阵满足

```math
 V=\sum_r ((X_r-X'_r)/\pi)^2 A_r^2
 \le O_\circ(d_*\epsilon)(U+U').
```

独立性与单行迹界 $`\mathrm{tr}(A_r)\ll_\circ\epsilon`$ 给出

```math
 \mathbb E(\mathrm{tr}\, U)^2\ll_\circ M^2+d_*\epsilon M\ll_\circ M^2 .
```

把 $`V`$ 代入上轮式 (1)，对算子范数三次方与迹用柯西。因算子范数不超过八次 Schatten 范数，六次均值开六次根又不超过八次均值开八次根，得到

```math
 H_8\ll_\circ (d_*\epsilon)^4 M (L_*^3+H_8^{3/8}) .
```

吸收后为 $`O_\circ(L_*^3)`$。两份正矩阵合并即控制了本层的中心化部分。

## 邻点禁用乘积

剩下的是 $`\sum_r (G_{(j,r)}-1)W_r`$。简写 $`N_r=N_{(j,r)}`$。给定所有 $`Z_i`$，在层外独立取随机子集 $`J`$，各点入选概率为 $`s`$。逐个乘积对 $`s`$ 求导，再从零积到一，得

```math
 \sum_r(G_{(j,r)}-1)W_r
 =\int_0^1\frac{\mathbb E_J U_s}{1-s}\,ds,
 \qquad
 U_s=\sum_{i\notin J}(Z_i-1)A_i(J),\qquad
 A_i(J)=\sum_{r:\,i\in N_r}
       \left(\prod_{k\in J\cap N_r} Z_k\right) W_r .
```

确实，被求导的是 $`\prod_{i\in N_r}(1-s+sZ_i)`$。每个求导项要求 $`i\notin J`$，所以要除以 $`1-s`$。条件于 $`J`$ 与入选点的变量后，$`A_i(J)`$ 固定，外面的系数独立且中心化。由向量柯西和图的反向次数界，

```math
 A_i(J)^2\le O(d_*)\sum_{r:\,i\in N_r}W_r^2.
```

独立副本只取未入选变量。令 $`I`$ 为 $`i\notin J`$ 且两份变量不同的点集，令 $`R=\max_r|I\cap N_r|`$。符号估计的平方和矩阵为 $`V_s`$，系数差有界，故

```math
 V_s\le O(d_*)\sum_r|I\cap N_r|W_r^2,\qquad
 \|V_s\|_{\rm op}\ll_\circ d_* R\epsilon L_* .
```

第二式用上轮的单点组估计。每点属于 $`I`$ 的概率至多 $`2(1-s)\pi`$。即便条件于某一指定点在 $`I`$ 内，其余点仍独立。每个邻集的命中数除该点以外的指数矩至多 $`(1+2\pi(e-1))^{d_*}=O(1)`$。对多项式个邻集取并集界，得到条件下 $`R^3`$ 的均值至多 $`O_\circ(1)`$。逐点展开迹中的命中数，保留入选概率，得

```math
 \mathbb E[R^3\mathrm{tr}(V_s)]
 \ll_\circ d_*(1-s)\sum_r\mathrm{tr}(W_r^2)
 \ll_\circ d_*(1-s)\epsilon M .
```

这里用了 $`|N_r|\pi=O(1)`$。再次用上轮式 (1)，得

```math
 \mathbb E\|U_s\|_8^8\ll_\circ (1-s)(d_*\epsilon)^4 M L_*^3 .
```

在八次均值开根后用积分三角不等式，端点只需积 $`(1-s)^{-7/8}`$。这就证完 (2)。

## 恢复每项的原权

把八个 $`Y_j`$ 写成 $`W+(Y_j-W)`$。用上轮的八因子迹不等式和标量赫尔德，有 $`k\ge1`$ 个差的项至多为

```math
 O_\circ(T^{1-k/8}L_*^{3k/8})
 \ll_\circ (1+T)^{59/64}.
```

故带 $`e^{u_0m/d_*}`$ 的和与 $`T`$ 的差满足 (1) 的右端，一致于整个参数区间。不能仅凭该因子有界就去掉它。

取 $`n=\lceil 500\log B/\log\log B\rceil`$，在 $`u_j=(n+j)/(4n)`$，$`0\le j< n`$ 上插值到零。拉格朗日系数 $`c_j`$ 总和为一，绝对值和至多

```math
 \sum_{j=0}^{n-1}\frac{(2n)^{n-1}}{j!(n-1-j)!}
 =\frac{(4n)^{n-1}}{(n-1)!}=B^{o(1)}.
```

最后用对数积分下界估阶乘。对每个 $`0\le m/d_*\le8`$，将指数函数展开到 $`n-1`$ 次，余项至多 $`e^4 4^n/n!=B^{-500+o(1)}`$。多项式部分插值恰得一。全部未加权迹项的绝对值和至多 $`(\sum_r\|W_r\|_8)^8\ll_\circ M^8`$，因为每行外积与块对角的迹相同，且 $`p<28`$。故总插值误差为 $`o(1)`$，得到 (1)。

有限核对在每层两个点的图上取边 $`(0,2),(0,4),(1,6),(3,8),(4,8),(7,10),(12,14)`$，从零起每两个连续编号为一层。以 $`\pi=1/4`$ 枚举 65,536 个结果，逐一核对 256 个元组的期望。24 个无边元组中有 6 个原始期望大于一。另以有理数检查 $`n=2,4,8,16,32`$ 的所有低于 $`n`$ 次单项式在零处的插值。有限检验只核算权重。

**剩余目标**是无边八重和的平均实部上界。八个中间频率可以完全分离，各相邻乘子不同，非相邻乘子仍可重合。上述估计没有给出该和所需的抵消。

[RowSplitB.lean](../lean/RowSplitB.lean) 的 `B33.browsplit_gate`、`B33.browsplit_weights`、`B33.browsplit_active`、`B33.browsplit_load`、`B33.browsplit_exponent`、`B33.browsplit_center` 核验相邻顶点互斥、共同邻点权、独立副本之差、邻集柯西、幂次吸收和中心次数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RowSplitB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
