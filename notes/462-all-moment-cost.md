# 分离相位后任意偶次矩的统一限制

**第 462 轮，2026-12-17。** [第 461 轮](461-local-quartic.md)限制了先分离小模数相位再用四次矩的做法。这次允许每个分离项独立选择阶数，甚至交换取矩的方向。若行列碰撞均按非负量计，仍然达不到[第 456 轮](456-product-pair.md)这条路线所需的界。最接近的一处只差约 $0.018$ 个指数单位。

## 允许怎样取小

用[第 457 轮](457-ratio-cost.md)的正频率满盒， $55.99\le s\le56$。固定相异素数 $u,v\asymp B^{11}$ 和上轮的非例外组 $(q,\tau)$。写 $n,m$ 为行列数， $C$ 为局部相位矩阵， $Y_i=1/h_i$， $X_j$ 为大素数处的列频率。目标和用的相位为

```math
 C_{ij} e_q(bY_i X_j).
```

先任意精确分离 $C=\sum_\ell a_\ell d_\ell^{\mathsf T}$。对一项省略下标。给定实数 $p\ge2$，写 $p'=p/(p-1)$。考虑以下两个数，

```math
 L_p(a,d)=\max(q^{1/p}\Vert a\Vert_2,\Vert a\Vert_1)\Vert d\Vert_{p'},\quad R_p(a,d)=\max(q^{1/p}\Vert d\Vert_2,\Vert d\Vert_1)\Vert a\Vert_{p'} .
```

它们是对相应估计代价的**下限**。例如，对列用 Hölder，再把行和补全到模 $q$ 的全部加性频率。若 $p$ 为偶整数，展开行和的完整 $p$ 次矩，对存活的每个乘积取绝对值，所得正是

```math
 \sum_{x\bmod q}\left|\sum_i |a_i|e_q(xY_i)\right|^p .
```

开 $p$ 次根，零频给出 $\Vert a\Vert_1$，二次均值给出 $q^{1/p}\Vert a\Vert_2$。即使有重复频率，非负合并只会增加二次均值。同频列也按绝对值合计时，另一因子至少为 $\Vert d\Vert_{p'}$。交换行列同理。对非偶数只把上述两个数当成允许选用的理想代价，不需要假设绝对值替换后仍是上界。

逐项允许在平凡界、两种方向和所有这样的 $p$ 中取下确界，记为 $J(a,d)$。将证明

```math
 \boxed{\sum_\ell J(a_\ell,d_\ell)\gg B^{-\kappa}nm,\qquad
 \kappa=\frac{17.02\cdot24.78}{85}=4.9618305\ldots .} \qquad (1)
```

## 两个方向共享的矩阵

令 $h_0=17.02,\ c_0=83.6$。由[第 460 轮](460-local-rank.md)的非例外组估计和上轮式 (1)，

```math
 n\ll B^{h_0},\qquad
 \Vert C^*a\Vert_2\ll B^{37.5}\Vert a\Vert_2,\qquad
 \Vert C^*a\Vert_4\ll B^{c_0/4}\Vert a\Vert_2.
```

因为 $|C_{ij}|=1$，两个方向的无穷范数都至多为输入的一范数。以 $z=1/p$，只须证明

```math
 |\langle C,ad^{\mathsf T}\rangle|
 \ll B^\kappa L_p(a,d),\qquad
 |\langle C,ad^{\mathsf T}\rangle|
 \ll B^\kappa R_p(a,d)
```

且常数一致。平凡界也控制该内积。然后对分离求和，用 $\langle C,C\rangle=nm$ 即得 (1)。

## 补全行和

用 $\Vert C^*a\Vert_p\Vert d\Vert_{p'}$ 控制内积。若 $1/4\le z\le1/2$，在二范数与四范数间用 Hölder，第一因子的指数相对 $\Vert a\Vert_2$ 至多为

```math
 (4z-1)37.5+(2-4z)20.9 < 85z .
```

若 $0< z\le1/4$，在四范数与无穷范数间使用 Hölder，

```math
 \Vert C^*a\Vert_p\ll B^{c_0z}
 \Vert a\Vert_2^{4z}\Vert a\Vert_1^{1-4z}.
```

一方面，除以 $L_p$ 中的最大值后，代价至多为 $B^{c_0z-340z^2}$ 的常数倍，因为分母至少为两项按 $4z,1-4z$ 的加权几何平均，且 $q\ge B^{85}$。另一方面，用 $\Vert a\Vert_1\le\sqrt n\Vert a\Vert_2$ 并只取分母第一项。两个相对指数取小得

```math
 \min(83.6z-340z^2,\ 8.51-35.44z)\le\kappa .
```

在 $z\le8.51/85$ 上第一项递增，在另一侧用第二项，两者在分界处相等。

## 补全列和

交换方向，对 $\Vert C\overline d\Vert_p$ 估计。先用上面的四次估计对偶化，

```math
 \Vert C\overline d\Vert_2\ll B^{20.9}\Vert d\Vert_{4/3}
 \le B^{20.9}\Vert d\Vert_1^{1/2}\Vert d\Vert_2^{1/2}
 .
```

在二范数与无穷范数间用 Hölder，得到

```math
 \Vert C\overline d\Vert_p\ll B^{41.8z}
 \Vert d\Vert_2^z\Vert d\Vert_1^{1-z}.
```

用 $R_p$ 中的最大值，和上面一样得到相对指数 $41.8z-85z^2$。另外逐行用一范数界，代价至多为 $n^z\Vert d\Vert_1$。故只需要

```math
 \min(17.02z,\ 41.8z-85z^2)\le\kappa .
```

在 $z\le24.78/85$ 时用第一项，另一侧第二项递减。上述插值仅对向量用 Hölder，各常数幂均在零与一之间，故与 $p$ 无关。零向量可直接略去。

## 与目标的距离

对不同的 $u,v$ 可分别选非例外组。按上轮的质量下界和第 460 轮的归一化， (1) 在大素数平均、相异小素数对合计后，仍须付至少 $B^{-22-\kappa-o(1)}$。第 456 轮所需的指数是 $85-2s$，而

```math
 2s-85-22-\kappa>0.018 .
```

这里限制的是分离后逐项取矩、非负计数并按绝对值合计的办法。它允许依赖 $q,\tau,u,v$ 选择每一项的阶数和方向。若保留同频列系数的抵消，或让大小模数共同参加正交，上面用到的下限不再自动适用。下一步检验把四个局部频率与大素数频率一起保留的完整矩。

[AllMomentCost.lean](../lean/AllMomentCost.lean) 的 `B33.bamcz_forward`、`B33.bamcz_reverse`、`B33.bamcz_mix`、`B33.bamcz_mix_rev`、`B33.bamcz_small`、`B33.bamcz_edge` 核验两个方向的指数最大值、混合范数相对代价、小阶插值与最终余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/AllMomentCost.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
