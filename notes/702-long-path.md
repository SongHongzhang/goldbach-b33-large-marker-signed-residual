# 乘子两两不同的矩阵乘积

**第 702 轮，2026-12-20。** [第 701 轮](701-block-pair.md)的三块例子在求迹时按方向数累加，算子范数却有界。现在保留乘积的两个端点。每当一个位置使用前面读过的乘子，就可以把一次总算子范数换成单块上界。交叉出现的重复也适用。

## 对任意相等关系的估计

取[第 698 轮](698-base-gram.md)同一基点上的实际矩阵。写

```math
 A_a=F_a F_a^*,\quad S=FF^*=\sum_a A_a,\quad
 C=\max_a\|A_a\|_{\rm op}=\|D\|_{\rm op}\ll_\circ1,\qquad
 R=\|S\|_{\rm op}.
```

设 $`m\ge2`$ 固定，$`\pi`$ 为 $`m`$ 个位置的分拆，有 $`b`$ 类。要求同类的乘子相等，不同类暂不限制。逐位置任取复权 $`|w_j(a)|\le1`$。则

```math
 \boxed{\left\|\sum_{\mathbf a\text{ 满足 }\pi}
  w_1(a_1)A_{a_1}\cdots w_m(a_m)A_{a_m}\right\|_{\rm op}
 \le R^b C^{m-b}.} \qquad (1)
```

若 $`R=0`$，所有项均为零。以下设 $`R>0`$。

从右到左作用在一个向量上。对每个已经读到、还会出现的类保留一个标签。当前向量按所有保留标签的取值组成正交直和，即其长度平方是各分量长度平方之和。空标签组只有一个分量。

- 只出现一次的类作用为 $`\sum_a w_j(a)A_a`$，等于 $`F\,\mathrm{diag}_a(w_j(a)I)F^*`$，范数至多 $`R`$。
- 重复类首次读到时，把每个分量 $`v`$ 送到 $`(w_j(a)A_a v)_a`$。由 $`A_a^2\le C A_a`$，这些新分量的长度平方和至多 $`C\langle v,Sv\rangle\le CR\|v\|^2`$。
- 末次读到时，对该标签求和，即 $`(v_a)_a\mapsto\sum_a w_j(a)A_a v_a`$。这是将权共轭后上一步的伴随，范数也至多 $`\sqrt{CR}`$。
- 同一类的中间出现只在每个分量上按已知标签作用，范数至多 $`C`$。

其余标签完全保留。交换直和指标不改长度，所以不用假定成对位置嵌套。逐步展开，末端空标签分量恰为 (1) 中的矩阵作用在初始向量上的结果。一个出现 $`l`$ 次的类贡献至多 $`RC^{l-1}`$，得证。

## 只检验全异的乘子

令 $`D_m`$ 为无附加权、乘子两两不同的全部有序乘积之和。对两两相等事件容斥，每个非空交集的分拆至多有 $`m-1`$ 类。因 $`C\le R`$，

```math
 \|S^m-D_m\|_{\rm op}\le c_m C R^{m-1},\qquad
 c_m=2^{\binom m2}-1 . \qquad (2)
```

这也适用于有权版本，此时左边第一项相应换成各位置带权总矩阵的有序乘积。若指定恰好 $`b`$ 个不同的类，先按这些类合并，再在它们之间容斥，得到 $`O_m(R^b C^{m-b})`$。

取 $`S`$ 的一个最大特征值单位向量 $`v`$。可在每个基点独立选择。设 $`y=\Re\langle v,D_m v\rangle`$，则

```math
 R^m\le y+c_m C R^{m-1},\qquad
 R\le2c_m C+(2y_+)^{1/m}. \qquad (3)
```

第二式只需在 $`R>2c_m C`$ 时吸收末项。以 $`\mathcal B`$ 表示第 698 轮的模数与基点合计。故下列两项任意一项足够，

```math
 \mathcal B\,y\le O_\circ(1),\qquad
 \mathcal B\,(y_+)^{1/m}\ll_\circ1 .
```

第一项由 (3) 第一式在平均后用赫尔德，得到 $`\mathcal B R^m\ll_\circ1`$。第二项直接给 $`\mathcal B R\ll_\circ1`$。两者都能接回第 698 轮，尚未证明。选择 $`v`$ 的代价是它可以随基点变化。这里不能直接把 $`v`$ 换成原频率权 $`\xi_u`$，因为重复项估计仍含 $`R`$。

每个全异乘积有 $`m-1`$ 个内部频率，所有不同乘子之间同时满足[第 697 轮](697-phase-lens.md)的原像与相位限制。下一步在这些内部频率上检验稀疏禁用关系。

[LongPathB.lean](../lean/LongPathB.lean) 的 `B33.blongpath_open_cost`、`B33.blongpath_close_cost`、`B33.blongpath_interior`、`B33.blongpath_power`、`B33.blongpath_absorb` 核验首次与末次出现的平方预算、内部重复的逐分量估计、各类幂次合并及低次项吸收。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/LongPathB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
