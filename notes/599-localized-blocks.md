# 在两步路径的完整中点上只看两段短弧

**第 599 轮，2026-12-17。** 用[第 598 轮](598-full-phase.md)的加号相位，化为圈上的点 $`t_z(i)=\theta_z(i)/M_z`$，标签 $`i=(k,\rho)`$。仍取实际局部平均。用 $`\|t\|_{\mathbb T}`$ 表示到最近整数的距离。令

```math
 J=B^{14.8},\qquad W(t)=J(1-J\|t\|_{\mathbb T})_+.
```

展开 $`Y^2`$。中点 $`z`$ 处两条边的标签为 $`i,j`$，差为 $`d=t_z(i)-t_z(j)`$。将每项乘 $`W(2d)`$，再按以下规则保留，所得矩阵记为 $`P`$。

- 首尾行绝对值不同。
- 完整相位差避开至多 $`B^{1.8}`$ 个指定值，逐中点任取。

只剩零与半圈附近各半径 $`1/(2J)`$ 的弧，仍使用原字符。对[第 554 轮](554-shared-row.md)经整边删减后的局部目标，只须估计右端第一项：

```math
 \boxed{\langle\|Y\|_{\rm op}\rangle
 \ll_\circ \langle\|P\|_{\rm op}^{1/2}\rangle+U B^{-0.04}.} \qquad (1)
```

本篇未再要求两列标签各自互异。若不排除首尾同行，峰高还可取 $`B^{16}`$，此时指定值表取 $`B^{0.6}`$。

## 必须先用整个平方

$`W`$ 是长度 $`1/J`$ 的区间指示函数与其反射的卷积乘以 $`J^2`$。其傅里叶系数满足

```math
 \tau_0=1,\quad \tau_r=\left(\frac{J\sin(\pi r/J)}{\pi r}\right)^2\quad(r\ne0),
 \qquad\sum_r\tau_r=J .
```

令 $`Y^{(r)}`$ 在每个输出位置 $`z`$ 上把第 $`i`$ 项乘以 $`e(2r t_z(i))`$，其中 $`e(t)=\exp(2\pi i t)`$。未删路径的加权和为

```math
 T=\sum_{r\in\mathbb Z}\tau_r (Y^{(r)})^*Y^{(r)}\succeq Y^2 .
```

这里用到 $`Y`$ 厄米与 $`\tau_r\ge0`$，允许各中点的模数不同，未在偶模数上除以二。输出端原显式字符取共轭，故变成其原来指数的 $`1-2r`$ 倍。只改输出端的两个显式字符。每个 $`z`$ 至多有 $`O_\circ(K^2)`$ 个标签，由柯西，$`\|Y^{(r)}\|_{\rm op}^2\ll_\circ K^2\|S\|_{\rm op}`$，$`S`$ 取[第 596 轮](596-joint-square.md)的联合平方和。故 $`|r|>B^{200}`$ 的尾部总系数为 $`O(J^2B^{-200})`$，由该轮界足够。

## 调制后的输出端

令 $`D_h=\sum_l C_{hl}^2`$，$`C`$ 只计保留整边。沿用[第 576 轮](576-scaled-cycles.md)的归一化前的权 $`x_h`$ 与[第 596 轮](596-joint-square.md)的 $`A`$。以 $`x_l^{(r)}`$ 记输出端用调制后的第一列构造的同类权。对于上述截点内每个固定整数 $`r`$，

```math
 \left\langle\sum_l (x_l^{(r)})^6\right\rangle\ll_\circ H,\qquad
 \|(Y^{(r)})_{lh}\|_{\rm op}^2
 \ll_\circ A C_{hl}^2 x_h x_l^{(r)}/(p_h p_l). \qquad (2)
```

第一式重用[第 563 轮](563-two-divisors.md)的第一列六次矩。在完整频率求和时把 $`1-2r`$ 留在字符系数里，频率本身仍是未放大的分数差。正交后，有理差为零的计数不变，非零时素数和两个小分母都整除原非零分子乘 $`1-2r`$。这是非零的多项式大小整数，约数界一致。不要求该奇数在每个模数下可逆。第二式按每个列对用两个端点的 Gram 阵，第二列变化仍为对角乘子，再合计列对。

## 一个公共权

写 $`y_l=J^{-1}\sum_{|r|\le B^{200}}\tau_r x_l^{(r)}`$，有 $`\langle\sum y_l^6\rangle\ll_\circ H`$。令 $`G_1=(H^{-1}\sum y_l^6)^{1/6}`$，$`V=\sum_h x_h D_h`$。给已有的行权再加上

```math
 y_h/G_1+H x_h D_h/V .
```

零分母略去。总权逐素数仍为 $`O_\circ(H)`$。在固定输入行上，用 (2) 合计输出块和调制，得到截断后的 $`T`$ 的每个主行块范数至多

```math
 O_\circ(J A G_1 V/H).
```

正负两行合在一起至多再付常数。由第 576 轮的 $`D_h`$ 一、二矩，按 $`x_h^6,D_h,D_h^2`$ 用 $`1/6,2/3,1/6`$ 三个幂，得

```math
 \langle V\rangle\ll_\circ W_0 B^{e_0/6},\quad
 e_0=\max(0,x-3d_0/2,x+11.4-d_0-\kappa),
 \qquad d_0=\log_B H .
```

行块范数开根再平均，对 $`G_1^{1/2}, V^{1/2}`$ 用赫尔德。因

```math
 \frac{A W_0 B^{e_0/6}}{H U^2}
 \ll B^{x+2p-d_0-2\kappa+\max(-10\ell/3,-(d_0+2\ell)/3)+e_0/6}
 < B^{-14.88}
```

在指数上有严格余量，乘 $`J`$ 后仍足够。最后用上轮式 (1) 控制命中指定值的项，插入相位差矩阵的两侧绝对行列和至多 $`J B^{1.8}`$。取首尾异行至多将其范数加倍。这证明 (1)。

若将每次调制分别估计，行块预算限制了峰高。下一步尝试先把调制频率合并成一个更大的输出端矩阵。

[ArcBlockB.lean](../lean/ArcBlockB.lean) 的 `B33.barcblock_peak`、`B33.barcblock_sign`、`B33.barcblock_scale`、`B33.barcblock_mix`、`B33.barcblock_window` 核验峰值比较、奇数非零、行权缩放、平均幂次与调制预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ArcBlockB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
