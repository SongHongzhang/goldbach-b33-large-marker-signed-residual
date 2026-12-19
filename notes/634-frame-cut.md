# 用两边的奇异值同时筛选配对

**第 634 轮，2026-12-19。** 沿用[上轮](633-frame-gram.md)的 $`R,\theta,\Psi`$，令 $`\alpha=B^{-p/2-0.05}`$。保持[第 632 轮](632-partial-mass.md)的归一化，逐行对 $`R F_h`$ 与 $`M_h`$ 作奇异值分解。令 $`u,v`$ 表示两边各一个正奇异值，重复者分开计。这里暂时借用小模数记号。则只须保留同时满足下列条件的配对，

```math
 \boxed{
 uv>\alpha,\qquad
 u/v>\alpha R,\qquad
 u/v^3>\alpha R/\Psi^2,\qquad
 u\le B^{0.01}\ \text{或}\ v/u>\alpha/(R\theta).
 } \qquad (1)
```

移出部分即使逐对取模再按行合计，其归一化结果的平方按素数平均也至多 $`O_\circ(\alpha^2)`$。整个参数窗内 (1) 要求

```math
 B^{-2.57}< u < B^{4.37}.
```

在中心 $`R=B^{22},\ \theta=B^{-23},\ \Psi=B^{-10.25}`$。例如 $`u=1`$ 时，仅需检查 $`B^{-13.55}< v < B^{-9.65}`$。这仍允许相当长的中间段。

## 原权的大值平方

写 $`D_q=1+\sqrt{\delta_q}`$，由第 632 轮 $`\mathbb E_q D_q^2\ll_\circ 1`$。则

```math
 H^{-1}\sum_h\sum_{u>B^{0.01}} u^2\ll_\circ R^2\theta D_q. \qquad (2)
```

确实，令 $`G_h`$ 为 $`R F_h`$ 在这些奇异方向上的部分，$`z_h=\|G_h\|_{\rm HS}`$。将上轮两侧格拉姆矩阵的迹比较用在 $`G_h`$ 上。这一步只用列分解，可对任意测试矩阵使用。因 $`\langle R F_h,G_h\rangle=z_h^2`$，得

```math
 z_h^2\ll_\circ \sum_{u>B^{0.01}}u+
 z_h(\|E_h\|_{\rm HS}+\|E'_h\|_{\rm HS}).
```

第一项至多 $`B^{-0.01}z_h^2`$，任意小幂取得足够小即可吸收。余项除以 $`z_h`$ 后平方，零值直接跳过，应用上轮式 (2)。特别地，大于 $`T\ge B^{0.01}`$ 的奇异值个数按行平均至多 $`O_\circ(R^2\theta D_q/T^2)`$。

## 每个方向的总配对权至多一

记两边相应的左右单位奇异向量为 $`x_u,y_u`$ 和 $`s_v,t_v`$。取

```math
 W_{uv}=|\langle x_u,s_v\rangle|\,|\langle y_u,t_v\rangle|.
```

由柯西及正交性，每行和、每列和都至多一。原配对的单项模长为 $`uvW_{uv}/R`$。记 $`\mathcal H`$ 为按 $`h`$ 求和除以 $`H`$。分别覆盖 (1) 各个不等式不成立的部分。

1. 若 $`uv\le\alpha`$，则用 $`\sum W_{uv}\le\mathrm{rank} F_h\ll R`$，得 $`O_\circ(\alpha)`$。
2. 若 $`u/v\le\alpha R`$，则单项至多 $`\alpha v^2 W_{uv}`$。用逐行二阶和界 $`\sum_v v^2\ll_\circ 1`$ 即可。
3. 若 $`u/v^3\le\alpha R/\Psi^2`$，则单项至多 $`\alpha v^4 W_{uv}/\Psi^2`$。按[第 631 轮](631-dilation-moment.md)的逐素数四次迹，$`\mathcal H\sum_v v^4\ll_\circ \Psi^2`$。
4. 最后若 $`u>B^{0.01}`$ 且 $`v/u\le\alpha/(R\theta)`$，则单项至多 $`\alpha u^2 W_{uv}/(R^2\theta)`$。由 (2) 得 $`O_\circ(\alpha D_q)`$，平方平均足够。

这些都是非负上界。保留的部分仍按原复数内积相乘。小值端由前两条得 $`u>\alpha\sqrt R`$。大值端用后两条消去 $`v`$，得 $`u< R\Psi\theta^{3/2}/\alpha^2`$，代入全窗即得所述范围。这也处理了 $`u>B^{4.4}`$ 的全部原权部分。

下一步检查能否直接以两矩阵乘积的平方迹估计所需内积，从而避免显式构造奇异向量。

[FrameCutB.lean](../lean/FrameCutB.lean) 的 `B33.bframecut_absorb`、`B33.bframecut_four`、`B33.bframecut_small`、`B33.bframecut_large`、`B33.bframecut_budget` 核验大值吸收、四次矩比较、两个消元不等式和全窗范围。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/FrameCutB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
