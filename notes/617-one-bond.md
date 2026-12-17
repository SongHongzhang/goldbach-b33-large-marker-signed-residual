# 每对行至多留一个秩一块

**第 617 轮，2026-12-17。** 取[上轮](616-sample-joint.md)的条件与行权，仍保留两列相位、分离权和实际局部平均。对每个无序有符号行对 $`e=\{h,l\}`$，只列出这对行允许的联合标签 $`i=(k,\rho)`$。将 $`Y_i`$ 限制在这两个互为伴随的非对角块上，记为 $`A_{e,i}`$。由[第 554 轮](554-shared-row.md)，固定 $`h,\rho`$ 时第二列频率至多一个。同一行对的非空标签数至多

```math
 O_\circ(K C_{hl})\ll_\circ K B^{11.4} < J,\qquad J=B^{53.7},
```

最后一步对充分大的参数成立。每对行独立抽签，每个标签被抽到的概率为 $`1/J`$，同一对中互斥，剩余概率取空。令 $`Z_e`$ 为抽中项乘 $`J`$，取空时为零，设 $`Z=\sum_e Z_e`$。则每个非空行块秩至多一，且

```math
 \boxed{\mathbb E Z=Y,\qquad
 \left\langle\left(\mathbb E\|Z-Y\|^2\right)^{1/2}\right\rangle
 \ll_\circ U B^{-0.13}.} \qquad (1)
```

与上轮相比，同一联合标签跨行对不再共用抽签。所有小模数仍共用一个选择。秩一指单向行块，正反两块组成的厄米矩阵可以有秩二。

## 平方和少付一个原像数

互斥保证 $`\sum_e\mathbb E Z_e^2=J\sum_{e,i}A_{e,i}^2`$。每个 $`A_{e,i}^2`$ 只在两行各自的主块上有值。以 $`r=\log_B T`$ 标出原像段，令 $`S_T'`$ 为这一段的 $`\sum_{e,i}A_{e,i}^2`$。固定输入行 $`h`$ 和标签 $`i`$，其输入线性形式在所有邻行上相同。每个邻行的输出向量平方范数至多 $`O_\circ(L^2)`$，邻行至多 $`O(T)`$ 个。这里直接对每个邻行的平方求和。用[第 604 轮](604-arc-input.md)的 (3) 和上轮的全段行权得

```math
 \|S_T'\|\ll_\circ L^2 T d_*'/N_1,\qquad
 \langle\|S_T'\|\rangle\ll_\circ
 K L^4 T\left(A/L^2+K^{1/6}A^{5/6}X/L+A^{1/2}X\right).
```

## 原像数阈值与三项指数

在 $`R_q(\rho)=B^{6.01}`$ 处断开倍比段。下段用 $`T\le B^{6.01}, A\ll_\circ K`$。上段由[第 528 轮](528-fibre-tail.md)得 $`A\ll_\circ K/T`$。该轮 (1) 的阈值写作 $`B^7`$，其证明先从原像数减去两项合计 $`O_\circ(HK/Q)`$ 的主项，再对余差取平方和。因 $`d+\kappa-x<6.001`$，上段中两主项之和至多为原像数的一半，故同一证明适用。截频放宽取足够小的幂。

记 $`u=\log_B U,\ f=(d+2\ell)/6`$，定义

```math
 v=2\kappa+2\ell-2u,\qquad
 w=2\kappa+3\ell-f-2u,\qquad
 z=3\kappa/2+4\ell-f-2u .
```

除以 $`U^2`$ 后，下段三项指数至多为 $`v+6.01,w+6.01,z+6.01`$，分别小于 $`-53.96,-55.13,-64.13`$。上段至多为 $`v,w+23.5/6,z+23.5/2`$，分别小于 $`-59.97,-57.22,-58.39`$。两段都使用[第 603 轮](603-pair-divisor.md)移出大原像后的范围。

上轮的独立厄米矩阵估计中可取 $`V=J\|\sum_T S_T'\|`$，单次范数界 $`m\ll_\circ J L^2`$。素数平均后根号项相对指数为 $`(53.7-53.96)/2=-0.13`$，单次项为 $`53.7+2\ell-u<-5.29`$。这证明 (1)。

固定素数后，有符号行 $`h`$ 的期望度数至多为 $`O_\circ((K/J)\sum_l C_{hl})`$。原像数越小，每个第二列频率能通向的行就越少。下一步回到原二次型，检验能否用共同行计数进一步降低原像截点。即使 (1) 只留一个外积，也没有消除不同邻行的相干贡献。

[OneBondB.lean](../lean/OneBondB.lean) 的 `B33.bonebond_outer`、`B33.bonebond_exclusive`、`B33.bonebond_short`、`B33.bonebond_tail`、`B33.bonebond_load` 核验外积因子重排、互斥求和平方、原像两段的六项指数、主项与单次抽样余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/OneBondB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
