# 先按行求和再移出稀疏行对

**第 639 轮，2026-12-19。** 沿用[第 638 轮](638-packed-rows.md)的有理参数和[第 513 轮](513-shift-range.md)的范围，$`6a+4c+\gamma < 5.1`$。本轮用到[第 636 轮](636-numerator-pairs.md)式 (1) 中两个频率权都与行无关这一点。

## 平方的顺序

先移出同频率、[第 637 轮](637-pair-collision.md)的标记和满足 $`h\mid A(k'-k)`$ 的异频率项。这三部分在原单侧平方中的素数平均代价分别至多

```math
 O_\circ(1/K),\qquad O_\circ(H/Q),\qquad O_\circ(1/H).
```

三者均达标。若直接把前两种密度用作再平方后的粗界，中心指数为 $`-40,-34`$，均未到所需的 $`-54`$。第三种每对频率仅有约数级行，若单独成组再平方也能用 $`O_\circ(1/H^2)`$。允许另移出上轮的两类指定位置。

设 $`\mathcal E`$ 表示对 $`q,u,k,k'`$ 合计除以 $`QLK^2`$，置
$`T_h=K C_h(k',k),\quad Z_h=P_J(t_h)T_h`$，不合格或已移出的位置令 $`Z_h=0`$。剩余贡献按这四个指标用柯西，将 $`(2J/L)\overline{\beta_{u,k}}\beta_{u,k'}`$ 留在外面，得到上界

```math
 O_\circ\left(\mathcal E\left|H^{-1}\sum_h Z_h\right|^2\right)^{1/2}.
```

这里先合计行。实核使 $`Z_h`$ 为实数。只需括号内比 $`B^{-2p}`$ 小固定幂。

## 可随所有外层参数改变的关系

逐组外层参数任选有向关系 $`\mathcal D`$，每行入度、出度各不超过 $`D=B^{28.35}`$。不要求对称。两倍乘积不超过两端平方和，故

```math
 \begin{aligned}
 \mathcal E H^{-2}\sum_{(h,l)\in\mathcal D}|Z_h Z_l|
 &\le \frac DH\mathcal E H^{-1}\sum_h |Z_h|^2\\[2pt]
 &\ll_\circ \frac D{HL}\frac1{QHK^2}
 \sum_{q,h,k,k'}^{*}|T_h|^2
 \ll_\circ \frac{D\Psi^2}{HL}.
 \end{aligned}
```

星号保留未标记的异频率三元组。第一步之后才用 $`P_J^2\le P_J`$，对 $`u`$ 用上轮式 (1)，再按三元组用第 637 轮式 (2) 及柯西。即使关系依赖小分母，度数界也已经先把它移走。

最后的指数加 $`2p`$ 是

```math
 28.35+3.5s-4.5x-6y+2t_0-12a-9.5c-1.5\gamma < -0.114 .
```

因此只需对补关系的**带符号**和给出相应上界，不能假定它仍然非负。下一步尝试用另一种非负列权使两个相位只留下大素数的中心代表。

[RowDegreeB.lean](../lean/RowDegreeB.lean) 的 `B33.browdeg_endpoints`、`B33.browdeg_weight`、`B33.browdeg_cost`、`B33.browdeg_range` 核验两端乘积、相位权平方、行对归一化及全窗余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RowDegreeB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
