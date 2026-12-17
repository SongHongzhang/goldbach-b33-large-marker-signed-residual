# 叶端的关系可以用平均度数定向

**第 570 轮，2026-12-17。** 在[上轮](569-oriented-path.md)的两步路径中，叶端行和中间频率分别可以移出一类复矩阵。若只关心一批叶端行之间的配对，允许度数很不均匀。只要度数的 $`3/2`$ 次平均达标，就能按度数调整定向。

## 先定权，再选中间行

沿用上轮 $`X_0,\Phi_h,B_0,W_0,J`$。逐素数给每个有符号行坐标一个数 $`s_h\ge1`$，满足

```math
 \left\langle\sum_h s_h^{3/2}\right\rangle\ll_\circ H . \qquad (1)
```

置 $`x_h=(1+\Phi_h/X_0)^{1/2}`$。从 $`x_hs_h`$ 较大的一端指向较小的一端，平局用固定顺序。取 $`p_h=x_h^2 s_h`$。由上轮式 (1)，$`\langle\sum_h x_h^6\rangle\ll_\circ H`$。用 $`3x_h^2s_h\le x_h^6+2s_h^{3/2}`$，故总权平均仍是 $`O_\circ(H)`$。

重新构造 $`v_{h,e}=p_h^{-1/2}M_ec_j`$。因 $`1+L^2\sqrt{\Phi_h}\ll(1+L^2\sqrt{X_0})x_h`$，上轮逐边估计变为

```math
 s_j\|v_{h,e}\|^2\ll_\circ B_0
 \frac{x_h x_j s_j}{x_h^2 s_h}\le B_0\cdot O_\circ(1).
 \qquad (2)
```

原二次型在新的定向下仍等于两倍实部乘 $`L^2`$。下面的删项都在这个新平方内进行。

## 三个算子范数

固定 $`q,h`$。一条出边 $`e=(j,w,w')`$ 可按叶端行 $`j`$ 或中间频率 $`w`$ 分组。置

```math
 Y_j=\sqrt{s_j}\sum_{e:\,j(e)=j}\alpha_e v_{h,e},\qquad
 Z_w=\sum_{e:\,w(e)=w}\beta_e v_{h,e}.
```

乘子模长至多一，可以逐边指定。把所有组的范数平方在 $`h`$ 上合计、再取素数平均，分别有

```math
 \left\langle\sum_{h,j}\|Y_j\|^2\right\rangle\ll_\circ B_0 W_0,\qquad
 \left\langle\sum_{h,w}\|Z_w\|^2\right\rangle\ll_\circ B_0 W_0 J .
```

这是 (2) 与上轮两种重复的计数。取另一份组向量时允许更换乘子，原向量仍须共用。给定逐 $`q,h`$ 的复矩阵 $`A`$，考虑 $`\sum_{i,j} A_{ij}\langle P_i,Q_j\rangle`$。先按向量坐标逐个用算子范数，再对坐标、行和素数用柯西。下列三种情形都可以从路径和中移出，代价至多 $`O_\circ(HU^2 B^{-0.08})`$。

| 分组 $`P,Q`$ | 允许的算子范数上界 |
| --- | --- |
| 叶端与叶端 | $`B^{16.2}`$ |
| 中间与中间 | $`B^{1.7}`$ |
| 叶端与中间，或交换 | $`B^{8.95}`$ |

前两项用上轮 $`-16.29,-1.78`$ 的界，交叉项取几何平均。叶端分组含有 $`\sqrt{s_j}`$，所以表示原来未加权的系数时，应在该侧把矩阵除以这个因子。

## 不规则关系

设要删的叶端系数为 $`R_{ji}`$，每个 $`j`$ 上其绝对行和与绝对列和都至多 $`d_j`$。允许 $`R`$ 依赖中间行，$`d_j`$ 必须是对所有中间行适用的共同上界。若

```math
 \left\langle\sum_j d_j^{3/2}\right\rangle
 \ll_\circ H B^{24.3},
```

取 $`s_j=1+d_j/B^{16.2}`$ 即满足 (1)。矩阵 $`A_{ji}=R_{ji}/\sqrt{s_js_i}`$ 的算子范数至多 $`B^{16.2}`$。确实，将输入输出向量分别除以 $`\sqrt{s_i},\sqrt{s_j}`$ 后，对每项用两倍乘积界，行和列各自只付 $`d_j/s_j`$ 的上界。此法对支集内的任意相位都成立，甚至可以先对组内每对边的内积取模，再用各组中范数的和重复上述估计。

表中一般复矩阵的结论针对完整分组。任意删掉其中若干系数可能增大算子范数。组合多种删项时，须检查实际相减的矩阵或单算交集。对于模长有界的指示函数，若交集属于上轮的两种重复，直接用 (2) 取模即可。

下一步用叶端行之间的平方比值来定义关系。它同时记录了两条边的本原列比值。以上仅是可删项的判据，剩下的带符号路径和仍开放。

[LeafCostB.lean](../lean/LeafCostB.lean) 的 `B33.bleafcost_orient`、`B33.bleafcost_weight`、`B33.bleafcost_cross`、`B33.bleafcost_sum`、`B33.bleafcost_budget` 核验定向比较、三次权的乘积控制、带权平方上界、非负乘积及三项余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/LeafCostB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
