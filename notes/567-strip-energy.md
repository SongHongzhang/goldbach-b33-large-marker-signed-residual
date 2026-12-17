# 用每条边的算子范数控制重复行

**第 567 轮，2026-12-17。** 沿用[上轮](566-block-repeats.md)的矩形与调权。记 $`a_1=\log_B\lambda,\ b_1=\log_B\mu,\ r=b_1-a_1\ge0`$，与缩短参数及本原列坐标分开。中段只对[第 565 轮](565-paired-bands.md)留下的谱段使用以下结论。

写 $`V_0=4\ell-(d+2\ell)/3`$。按整行 $`h`$ 分块时，上轮重复部分相对目标的四次方指数可以从 $`W-2r`$ 改为

```math
 \boxed{W-2r-|2b_1-V_0|}. \qquad (1)
```

因此 $`a_1\le0.6`$ 或 $`b_1\ge19.1`$ 时，即使两段相同，也只须检验四个行坐标互异的带符号矩形。

## 小端的算子范数

令 $`E=\sum_{h,h'}\|A_{h,h'}\|_{\rm op}^2`$，这里 $`A`$ 是上轮矩形，$`D`$ 为其元素平方和。由两端的谱段上端及[第 554 轮](554-shared-row.md)的列对数二矩，

```math
 \langle E\rangle\ll_\circ K^2\lambda\mu
 \left\langle\sum_{h,h'} C_q^2\right\rangle
 \ll_\circ F_0\lambda\mu/L^4.
```

上轮对行块 $`I`$ 的估计可写成

```math
 \sum_I\|Y_{I,*}Y_{I,*}^*\|_{\rm HS}^2
 \le (D/M)\sum_I\|Y_{I,*}\|_{\rm op}^2\le DE/M .
```

最后一步先对水平拼接的条带使用算子范数平方至多各块的算子范数平方和，再用调权只作压缩。列块同理。这里的块按整行划分。把同一行切成若干子块后，子块算子范数平方的和可能更大。

用四个四次方的赫尔德，取 $`D,E,N/H,1`$ 的四次根，上轮的重复项预算改为

```math
 \ll_\circ\frac{\langle D\rangle\langle E\rangle}{H U^4}
 \langle N/H\rangle
 \ll_\circ\frac{F_0^2}{H U^4}\frac{\lambda^2}{L^4}X_0 .
```

用到了 $`X(X_0/X)^3\le X_0`$。相应指数为 $`W-2r+2b_1-V_0=W-V_0+2a_1`$。

## 大端的局部支集

固定较大谱段端的行坐标 $`h'`$。该端谱段非空的局部变量比例记为 $`\pi`$。按[第 564 轮式 (2)](564-spectral-cut.md)，非空必有 $`4L^4\phi_{h',\xi'}\ge\mu^2/4`$。于是

```math
 \pi\ll \min(1,X/Y_0),\qquad Y_0=\mu^2/L^4 .
```

先对两份局部平均用带指示函数的柯西。对相应块 $`Z_{\xi,\xi'}`$ 有 $`\|\mathbb E Z_{\xi,\xi'}\|_{\rm HS}^2\le\pi\,\mathbb E\|Z_{\xi,\xi'}\|_{\rm HS}^2`$。因此上轮 $`\langle D\rangle`$ 的上界还可乘上这个比例的统一上界。重新使用上轮的 $`D^2`$ 估计，有

```math
 X^2\min(1,X/Y_0)^2 (X_0/X)^3\le X_0^2(X_0/Y_0).
```

这给出指数 $`W-2r+V_0-2b_1`$。和前一节取小即得 (1)。这个支集估计也适用于按 $`(h,u)`$ 分块，此时再减 $`\ell`$。

[参数窗口](513-shift-range.md)上 $`W-V_0+1.2<-0.07`$，$`W+V_0-38.2<-0.13`$，$`W+V_0-\ell-27.2<-0.13`$。所以按 $`(h,u)`$ 去重也能覆盖 $`b_1\ge13.6`$。以上没有估计去重后的带符号和。下一步先把两端的原行权固定下来，检验压成标量后四次迹的重复代价。

[BandStripB.lean](../lean/BandStripB.lean) 的 `B33.bbandstrip_absorb`、`B33.bbandstrip_low`、`B33.bbandstrip_high`、`B33.bbandstrip_exponents`、`B33.bbandstrip_budget` 核验重复项乘积上界的标量步骤、两个层高比较、三种指数的合并与参数范围。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/BandStripB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
