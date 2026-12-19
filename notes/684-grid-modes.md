# 先固定行列排列，再逐模选择分块

**第 684 轮，2026-12-20。** [第 683 轮](683-box-modes.md)要求在选择小分母前分块。本轮先筛掉一批公共位置，余下的矩形分划可以随素数和小分母同时变化。行和第二频率都可以先任意重排。另把移出部分的对角估计改进一个公共因子。

## 结论

沿用上轮的余窗、变量和投影秩尺度 $`D`$。取

```math
 0\le e\le\min(r_0+\ell+\gamma/2-p/2-0.05,\ r_0-p-t-0.10),
 \qquad T=B^e,\quad A_*=HK/T.
```

两上限在全窗分别大于 $`2.11,1.884`$，中心为 $`3.45,1.90`$。用涵盖全部素数的共同非零整数盒。先各选一个与素数无关的行排列和第二频率排列。逐素数存在保留集 $`\mathcal G_q`$，使下述选择同时适用。

逐 $`q,u`$ 将排列后的盒分为不交的区间直积，记第 $`i`$ 块面积为 $`A_i`$。任取正交投影满足

```math
 \sum_i (A_i+A_*)\,\mathrm{rank}(\Pi_{qui})\ll_\circ HKD. \qquad (1)
```

则上轮式 (2) 仍成立，投影下标按该 $`q,u`$ 的分块取。例如每组至多 $`O_\circ(T)`$ 块、每块秩至多 $`D`$ 即可。这里允许块的大小很不均匀。没有断言实际配对的余项已经足够小。

## 筛掉任意位置时保留余类

固定素数，任取一批 $`(h,w)`$，以 $`f_q`$ 表示其大小除以 $`HK`$。用[第 632 轮](632-partial-mass.md)的 $`F_h,M_h,\delta_q`$。令 $`P_h`$ 投到入选的第二频率坐标，$`R=gL^2`$。则

```math
 \frac1H\sum_h\|F_hP_h\|_{\rm HS}^2
 \ll_\circ \frac{f_q}R+\theta(1+\sqrt{\delta_q}). \qquad (2)
```

为证此式，按[第 633 轮](633-frame-gram.md)写 $`RF_h=X_h J_hY_h^*`$，省略行下标。令 $`Z=Y^*P_hY`$，$`z=\|Z\|_{\rm HS}`$，$`a,b`$ 分别为 $`X^*X,Y^*Y`$ 的异对部分的平方和开根。因 $`0\le Z\le Y^*Y`$，且同对部分的算子范数及 $`\|J\|_{\rm op}`$ 至多任意小幂，

```math
 z^2\le\mathrm{tr}(ZY^*Y)\ll_\circ\mathrm{tr}Z+bz,\qquad
 R^2\|F_hP_h\|_{\rm HS}^2
 =\mathrm{tr}(X^*XJZJ^*)\ll_\circ\mathrm{tr}Z+az
 \ll_\circ\mathrm{tr}Z+a^2+b^2 .
```

每个入选的 $`w`$ 在每对小模数下只有一个余类标签，故只贡献 $`O_\circ(R/K)`$ 的迹。由第 633 轮式 (2) 合计即得 (2)。用大素数核逐项有界，$`H^{-1}\sum_h\|M_hP_h\|_{\rm HS}^2\ll_\circ f_q`$。所以这批位置在原和中的贡献平方至多

```math
 O_\circ\left(f_q^2/R+\theta f_q(1+\sqrt{\delta_q})\right). \qquad (3)
```

这里的选择必须对所有小模数共用。由 $`\mathbb E_q\delta_q\ll_\circ K^2/Q`$ 和柯西，只须 $`(\mathbb E_q f_q^2)^{1/2}\ll_\circ T/R_0`$ 即可达到 $`B^{-p-0.10}`$ 的目标。

## 固定矩形的方差二矩

先取两个固定子集 $`I,W`$，令 $`A=|I||W|`$。仍用上轮两个主特征给出的 $`M(z)`$，写 $`V_q=\sum_{z\ne0}|N(z)-M(z)|^2`$。则

```math
 \mathbb E_q V_q^2\ll_\circ A^2. \qquad (4)
```

事实上，行特征和记为 $`U_q(\chi)`$。列特征和的四矩至多 $`O_\circ(q|W|^2)`$，故乘法正交后先作柯西，有

```math
 V_q^2\ll_\circ\frac{|W|^2}q\sum_{\nu\ne1}|U_q(\nu)|^4.
```

写 $`c_n`$ 数 $`I`$ 中两行的整数乘积为 $`n`$ 的有序对。则 $`U_q(\nu)^2=\sum c_n\nu(n)`$，且 $`\sum c_n^2\ll_\circ |I|^2`$。对任意固定系数，令 $`C(t)=\sum_{|n|\le N} c_n e(nt)`$。非平凡特征的加法变换在非零频率上为共轭特征乘模长为 $`\sqrt q`$ 的高斯和，见[第 620 轮](620-fibre-windows.md)。故乘法正交给出

```math
 \sum_{q}\sum_{\nu\ne1}\left|\sum_n c_n\nu(n)\right|^2
 \le\sum_q\sum_{j=1}^{q-1}|C(j/q)|^2
 \ll (Q^2+N)\sum_n |c_n|^2. \qquad (5)
```

第二步可直接证明。所有不同分数在圆周上相隔至少常数倍 $`Q^{-2}`$。在每个点旁取互不相交的同尺度小区间，点值平方由区间内平方均值加上 $`2\int|CC'|`$ 控制。合计后用柯西和帕塞瓦尔，$`\|C'\|_2\le2\pi N\|C\|_2`$。取 $`N\ll_\circ H^2=o(Q^2)`$ 即得 (4)。

## 用共同网格保留逐模选择权

排列后用空位把两边长度分别补到二的幂。用二分网格的全部矩形，限于格子面积 $`A'`$ 至少为 $`A_*`$ 的块。每对层次这样的块至多 $`O_\circ(T)`$ 个，层次数只损对数。块内实际面积 $`A\le A'`$。在每块移出所有 $`N(z)>4A'/(q-1)`$ 的表示。由上轮尾界及 (4)，移出数的素数均方根至多 $`O_\circ(Q A/A')\ll_\circ Q`$。对所有块的并用三角不等式就有 $`\|f_q\|_2\ll_\circ T/R_0`$。若共同盒不足一个阈值面积，可事先用空位补足。

余下对任意区间直积，先将两边长度各向上取到最近的二次幂。若面积仍不足 $`A_*`$，再逐次加倍未满的一边，直到满足。所得格子面积至多 $`4(A_i+A_*)`$，原块至多接触四个同层格子。因此每个非零乘积余类在保留部分最多出现 $`O((A_i+A_*)/Q)`$ 次。这一结论同时覆盖所有选法。此后才逐小分母分块。用上轮的完整二矩和 (1)，各块合计仍为 $`O_\circ(HD)`$，其余开根和投影步骤不变。

下一步检验固定排列中分段投影能覆盖多少相位质量。用同段两行的分数差作共同坐标，先算零差，再将非零有理相等和仅模相等分开。

[GridModesB.lean](../lean/GridModesB.lean) 的 `B33.bgridmodes_overlap`、`B33.bgridmodes_cells`、`B33.bgridmodes_weight`、`B33.bgridmodes_mix`、`B33.bgridmodes_window` 核验受限迹的标量估计、有限网格合计、面积放大、混合项柯西和全窗余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/GridModesB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
