# 中心代表之差的短区间

**第 716 轮，2026-12-20。** 在[第 715 轮](715-shared-center.md)的标签上取整数代表。可让两个不同层的代表之差或和避开任意预定的整数区间。记 $`m_*=qu`$，令

```math
 X=(K^4/m_*)^{1/3},\qquad
 1\le D\ll_\circ \min\{\epsilon^{-1},\epsilon^{-2}/X\}.
```

区间长度为 $`D`$，可同时作固定次筛选。中心 $`X=B^{64/3}`$，长度指数可取 $`67/15`$。对实际的 $`s`$，代表就是[第 707 轮](707-smooth-lift.md)的中心代表。一般标签取模 $`m_*`$ 的标准代表或中心代表。

## 先处理退化值

照[第 714 轮](714-quot-bands.md)的二进展开，每层要估计的组都落在长度 $`D`$ 的区间里。不同层之间比较的区间可以有任意偏移，但同层方差中只出现 $`|\delta|< D`$ 的差。位置 $`U`$ 在两个相邻频率层预先禁用满足

```math
 \lambda_U/r\equiv\delta\pmod q,\qquad |\delta|< D
```

的频率 $`r`$。每个整数 $`\delta`$ 至多给出一个短频率，因此可用[第 706 轮](706-position-blocks.md)的位置名单。命中时抽取权与名单权之积为零。反向取负也已包括。各组内仍可附加绝对值有界的权。

固定左端 $`r`$，同一组两条边 $`r\to x,z\to x`$ 来自位置 $`U,V`$。写 $`\lambda=\lambda_U,\ \mu=\lambda_V`$。标签作差，得到

```math
 (\lambda-\delta r)xz+(\mu-\lambda)rz-\mu r x\equiv0\pmod {m_*}.
```

当 $`U\ne V`$ 时三个系数均模 $`q`$ 非零，最后一个是模 $`m_*`$ 单位。

## 长短不同的两个抽屉边长

除以末项系数后写成 $`\alpha xz+\beta z+x\equiv0\bmod m_*`$。取

```math
 T_1=\lceil K^2/X\rceil,\qquad T_2=\lceil K/X\rceil .
```

将 $`j(\alpha,\beta)\bmod m_*`$ 的代表放进两方向分别等分为 $`T_1,T_2`$ 的矩形网格，$`0\le j\le T_1T_2`$。同格两点相减，有

```math
 1\le c\le T_1T_2,\qquad
 a\equiv c\alpha,\quad b_1\equiv c\beta\pmod {m_*},
 \qquad |a|\le m_*/T_1,\quad |b_1|\le m_*/T_2.
```

因 $`K < m_*`$，两个取整只损常数。$`T_1T_2`$ 的指数为 $`(\kappa+2(x_0+\ell))/3 < x_0`$，这里用 $`x_0`$ 表示素数的尺度指数，故 $`a,b_1,c`$ 全部模 $`q`$ 非零。于是

```math
 a x z+b_1 z+c x=m_*j',\qquad
 |j'|\ll_\circ K^2/T_1+K/T_2+KT_1T_2/m_*\ll X
```

（最后的尺度比较允许同样的任意小幂）。用

```math
 (a x+b_1)(a z+c)=a m_*j'+b_1 c
```

计数。右端模 $`q`$ 非零，一个有符号因子确定两频率，故每个 $`\delta`$ 至多 $`O_\circ(X)`$ 对。固定任一频率，另一个至多一种，因为原式未清分母时是两个倒数的线性式，两个系数均模 $`q`$ 非零。

将差合在一起，总数乘 $`\epsilon^2`$ 至多 $`O_\circ(DX\epsilon^2)`$，固定一端后的数目乘 $`\epsilon`$ 至多 $`O_\circ(D\epsilon)`$。按[第 713 轮](713-quot-links.md)的逐坐标矩估计，抽后对数的各固定阶均值开根均至多任意小幂。故第 715 轮的异位置证明继续成立。即使模数 $`u`$ 与第一项系数有公因子，也只需除以末项系数。

## 同位置

若 $`U=V`$，同组要求 $`\lambda_U(1/r-1/z)\equiv\delta\bmod m_*`$，不再涉及 $`x`$。固定 $`r,U`$ 后，至多 $`O(D)`$ 个 $`z`$，抽中数的最大值受控，因为 $`D\epsilon\ll_\circ1`$。对每个这样的 $`z`$，按[第 712 轮](712-quot-cycle.md)式 (2) 之前的单位置估计和柯西，

```math
 \sum_x D'_x |A_U(r,x)A_U(z,x)|
 \ll_\circ b\sqrt{d_U(r)d_U(z)}
 \ll_\circ b\epsilon/P,\qquad P=NR_0 .
```

此处和下式均按任意固定阶均值开根估计，并可对多项式个坐标取最大值。抽中位置数尺度为 $`Pb`$，每个位置权的平方至多 $`O_\circ(b^{-2})`$，两端平方根权乘积至多 $`O_\circ(\epsilon^{-1})`$。所以同位置的绝对行和尺度为

```math
 (Pb)b^{-2}\epsilon^{-1}(b\epsilon/P)=1 .
```

反向两侧同理。由第 712 轮的符号估计完成筛选。带权循环上界仍待证。下一步检验各个位置能否独立选择平移，这会使方差中两位置之间出现不再共用的偏移。

[CenterBandsB.lean](../lean/CenterBandsB.lean) 的 `B33.bcenterbands_shift`、`B33.bcenterbands_hyperbola`、`B33.bcenterbands_nonzero`、`B33.bcenterbands_box`、`B33.bcenterbands_window`、`B33.bcenterbands_scale` 核验相位差的展开、双曲线分解及非零性、逼近尺度、全窗及中心余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/CenterBandsB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
