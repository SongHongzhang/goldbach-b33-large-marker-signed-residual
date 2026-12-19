# 对乘积余类先开根，分离实际核与相位算子范数

**第 688 轮，2026-12-20。** [第 686 轮](686-joint-cuts.md)留下的核投影带有随余类和模数改变的权。现在回到原和，对每个乘积余类先开根。只要把少量素数放回原有的逐素数估计，就能改成不带这一权的平均平方。中心所需指数为 $`-14.1`$。

## 充分条件

沿用[第 687 轮](687-ratio-energy.md)的 $`R_0=HK/Q,\ M=K/L,\ G_z,\lambda_z,P_z,b_{z,a},\mathcal A`$。仍取 $`c_0>2\gamma`$。设

```math
 \nu=c_0/2-\gamma,\qquad A'=3\kappa-x-2\ell-\nu/2,\qquad
 b_0=2\ell+\log_B\theta,\qquad r_0=\log_B R_0,
```

```math
 \delta'=\min\left(\frac{r_0}2,\frac{r_0-2b_0}4,
                     \frac {A'}3,\frac{A'-b_0}4\right),\qquad
 \Lambda=R_0 M B^{-\delta'},\qquad W_z=\frac{G_z}{\max(\Lambda,\lambda_z)}.
```

有 $`0\le W_z\le P_z`$。全窗 $`0 < \nu < 4.62,\ \delta'>1.199`$。对下文保留的素数与余类取 $`\mathcal A_*`$，分母不变。有

```math
 \boxed{\mathbb E_q A_{\rm orig}^2\ll_\circ B^{-p-0.10}
       +B^{-\ell-\delta'}\mathcal A_*\sum_a b_{z,a}^*W_z b_{z,a}.} \qquad (1)
```

于是只须证明

```math
 \mathcal A_*\sum_a b_{z,a}^*W_z b_{z,a}
 \ll_\circ B^{-m_0},\qquad m_0=p+0.10-\ell-\delta'. \qquad (2)
```

在 (2) 左侧用 $`\sum_a\|P_z b_{z,a}\|^2`$ 代替二次型也足够。中心 $`\nu=4.6,\ A'=10.7,\ \delta'=2,\ m_0=14.1`$。相比前两轮，(2) 中每个余类的矩阵都是收缩，代价是节省指数从 $`2.5`$ 减到 $`2`$。两种充分条件都尚待证明。

## 控制例外素数

先对完整原和用[第 677 轮](677-residue-strips.md)式 (1) 的逐素数证明。其整除例外、合计小分母和交换两盒后的列对平方估计都对单个素数成立。逐素数右边至多为

```math
 O_\circ(B^{-p-0.10+\nu}),
```

因为 $`p+0.10+(\log_B\theta)/2-\gamma-\ell=\nu`$，另三项已经达标。因此允许先移出至多 $`O_\circ(QB^{-\nu})`$ 个素数。

第一批取[第 632 轮](632-partial-mass.md)中仅模素数相等的倒数能量 $`\delta_q>1`$ 的素数。由 $`\mathbb E_q\delta_q\ll_\circ K^2/Q`$ 和 $`2\kappa-x<-\nu`$，数目合格。余下倒数能量的归一值至多任意小幂，故第 686 轮的行内误差逐素数满足

```math
 \frac1{HL}\sum_{h,u}E_h^2\ll_\circ KY .
```

这里用[第 680 轮式 (2)](680-column-mode.md)直接估每个小分母，完整四矩先正交再去掉系数。

第二批看同一行盒内所有异行的分数差。用[第 685 轮](685-phase-groups.md)的非零差权 $`\mu_{qu}`$，只取原允许分子，权为 $`1/L`$ 各一份。可以用放宽后的所有正分子与单位行作公共上界，仍要求每个分数既约。该轮式 (2) 及仅模相等的约数估计给

```math
 \mathcal E\sum_{t\ne0}\mu_{qu}(t)^2
 \ll_\circ H^2/L+H^4/(QL)\ll_\circ H^4/(QL).
```

移出那些小分母平均超过 $`B^\nu H^4/(QL)`$ 的素数，数目同样合格。模零差仍因既约、正分子与异行而不出现。由第一批筛选后完整四矩的界，对小分母与频率联合用柯西，得逐素数

```math
 \frac1L\sum_u\sum_{h\ne l}\|Z_h^*Z_l\|_{\rm HS}^2
 \ll_\circ K H^2 B^{\nu/2}.
```

上轮的最大次数估计逐素数成立。故只须在小重数项中用 $`A'`$ 代替原来的 $`A`$，得到

```math
 \frac1{LQ}\sum_{u,z}\lambda_z\ll_\circ\Lambda . \qquad (3)
```

这里沿用上轮对同一完整相位矩阵的分段证明。全窗指数由[第 513 轮](513-shift-range.md)直接代入。

## 把开根移到余类内部

对余下素数，令 $`N_z`$ 为完整行列盒内 $`h^2 w=z\bmod q`$ 的表示数。按[第 681 轮](681-positive-mode.md)移出 $`N_z`$ 超过足够大常数倍 $`R_0`$ 的余类。这个选择对小分母共用，移出部分的平方平均至多 $`O_\circ(B^{-p-0.10})`$。此前移出的是整个素数，故两种处理互不干扰。

现在固定 $`q,u,z`$。对这组原和，先合计第一频率。第二边相位与列权有界。实际 $`D_g`$ 的一列平方和至多任意小幂，见[第 633 轮](633-frame-gram.md)。对 $`(h,w),v`$ 作柯西，提出 $`O_\circ(\sqrt{N_z L})`$。余下平方和由第一频率的 $`K^{-1/2}`$ 和分子的 $`L^{-1/2}`$ 两个归一化给出上界

```math
 O_\circ\left(KL\sum_a b_{z,a}^*G_z b_{z,a}\right).
```

这里只在平方以后放宽第二频率的互素条件。启用的分子方向包含在 $`Z_h`$ 中，原分子的正性和既约性始终保留。写 $`\lambda'_z=\max(\Lambda,\lambda_z)`$。于是固定素数的保留部分满足

```math
 A_{\rm keep}
 \ll_\circ\frac{\sqrt{R_0 K}L}{HK^2L^2}
 \sum_{u,z}^{*}\sqrt{\lambda'_z}
          \left(\sum_a b_{z,a}^*W_z b_{z,a}\right)^{1/2}.
```

在根号外合计两指标，用柯西和 (3)，第一份平方和至多 $`O_\circ(LQ\Lambda)`$。第二份用 $`LQ`$ 归一。系数平方乘 $`(LQ)^2`$ 恰为 $`1/(R_0 K)`$。再对素数平均，得 (1)。

## 第一频率空间中还剩多少方向

令 $`D_{z,a}`$ 为对角矩阵，对角元是第 686 轮 $`b_{z,a}`$ 定义中的核乘余类指示，不含频率权和归一化。令

```math
 T_{qu}=Q^{-1}\sum_{z,a}^{*}D_{z,a}^* W_z D_{z,a},\qquad
 \xi_u=K^{-1/2}(\beta_{u,r})_{r\in I_u}.
```

式 (2) 左侧就是 $`\mathcal E_*\langle \xi_u,T_{qu}\xi_u\rangle`$，其中外层仅对保留的模数组合计，余类限制已在矩阵中。由核有界、余类支撑不交及 $`W_z\le G_z/\Lambda`$，

```math
 0\le T_{qu}\le O_\circ(1)\,\mathrm{Id},\qquad
 \mathrm{tr}(T_{qu})\ll_\circ
 \frac{1}{Q\Lambda}\sum_z N_z K\ll_\circ L B^{\delta'}.
```

故只需估计大于 $`B^{-m_0}`$ 的特征值方向，维数至多 $`O_\circ(B^{p+0.10})`$。中心迹除以 $`K`$ 至多 $`O_\circ(B^{-27})`$，但 $`\xi_u`$ 可能与大特征值方向对齐。迹不能单独推出 (2)。下一步保留同一频率权，估计在不同余类组之间这种对齐能否同时出现。

[ModeLimitB.lean](../lean/ModeLimitB.lean) 的 `B33.bmodelimit_mean`、`B33.bmodelimit_scale`、`B33.bmodelimit_weight`、`B33.bmodelimit_discard`、`B33.bmodelimit_window`、`B33.bmodelimit_center` 核验根号外柯西、原归一化、算子权比较、例外计数和全窗及中心指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ModeLimitB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
