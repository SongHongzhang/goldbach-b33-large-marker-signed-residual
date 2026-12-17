# 平移后可移出的方向差

**第 501 轮，2026-12-17。** 在[半圆取样](500-box-reverse.md)中固定整数 $`N`$，仍限同对正频率满盒、$`55.99\le s\le56`$ 和[第 486 轮](486-scalar-mean.md)的限制。记 $`H_0=\lfloor B^{64}\rfloor`$。以下两类差可以同时移出。

- 对角和任意 $`O(B^3)`$ 个差，可看过所有参数后再选，甚至允许每组三行与局部标量各选各的。
- 另外每个原组可预选 $`O(B^{13})`$ 个非零差，须独立于取样参数。同一原组所有三行和标量共用这个集合。

## 保留余差的符号

固定组和三行，省略标量下标。用上轮的 $`f(x)`$，记

```math
 C(\Delta)=\sum_{x\bmod q} f(x+\Delta) f(x),\qquad
 w_\Delta=1-|\Delta|/H_0\quad (|\Delta|< H_0).
```

令 $`S=\sum_x e_q(cx+d)f(x)`$。取平移 $`0,\ldots,H_0-1`$ 的平均，再对外层 $`x`$ 用柯西。展开平方，差为 $`\Delta`$ 的有 $`H_0-|\Delta|`$ 对，故

```math
 |S|^2\le\frac q{H_0}
 \sum_{|\Delta|< H_0}w_\Delta e_q(c\Delta)C(\Delta).
```

$`f`$ 仍依赖 $`c,d`$。删去上述两类差后，将右侧余和的实部取正部，开平方并乘 $`q^2/|D_L|`$，记所得量为 $`U_{ilr,\beta}`$。定义

```math
 R^\omega=\sup_{\beta,\ \Vert e\Vert_2^2=M}
 \sum_{i,l,r}|e_i e_r| U_{ilr,\beta}.
```

置零规则不变。则

```math
 \boxed{G(N)\ll B^{-5.11+o(1)}
 +\left(\frac{\mathrm{med}_\omega\,\mathbb E_g R^\omega}
 {M^3P^2}\right)^{1/4}.} \qquad (1)
```

这个充分条件放掉了三行之间的抵消。仍需将分子估到 $`O(B^{517-6s-\delta})`$，$`\delta>0`$。

## 先开方再平均

用[第 498 轮](498-dual-ratio.md)的方向重数 $`d_x`$、$`D=\sum d_x^2`$。设 $`A_x=d_xd_{ax+b}`$，同时有 $`0\le f(x)\le A_x`$。任意平移的相关至多 $`\sum A_x^2`$。由于公共整数参数在模 $`q`$ 下的联合密度比有常数上界，逐组有

```math
 \mathbb E_\omega\sum_x A_x^2\ll D^2/q .
```

临时选取的 $`J`$ 个差，连同补偿因子，开方后的代价在参数上平均至多 $`O(q\sqrt{qJ/H_0}\,D/\sqrt q)`$。这里取期望前的上界就与三行和标量无关。端点权的总代价为 $`n\Vert e\Vert_1^2\le n^2 M\ll M^3`$，其中 $`n`$ 是行数。此时才用 $`\mathbb E_g D\ll P B^{o(1)}`$。除以 $`M^3P^2`$，得到

```math
 \ll B^{o(1)}\frac QP\sqrt{J/H_0}
 \ll B^{-20.46+o(1)}\qquad(J\ll B^3).
```

## 预选的非零差

对 $`\Delta\ne0`$，先用均匀模参数下两个不同输入的像独立，再按非负性换回公共参数。保留组中列数 $`m\ll P`$，故

```math
 \mathbb E_\omega\sum_x A_x A_{x+\Delta}
 \ll (m/q)^2\sum_x d_xd_{x+\Delta}
 \le (m/q)^2D .
```

因此这部分 $`J`$ 个差的归一化代价至多

```math
 \ll B^{o(1)}\sqrt{QJ/(H_0P)}
 \ll B^{-20.48+o(1)}\qquad(J\ll B^{13}).
```

两类分别取 $`J\le B^{4-\varepsilon}`$ 和 $`J\le B^{14-\varepsilon}`$，仍都比 $`B^{-4(2s-107)}`$ 多省至少 $`\varepsilon/2`$ 个指数单位，另计 $`o(1)`$。此时 (1) 的确定项要按实际余量调整。

最后，把上轮 $`\mathbb E_g W`$ 与 $`\mathbb E_g T^\omega`$ 的绝对偏差与两项移出代价相加，得非负随机量 $`Z`$，满足

```math
 \mathbb E_g W\le\mathbb E_g R^\omega+Z,\qquad
 \mathbb E_\omega Z\ll M^3P^2B^{-20.46+o(1)} .
```

在 $`\mathbb E_g R^\omega`$ 不超过其中位数的事件上平均，误差至多放大两倍。由第 486 轮得 (1)。这里没有把两个中位数相加。

下一步将方向差乘以两分母，记录相差多少个模数，检验可移出的整数进位。

[ShiftTriangleB.lean](../lean/ShiftTriangleB.lean) 的 `B33.bstqz_corr`、`B33.bstqz_phase`、`B33.bstqz_diag`、`B33.bstqz_pair`、`B33.bstqz_ranges` 核验有限群上相关的平方和界、相位相消、两类归一化及指数余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ShiftTriangleB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
