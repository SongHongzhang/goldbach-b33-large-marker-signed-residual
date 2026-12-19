# 用公共有理参数合计小分母

**第 638 轮，2026-12-19。** 在[第 636 轮](636-numerator-pairs.md)式 (1) 中，设公共单位有表示 $`b=A/C`$，$`0 < |A|,|C|\le B^{O(1)}`$，分子分母在使用的模数上均可逆。表示可逐素数选择，但对同一素数的所有小分母共用。这个假设用于整数约数估计。[第 451 轮](451-neighbourhood-arcs.md)固定符号和 $`w`$ 后，原值为 $`\pm n/w`$，$`n=B^{176}, w\le n^{229\varepsilon}`$。按[第 450 轮](450-squarefree-arcs.md)和[第 456 轮](456-product-pair.md)两次缩短时再除以 $`r^2m`$，两因子为小模数的因子。逐份固定后满足这里的高度限制。不对任意按模指定的单位假定此性质。

令 $`D=B^{32.2}`$。在放宽后的单侧平方中，可以同时移出以下两类位置。

- 逐 $`q,h`$ 任取至多 $`KD`$ 个频率对，所有小分母共用。
- 逐 $`q,u`$ 任取至多 $`KD`$ 个频率对，所有行共用。

两类取并集，先合计小分子，对其余指标取绝对值，按素数平均的归一化贡献至多 $`O_\circ(B^{-p-0.09})`$。不能由此对每个 $`(q,h,u)`$ 独立指定同样多的位置。

## 按大素数的代表提升

同频率与[第 637 轮](637-pair-collision.md)的标记集先移出。对固定 $`q,h,k,k'`$，$`k\ne k'`$，记

```math
 a=A(k'-k),\qquad d_0=Cghkk'.
```

取 $`a/d_0`$ 模 $`q`$ 的中心代表 $`s`$。对每个允许的 $`u`$，同一分数模 $`qu`$ 的中心代表必为 $`s+jq`$，$`j`$ 为整数。第 636 轮三角多项式的自变量可取 $`t=(s+jq)/(qu)`$。由几何和、$`J\asymp u\asymp L`$ 及 $`|s/q|\le1/2`$，

```math
 P_J(t)\ll(1+|j|)^{-2},\qquad
 qu\mid a-d_0(s+jq).
```

右侧整数如非零，给定 $`j`$ 就只有约数级个 $`u`$，因为 $`|j|\ll L`$，整数大小至多 $`B^{O(1)}`$。若为零，则 $`h\mid A(k'-k)`$。对给定 $`q,k,k'`$，这样的行至多任意小幂个，先把所有满足这条整除的行移出，用 $`K|C_h(k',k)|\ll_\circ1`$ 及 $`P_J\le1`$，代价至多 $`O_\circ(1/H)`$。其余位置对 $`j`$ 求和给出

```math
 \boxed{\sum_{u\ {\rm allowed}}P_J(t)\ll_\circ1.} \qquad (1)
```

这里 $`C_h=M_h M_h^*`$。该矩阵对同一素数的所有 $`u`$ 共用，这是合计 (1) 后再估计它的关键。

## 两种选择的统一估计

将指定位置的指示函数乘入 (1) 左侧，再除以 $`L`$，记为 $`W(q,h,k,k')`$。写 $`\mathcal A`$ 为合计 $`q,h,k,k'`$ 再除以 $`QHK^2`$，只保留未移出的位置。由 (1) 及上轮的真实四次矩，

```math
 \mathcal A\,W|K C_h(k',k)|
 \ll_\circ \Psi(\mathcal A W^{4/3})^{3/4}
 \ll_\circ \Psi L^{-1/4}(\mathcal A W)^{3/4},\qquad
 \Psi=\frac{\sqrt Q}{H^{1/4}K}.
```

第一类选择用支撑大小，得 $`\mathcal A W\ll_\circ D/(KL)`$。第二类选择按第 636 轮式 (2) 得

```math
 \mathcal A W\ll_\circ
 \frac D{KL}+\sqrt{\frac{QD}{HK^3}}+\frac1{\sqrt{HL}}.
```

这些式子已吸收第 636 轮式 (1) 中 $`2J/L`$ 的常数和列权的任意小幂。代入后，三项的最终指数加 $`p`$ 依次小于 $`-0.09,-6.15,-9.2`$，而 $`p-d<-18`$。对两个非负界直接相加即可。

中心 $`K=B^{40}`$。若对满盒用第一类估计，所得仅为 $`O_\circ(\Psi/L)=O_\circ(B^{-21.25})`$，目标要比 $`B^{-27}`$ 小固定幂。下一步保留列权共用的条件，对同一对频率先按行带符号求和，再估平方。

[PackedRowsB.lean](../lean/PackedRowsB.lean) 的 `B33.bpacked_lift`、`B33.bpacked_zero`、`B33.bpacked_shift`、`B33.bpacked_cubic`、`B33.bpacked_range` 核验整除、零差、中心代表移位、权的幂比较及全窗余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/PackedRowsB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
