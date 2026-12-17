# 先求两端权的和，再取唯一整数和

**第 496 轮，2026-12-17。** [上轮](495-packed-ratio.md)说明，固定两个 $`k`$ 后再逐组付平方根不够。这里改变取样时机。仍用[第 486 轮](486-scalar-mean.md)筛过的组和行及同对正频率满盒，暂时不加五个位置之间的局部限制。取素数 $`2K < F\le2\lceil 2K\rceil`$。对两列乘权

```math
 W=F\mathbf1_{a_1+a_2=k_1 k_2+t\bmod F},\qquad a_j=k'_j.
```

给定 $`k_1,k_2`$ 后至多一个整数和，平移 $`t`$ 可逐组任选。

## 按相同整数对的列数分层

记整数对 $`(k,a)`$ 的列数为 $`d_{ka}`$。有

```math
 \mathbb E_\tau\sum_{k,a}d_{ka}^2\ll B^{o(1)}P . \qquad (1)
```

同一对上 $`w/w'`$ 固定，因 $`K^2 < q`$，交叉相乘得到整数等式。按一边的乘积数另一边的因子，有 $`K^{2+o(1)}`$ 种选择。再取 $`k,a`$，每次至多两个比值。除以比值数即得。

在 $`d\le d_{ka} < 2d`$ 的倍比层内，记实际列数为 $`m_d`$，$`V`$ 为[第 457 轮](457-ratio-cost.md)的层内矩阵，取原移位。置 $`J=VV^*`$。用 $`T_d`$ 表示

```math
 \max_{|e_i|\le1}
 \left|\sum_{i,l,r,j,h}\overline{e_i}e_r
 V_{ij}\overline{V_{lj}}V_{lh}\overline{V_{rh}}W(j,h)\right| .
```

$`j,h`$ 是两列。未保留组和非单位移位取零。则

```math
 \boxed{G(N)\ll B^{-5.5+o(1)}+
 \sum_d\left(\mathbb E\frac{m_d^2 T_d}{M^3P^4}\right)^{1/4}.} \qquad (2)
```

## 两个行端点提供一次吸收

在 $`\mathbb F_F^2`$ 上，$`W-1`$ 的算子范数至多 $`F^{3/2}`$。展开成非零频率 $`b`$，两侧的 $`a`$ 频率分别正交，给因子 $`F`$。$`k`$ 上的矩阵 $`e_F(-bk_1 k_2)`$ 行正交，给 $`\sqrt F`$。拉回层内重复标签后范数至多 $`U=2dF^{3/2}`$，因为两侧合并标签的映射范数各至多 $`\sqrt{2d}`$。

令 $`X=\max_{|e_i|\le1} e^*J^2 e`$，$`n`$ 为行数。对达到最大值的 $`e`$，先求两端和，得到向量 $`V^*e`$ 及其共轭。对每个中间行，这两个向量各坐标只再乘单位。因此

```math
 X\le T_d+nU\Vert V^*e\Vert_2^2
 \le T_d+nU\sqrt{nX},\qquad X\le 2T_d+n^3U^2 .
```

层内有界行列权的矩阵和模长 $`L_d`$ 满足 $`L_d^4\le m_d^2 n X`$。故除以 $`MP`$ 后第二项的总代价至多

```math
 \sum_d\frac{\sqrt{\mathbb E m_d U}}P
 \ll B^{o(1)}(F^{3/2}/P)^{1/2}
 \le B^{-7.4875+o(1)} .
```

此处用 $`n\ll M`$、(1) 和层数为对数级。加回此前删组删行的代价即得 (2)。若在展开三行后才取算子范数，就没有 $`\sqrt X`$ 可吸收。

不分层时，用标签重数向量直接估计取样总权与列数平方之差，模长至多 $`F^{3/2}\sum d_{ka}^2`$。故非零权的列对数平均至多 $`O(P^2/F)`$，中心为 $`O(B^{110})`$，须补回 $`F`$。这一结论包括跨层列对。式 (2) 并未估计所余的带符号和。下一步在平移中加线性项，检验能否保留全部局部限制。

[AffinePairB.lean](../lean/AffinePairB.lean) 的 `B33.bafrz_pair`、`B33.bafrz_lift`、`B33.bafrz_absorb`、`B33.bafrz_weight`、`B33.bafrz_scales` 核验同余换元、短区间提升、平方吸收、层权和指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/AffinePairB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
