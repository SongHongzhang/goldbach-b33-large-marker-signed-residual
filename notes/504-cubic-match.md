# 三次匹配后按取样结果挑选差值

**第 504 轮，2026-12-17。** 在[第 500 轮](500-box-reverse.md)的半圆取样中，保持第一方向 $`x`$，把第二方向换成

```math
 y(x)=a_0+a_1x+a_2x^2+a_3x^3\pmod q .
```

仍以 $`cx+d`$ 检查半圆。六个整数沿用原公共区间，独立均匀。限同对正频率满盒及 $`55.99\le s\le56`$。以下直接从[第 486 轮](486-scalar-mean.md)的限制出发，不要求先去掉整数商。

## 先合并三行

在每组内固定局部标量 $`\beta`$ 和端点权 $`\Vert e\Vert_2^2=M`$。用半圆计数 $`f`$ 定义

```math
 F(x)=\sum_{i,l,r}\overline{e_i} e_r f_{ilr,\beta}(x),\qquad
 A_x=d_xd_{y(x)},\qquad |F(x)|\ll M^3 A_x .
```

这里 $`d_x`$ 为[第 498 轮](498-dual-ratio.md)的方向重数。最后一步由行数 $`n\ll M`$ 与 $`n\Vert e\Vert_1^2\le n^2 M`$ 得到。用 $`H=\lfloor B^{64}\rfloor`$ 或 $`H=q`$，置

```math
 w_\Delta=H^{-1}\#\{0\le i,j< H:i-j\equiv\Delta\bmod q\}.
```

对每组与每份权可看过所有参数后任选至多 $`J`$ 个非零差，记为 $`\mathcal D`$。设

```math
 V^\omega=\sup_{\beta,e}\frac{q^2}{|D_L|}
 \left[\Re\frac qH\sum_{\Delta\notin\mathcal D\cup\{0\}}
 w_\Delta e_q(c\Delta)\sum_x F(x+\Delta)\overline{F(x)}
 \right]_+^{1/2}.
```

正部在实部之后取。未保留组按原规则置零。则

```math
 G(N)\ll B^{-5.11+o(1)}
 +\left(\frac{\mathrm{med}_\omega\,\mathbb E_g V^\omega}{M^3P^2}\right)^{1/4}
 \qquad (1)
```

在下列范围内成立。

- 短平移 $`H=\lfloor B^{64}\rfloor`$ 取 $`J\ll B^6`$。[第 503 轮](503-clean-shift.md)的较大数量要求预选。本轮估计未将其全部转成取样后任选。
- 全周期 $`H=q`$ 取 $`J\ll B^{34}`$。这时每个 $`w_\Delta=1`$，删项前方括号内恰为 $`|\sum_x e_q(cx+d)F(x)|^2`$。没有在三行之间取绝对值，也没有平移柯西的损失。

## 相关中的取样波动

先用模 $`q`$ 均匀系数。四个不同输入的像独立均匀，因为次数不超过三的多项式可在四点唯一插值。特别有两点独立，所以第 500 轮取样误差证明仍适用。换回公共整数时，对非负量的损失至多为 $`2^6`$。

记 $`D=\sum d_x^2`$，$`m=\sum d_x\ll P`$，对 $`\Delta\ne0`$ 写

```math
 C_\Delta=\sum_x d_x d_{x+\Delta},\qquad
 Z_\Delta=\sum_x A_x A_{x+\Delta}-(m/q)^2 C_\Delta .
```

每对 $`(x,x+\Delta)`$ 上的 $`d_{y(x)}d_{y(x+\Delta)}`$ 均值为 $`(m/q)^2`$，二次矩为 $`(D/q)^2`$。两对若不共用输入，协方差为零。与一对有公共输入的起点只有 $`x,x+\Delta,x-\Delta`$。对其协方差用柯西，权乘积用两平方平均，得到

```math
 \mathbb E |Z_\Delta|^2\le 3(D/q)^2\sum_x d_x^2d_{x+\Delta}^2,\qquad
 \mathbb E\sum_{\Delta\ne0}|Z_\Delta|^2\ll D^4/q^2 .
```

第二式换回公共参数也成立。即使事后挑选，仍有

```math
 \sum_{\Delta\in\mathcal D}|Z_\Delta|
 \le \sqrt J\left(\sum_{\Delta\ne0}|Z_\Delta|^2\right)^{1/2}.
```

此上界同时适用于所有标量与端点权。对角另用 $`\mathbb E\sum_x A_x^2\ll D^2/q`$。均值部分用 $`C_\Delta\le D`$，无须知道如何挑选。

## 两项预算

按[第 501 轮](501-shift-triangle.md)的平移计算，这次直接平移 $`e_q(cx+d)F(x)`$。用上面的非负上界移出所选差。先逐组对参数开方平均，最后才用 $`\mathbb E_g D\ll P B^{o(1)}`$，得到归一化代价

```math
 \ll B^{o(1)}
 \left(\sqrt{\frac{QJ}{HP}}+
 \frac QP\frac{1+J^{1/4}}{\sqrt H}\right). \qquad (2)
```

式中全周期可用 $`Q`$ 代替 $`H`$。两项分别来自未取样的方向相关和取样波动连同对角。短平移取六次方时，波动项至多 $`B^{-20.46+o(1)}`$。全周期取三十四次方时，第一项至多 $`B^{-20.48+o(1)}`$。与第 500 轮误差合并后，沿用第 501 轮的中位数比较，便得 (1)。若只要求严格省过 $`4(2s-107)`$，两种长度分别可取 $`J\le B^{8-\varepsilon}, B^{35-\varepsilon}`$，相应调整 (1) 的确定项。

在全周期中，若每组所选差还满足 $`\sum_{\Delta\in\mathcal D}C_\Delta\ll B^{44}P^2/q`$，则可选 $`J\ll B^{44}`$ 个。均值项于是降为 $`O(\sqrt{B^{44}/Q})`$，波动项至多 $`B^{-21.46+o(1)}`$。缺口正是能否控制被挑中的未取样方向相关。

下一步试用独立的三次多项式给第一方向编号。要核对不同方向得到同一编号的代价，以及还能保留哪些整数差的信息。

[CubicMatchB.lean](../lean/CubicMatchB.lean) 的 `B33.bcrmx_interp`、`B33.bcrmx_overlap`、`B33.bcrmx_variance`、`B33.bcrmx_square`、`B33.bcrmx_ranges` 核验四点插值基、重叠的三种起点、方差放缩、平方归一及两种平移的指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/CubicMatchB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
