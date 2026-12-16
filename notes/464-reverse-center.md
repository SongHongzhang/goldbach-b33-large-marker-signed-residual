# 按局部列和扣除大素数零频

**第 464 轮，2026-12-17。** [上轮](463-joint-moment.md)的完整矩含有未采到的零频。下面在反向四次矩中对每个局部列和单独减去平均，给出一个充分条件。重复列可以略去，四个不同列之间的估计仍待证。

## 方差及需要的量级

沿用上轮正频率满盒、同一对相异小素数、 $55.99\le s\le56$，写 $Z_j=(bX_j,\xi_j)$， $Y_i=(1/h_i,r_i)$， $g=qD$。令

```math
 T(x,\eta)=\sum_j d_j\chi_{(x,\eta)}(Z_j),\quad
 N(l,\lambda)=\sum_{Z_j+Z_k=(l,\lambda)}d_jd_k,\quad
 N_\lambda=\sum_l N(l,\lambda).
```

这里 $|d_j|\le1$，和行无关。令 $\Omega$ 为 $x\ne0$ 的全部频率，则

```math
 \mathcal T=\sum_\Omega |T|^4
 =g\sum_{l,\lambda}|N(l,\lambda)-N_\lambda/q|^2 . \qquad (1)
```

确实 $T^2$ 是 $N$ 的变换，首坐标为零的整层对应在 $l$ 上取平均。所有行点都互异且属于 $\Omega$。

令 $a=129-2s,c=4s-149,t=2s-107$，行列尺度分别为 $M=B^a,P=B^c$。只取[第 457 轮](457-ratio-cost.md)高度大于 $B^{37}$ 的比值，且要求[第 460 轮](460-local-rank.md)的 $\mathcal V_{q\tau}\le B^{12}P$。短比值由[第 456 轮](456-product-pair.md)处理。方差超标的组数为 $O(Q^2 B^{-12+o(1)})$。由第 457 轮式 (2) 和柯西，删去这些组损失的 $nm$ 合计，相对大素数与比值上的总尺度至多为 $B^{-6+o(1)}$，足以省过 $t\le5$。保留组有 $n\ll M$，且 $m\asymp P$，因第 460 轮的列数均值合计为 $\asymp P$，偏差至多 $\sqrt{DB^{12}P}=o(P)$。

以 $\mathbb A$ 表示对区间 $[Q,2Q]$ 的素数取平均，再对每个 $q$ 的全部非零比值取平均，未保留的组按零计。任意模长不超过一的行权 $e_i$ 满足

```math
 \mathbb A\left|\sum_i e_i T(Y_i)\right|
 \ll M^{3/4}(\mathbb A\mathcal T)^{1/4}.
```

要比 $MP$ 省超过 $t$ 个指数单位，只需对某个固定 $\delta>0$ 有

```math
 \boxed{\mathbb A\sum_{l,\lambda}|N(l,\lambda)-N_\lambda/q|^2
 \ll B^{6s-168-\delta}.} \qquad (2)
```

这里 $4c+a-4t-129=6s-168$。也可将小素数对一并平均。该条件仅用于本段的同对部分。

## 只减原点差多少

在 $d_j=1$ 时，保留组上有

```math
 \sum_{\eta\ne0}|T(0,\eta)|^4\asymp P^4B^{-33}.
```

取一个模 $u$ 的坐标，所有列在此坐标非零。只让对应的对偶坐标非零并合计 $T$，结果为 $-m$，故四次和至少为 $m^4/(u-1)^3$。

上界先用第 460 轮的列数均值。它在单位四元组上为常数乘 $1+O(B^{11}/K)$，因每个余类的区间计数误差至多一，取逆和缩放是置换。常数部分的总质量为 $\asymp P$。对一个模 $p$ 的坐标，均匀单位概率的非平凡特征值为 $-1/(p-1)$，故四次和连同零频是 $1+(p-1)^{-3}$。四个因子相乘后减一，得到 $O(B^{-33})$。端点误差的四次合计至多 $O(D(P B^{11}/K)^4)$。最后列数偏差的四次和至多为二次和的平方，即 $O((DB^{12}P)^2)$。后二项均小于主项。故单位权下只删原点已经足够消除这一层的障碍。式 (1) 对一般列权也可直接使用。

## 重复列的消去

把每个频率处的 $|T|^4$ 展开，仅取四个列编号两两不同的项，合计 $\Omega$ 后记为 $A$。交换正负两边说明 $A$ 为实数。由容斥，

```math
 \mathcal T\ll \max(A,0)+g m^2 . \qquad (3)
```

按四个位置的相等关系作分拆。含至少两个位置的块，其加权和模长至多 $m$，单点块贡献 $T$ 或其共轭。除全单点外，块长为 $2+1+1,3+1,2+2,4$。各分拆的容斥系数为绝对常数，故每个频率的差至多为常数乘 $m|T|^2+m^2$，其中 $m|T|$ 已吸收。对频率合计并用柯西，得

```math
 \mathcal T\le A+O(m\sqrt{g\mathcal T}+gm^2).
```

吸收平方根项即得 (3)。因 $2c+17<6s-168$，余项足够小。这一步不要求不同列有不同的 $Z_j$。

等价地， $A/g$ 是四个互异列在局部列和相等时，给大素数处的相等指标减去 $1/q$ 后的加权和。这里只需控制其正部。下一步把相同列编号放宽到相同的一组列，检验局部余类与完整整数坐标能否一起使用。

[ReverseCenterB.lean](../lean/ReverseCenterB.lean) 的 `B33.brvcz_var`、`B33.brvcz_bad`、`B33.brvcz_exponents`、`B33.brvcz_absorb`、`B33.brvcz_repeat` 核验实数方差恒等式、例外阈值、目标指数和吸收重复项所用的不等式。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ReverseCenterB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
