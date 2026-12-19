# 高重数列对的公共因子与最大次数

**第 687 轮，2026-12-20。** [第 686 轮](686-joint-cuts.md)用每个乘积余类内的大块总数估计算子范数。现在改估一行最多连接多少行。要让高重数迫使第二频率有大公因子，须先限制频率的绝对值。

## 结果

沿用上轮记号。令

```math
 \delta_2=\min\left(\frac{r_0}2,\frac{r_0-2b_0}4,
                     \frac A3,\frac{A-b_0}4\right),
 \qquad \delta_*=\max(\delta,\delta_2).
```

则上轮相位矩阵满足

```math
 \boxed{\mathcal A\lambda_z\ll_\circ R_0 M B^{-\delta_*},
             \qquad \delta_*>1.199.} \qquad (1)
```

中心有 $`\delta_2=2`$，保留上轮的 $`\delta=2.5`$。举例固定 $`x=85,y=11,t_0=112,a=c=\gamma=0`$，取 $`s=53.4`$。这时 $`c_0=0.10>0`$，$`r_0=6,A=5.2,b_0=0.3`$。原节省指数为 $`4.6/6`$，新指数为 $`1.225`$。实际核加权投影条件中的 $`\delta`$ 可同步换成 $`\delta_*`$，还没有证明该条件。

## 用乘积表示数控制次数

在 $`G_z`$ 中按 $`W\le |w|<2W`$ 分段，分别取算子范数后相加。仍按整数乘积表示着色，再移出 $`E_h>FM`$ 的行。以 $`C_{q,W}(h,l)`$ 计同段两列 $`w,w'`$ 给出

```math
 q\mid h^2w-l^2w',\qquad h^2 w\ne l^2w'.
```

同段的所有列对给出同一有理比值。确实，模素数相等后交叉乘积的差小于素数。写成互素有符号整数对 $`(a,b)`$ 乘一个非零整数，固定 $`a>0`$，则

```math
 C_{q,W}(h,l)\ll W/\max(|a|,|b|).
```

因此若 $`C_{q,W}(h,l)>U`$，实际命中的列对必有 $`d=(w,w')\gg U`$。若直接用整盒重数，在靠近零的列上不能这样推断。

对固定 $`z`$ 的一个位置 $`(h,w)`$，可能的 $`d`$ 都是 $`|w|`$ 的约数。每个邻点满足 $`l^2(w'/d)=z/d\bmod q`$。记

```math
 N_d(z)=\#\{(l,v):l^2v=z/d\bmod q,\quad 0 < |v|\le 2W/d\},
```

其中行放宽到完整有符号区间。于是大重数关系的最大次数 $`D_z`$ 至多为 $`O_\circ(\max_{d\gg U}N_d(z))`$，只用 $`d\le2W`$，空集取零。由[第 620 轮](620-fibre-windows.md)的固定区间方差，取主特征与二次特征之和 $`M_d(z)`$，逐素数有

```math
 |M_d(z)|\ll_\circ HW/(dQ),\qquad
 \sum_{z\ne0}|N_d(z)-M_d(z)|^2\ll_\circ HW/d.
```

这里 $`d`$ 在模素数下是单位，故替换余类不改变平方和。最大离差的平方用全部离差平方和估计，对 $`d`$ 只付调和和。因此

```math
 \left(Q^{-1}\sum_{z\ne0}D_z^2\right)^{1/2}
 \ll_\circ \frac{HW}{QU}+\sqrt{HW/Q}
 \ll_\circ R_0/U+\sqrt{R_0}. \qquad (2)
```

## 两种估计的合并

大重数块各自的算子范数至多 $`O_\circ(FM)`$。对单位向量的各行块长度 $`a_h`$，在这条对称关系上合计 $`a_h a_l`$ 至多 $`D_z\sum_h a_h^2`$。用 (2) 即可。小重数部分在每段内仍可用上轮式 (2)，对数段在范数外合计。加回行内与高值成本，得到

```math
 \frac{\mathcal A\lambda_z}{R_0 M}
 \ll_\circ \frac{F}{\sqrt{R_0}}+\frac{B^{b_0}}F
             +\sqrt{U B^{-A}}+\frac{F}{U}.
```

取 $`F=B^{\max(0,\delta_2+b_0)},\ U=FB^{\delta_2}`$。四项分别省下 $`B^{\delta_2}`$。代入[第 513 轮](513-shift-range.md)及 $`c_0>2\gamma`$，得到 $`r_0>2.398,\ r_0-2b_0>4.796,\ A>3.597,\ A-b_0>4.796`$。最后与上轮对同一完整相位矩阵的估计取小，得 (1)。

下一步在实际原和中先按乘积余类开根，用 (1) 在根号外合计。检验能否把算子范数从每个余类的核投影质量中分离，只保留对素数的依赖。

[RatioEnergyB.lean](../lean/RatioEnergyB.lean) 的 `B33.bratioenergy_divisor`、`B33.bratioenergy_cluster`、`B33.bratioenergy_edge`、`B33.bratioenergy_window`、`B33.bratioenergy_balance` 核验公因子缩放与整除、有限对称关系的次数估计、全窗指数和参数平衡。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RatioEnergyB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
