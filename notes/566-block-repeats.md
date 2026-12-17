# 四次矩形中按整块排除重复

**第 566 轮，2026-12-17。** 在[第 565 轮](565-paired-bands.md)留下的中段，记 $`\lambda\le\mu`$ 为两端平方奇异值段的上端。若 $`\mu/\lambda\ge B^{9.2}`$，可把四次矩形的互异条件从完整下标 $`(h,u,v)`$ 加强到只看 $`h`$。这改变了需要检验的带符号和，尚未给出其上界。

## 按整块调权

沿用[第 564 轮](564-spectral-cut.md)的 $`\Phi_q`$，只在 $`\mu`$ 端分层。最低层为 $`[0,X_0]`$，其中 $`X_0=(HL^2)^{-1/3}`$，往上分倍比层，记各层上端为 $`X`$。另一端不分层。两端用同一种下标分块，可选

```math
 (h),\quad (h,u),\quad (h,u,v).
```

设每块大小上界的尺度依次为 $`R=L^2,L,1`$，块数尺度 $`P=N_1/R`$，其中 $`N_1=HL^2`$。两侧实际非空块数为 $`M,N\ll_\circ P`$，右侧是分层端。所有小幂损失记入 $`\ll_\circ`$。把已取回两份局部平均的矩形记为 $`A`$，写 $`D=\|A\|_{\rm HS}^2`$。对行块 $`I`$ 与列块 $`J`$ 取

```math
 p_I=1+\frac{M\|A_{I,*}\|_{\rm HS}^2}{D},\qquad
 r_J=1+\frac{N\|A_{*,J}\|_{\rm HS}^2}{D},\qquad
 Y_{IJ}=\frac{A_{IJ}}{\sqrt{p_I r_J}}.
```

零矩形直接略过。两侧块权和分别为 $`2M,2N`$，每块的原权向量范数至多 $`O_\circ(\sqrt R)`$。所以此块二次型至多 $`O_\circ(R\sqrt{MN}\|Y\|_{\rm op})`$。

在 $`\mathrm{tr}((YY^*)^2)`$ 中，行块重复的总和为

```math
 \sum_I\|Y_{I,*}Y_{I,*}^*\|_{\rm HS}^2
 \le\sum_I\|Y_{I,*}\|_{\rm HS}^4\le D^2/M .
```

最后一步用每个行块的平方和至多 $`D/M`$，总和至多 $`D`$。列块重复同理。两类的交集为 $`\sum_{I,J}\|Y_{IJ}Y_{IJ}^*\|_{\rm HS}^2\ge0`$，即使交集中有不相同的小模数也成立。

令 $`Z`$ 为只取同侧两个块不同的部分，即

```math
 Z=\sum_{I\ne I',\,J\ne J'}
 \mathrm{tr}(Y_{IJ}Y_{I'J}^*Y_{I'J'}Y_{IJ'}^*).
```

它为实数。若只按 $`h`$ 分块，则相邻的行坐标本来就不相等，故四个行坐标两两不同。按另外两种方式分块时并无这个结论。

## 只在较大谱段端数行

记 $`\langle\cdot\rangle`$ 为除以 $`Q`$ 的素数和。与[第 557 轮](557-rare-rows.md)一样，只要求对某个统一的 $`\eta>0`$ 有

```math
 \left\langle \frac{\sqrt{MN}}P\max(0,Z)^{1/4}\right\rangle
 \ll_\circ U B^{-\eta} . \qquad (1)
```

确实，令 $`F_0=H^2K^4L^4/Q`$。上轮末式与第 564 轮的三次平均给出

```math
 \langle D\rangle\ll_\circ F_0(\lambda/\mu)X,\qquad
 \langle N/P\rangle\ll_\circ (X_0/X)^3 .
```

第一式用到保留段必有 $`\mu>2`$。第二式在最低层只用总数，在较高层用每个 $`h`$ 至多含 $`O_\circ(P/H)`$ 个块。

用 $`(MN)^2(1/M+1/N)\ll_\circ P^2N`$。重复项开四次根、乘 (1) 同一维数因子、对素数平均再除以 $`U`$ 后，所得数的四次方至多

```math
 \ll_\circ\frac{\langle D\rangle^2}{P U^4}\langle N/P\rangle
 \ll_\circ\frac{F_0^2}{P U^4}(\lambda/\mu)^2 X_0^2 .
```

这里先用赫尔德，分给 $`D^{1/2},(N/P)^{1/4},1`$ 的指数为 $`2,4,4`$。不要求行数与能量独立。

设 $`z_0=\log_B(F_0^2/(N_1U^4))`$，$`r=\log_B(\mu/\lambda)`$，$`W=z_0+2\ell-2(d+2\ell)/3`$。三种分块的指数分别是

```math
 W-2r,\qquad W-\ell-2r,\qquad W-2\ell-2r .
```

在[第 513 轮参数范围](513-shift-range.md)内，前两式在 $`r\ge9.2`$ 和 $`r\ge3.7`$ 时分别小于 $`-0.009`$，第三式恒小于 $`-3.6`$。中心 $`W=55/3`$。选用达标的任一种分块即可。小列对数仍用[第 554 轮](554-shared-row.md)原矩阵。

下一步在重复块中同时使用元素平方和与算子范数，并核对单个局部变量上大谱段非空的必要条件。

[BlockRepB.lean](../lean/BlockRepB.lean) 的 `B33.bblockrep_cap`、`B33.bblockrep_trace`、`B33.bblockrep_dim`、`B33.bblockrep_layer`、`B33.bblockrep_budget` 核验块能量上限、两类重复的合并、实际块数的比较、层高优化与三个截点的指数余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/BlockRepB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
