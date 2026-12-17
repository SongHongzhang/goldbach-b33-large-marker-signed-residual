# 在单步矩阵上抽取完整联合标签

**第 616 轮，2026-12-17。** 取[第 604 轮](604-arc-input.md)的剩余矩阵，沿用[第 513 轮](513-shift-range.md)的参数、$`6a+4c+\gamma < 5.1`$ 和[第 602 轮](602-arc-divisor.md)的实际有理单位。先在原二次型按[第 585 轮](585-hyperbola-chords.md)移出整边，再依[第 603 轮](603-pair-divisor.md)移出原像数超过 $`B^{23.5}`$ 的余类。余下按联合标签 $`i=(k,\rho)`$ 写作 $`Y=\sum_iY_i`$，各项厄米。

先定下文的行权，再逐素数给每个标签独立取均值 $`1/J`$ 的伯努利变量 $`\delta_i`$。一个标签下所有行、小模数和反向边共用一次选择。以 $`\|\cdot\|`$ 表示算子范数，尖括号表示素数和除以 $`Q`$。得到

```math
 1\le J\le B^{35.3},\qquad
 \boxed{\left\langle\left(\mathbb E\left\|J\sum_i\delta_i Y_i-Y\right\|^2\right)^{1/2}\right\rangle
 \ll_\circ UB^{-0.19}.} \qquad (1)
```

其中 $`U=HK^3L^2 B^{-p}/Q`$，允许任意小幂损失。这里直接逼近一次作用，未作[上轮](615-two-random-tables.md)的相位平移。逐素数能先选一份误差不超过均方根两倍的样本，再给任意向量。抽中块的带权和仍须估计。

## 细分行权覆盖所有原像段

将原像数分成 $`R_q(\rho)\asymp T=B^r`$ 的倍比段，取下端 $`T`$，故 $`0\le r\le23.5`$。每段用第 604 轮的 $`D,d_a,d_*'`$，为完整下标 $`a=(h,u,v)`$ 的权加上 $`N_1d_a/d_*'`$，其中 $`N_1=HL^2`$，分母零则略去。合计仍有 $`\sum_a p_a\ll_\circ N_1`$。该轮 (2)(3) 的证明只用第 603 轮对任意整行频率集合的估计，小段也可用。

令 $`S_T=\sum_{i\ {\rm in\ band}}Y_i^2`$。固定标签和输出行，每个允许行块是两行向量的外积，输出向量的平方范数至多 $`O_\circ(L^2)`$。对至多 $`O(T)`$ 个输入行用柯西，再合计至多 $`O(T)`$ 个输出行。[第 596 轮](596-joint-square.md)的第一步与第 604 轮 (3) 合用给出

```math
 \|S_T\|\ll_\circ L^2 T^2 d_*'/N_1,\qquad
 \langle\|S_T\|\rangle\ll_\circ
 K L^4 T^2\big(A/L^2+K^{1/6}A^{5/6}X/L+A^{1/2}X\big).
```

这里 $`X=(HL^2)^{-1/6}`$，$`A`$ 是逐行命中该段的第二列频率数按 $`H`$ 归一后再取素数平均。输入尚未逐分量取模。用第 603 轮从[三个不同整数的计数](559-short-normal.md)得到的

```math
 A\ll_\circ B^t,\qquad t=d/2+3\kappa-x-2r .
```

当 $`r\ge1`$ 时，约数界让每个首端都能选出 $`\gg T^2`$ 对延拓，三个乘积整数两两不同。小于此范围直接用 $`A\ll_\circ K`$，因 $`d/2+2\kappa-x-2>11.89`$。令 $`u=\log_B U,\ f=(d+2\ell)/6,\ e=\kappa+4\ell-2u+2r`$。在整个窗内

```math
 e+t-2\ell < -39.46,\qquad
 e+\kappa/6+5t/6-f-\ell < -36.21,\qquad
 e+t/2-f < -36.39 .
```

合计得 $`S=\sum_i Y_i^2`$ 满足 $`\langle\|S\|\rangle\ll_\circ U^2B^{-36.21}`$。这里对范数先平均。单个标签由两侧各至多 $`O(T)`$ 行和每块的范数界得到 $`M=\max_i\|Y_i\|\ll_\circ L^2 B^{23.5}`$。

## 随机平方和的估计

令 $`Z_i`$ 为独立厄米矩阵，维数为多项式大小，$`\|Z_i\|\le m`$。记 $`V=\|\sum_i\mathbb E Z_i^2\|`$，$`X_1=\mathbb E\|\sum_i Z_i^2\|`$。对任意独立有界厄米矩阵 $`A_i`$，

```math
 \mathbb E\left\|\sum_i(A_i-\mathbb E A_i)\right\|^2
 \ll_\circ \mathbb E\left\|\sum_i A_i^2\right\|.
```

确实先减独立副本，再按独立对称符号变号。对给定两份矩阵的符号和，用[第 613 轮](613-simultaneous-translations.md)的条件高斯矩证明，且 $`(A_i-A_i')^2\preceq 2(A_i^2+(A_i')^2)`$。最后对两份取值平均，故右侧允许随机平方和。

先取 $`A_i=Z_i^2`$。因 $`Z_i^4\preceq m^2 Z_i^2`$，三角不等式和柯西给

```math
 X_1\le V+O_\circ(m\sqrt{X_1}),\qquad
 \sqrt{X_1}\le \sqrt V+O_\circ(m).
```

再取 $`A_i=Z_i`$，得到中心化和的均方根至多 $`O_\circ(\sqrt V+m)`$。应用于 $`Z_i=J\delta_i Y_i`$ 时，$`V=J\|S\|,\ m=JM`$。素数平均后第一项相对指数为 $`(35.3-36.21)/2<-0.45`$，第二项为 $`35.3+23.5+2\ell-u<-0.19`$，这就证明 (1)。

下一步尝试每对有符号行只保留一个原标签。若按行对分开抽取，平方和可少付一次输入行数，但须检验同一行对内部互斥选择的方差。

[SampleJointB.lean](../lean/SampleJointB.lean) 的 `B33.bsampjoint_self`、`B33.bsampjoint_four`、`B33.bsampjoint_mean`、`B33.bsampjoint_window`、`B33.bsampjoint_energy` 核验二次不等式、四次幂比较、抽样均值和二矩、单块与三项全窗预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SampleJointB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
