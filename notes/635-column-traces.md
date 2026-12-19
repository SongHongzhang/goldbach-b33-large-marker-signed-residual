# 用列矩阵构成两个正平方

**第 635 轮，2026-12-19。** 回到[第 633 轮](633-frame-gram.md)的完整列向量。写 $`U=X_h X_h^*, V=Y_h Y_h^*, M=M_h`$，$`\mathcal H`$ 仍为行和除以 $`H`$。保持 $`R=gL^2,\ \theta=\sqrt{Q/H}/K,\ \Psi=\sqrt Q/(H^{1/4}K)`$。本轮给出两个不显式使用奇异向量的充分条件。它们都从原配对开始，不在[上轮](634-frame-cut.md)删项后使用。

## 一侧与两侧

令 $`A`$ 为[第 514 轮](514-scale-window.md)的量。首先有

```math
 A^2\ll_\circ R\mathcal H\|F_h^* M\|_{\rm HS}^2,
```

因为内积为迹，矩阵乘积的秩至多 $`O(R)`$。在奇异基下，右端平方范数是两边奇异值平方之积乘左奇异向量内积模平方再求和。若只保留原权的部分奇异方向，这个正平方只会减小，但从它估计全和时须另付移出部分的代价。

再由 $`R F_h=X_h J_h Y_h^*`$ 及 $`J_h`$ 的算子范数界，分别用 $`Y_h`$ 和 $`J_h`$ 的平方范数至多 $`O_\circ(R)`$，有

```math
 \boxed{
 A^2\ll_\circ S_X=R^{-1}\mathcal H\,\mathrm{tr}(U M M^*),\quad
 A^2\ll_\circ S_{XY}=R^{-1}\mathcal H\,\mathrm{tr}(U M V M^*).
 } \qquad (1)
```

右侧是 $`X_h^* M`$ 和 $`X_h^* M Y_h`$ 的平方范数的平均再除以 $`R`$。第一式也可交换两侧。任一足够强的上界即可。这里只用迹配对的柯西，不要求两式右侧有固定大小顺序。

## 两侧同时换矩阵

为估计替换的误差，先用第 633 轮的极分解。$`U`$ 可写成算子范数至多任意小幂的部分及平方范数至多 $`\|E_h\|_{\rm HS}^2`$ 的部分。故

```math
 \mathbb E_q\mathcal H\,\mathrm{tr}(U M M^*)
 \ll_\circ 1+\Psi R\sqrt\theta . \qquad (2)
```

这里第一部分用核的总平方，第二部分用迹柯西，再用[第 631 轮](631-dilation-moment.md)的四次迹及第 633 轮的异对平方。交换两侧也成立。

逐素数、逐行任取 $`P,T`$，算子范数至多 $`O_\circ(RD/K)`$。在 $`S_{XY}`$ 中用 $`U-P,V-T`$ 替换两边，展开差有两个单边项和一个交叠项。单边项例如

```math
 |\mathrm{tr}(P M V M^*)|\le\|P\|_{\rm op}\mathrm{tr}(M V M^*),
```

因右边迹内矩阵半正定。交叠项用 $`\|P\|_{\rm op}\|T\|_{\rm op}\|M\|_{\rm HS}^2`$。故对逐行差取绝对值再平均，计入归一化后，误差至多

```math
 O_\circ\left(\frac DK(1+\Psi R\sqrt\theta)+\frac{RD^2}{K^2}\right).
```

取 $`D=B^{12.7}`$，至多 $`O_\circ(B^{-p-0.049})`$。而在 $`S_X`$ 只替换 $`U`$，直接用核的总平方，误差至多 $`O_\circ(D/K)`$。取 $`D=B^{12.95}`$，至多 $`O_\circ(B^{-p-0.039})`$。

## 可以删哪些位置

每个 $`U_{kk'}`$ 至多 $`O_\circ(R/K)`$，因为每对只可能有一个共同余类。$`V`$ 同理。于是每行每列各删至多 $`D`$ 个位置，删掉的矩阵由最大绝对行和、列和满足上述算子界。甚至可对所选位置另乘模长至多一的系数。这些位置可依赖本行全部数据。替换后的迹本身可能不再非负，要估计的是它的实部上界。

单侧版本还有一个便利。固定小分母后可以在 $`X_h`$ 中添加小分子列，因为只会增加平方和。下一步补齐这一段后，检验能否在不随行改变的频率关系中利用完整分子相位。

[ExcessMassB.lean](../lean/ExcessMassB.lean) 的 `B33.bexcess_split`、`B33.bexcess_scale`、`B33.bexcess_pair`、`B33.bexcess_range` 核验矩阵分拆、交叠项缩放、三项误差及全窗次数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ExcessMassB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
