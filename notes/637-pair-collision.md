# 两个乘积坐标上的非整数碰撞

**第 637 轮，2026-12-19。** 在[上轮](636-numerator-pairs.md)式 (1) 中保留 $`C_h(k',k)`$。逐 $`q,u`$ 任取至多 $`KD`$ 个频率对，各行共用。将 $`D`$ 提高到 $`B^{28.5}`$ 后，所选部分先合计小分子再逐项取模，按素数平均仍为 $`O_\circ(B^{-p-0.119})`$。此处同频率另由上轮处理。

## 只在模意义下相等的乘积

记 $`x=h^2k,\ y=h^2k'`$，先将这两个整数模 $`q`$ 投影。若有另一三元组 $`(l,i,i')`$ 命中同一坐标，但至少一个整数值不同，标记首个三元组。记标记集为 $`\mathcal B_q`$。在全盒上有

```math
 \mathbb E_q\frac{|\mathcal B_q|}{HK^2}\ll_\circ H/Q. \qquad (1)
```

确实，碰撞给 $`ki'=k'i`$，因 $`K^2=o(Q)`$ 此等式在整数上成立。按非零交叉积计至多 $`O_\circ(K^2)`$ 组。选择 $`h,l`$ 后，必有 $`h^2k-l^2i\ne0`$，否则由比值相同第二坐标也相等。因此可能的素数只有约数级个。数全部有序碰撞再除以 $`QHK^2`$ 得 (1)。标记可先于选择权和小模数完成。由于 $`P_J\le1`$，$`K|C_h(k',k)|\ll_\circ 1`$，这些项在上轮式 (1) 的代价至多 $`O_\circ(H/Q)`$。

## 在未标记的部分取四次矩

未标记时，给定两个模坐标，至多有一对整数值。整数 $`h`$ 必为非零第一坐标的有符号约数，且两个频率随即确定。因此每个模坐标对的原像数至多任意小幂。由[第 631 轮](631-dilation-moment.md)的完整相关 $`C(x,y)`$，有 $`K|C_h(k',k)|=|C(x,y)|/K`$。故逐素数

```math
 \frac1{HK^2}\sum_{(h,k,k')\notin\mathcal B_q}
 |K C_h(k',k)|^4
 \ll_\circ \frac{Q^2K^2}{HK^2K^4}
 =\frac{Q^2}{HK^4}=\Psi^4 . \qquad (2)
```

这一步只在未标记部分使用。将标记部分的逐项上界直接塞回 (2) 可能损失指数。

## 以相位窗口质量为权

令 $`Z(D)`$ 为上轮式 (2) 右边的三项之和。按上轮的 $`q,u,h,k,k'`$ 归一化合计，在所选异频率对上分别用 (2) 和 $`P_J^{4/3}\le P_J`$，由赫尔德得到整个选中部分的绝对贡献

```math
 \ll_\circ H/Q+1/K+\Psi Z(D)^{3/4}.
```

在 $`D=B^{28.5}`$ 时，$`\Psi`$ 分别乘三项的四分之三次幂，指数加 $`p`$ 后依次小于 $`-0.119,-4.79,-6.48`$。另有 $`p+d-x<-6.98`$，$`p-\kappa<-12.98`$。这里只估计被选频率对。下一步检查把 $`P_J`$ 按小分母合计之后再用赫尔德，能否利用公共单位的实际有理表示。

[PairHitB.lean](../lean/PairHitB.lean) 的 `B33.bpairhit_eq`、`B33.bpairhit_norm`、`B33.bpairhit_holder`、`B33.bpairhit_exp` 核验第二坐标消元、四次矩缩放、四次幂比较与指数窗。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/PairHitB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
