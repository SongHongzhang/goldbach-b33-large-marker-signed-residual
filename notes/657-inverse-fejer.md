# 费耶尔权在行倒数坐标上的变换

**第 657 轮，2026-12-19。** 在[第 656 轮](656-eight-fejer.md)中取 $`\alpha=b/g\bmod q`$，$`y=\alpha/h`$。除特别说明外，以下运算在奇素域中。把该轮 $`S_q`$ 的内层带符号和记为 $`A(y)`$，即每个整数乘积 $`m`$ 给出一个因子 $`\mathcal K_q(y^2/m)`$，每项共十六个因子。沿用同样公式延伸到零。写

```math
 A(y)=\sum_s G(s)e_q(sy),\qquad
 \Psi(y)={\bf1}_{y\ne0}\Phi(\alpha/y),\qquad
 T(s)=\sum_y\Psi(y)e_q(sy).
```

在零处规定 $`\Psi(0)=0`$。每个素数可任选关于取负封闭的非零频率集 $`E`$，满足 $`\sum_{s\in E}|T(s)|\le q`$。以下单侧上界足以推出上轮同一局部结论，

```math
 \boxed{\mathbb E_q\left((2q-R)G(0)+
 \sum_{s\ne0,\ s\notin E}T(s)G(s)\right)\ll_\circ QK^6.} \qquad (1)
```

这是一个待证条件。特别地，可指定至多 $`B^{39.49}`$ 个非零频率，再连同相反数一起移出。零频没有删去。

## 十六个二次特征的卷积

令 $`\eta`$ 为二次特征，零处取零。对每个乘积 $`m`$ 置 $`t=1/m`$。有

```math
 \mathcal K_q(t y^2)=q^{-1/2}\sum_z \eta(z^2-4t)e_q(zy).
```

当 $`y\ne0`$ 时，在二阶和中把变量换成 $`yx`$，按 $`z=x+t/x`$ 求和。方程 $`x^2-zx+t=0`$ 的根数是 $`1+\eta(z^2-4t)`$，没有零根，常数一的贡献消失。对全部 $`z`$ 数原像也得 $`\sum_z\eta(z^2-4t)=-1`$，所以等式在零点仍成立。由此，$`G(s)`$ 的每一项为

```math
 \frac{1}{q^8 n(k/k')^3}
 \sum_{z_1+\cdots+z_{16}=s}\prod_{i=1}^{16}\eta(z_i^2-4/m_i),
```

再按上轮原有的分离条件求和。尤其 $`\sum_s G(s)=A(0)\ll_\circ K^{10}/q^8`$。这个有符号总和小不能推出 $`G(0)`$ 小。

## 费耶尔核的两项常数

记 $`\rho_a=1-|a|/R`$。当 $`s=0`$ 时，非零行遍历一次，得到 $`T(0)=q-R`$。当 $`s\ne0`$ 时，展开 $`\Phi`$，频率 $`a=0`$ 贡献负一。其余以 $`sy`$ 为新变量得到

```math
 T(s)=-1+\sqrt q\sum_{0 < |a| < R}\rho_a\mathcal K_q(a\alpha s).
```

因此 $`T`$ 为实偶函数，原 $`S_q=\sum_s T(s)G(s)`$。用二阶和逐点界 $`|\mathcal K_q|\le2`$，得 $`|T(s)|\le1+2(R-1)\sqrt q`$。由 $`39.49+3+x/2 < x`$ 即得所述可指定个数。另由帕塞瓦尔，

```math
 \sum_{s\ne0}|T(s)|^2
 =q^2\left(\frac{2R^2+1}{3R}-1\right)-qR^2+2qR-R^2 .
```

确实 $`2R < q`$，三角权无折叠，$`\sum_a\rho_a^2=(2R^2+1)/(3R)`$。从 $`q\sum_h\Phi(h)^2`$ 中先扣 $`qR^2`$，再扣 $`(q-R)^2`$。因此其余频率的平方和开根仍为 $`q\sqrt R`$ 量级。单独用 $`|A|\ll_\circ K^{10}`$，对 $`G`$ 和 $`T`$ 用柯西，只给出 $`O_\circ(q\sqrt R K^{10})`$ 的估计，中心比目标多出 $`B^{161.5}`$。

## 在行上补一个常数

设

```math
 P(y)=q^{-1}\sum_{s\in E}T(s)e_q(-sy),\qquad
 \Psi_*(y)=\Psi(y)+1-P(y).
```

由实偶性和所选总量，$`P`$ 实值且 $`|P|\le1`$，故 $`\Psi\le\Psi_*\le\Psi+2`$。于是 $`\sum_y\Psi_*(y)A(y)`$ 就是 (1) 括号内的量。零处新添的贡献为非负，因为十六个因子在该点均为负。对非零行，$`\Psi_*`$ 仍给每个实际行至少 $`R/4`$ 的权，总和至多 $`3q`$，最大值至多 $`R+2`$。上轮控制 $`W^4`$ 和从 $`C^8`$ 缩回实际行的论证只用这三条性质及非负性。因此 (1) 足够。这里没有直接用较大的权去放大带符号的 $`A`$。

在 $`q=7,11,17,23,41,59,83,101`$ 上，取 $`R=\min(8,(q-1)/2)`$。遍历每个非零参数和所有频率，共 22898 组，同时核对单因子变换与 $`T`$ 的公式，最大浮点偏差小于 $`8\cdot10^{-14}`$。有限校验不估计卷积。

下一步增加加法频率长度，把十六个因子减为四个，检查能否先消去完整行的零加法频率。

[InvFejerB.lean](../lean/InvFejerB.lean) 的 `B33.binvfejer_conic`、`B33.binvfejer_root`、`B33.binvfejer_scale`、`B33.binvfejer_energy`、`B33.binvfejer_floor`、`B33.binvfejer_gap` 核验二次判别式、原像方程、非零频率换元、平方和常数、删频后的权界及指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/InvFejerB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
