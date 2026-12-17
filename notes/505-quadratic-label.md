# 二次编号后的差值与原方向差

**第 505 轮，2026-12-17。** 继续[第 504 轮](504-cubic-match.md)的同对正频率满盒、$`55.99\le s\le56`$。要让差值可以事后选，只需对第一方向作二次编号，第二方向仍可用仿射匹配。即使编号不单射，两种差合起来仍能找回原方向。

## 两种差

第一方向为 $`x`$，第二方向为 $`y(x)=\alpha x+\beta_0`$。在[第 500 轮](500-box-reverse.md)的半圆检验与指数中同时使用

```math
 \phi(x)=a x^2+b x,\qquad z(x)=c\phi(x)+d .
```

六个独立公共整数中，$`a,c`$ 取自 $`[1,\lceil Q\rceil)`$，其余取自 $`[0,\lceil2Q\rceil)`$，都均匀。于是所有组都有 $`ac\ne0\bmod q`$。固定非零 $`c`$ 和 $`a`$，在模 $`q`$ 均匀的 $`b,d`$ 下，两不同输入的 $`z`$ 独立均匀。因而第 500 轮的取样误差界照用。以下从模参数换回公共整数时只对非负量作常数倍放缩。

仍在每个原方向先合并三行，记为上轮的 $`F(x)`$。现在令

```math
 \widetilde F(r)=\sum_{\phi(x)=r}F(x).
```

上轮 $`V^\omega`$ 中以 $`\widetilde F`$ 替换 $`F`$，相关变量改为编号差 $`\delta`$，其余归一化不变。**允许看过所有参数后**，对每组、每份局部标量和权任选至多 $`J`$ 个非零编号差并移出，另移出零差。下列两种情形都有

```math
 G(N)\ll B^{-5.12+o(1)}
 +\left(\frac{\mathrm{med}_\omega\,\mathbb E_g V^\omega}{M^3P^2}\right)^{1/4}.
 \qquad (1)
```

- $`H=\lfloor B^{64}\rfloor`$，$`J\ll B^{23}`$。
- $`H=q`$，$`J\ll B^{44}`$。

只要求严格省过 $`4(2s-107)`$ 时，分别可取 $`B^{24-\varepsilon}`$ 和 $`B^{45-\varepsilon}`$，相应调整确定项。这里挑选的是编号差。对原方向 $`x,x'`$，若 $`\Delta=x'-x\ne0`$，则

```math
 \delta=\Delta(a(x+x')+b),\qquad
 x=\frac12\left(\frac{\delta/\Delta-b}{a}-\Delta\right),
 \qquad x'=x+\Delta . \qquad (2)
```

给定两种差就能核对原有理表示及[第 502 轮](502-lift-carry.md)的整数提升。但编号差短不保证原差短，(1) 没有附加该轮的删项。

## 非零差的精确方差

固定仿射匹配，取 $`A_x=d_xd_{y(x)}`$，$`L_1=\sum A_x`$，$`L_2=\sum A_x^2`$。有 $`|F(x)|\ll M^3 A_x`$。先让 $`a,b`$ 在整个模域上独立均匀。定义

```math
 Z_\delta=\sum_{x\ne x'} A_x A_{x'}\mathbf1_{\phi(x')-\phi(x)=\delta},
 \qquad
 W_s=\sum_{x+x'=s,\ x\ne x'} A_x A_{x'} .
```

每个差的均值为 $`\mu=(L_1^2-L_2)/q`$。若 $`\delta\ne0`$，则

```math
 \mathrm{Var}(Z_\delta)=
 \frac1q\sum_{x\ne x'} A_x^2 A_{x'}^2-\frac1{q^2}\sum_s W_s^2
 \le L_2^2/q . \qquad (3)
```

事实上，按坐标和 $`s`$ 分组。不同组只用到两个不同输入的仿射像 $`as+b`$，因而两两独立。同组中，指定非零差后 $`\Delta(as+b)=\delta`$ 至多允许一个 $`\Delta`$，和与差唯一确定有序对。故该组二次矩只含对角，扣去均值平方即得 (3)。编号差为零时不能如此算，用均值即可。

## 取过上确界仍可使用

设 $`\mathcal D`$ 为选出的非零差，只计 $`w_\delta>0`$ 的部分，共有至多 $`2H`$ 个候选。逐次取样都有

```math
 L_2+Z_0+\sum_{\delta\in\mathcal D}Z_\delta
 \le L_2+Z_0+J\mu+
 \sqrt J\left(\sum_{\delta\ne0,\ w_\delta>0}(Z_\delta-\mu)^2\right)^{1/2}.
```

这同时控制全部三行、标量和端点权所需的非负代价。对编号参数取平均，右侧至多为常数乘

```math
 L_2+(1+J)L_1^2/q+\sqrt{JH/q}\,L_2 .
```

此处已可将 $`a`$ 限回公共区间，$`\mu`$ 仍取原模均值。先开方，再对仿射匹配用 $`\mathbb E L_1\ll m^2/q`$ 和 $`\mathbb E L_2\ll D^2/q`$，其中 $`m=\sum d_x\ll P`$，$`D=\sum d_x^2`$。最后按原组平均 $`D`$，用上轮的 $`q\sqrt{q/H}/P^2`$ 归一化，得到

```math
 \ll B^{o(1)}
 \left(\sqrt{\frac{1+J}{H}}+
 \frac Q{P\sqrt H}\left(1+(JH/Q)^{1/4}\right)\right).
```

在 (1) 的两个范围，第一项至多 $`O(B^{-20.5})`$，第二项至多 $`O(B^{-21.21})`$。合并取样误差并用[第 501 轮](501-shift-triangle.md)的中位数比较即得 (1)。剩余相关仍要求带符号估计。

对 $`q=5,7,11,13,17,19`$，取 $`A_x`$ 为最小非负代表 $`x`$ 下 $`x^2+3x+1`$ 除以五的余数。遍历全部模参数 $`a,b`$，以整数核对所有差的均值和非零差的 (3)，并在 $`a\ne0`$ 时逐对核对 (2)，全部相等。只检验有限等式。

下一步检查能否利用半圆权的傅里叶系数，在不改变主谐波的前提下只保留少数编号差并给它们补权。

[QuadraticLabelB.lean](../lean/QuadraticLabelB.lean) 的 `B33.bqlyz_diff`、`B33.bqlyz_recover`、`B33.bqlyz_parallel`、`B33.bqlyz_intersect`、`B33.bqlyz_variance`、`B33.bqlyz_ranges` 核验二次差因式分解、方向恢复、同一坐标和的互斥、不同坐标和的交点、方差及指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/QuadraticLabelB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
