# 四个核的分离矩形只需估非零加法频率

**第 658 轮，2026-12-19。** [第 657 轮](657-inverse-fejer.md)的十六因子卷积仍有一个未知的零频。这里延长[第 656 轮](656-eight-fejer.md)的费耶尔核，把八个位置减为两个。完整行上这时可以直接控制零加法频率。下面两组参数分别给出充分条件。

```math
 \begin{array}{c|cc}
 &R& M\\ \hline
 \text{短版}&\lceil B^{27}\rceil &B^{40.7}\\[2pt]
 \text{长版}&\lceil B^{x-d-0.05}\rceil &B^{70.7}
 \end{array}
```

中心 $`x=85,d=51`$ 时，长版的加法频率长度指数为 $`33.95`$。两版都要求保留四个核的符号。

## 矩形与待证上界

沿用第 656 轮的参数窗与倍比段，现从一开始分段，即 $`1\le U\le P\ll_\circ K`$，$`|k|,|k'|\in[P,2P)`$，$`|w|,|v|\in[U,2U)`$。按以下规则选有序矩形。

1. 第一对须满足 $`\big||k|-|k'|\big|\ge M/U`$。
2. 按 $`D=\lceil M/P\rceil`$ 把第二盒的绝对值分组，组号为 $`\lfloor |w|/D\rfloor`$。沿用第 656 轮的冲突定义，两个组中只要有两个绝对值分别乘以 $`|k|`$ 或 $`|k'|`$ 后相差小于 $`M`$，即视为冲突。只选 $`w,v`$ 所在两组不冲突的矩形。

由此 $`\mathcal M=(kw,k'w,kv,k'v)`$ 中四个数的绝对值两两相隔至少 $`M`$。记 $`\alpha=b/g`$，令

```math
 V(h)=\sum_{\rm rectangles}\prod_{m\in\mathcal M}
 \mathcal K_q(\alpha^2/(h^2m)),\qquad
 Z_q=\sum_{0 < |a| < R}(1-|a|/R)\sum_{h\ne0\bmod q}e_q(ah)V(h).
```

两版均有纸面归约，左边只需单侧上界，在各倍比段上一致，允许逐素数选段。

```math
 \boxed{\mathbb E_q (Z_q/R)\ll_\circ QK^3 B^{-27}
 \quad\Longrightarrow\quad
 \mathbb E_q A_{\rm orig}^2\ll_\circ B^{-p-0.10}.} \qquad (1)
```

左边尚未证明。换 $`t=ah`$，则相位变为 $`e_q(t)`$，四个核的公共参数变为 $`a\alpha`$，矩形限制完全不变。

## 完整行上的绝对总量

对所选第一对，按第 656 轮记 $`C_j,C=\sum C_j,W=\sum C_j^2`$。冲突组的度数有绝对上界，因而

```math
 \left|V(h)-\sum_{\rm selected\ pairs} C^2\right|
 \ll \sum_{\rm selected\ pairs} W .
```

对每个 $`k\ne k'`$ 和任一第二盒子集 $`S'`$，令 $`C_{S'}`$ 为只取该子集的和。按[第 631 轮](631-dilation-moment.md)的完整二矩，以 $`z=\alpha^2/h^2`$ 补全，每值至多两次，得到

```math
 \sum_{h\ne0} C_{S'}^2
 \ll q|S'|+\sqrt q |S'|^2\ll q|S'|.
```

末步用 $`K=o(\sqrt q)`$ 并留足截频余量。对整盒和各组分别使用，得到 $`\sum_{h\ne0}|V(h)|\ll_\circ QK^3`$。这里绝对值放在矩形求和之后。由 $`R\gg B^{27}`$，

```math
 \frac1R\sum_{h\ne0}\Phi(h)V(h)
 =Z_q/R+O_\circ(QK^3 B^{-27}).
```

这便消去了零加法频率。两版的实际行均满足 $`R|h|=o(q)`$，故 $`\Phi(h)\ge R/4`$。要把非负的 $`C^2`$ 从完整行缩回，还要控制 $`\sum_h\Phi(h)\sum W`$。

## 两种组内估计

短版用 $`W\ll UD`$，因为每组至多 $`2D`$ 个频率。又 $`D\ll M/P`$，所以

```math
 \sum_{h\ne0}\Phi(h)\sum_{k,k'} W
 \ll QP^2UD\ll_\circ QK^2M.
```

长版设 $`a_h`$ 为第一盒乘 $`h^2`$ 后的指示向量，$`A_\Phi=\sum_{h\ne0}\Phi(h)a_ha_h^*`$。有

```math
 \mathrm{tr}(A_\Phi)\ll QP,\qquad
 \|A_\Phi\|_{\rm HS}^2\ll_\circ QRP^2.
```

确实，展开平方时第一盒两份比值相等可提升为整数等式，四元组至多 $`O_\circ(P^2)`$ 个。固定一行后另一行至多两种，先用 $`\max\Phi\le R`$，再对原行用 $`\sum\Phi\le q`$。

按[第 641 轮](641-column-trace.md)的极分解，同组无序异对至多 $`O(UD)=O(M)`$ 列。对角算子范数 $`O(Q)`$，非对角平方和开根 $`O(\sqrt Q M)`$。将所有组的列合并并加回同频率项，得

```math
 \sum_{h\ne0}\Phi(h)\sum_{k,k'} W
 \ll_\circ QK^3+Q^2K+Q\sqrt R K M .
```

如果把短版的 $`R`$ 与长版的 $`M`$ 直接合用，后两项回代的中心指数加回 $`p`$ 为 $`2`$ 和 $`1.6`$，均超支。这只是这份上界的限制。

## 第一对的近邻留在实际行

相同第一频率付归一化代价 $`O_\circ(1/K)`$。其余未选第一对至多 $`O(PM/U)`$ 个。在实际行中照[第 653 轮](653-ratio-mellin.md)交换两盒。行重数矩阵的迹和平方和开根分别为 $`O_\circ(HU)`$ 和 $`O_\circ(\sqrt H U)`$。未归一的代价至多

```math
 O_\circ(QHU+\sqrt{QH}\,U(PM/U)).
```

这里保留 $`U`$ 才能消掉近对个数中的分母。这项也覆盖没有任何第一对通过筛选的段。

按第 656 轮对所有倍比段合并。四次迹分母为 $`HK^4`$，完整行加权项另除以 $`R`$。开根除以 $`L`$ 后，第一对的近邻由长版的下列指数覆盖。加回 $`p`$ 后，(1) 假设项、短版组内项、长版列对角和非对角项对应的指数依次为

```math
 \begin{aligned}
 &p-\ell+(x-d-27-\kappa)/2,\qquad
 p-\ell+(x+40.7-27-d-2\kappa)/2,\\[2pt]
 &p-\ell+(2x-r-d-3\kappa)/2,\qquad
 p-\ell+(x+70.7-r/2-d-3\kappa)/2,\qquad r=x-d-0.05 .
 \end{aligned}
```

中心分别为 $`-0.5,-0.15,-1.475,-0.1375`$，全窗均小于 $`-0.10`$。由[第 643 轮](643-spectral-tail.md)的四次迹归约得到 (1)。下一步对 $`a`$ 作乘法变换，利用完整行绝对总量和素数平均，检查可移出多大的特征集合。

[RectModB.lean](../lean/RectModB.lean) 的 `B33.brectmod_phase`、`B33.brectmod_cross`、`B33.brectmod_small`、`B33.brectmod_hs`、`B33.brectmod_budget`、`B33.brectmod_window` 核验加法伸缩、同位置分离、短版组内计数、权上界、长版归一化和全窗指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RectModB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
