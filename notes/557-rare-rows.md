# 用高值行的数目缩短循环

**第 557 轮，2026-12-17。** [上轮](556-two-frames.md)用两侧小分子阵将[共用行权的矩阵](554-shared-row.md)降到八次迹。这次把单行短和较大的位置另作矩形。高值层只须查四次，余下只须查六次。两个条件都针对带符号的互异循环，尚未证得。

## 单行的二矩

所有记号沿用上轮。记 $`\langle F\rangle=Q^{-1}\sum_{q\asymp Q}F_q`$，只取素数。使用上轮非对角部分 $`\delta_q(h)`$，有

```math
 \left\langle\sum_h\delta_q(h)^2\right\rangle\ll_\circ Q/K^2 . \qquad (1)
```

按 $`(|a|,|h|)\asymp S`$ 分段，$`a`$ 是小分子之差。固定 $`h`$，允许的 $`(u,a)`$ 至多 $`O_\circ(L^2/S)`$。对本段的 $`\delta_q(h)`$ 求平方，先用柯西付此数。再对 $`q,h`$ 合计。固定 $`q,u`$，短差频率重数至多 $`O(S)`$，如上轮。由[第 529 轮](529-row-rectangle.md)完整四矩，这一段至多付

```math
 O_\circ\left(\frac{L^2/S}{L^4 K^4}\cdot L S\cdot QL K^2\right)
 =O_\circ(Q/K^2).
```

分段求和仍成立。这里无须逐素数的列对数上界。

## 两端均低时的六次条件

把 $`\delta_q(h)\le 1/L`$ 称为低值，其余按 $`X < \delta_q(h)\le2X`$ 分层，$`X=2^j/L,\ j\ge0`$。分层只依赖原行和公共参数。低值主子矩阵按第 554 轮重新计算行权，仍用 $`N_1=HL^2`$ 作维数上界。记 $`F=D_{\rm all}=H^2 K^4 L^4/Q`$。由上轮的逐行比较，该矩阵的平方和 $`D_q`$ 满足 $`\langle D\rangle\ll_\circ F/L`$。

应用[第 555 轮](555-separated-loops.md)的切段证明，长度六时两段为二与四，或三与三。前者用无穷与一次范数，后者两边均用二次范数，以四次范数归一。故重复项至多常数乘最大行平方和与四次迹的乘积。若 $`Z_6`$ 为调权后六个行权下标互异的部分，足够证明

```math
 \left\langle\max(0,Z_6)^{1/6}\right\rangle\ll_\circ U B^{-\eta},
 \qquad \eta>0 .
```

确实，重复项吸收后另付的算子范数误差平均至多 $`O_\circ((F/L)^{1/2} N_1^{-1/3})`$，而

```math
 (F/L)^3/(N_1^2 U^6)\le B^{-1.9} . \qquad (2)
```

## 一端较高时的四次条件

对任意两层形成的矩形，把较高层放在左侧，层高 $`X`$，右侧可以是低值。相同高值层取整个方阵。将左右下标当作两个副本，实际数目为 $`m,n`$，随 $`q`$ 变动。空矩形略去。记本矩形为 $`A`$，元素平方和为 $`D`$。由 (1)、每个 $`h`$ 有 $`O(L^2)`$ 个小模数对，以及上轮的逐行比较，

```math
 \langle m/N_1\rangle\ll_\circ Q/(HK^2 X^2),
 \qquad n\ll_\circ N_1,\qquad
 \langle D\rangle\ll_\circ F X . \qquad (3)
```

两端分别调权。若 $`D>0`$，置

```math
 p_i=1+m\sum_j|A_{ij}|^2/D,\quad
 r_j=1+n\sum_i|A_{ij}|^2/D,\qquad
 Y_{ij}=A_{ij}/\sqrt{p_i r_j}.
```

总权各为 $`2m,2n`$，每行和每列的平方和分别至多 $`D/m,D/n`$。因此原二次型对应的这块至多为 $`O_\circ(\sqrt{mn}\|Y\|_{\rm op})`$。令

```math
 Z_{22}=\sum_{i\ne i',\,j\ne j'}
 Y_{ij}\overline{Y_{i'j}}Y_{i'j'}\overline{Y_{ij'}} .
```

只要求同侧的两个下标不同。展开 $`\mathrm{tr}(YY^*)^2`$（即 $`YY^*`$ 的平方的迹），重复项至多为 $`D^2(1/m+1/n)`$。零矩形取 $`Z_{22}=0`$。这时一个充分条件是

```math
 \boxed{\left\langle\frac{\sqrt{mn}}{N_1}
 \max(0,Z_{22})^{1/4}\right\rangle\ll_\circ U B^{-\eta}.}
```

证明重复项在归一后足够。开四次根，再乘 $`\sqrt{mn}/N_1`$，利用 $`mn(m+n)\ll_\circ m N_1^2`$，误差平均至多

```math
 \begin{aligned}
 N_1^{-1/4}\left\langle D^{1/2}(m/N_1)^{1/4}\right\rangle
 &\ll_\circ N_1^{-1/4}\langle D\rangle^{1/2}
       \langle m/N_1\rangle^{1/4}\\[2pt]
 &\ll_\circ (F^2 Q/(N_1 HK^2))^{1/4}.
 \end{aligned}
```

首行的上界允许任意小幂。用两次柯西，完全不要求 $`D`$ 与行数独立。层高恰好消去，且

```math
 F^2Q/(N_1 HK^2 U^4)\le B^{-0.9}. \qquad (4)
```

(2)、(4) 在中心的指数分别为 $`-2,-1`$。合计对数层不影响固定幂节省。原权在各块中保持不变，充分条件只需对所有允许权取一致的固定节省。下一步在低值主子矩阵内再按列对数分段，检验大列对数能否用边数直接移出。

[DirTailB.lean](../lean/DirTailB.lean) 的 `B33.bcoldir_moment`、`B33.bcoldir_rows`、`B33.bcoldir_weight`、`B33.bcoldir_mix`、`B33.bcoldir_budget` 核验高值行计数的归一化、矩形两端的尺度比较、层高消去与四次及六次预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/DirTailB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
