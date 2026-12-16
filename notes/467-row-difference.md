# 先去掉列权，再区分实际行差

**第 467 轮，2026-12-17。** [上轮](466-common-spike.md)的反例依赖列权。这里先在列上使用柯西不等式。由此得到无权变换在实际行差上的充分条件。除去可控项后，所有差只看大素数坐标就已互异。

## 无权变换

沿用[第 463 轮](463-joint-moment.md)的同对正频率满盒。取 $55.99\le s\le56$，写 $M=B^a,P=B^c$，其中 $a=129-2s,c=4s-149$，需省过 $t=2s-107$。用[第 464 轮](464-reverse-center.md)的长比值和列数方差筛选，不作第 465 轮的删列。故 $n\ll M,m\ll P$。以下 $\mathbb E$ 在该轮的平均外再平均相异素数 $u,v\asymp B^{11}$，允许从各自固定倍比段选取，未保留组按零计。

令 $Y_i=(1/h_i,r_i)$、 $Z_j=(bX_j,\xi_j)$，保留实际局部坐标。对任意模长不超过一的行列权，

```math
 T_0(y)=\sum_j\chi_y(Z_j),\qquad
 \left|\sum_{i,j}e_i d_j\chi_{Y_i}(Z_j)\right|^2
 \le m\sum_{i,l} e_i\overline{e_l}\,T_0(Y_i-Y_l)
 \le m\sum_{i,l}|T_0(Y_i-Y_l)|.
```

右侧最后一和的尺度是 $M^2P$，故要省过 $2t\le10$。以下删除都在该和中，按单项 $O(P)$ 计。

## 只看大素数的行差

对每个 $q$，除去占比至多 $B^{-16+o(1)}$ 的比值。余下各组中，限两个整数行向量 $(h_i,h_i'),(h_l,h_l')$ 不共线，则

```math
 (i,l)\longmapsto h_i^{-1}-h_l^{-1}\pmod q
```

为单射。证明沿用[第 458 轮](458-ratio-lattice-moments.md)的短基。每个基长段里， $h_i=\alpha(x_i+z y_i)\bmod q$，小向量在大小 $O(M)$ 的矩形内， $z$ 至多对应常数个比值。若两差相等，考虑

```math
 \frac1{x_i+Z y_i}-\frac1{x_l+Z y_l}
 -\frac1{x_j+Z y_j}+\frac1{x_k+Z y_k}.
```

若非恒零，清分母后每个四元组至多给出三个 $z$，故全部这类比值占比至多 $B^{o(1)} M^4/q$，而 $4a-85<-16$。若恒零，按本原方向分组。不同方向在模 $q$ 下仍不同，因行列式大小为 $O(M)<q$。每个非水平方向有自己的极点，水平组由余下常数项确定。每组至少两项。前两个方向不同，因此只有两对。每对中两个带符号倒数相消，向量模 $q$ 相同或相反，因坐标足够短，在整数上也相同或相反。行的首坐标为正，排除了相反。故 $i=j,l=k$，得到单射。

所有共线有序对，包括相同行，在全部比值中共至多 $O(H^2\log(2H))$ 个。按正本原方向的最大坐标 $d$ 计，有 $O(d)$ 个方向，各至多 $H/d$ 个倍数。每个行向量决定唯一比值。平均即 $O(M\log B)$ 个，相对节省 $a$。

## 局部坐标和可删的高值

非共线两行的两个整数坐标分别不同，因给定其中一个就能恢复另一个。每个非零差 $h_i-h_l$ 或 $h'_i-h'_l$ 绝对值不超过 $H$，在小素数段只有常数个素因子。先放宽行的互素条件再数，平均后损失的行对比例至多 $B^{-11+o(1)}$。因此可令两个局部模数上的四个差坐标均非零。这一步使用小素数平均。

此外每组可再删 $B^{23.9}$ 个任意指定的首坐标值，包括看过变换后选出的高值。由单射，损失比例至多 $O(B^{23.9-2a})$，且 $2a-23.9\ge 2t+0.1$。

## 剩下的二次或四次均值

令 $\mathcal D$ 是保留的行差集，每组至多 $O(M^2)$ 项。由柯西或 Hölder，以下任一项对某个固定 $\delta>0$ 成立即足够，

```math
 \boxed{
 \begin{aligned}
 \mathbb E\sum_{y\in\mathcal D}|T_0(y)|^2
   &\ll P^2 B^{686-12s-\delta},
 \\ \mathbb E\sum_{y\in\mathcal D}|T_0(y)|^4
   &\ll P^4 B^{1114-20s-\delta}.
 \end{aligned}} \qquad (1)
```

因为两个指数在减去 $\delta$ 前分别为 $2a-4t,2a-8t$。在 $s=56$ 时它们为 $14,-6$。首坐标虽然互异，但局部坐标随之变化，不能把它们固定后直接用大素数正交。下一步固定大素数处的移位，只对两个局部移位作平均，检验第一式。实际移位由同一个整数决定，逐个整数的结论仍待证明。

[RowDifferenceB.lean](../lean/RowDifferenceB.lean) 的 `B33.brdfz_same`、`B33.brdfz_pair`、`B33.brdfz_det`、`B33.brdfz_scale`、`B33.brdfz_fourth`、`B33.brdfz_local` 核验倒数差的分母、配对、行列式、指数比较与整数同余。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RowDifferenceB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
