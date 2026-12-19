# 真实二阶核在抽样行上的分块估计

**第 629 轮，2026-12-19。** 回到[第 514 轮](514-scale-window.md)的原二阶核。沿用[第 627 轮](627-product-rows.md)的完整行抽样，令 $`T=H/J=B^t,\ P=K^2`$。将每个有序列对 $`i=(k,w)`$ 作为一个坐标，不要求合并相同乘积。逐素数取

```math
 M_{hi}=\mathcal K_q\left(\frac{b^2}{g^2 h^2kw}\right),\qquad
 F_{hi}=P_q(h,k,w).
```

$`F`$ 包含小模数求和、行列权、两相位和实际局部平均。以下结论对允许的数据成立，样本在固定数据后选取。用 $`M_S,F_S`$ 表示限制到抽样行。定义

```math
 \mathcal A_S(F)=\frac1{TP L^2}\sum_{h\in S_q,i}M_{hi} F_{hi}.
```

可保持[上轮](628-product-sidon.md)全部存在性结论，并使任意至多 $`B^{22}`$ 个两两不交的列矩形 $`I=I_k\times I_w`$ 都满足

```math
 \boxed{\sum_I\|M_{S,I}\|_{\rm op}^2\ll_\circ P .} \qquad (1)
```

两边分别为整数区间。矩形可在选好样本以后再指定。在每个矩形上任选秩至多 $`B^{5.1}`$ 的行空间正交投影 $`D_I`$，即作用在 $`\mathbb C^{S_q}`$ 上。也可改为作用在该矩形列坐标上的同秩投影。将各块投影后的数据拼成 $`F_{\rm low}`$，矩形外补零。则

```math
 \left\langle |\mathcal A_S(F_{\rm low})|^2\right\rangle\ll_\circ B^{-p-0.12}.
 \qquad (2)
```

特别地，逐块取前若干个奇异向量亦可。剩下的奇异值部分仍须估计。

## 保持完整余类

在第 627 轮式 (2) 直接取完整的 $`v_h`$，其平方误差与加余类掩码时有同一上界。由[第 441 轮](441-prime-pair-phase.md)的素模二阶和界，按全部非零余类用柯西，得到原复数平均（第 514 轮取模前的量）与 $`\mathcal A_S(F_S)`$ 之差的平方平均至多 $`O_\circ(B^{-p-0.24})`$。这是因为该误差的系数正是第 627 轮的 $`O(q/N^2)`$。此处并未把依赖行的余类限制乘到核矩阵里。

每行采样概率恰为 $`1/J`$。由第 514 轮平方估计，

```math
 \left\langle\mathbb E\|F_S\|_{\rm HS}^2\right\rangle
 \ll_\circ TP L^4 M_0,\qquad
 M_0=\frac1{gL^2}+\frac{\sqrt{Q/H}}K . \qquad (3)
```

## 整个乘法群上只补全第二个行变量

对任意复数列权 $`a_i`$，由[第 625 轮](625-mellin-grid.md)的高斯和平方公式，

```math
 \sum_{r\bmod q}^*\left|\sum_i a_i\mathcal K_q\left(\frac{b^2}{g^2r k w}\right)\right|^2
 \ll_\circ Q\sum_i|a_i|^2 .
```

确实，先以 $`kw`$ 合并，因 $`K^2=o(Q)`$，只付约数级重数。之后乘法卷积的非归一化特征乘子模长至多 $`O(\sqrt q)`$，用帕塞瓦尔即得。令 $`r=l^2`$，每个值至多给两个短行，故固定 $`h`$ 与列集合 $`I`$ 有

```math
 \sum_l\left|\sum_{i\in I} M_{hi}\overline{M_{li}}\right|^2
 \ll_\circ Q|I| .
```

这里没有假定两行的绝对值不同。令 $`E_I`$ 为 $`M_{S,I}M_{S,I}^*`$ 去掉对角后的部分。两不同行同时入选的概率不超过两行独立初选的概率 $`4/J^2`$，故

```math
 \mathbb E\|E_I\|_{\rm HS}^2\ll_\circ HQ|I|/J^2 . \qquad (4)
```
## 先选样本，再选矩形

在两个频率盒上各取一棵二分区间树。对所有树节点的乘积矩形合计 (4)，每个坐标只计对数平方次。故可选样本使

```math
 \sum_{I\ {\rm dyadic}}\|E_I\|_{\rm HS}^2\ll_\circ T^2 QP/H .
```

这一选择与 (3)、完整余类的误差界以及前两轮的计数性质相容。具体地，逐素数要求每个非负量至多为其期望的十六倍，若期望为零直接取零。三项及原有带掩码的误差项用联合界，其他计数失败概率趋于零。最后再对素数平均。

任意不交矩形组可剖分为至多 $`O_\circ(B^{22})`$ 个互不交叠的树矩形。将列拆开时，整块算子范数平方至多为各小块算子范数平方之和。每个小块的行格拉姆矩阵对角至多 $`4|I|`$，其余用希尔伯特–施密特范数。按柯西合计得到

```math
 \sum_I\|M_{S,I}\|_{\rm op}^2
 \ll_\circ P+\sqrt{B^{22}T^2QP/H} .
```

由 $`22+2t+x-d-2\kappa<-0.09`$ 得到 (1)。

## 可移出的投影

令 $`r=B^{5.1}`$。对每个矩形，投影后的数据与核的配对至多为

```math
 \sqrt r\,\|M_{S,I}\|_{\rm op}\|F_{S,I}\|_{\rm HS}.
```

这是秩界与奇异值柯西，普通双线性配对用共轭矩阵即可。对矩形再用柯西，结合 (1)(3)，(2) 左侧至多为任意小幂乘

```math
 \frac{rP\cdot TP L^4 M_0}{(TP L^2)^2}=\frac rT M_0 .
```

两项指数加上 $`p`$ 后都小于 $`-0.12`$。因此估计原核时可以只保留投影余项。若采用其他低秩近似，仍须控制各近似块的平方范数合计。

下一步检验这些低秩投影最多能捕获实际核本身多少平方质量。此问题与带原权的配对上界分开。

[ProductKernelB.lean](../lean/ProductKernelB.lean) 的 `B33.bprodk_frob`、`B33.bprodk_blocks`、`B33.bprodk_rank`、`B33.bprodk_sample` 核验非对角误差开根、分块求和、投影归一化及全窗指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ProductKernelB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
