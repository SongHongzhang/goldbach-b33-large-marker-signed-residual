# 两段短弧内移出小原像的第二列重复

**第 601 轮，2026-12-17。** 沿用[第 600 轮](600-odd-gram.md)的矩阵，改取 $`J=B^9`$。把 $`Y^2`$ 的每项乘 $`W(2d_*)`$，其中 $`d_*`$ 是完整中点相位差，$`W(t)=J(1-J\|t\|_{\mathbb T})_+`$。保留以下三项都成立的路径，记所得矩阵为 $`P`$。

- 首尾行的绝对值不同。
- 完整差避开逐中点指定的至多 $`B^7`$ 个值。
- 若第二列两次使用同一余类 $`\rho`$，则整个有符号盒中 $`R_q(\rho)>B^{12}`$。

存在逐素数总量 $`O_\circ(H)`$ 的公共行权，使

```math
 \boxed{\langle\|Y\|_{\rm op}\rangle
 \ll_\circ\langle\|P\|_{\rm op}^{1/2}\rangle+U B^{-0.36}.} \qquad (1)
```

这里 $`U=HK^3L^2B^{-p}/Q`$，尖括号是素数和除以 $`Q`$。范围为[第 513 轮](513-shift-range.md)加 $`6a+4c+\gamma<5.1`$，沿用[第 585 轮](585-hyperbola-chords.md)的整边。右侧第一项仍待估计。

## 调制较短时分开两项

按[第 599 轮](599-localized-blocks.md)先用非负傅里叶系数 $`\tau_r`$ 控制整个平方。令 $`M`$ 为[上轮](600-odd-gram.md)的调制段长尺度，从 $`J`$ 到 $`B^{30}`$。定义

```math
 X_0=(HL^2)^{-1/3},\qquad I=L^{1/3}+L^2\sqrt{X_0},\qquad
 C_M=K^2 I J^2\left(L M^{-3/2}+I M^{-7/6}\right).
```

固定一个列对、输入行 $`h`$ 与输出行 $`l`$，沿调制竖直拼接后有

```math
 \sum_{r\ {\rm in\ band}}\tau_r\|(Y_\rho^{(r)})_{lh}v_h\|^2
 \ll_\circ C_M\,\frac{x_h y_l}{p_h p_l}\|v_h\|^2. \qquad (2)
```

给定余类，每行的第二列频率至多一个。输入矩阵的平方范数由[第 596 轮](596-joint-square.md)控制在 $`O_\circ(KI x_h)`$ 内。上轮的提升只需 $`\log_B H+30<x`$。归一化输出 Gram 阵除以段长后的界为

```math
 O_\circ(L M^{-1/2}+L^2\sqrt{X_0} M^{-1/6} y_l).
```

第一项包括不同调制的有理零差。乘回 $`KM`$、调制权上限 $`O(J^2/M^2)`$ 和输入界即得 (2)，其中 $`y_l\ge1`$。不能统一把第一项并入第二项，因 $`s=53.3,\ a=c=0,\ \gamma=5`$ 时中心 $`x,y`$ 给出 $`\log_B(H/L^4)=24.7>18`$。两份局部平均仍独立。已有 $`\langle\sum x_h^6+\sum y_l^6\rangle\ll_\circ H`$。

## 同一余类上的平方

按 $`R_q(\rho)\asymp T`$ 分段，$`T\le B^{12}`$。记 $`n_h`$ 为该段中行 $`h`$ 命中的余类数。置

```math
 G=(H^{-1}\sum_h x_h^6)^{1/6},\quad u_h=x_h/G,\quad
 D_q=\sum_h u_h n_h,\quad G_M=(H^{-1}\sum_l y_l^6)^{1/6}.
```

给原公共权添加每段的 $`H u_h n_h/D_q`$ 和每个调制段的 $`y_h/G_M`$，零分母省略。总量仍合格。对每个 $`l,\rho,r`$ 先把输入行求和，用柯西付 $`O(T)`$，再合计至多 $`O(T)`$ 个输出行。用 (2) 及 $`u_h n_h/p_h\le D_q/H`$ 得

```math
 \sum_{\rho,r\ {\rm in\ bands}}\tau_r\|Y_\rho^{(r)}v\|^2
 \ll_\circ C_M G G_M (T^2D_q/H)\|v\|^2 . \qquad (3)
```

当 $`T\le B^7`$，用 $`n_h\ll_\circ K`$。其上按[第 528 轮式 (1)](528-fibre-tail.md)有 $`\sum n_h\ll_\circ HK/T`$，从而 $`D_q\ll_\circ HK T^{-5/6}`$。在门槛处分段。故逐素数 $`T^2D_q/H\ll_\circ KB^{14}`$。

首尾同行用第 599 轮的 $`V`$ 与权，合计列对先用三角不等式。相应的平方界为 $`O_\circ(C_M G_M V/H)`$，其中 $`\langle V/H\rangle\ll_\circ KB^8`$，由该轮 $`e_0`$ 满足 $`\log_B(HK/Q)+e_0/6<8`$。两种平方界均先开根再平均，所用赫尔德倒数至多 $`1/12+1/12+1/2`$。

## 全窗余量与交集

记 $`u=\log_B U,\ i=\max(\ell/3,2\ell-(\log_B H+2\ell)/6)`$。将 (3) 的两个主量除以 $`U^2`$，全窗分别有

```math
 2\kappa+i+\ell-2u+\kappa+14+4.5 < -2.63,\qquad
 2\kappa+2i-2u+\kappa+14+7.5 < -0.79 .
```

在 $`B^{30}<|r|\le B^{200}`$ 上用第 599 轮逐调制的输出界，以该尾段系数归一平均构造一个输出权。此时用 $`K^2I^2 O(J^2B^{-30})`$ 代替 $`C_M`$。更远尾段按第 596 轮联合平方和乘 $`O_\circ(K^2J^2B^{-200})`$ 控制，对限制余类的平方和也适用。

先扣小原像重复。再扣首尾同行，其与第一步的交集是第一步矩阵取行绝对值主块直和，范数不增。最后扣指定差，用[第 598 轮](598-full-phase.md)的联合标签计数，避开第一步的条件只会降低两侧度数。权至多 $`J`$，故平方尺度指数至多 $`9+7-16.74=-0.74`$。限制首尾异行至多再付因子二。这就证明 (1)。

下一步检查同一第一列频率出现两次时，能否对第二列字符的小分母求和，抵消核的峰高。

[ArcFibreB.lean](../lean/ArcFibreB.lean) 的 `B33.barcfib_scale`、`B33.barcfib_band`、`B33.barcfib_freq`、`B33.barcfib_row`、`B33.barcfib_window` 核验行权吸收、原像与调制分段、首尾同行预算和两项全窗余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ArcFibreB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
