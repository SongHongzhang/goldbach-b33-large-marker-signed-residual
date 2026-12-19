# 在实际行比值上只估五个分离频率的平方和

**第 652 轮，2026-12-19。** 沿用[第 651 轮](651-mid-orth.md)的实矩阵 $`F,P`$ 与[第 643 轮](643-spectral-tail.md)的参数窗、有理公共单位和素数平均 $`\mathbb E_q=Q^{-1}\sum_q`$。用 $`X,Y`$ 表示非零行坐标。设 $`\mathcal I`$ 是第一频率盒，$`S`$ 是第二频率盒，定义

```math
 \mathcal R=\{k/k':k,k'\in\mathcal I,\ k\ne k'\},\qquad
 \Omega=\{(X,Y):X/Y\in\mathcal R\}.
```

取 $`D=\lceil B^{30.8}\rceil`$，按 $`j=\lfloor|w|/D\rfloor`$ 把 $`S`$ 分组。令

```math
 C_j=\sum_{w\in S_j}F_{Xw}F_{Yw},\qquad
 V_5=\sum_{|j_a-j_b|\ge2\ (a < b)} C_{j_1}C_{j_2}C_{j_3}C_{j_4}C_{j_5}.
```

五个位置有序。每个乘积中的五个频率绝对值相隔至少 $`D`$。本轮得到另一条纸面充分条件

```math
 \boxed{\mathbb E_q\sum_{\Omega}|V_5|^2\ll_\circ QK^7B^{4.9}
 \quad\Longrightarrow\quad
 \mathbb E_q A_{\rm orig}^2\ll_\circ B^{-p-0.08}.} \qquad (1)
```

左边尚未证明。两份五元组之间允许重复。这里直接利用原行对的支撑，跳过中段正谱估计。$`|\Omega|\ll_\circ QK^2`$，且 $`X=Y`$ 已排除。

## 一整组内先求和

记 $`T(X,Y)`$ 为[第 631 轮](631-dilation-moment.md)中 $`(h^2k,h^2k')`$ 的重数，$`W=\sum_j C_j^2`$。有逐素数估计

```math
 \frac1{HK^4}\sum_{X,Y} T W
 \ll_\circ \frac1K+\frac Q{K^3}+
           \sqrt{\frac QH}\frac D{K^2}. \qquad (2)
```

将各组平方展开。同一频率出现两次时，逐点总和 $`O_\circ(K)`$。异频率部分等于 $`2\,\mathrm{tr}(T U_0 U_0^*)`$ 的贡献，其中 $`U_0`$ 是[第 641 轮](641-column-trace.md)中仅保留两个频率同组的无序异对矩阵。总列数至多 $`O_\circ(KD)`$，其格拉姆矩阵的对角范数至多 $`O(Q)`$，非对角的平方和开根至多 $`O_\circ(\sqrt Q KD)`$。由 $`T`$ 半正定、迹至多 $`O_\circ(HK)`$、平方和开根至多 $`O_\circ(\sqrt H K)`$，作极分解得分子至多

```math
 O_\circ(HK^3+QHK+\sqrt{QH}K^2D).
```

要把各组列合在一起再作极分解。逐组分别付对角代价会多出组数。

## 五个位置间的相邻限制

记 $`C=P_{XY}=\sum_j C_j`$。对五个位置中任意一对组号相差至多一的事件用容斥。每个非空交集对应一张图，孤点各给出 $`C`$。一个有 $`a\ge2`$ 个点的连通分支取生成树。保留一条边，依次剥去其余叶子，每次至多三种组号且 $`|C_j|\le\sqrt W`$。最后一条边用

```math
 \sum_{|i-j|\le1}|C_i C_j|\le3W.
```

故该分支的绝对贡献至多常数倍 $`W^{a/2}`$。整个差满足

```math
 |C^5-V_5|\ll W(|C|+\sqrt W)^3,\qquad
 |C|^2\ll W+|V_5|^{2/5}. \qquad (3)
```

第二式在 $`|C|`$ 大于足够大常数倍的 $`\sqrt W`$ 时吸收第一式的误差即可，其余位置由 $`W`$ 覆盖。这里没有把组内各个频率先取模。

## 只补全比值上的行

第 631 轮的四次迹平均为 $`\mathcal T=\mathbb E_q\sum T|C|^2/(HK^4)`$。相同行坐标的代价至多 $`O_\circ(1/K)`$。在其余坐标上用 (3)，第一项由 (2) 控制。第二项用 $`\sum T^{5/4}\le\sum T^2\ll_\circ HK^2`$ 和赫尔德，得

```math
 \mathcal T\ll_\circ
 \frac1K+\frac Q{K^3}+\sqrt{\frac QH}\frac D{K^2}+
 \frac1{K^2}\left(\frac{\mathbb E_q\sum_\Omega |V_5|^2}{HK^2}\right)^{1/5}.
```

按第 643 轮直接用 $`1/K+1/H+\sqrt{\mathcal T}/L`$ 控制原量平方平均。代入 (1) 左侧假设，后两项开根除以 $`L`$ 再加回指数 $`p`$，依次得到

```math
 p-\ell-\kappa+(x-d)/4+15.4,\qquad
 p-\ell-\kappa/2+(x-d+4.9)/10 .
```

二者全窗均小于 $`-0.08`$。作比较，若直接把五个位置改成四个，即使平方和达到 $`QK^6`$，同样回代的中心指数仍为 $`27-11-20+34/8=0.25`$。第 631 轮每个比值的一次完整二矩也只给出四次迹上界 $`O_\circ(1/K+Q/(HK))`$。

下一步检验能否先把第一频率的少量比值另行控制，再用乘法特征正交改写其余比值上的平方和。

[RatioBlockB.lean](../lean/RatioBlockB.lean) 的 `B33.bratioblock_edge`、`B33.bratioblock_five`、`B33.bratioblock_scale`、`B33.bratioblock_moment`、`B33.bratioblock_window` 核验相邻边估计、五次项吸收、组内平方与五项二矩归一化、全窗余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RatioBlockB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
