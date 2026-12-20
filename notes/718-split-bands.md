# 两端可以使用不同的倒数系数

**第 718 轮，2026-12-20。** 对合并后的边 $`r\to x`$，把[第 717 轮](717-moving-bands.md)的标签改为

```math
 f_U(r,x)=a_U/r-b_U/x+c_U \pmod {m_*}.
```

各 $`a_U,b_U`$ 是模 $`m_*=qu`$ 的单位，第一列系数模 $`q`$ 两两不同，第二列也模 $`q`$ 两两不同。两列之间没有限制。$`c_U`$ 任意。按[第 716 轮](716-center-bands.md)的长度 $`D`$ 比较两层的整数代表，仍可让差或和避开指定区间。所需补充名单包括少数整个位置。

## 退化比值的方向

固定左端 $`r`$ 和两位置 $`U\ne V`$，同组差 $`|\delta|< D`$。写 $`t=\delta-c_U+c_V`$，则共用末端 $`x`$ 的碰撞满足

```math
 (a_U-tr)xz+(b_V-b_U)rz-a_Vrx\equiv0\pmod {m_*}.
```

若首项系数模 $`q`$ 非零，第 716 轮的二维逼近适用。若首项系数模 $`q`$ 为零，出现的短比为

```math
 z/x\equiv a_V/(b_V-b_U)\pmod q .
```

沿用上轮的既约高度 $`H_{UV}`$，无短解仍记为无穷。固定 $`U`$ 时右端可能在许多 $`V`$ 上相等。例如指定一个 $`U_0`$，令其他位置 $`a_V=b_V-b_{U_0}`$，模素数可使比值全为一。小模数分量可独立选成单位，剩下的 $`a_{U_0}`$ 也能补齐。故不能照用上轮对每个 $`U`$ 的单射。反过来，固定 $`V`$，给定非零比值就确定 $`b_U\bmod q`$，进而确定 $`U`$。

## 按位置和频率分两次筛选

设 $`P=NR_0,\ F_0=1+K\sqrt{D/q}`$，令

```math
 R=\max(1,F_0 K\epsilon^3).
```

固定 $`V`$，按有理高度作二倍分段，反向单射给

```math
 \sum_{U\ne V:\ H_{UV}\le R}1/H_{UV}\ll_\circ R .
```

因此满足下式的位置 $`U`$ 至多 $`O_\circ(R^2)`$ 个，

```math
 \sum_{V\ne U:\ H_{UV}\le R}1/H_{UV}>P/R .
```

将这些位置整体禁用，只需在任意一个频率层的每份名单中加入它们。以下证明 $`R^2b\ll_\circ1`$，其中 $`b`$ 始终为[第 706 轮](706-position-blocks.md)的组代价，和 $`b_U`$ 不同。

对其余 $`U`$，高于 $`R`$ 的部分直接按位置总数估，得 $`\sum_{V\ne U}1/H_{UV}\ll_\circ P/R`$。沿用上轮的 $`S(r,U)`$，每个 $`U,V`$ 仍只有 $`O_\circ(F_0)`$ 个退化端点。于是

```math
 \#\{r:S(r,U)>P\}\ll_\circ F_0 K\epsilon^2/R\le1/\epsilon .
```

右端频率的检验将两列对换并同时变号，再做一份同样的名单。全层抽取实现名单时，禁用位置的贡献恒为零。未禁用部分的抽后方差由上轮控制。同位置的差只看 $`a_U(1/r-1/z)`$，反向只看 $`b_U`$，同样适用。由[第 712 轮](712-quot-cycle.md)得所需筛选。

## 整组名单的尺度

记 $`x_0`$ 为素数尺度指数，$`j=(4\kappa-x_0-\ell)/3`$。由 $`D\ll_\circ\epsilon^{-2}B^{-j}`$，

```math
 R^2\ll_\circ 1+B^{2(3(p+0.10)-2\kappa)}
       +B^{4(p+0.10)-x_0-j}.
```

记后两个指数的最大值为 $`w`$。用[第 513 轮](513-shift-range.md)代入 $`r_0=d+\kappa-x_0`$ 和 $`b_0=2\ell+(x_0-d)/2-\kappa`$，有

```math
 w+0.30 < \min(r_0/2,r_0/2-b_0/2)
 =r_0/2-\beta\le r_0-\delta'-\beta .
```

两指数分别与两个上端比较，四个差都在参数 $`a,c,\gamma`$ 取零、$`s,t_0`$ 取上端、$`x_0,y`$ 取下端时最小。四个线性不等式也见下方核验。故 $`R^2 b\ll_\circ1`$。中心 $`w=2.6`$，整组名单允许指数 $`4`$。

两列各自互异的要求用在异位置的一次项与反向比值。下一步检验所有位置使用同一标签时，能否先合计带符号的位置权，再控制两侧方差。剩余循环平均上界仍待证。

[SplitBandsB.lean](../lean/SplitBandsB.lean) 的 `B33.bsplitbands_relation`、`B33.bsplitbands_reverse`、`B33.bsplitbands_heavy`、`B33.bsplitbands_window`、`B33.bsplitbands_center` 核验两端系数展开、反向确定性、重位置计数及全窗和中心指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SplitBandsB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
