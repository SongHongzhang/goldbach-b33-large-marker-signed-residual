# 每个位置可以独立平移倒数差

**第 717 轮，2026-12-20。** 取[第 716 轮](716-center-bands.md)的组宽 $`D`$ 和系数，标签改为

```math
 f_U(r,x)=\lambda_U(1/r-1/x)+c_U\pmod{m_*},\qquad m_*=qu .
```

$`c_U`$ 可逐位置、逐层任意给定。两层标签的差或和仍能避开一个长度 $`D`$ 的指定区间，按选定整数代表比较。这里允许在[第 706 轮](706-position-blocks.md)的双向名单中补入下面算出的禁用频率。中心组宽的指数仍为 $`67/15`$。位移改变的是筛选，原矩阵的核和相位权保持不变。

## 二次项消失时

用[第 715 轮](715-shared-center.md)的记号 $`P=NR_0`$。先看左端 $`r`$，异位置 $`U,V`$ 的同组碰撞满足

```math
 (\lambda_U-r(\delta-c_U+c_V))xz+
 (\lambda_V-\lambda_U)rz-\lambda_Vrx\equiv0\pmod {m_*},
 \qquad |\delta|< D .
```

如首项系数模 $`q`$ 非零，照第 716 轮计数。否则称 $`V`$ 在 $`r,U`$ 处退化。此时模 $`q`$ 有

```math
 \lambda_U/r\equiv\delta-c_U+c_V,\qquad
 z/x\equiv\lambda_V/(\lambda_V-\lambda_U).
```

固定 $`U,V`$，第一式可用[第 714 轮](714-quot-bands.md)的倒数区间逼近，取模数 $`q`$ 及长度 $`2D`$。退化的 $`r`$ 至多

```math
 O_\circ(F_0),\qquad F_0=1+K\sqrt{D/q}.
```

确实，将区间起点移到左端后即为 $`(\alpha+v)r\equiv\lambda_U\bmod q`$，只用 $`q\nmid\lambda_U`$。此处 $`D\ll_\circ1/\epsilon`$ 远小于 $`q`$。

第二式若有短频率解，由 $`2K_*^2< q`$，模比值唯一确定一个既约有理比。令 $`H_{UV}`$ 为分子分母绝对值的最大值，无解取无穷大。所有解为该既约对的整数倍，故共有 $`O_\circ(K/H_{UV})`$ 对，且任一坐标确定另一个。固定 $`U`$，模比值对 $`V`$ 是单射，因为 $`\lambda_U\ne0\bmod q`$ 且各系数模 $`q`$ 互异。所以

```math
 \sum_{V\ne U} H_{UV}^{-1}\ll_\circ\sqrt P .
```

高度小于 $`\sqrt P`$ 时，每个二倍段 $`[R,2R)`$ 内至多 $`O(R^2)`$ 个比值。其余直接用位置总数即可。

## 只对总费用大的端点加名单

令 $`S(r,U)`$ 是退化位置 $`V`$ 上的 $`K\epsilon^2/H_{UV}`$ 之和。对每个 $`U`$，在左端禁用 $`S(r,U)>P`$ 的频率。由上面两种计数，所禁数目至多

```math
 O_\circ(F_0 K\epsilon^2/\sqrt P)\ll_\circ 1/\epsilon . \qquad (1)
```

核对最后一步。写 $`X=(K^4/m_*)^{1/3}`$，则

```math
 F_0 K\epsilon^3\ll_\circ K\epsilon^3+
 M^2/\sqrt{qX},\qquad M=K\epsilon .
```

由[第 513 轮](513-shift-range.md)和[第 692 轮](692-square-shifts.md)，$`K\le B^{40.02},\ M\le B^{27.13},\ X\gg B^{17},\ P>B^{10}`$，而 $`\epsilon\le B^{-12.8}`$。故两项均小于 $`\sqrt P`$。中心 $`F_0\ll_\circ1`$，(1) 第一界的指数为 $`4.15`$。右端反向用系数 $`-\lambda_U`$，同样加一份名单。

## 抽后仍可合计

对退化的 $`r,U,V`$，先看 $`x,z`$。它们的候选对是匹配，不同对的入选指示独立，故抽中数除以 $`1+K\epsilon^2/H_{UV}`$ 后，最大值的任意固定阶均值开根至多任意小幂。非退化的对只需分母一。两类可同时成立，依据是[第 704 轮](704-two-sides.md)的指数矩及并集界。

再看位置抽取。固定未被禁用的 $`r,U`$，对每个入选的 $`V\ne U`$ 加上述分母。其期望总和至多 $`O_\circ(b(P+S(r,U)))\ll_\circ bP`$。单项也在该尺度内，因为

```math
 K\epsilon^2\le Pb,\qquad
 Pb= B^{p+0.10-\ell+\beta},\qquad
 \epsilon B^\ell\le1 .
```

中心左、右两端的指数分别为 $`14.2,16.1`$。用独立位置抽取的指数矩可对所有 $`r,U`$ 取最大值。再乘入选 $`U`$ 的数目，总对数在任意固定阶均值开根下至多 $`O_\circ((Pb)^2)`$。这里先对确定的 $`r,U`$ 估计，不曾条件于其本身入选。其余权的乘积仍由第 715 轮的 $`b^{-2}\epsilon^{-2}(\epsilon/P)^2`$ 支付。同位置时平移相消，沿用第 716 轮。由此得两侧方差及所述筛选。

循环平均上界仍未证明。下一步让两个频率的倒数使用不同系数，检验比值单射丢失后能否通过改变计数顺序恢复估计。

[MovingBandsB.lean](../lean/MovingBandsB.lean) 的 `B33.bmovingbands_ratio`、`B33.bmovingbands_injective`、`B33.bmovingbands_balance`、`B33.bmovingbands_list`、`B33.bmovingbands_margin`、`B33.bmovingbands_center` 核验比值的唯一性与单射代数、分段平衡、名单长度及全窗和中心指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/MovingBandsB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
