# 整数商矩阵的两侧方差

**第 711 轮，2026-12-20。** 固定一条边的整数商和一端频率，另一端只有约数级种选择。这个结论包括全部短频率。它也控制不同位置合并到同一矩阵元素时的重数。

## 从未知的那一端取因子

采用[第 707 轮](707-smooth-lift.md)的位置矩阵及[第 710 轮](710-common-lists.md)的行限制。固定保留的 $`q,u`$ 和基点 $`t`$。写 $`U=(a,h,w)`$。有贡献的异频边 $`e=(r,U,r')`$ 满足

```math
 A(r'-r)-qn=Cghrr's,\qquad s\ne0,\quad n=n_h\ne0.
```

此处 $`A/C`$ 是共同有理单位。因 $`q\nmid Arr'`$，以下前两个被除数模 $`q`$ 非零，第三个由等式非零，

```math
 r'\mid Ar+qn,\qquad r\mid Ar'-qn,\qquad h\mid A(r'-r)-qn .
```

所以给定 $`n,r`$，直接列举 $`Ar+qn`$ 的有符号因子即可列出全部可能的 $`r'`$。若只用 $`r\mid Ar'-qn`$ 来解 $`r'`$，小模数 $`|r|/(r,A)`$ 会造成多余的损失。反向同理。给定两端及商再列举行的可能值。所有整数都具有多项式高度。

给定 $`h`$，至多有一个乘子。事实上若有两个不同乘子，就违反[第 692 轮](692-square-shifts.md)的同行排除。这里也可直接将 $`a_2^2 w_1\equiv a_1^2 w_2\bmod q`$ 提升为整数等式，用 $`a_1\nmid w_1`$ 排除。给定乘子与行后，$`w`$ 落在短于模数的盒内，因而唯一。故固定商与任何一个端点，**包括位置在内**总共只有 $`O_\circ(1)`$ 条边。

同样可以用下列两个非零整数中的任何一个作标签，

```math
 y=hs,\qquad z_1=hrr's .
```

固定 $`y`$ 和 $`r`$ 时，$`1/r'\equiv1/r-Cgy/A\bmod q`$，确定短盒中至多一个 $`r'`$，再用 $`h\mid y`$。固定 $`z_1`$ 时，由 $`A(r'-r)\equiv Cg z_1\bmod q`$ 确定差，再用 $`h\mid z_1`$。反向也成立。这里保留整数，不能把除数论证直接用于模剩余类。

## 两侧一起估计

取上述任一标签 $`f(e)`$，可以再取其绝对值。给定任意复权 $`|\omega_e|\le1`$，定义

```math
 B_j(r,r')=\sum_{U:\ f(e)=j}\omega_e A_U(r,r'),\qquad
 A_U=F_UF_U^* .
```

仅对有贡献的异频边求和。用[第 706 轮](706-position-blocks.md)的组代价 $`b`$ 和行代价 $`\epsilon=M/K`$，得到

```math
 \boxed{\max\left\{\left\|\sum_j B_j^*B_j\right\|_{\rm op},
 \left\|\sum_j B_jB_j^*\right\|_{\rm op}\right\}
 \ll_\circ b\epsilon .} \qquad (1)
```

确实，令 $`d_U(r)=A_U(r,r)`$。因 $`0\le A_U\le O_\circ(b)I`$，有

```math
 \sum_{U,r'}|A_U(r,r')|^2=\sum_U (A_U^2)(r,r)
 \ll_\circ b\sum_U d_U(r)\ll_\circ b\epsilon .
```

列也满足同一界。对任意向量 $`v`$，先固定 $`j,r`$，对所有可用的 $`(U,r')`$ 同时作柯西，再合计，

```math
 \sum_{j,r}|(B_jv)(r)|^2
 \ll_\circ\sum_{r,U,r'}|A_U(r,r')|^2|v(r')|^2
 \ll_\circ b\epsilon\|v\|^2 .
```

对伴随交换两端即可。特别地，把 $`v`$ 遍取坐标向量相加，得 $`\sum_j\|B_j\|_{\rm HS}^2\ll_\circ bM`$。全窗 $`b\epsilon\le B^{-13.999}`$，中心 $`b\epsilon=B^{-16.9},\ bM=B^{23.1}`$。

把 $`B_j`$ 与伴随放入厄米矩阵的两个非对角块，对标签取独立正负号。由[第 703 轮](703-directed-rows.md)的符号估计，随机和的算子范数各固定阶均值开根至多 $`O_\circ(\sqrt{b\epsilon})`$。这未估计无随机符号的原和。下一步检验先抽取位置和两端频率后，方差是否仍足以移出重复商。

[QuotEdgesB.lean](../lean/QuotEdgesB.lean) 的 `B33.bquotedges_factors`、`B33.bquotedges_unit`、`B33.bquotedges_group`、`B33.bquotedges_sum`、`B33.bquotedges_scale`、`B33.bquotedges_center` 核验两端及行的整除、非零条件、组内柯西、平方质量合计、全窗及中心指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/QuotEdgesB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
