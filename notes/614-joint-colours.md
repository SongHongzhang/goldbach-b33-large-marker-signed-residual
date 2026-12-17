# 每个联合标签只抽一次颜色

**第 614 轮，2026-12-17。** 采用[第 604 轮](604-arc-input.md)的剩余矩阵和[第 596 轮](596-joint-square.md)的联合标签 $`i=(k,\rho)`$，$`Y=\sum_iY_i`$，$`Y_i`$ 厄米。保留实际共同单位。取 $`2\le J\le B^{26.8}`$。给每个联合标签独立取一个随机量，所有中点共用。对 $`Y^2`$ 的每条路径，在原权和原相位上乘以下两种权之一。

- 若 $`J`$ 为整数，取均匀颜色 $`a_i\bmod J`$，乘 $`J{\bf1}_{a_i=a_j}`$。
- 取均匀圈变量 $`\theta_i`$，乘 $`W_J(2(\theta_i-\theta_j))`$，其中 $`W_J(t)=J(1-J\|t\|_{\mathbb T})_+`$。

两种做法中 $`i,j`$ 是两边标签。随后排除两列重复、首尾同行，并避开逐中点预先指定的至多 $`B^{16.5}`$ 个完整相位差。余下矩阵 $`P`$ 满足

```math
 \boxed{\left\langle
   \big(\mathbb E\|P-Y^2\|_{\rm op}\big)^{1/2}
 \right\rangle\ll_\circ UB^{-0.1}.} \qquad (1)
```

这里与[第 613 轮](613-simultaneous-translations.md)的区别在于随机量直接按联合标签选择。保留概率分别为 $`1/J`$ 和 $`2/J`$，指两个不同标签在删项前的概率。不再要求跨小分母的同格计数。没有得到对原相位差的窄弧限制。

## 原平方外的输出

用一套特征向量 $`(1,u_i)`$ 写出乘权为两向量的内积。颜色版本取所有模 $`J`$ 的字符，圆周版本以 $`\sqrt{\tau_r(J)}e(2r\theta_i)`$ 为各分量，$`\tau_r`$ 为三角核系数。取出零频后有

```math
 \mathbb E u_i=0,\qquad \|u_i\|^2=J-1,\qquad
 X=\sum_i u_i\otimes Y_i .
```

未删平方恰为 $`Y^2+X^*X`$。如要只留第一列或第二列重复，令 $`g(i)=k`$ 或 $`g(i)=\rho`$，把输出另按 $`g`$ 分到直和分量，即把 $`Y_i`$ 换成 $`e_{g(i)}\otimes Y_i`$。此时原平方改为 $`\sum_g(\sum_{i:g(i)=g}Y_i)^2`$。取 $`g(i)=i`$ 则是交集。

令 $`S=\sum_i Y_i^2`$。上述任一版本的独立中心化块，右平方和为 $`(J-1)S`$，左平方和满足

```math
 \sum_i (u_i u_i^*)\otimes(e_{g(i)} e_{g(i)}^*)\otimes Y_i^2
 \preceq (J-1)I\otimes I\otimes S .
```

未分组时取常值 $`g`$。由上轮的对称化与高次矩，$`\mathbb E\|X\|_{\rm op}^2\ll_\circ J\|S\|_{\rm op}`$。圆周版本对称化后同样只有多项式维的像空间。因 $`\langle\|S\|_{\rm op}^{1/2}\rangle\ll_\circ UB^{-13.545}`$，新增各项开根后平均至多为 $`O_\circ(UB^{-0.145})`$。

也可以先把完整中点分成任意不相交的块，并按块和标签独立抽取。令 $`Q_d`$ 为各块投影，把上式中的 $`Y_i`$ 换成 $`Q_dY_i`$。右平方和不变，左边上界的 $`S`$ 换成 $`\sum_dQ_d S Q_d`$，范数不增。

两种原始重复平方和分别按[第 587 轮](587-square-path.md)和第 604 轮的正调制平方和控制，交集是 $`S`$。随后取首尾异行，如上轮只需另扣原平方的主块。以上各项均满足 (1)。

## 指定差不另付整个峰值

固定中点和一个标签。设某个预先指定的关系在两侧度数均至多 $`D_q`$。先排除两列重复，再与该关系相交。给定当前标签的随机量，其余邻点各自独立，落入核支集的概率至多 $`2/J`$。若命中数为 $`N`$，则

```math
 \mathbb E 2^N\le(1+2/J)^{D_q}\le\exp(2D_q/J).
```

在同一素数的全部中点、标签与两个方向取最大值。用最大值的指数不超过各指数之和，再用对数凹性，有 $`\mathbb E\max N\ll\log B+D_q/J`$。无需各行之间独立。由两侧绝对和，乘权后该关系矩阵的期望范数至多 $`O_\circ(J+D_q)`$。按[第 595 轮](595-middle-relations.md)直和分解，再乘 $`\|S\|_{\rm op}`$ 即可。限制首尾异行至多再乘二。

特别地，可取 $`D_q\le B^{26.8}`$。若关系由完整相位差给出，按[第 598 轮](598-full-phase.md)用每个相位最大原像数乘指定值数估计 $`D_q`$。开根平均后的指数至多 $`(16.5-16.74)/2=-0.12`$。这证明 (1)。若在看到随机颜色后才指定关系，邻点的条件独立不能这样用。

在 $`J=2,3,5,9`$ 的小整数矩阵试算中，对全局或逐点用色、无分组及两种重复分组核对 320 次中心化平方恒等式。有限检验不涉及渐近节省。

目前随机量按联合标签抽取。接下来尝试用两列各自的随机表之和作为平移，同时把真实相位放进支集限制。

[JointColourB.lean](../lean/JointColourB.lean) 的 `B33.bjointcolour_shift`、`B33.bjointcolour_center`、`B33.bjointcolour_load`、`B33.bjointcolour_schur`、`B33.bjointcolour_margin` 核验奇频换元、有限颜色中心化恒等式、碰撞计费、两倍乘积界及指数余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/JointColourB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
