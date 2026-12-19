# 分段投影覆盖相位的临界段数

**第 685 轮，2026-12-20。** [第 684 轮](684-grid-modes.md)允许先任意排列行和第二频率，再逐模改变矩形分划。现在可以确定一个分界。在这些投影能从实际核中移出的范围内，它们只能覆盖趋于零的满盒相位质量。若只问相位覆盖，中心需要的段数指数是 $`38.1`$，远高于已能移出的 $`1.9`$。

## 结论与界限

用上轮的 $`D`$ 和两个固定排列。暂将 $`T`$ 放宽至 $`1\le T\le H`$，只要求上轮式 (1) 的秩限制。令 $`m=qu`$，对单位行用[第 680 轮](680-column-mode.md)的完整相位矩阵

```math
 V_h=\sum_{j\bmod m} b_j v_{hj}v_{hj}^*,\qquad
 v_{hj}(r)=e_m(\alpha j/(hr)),\quad r\in I_u.
```

其中 $`b_0=0,\ b_j\ge0,\ \sum b_j=2`$，中心代表满足 $`b_j\ll\min(1/L,L/j^2)`$。非单位行置零。写 $`\mathcal E=(QL)^{-1}\sum_{q,u}`$，$`q`$ 取素数。设 $`\Pi(h,w)`$ 为该模数组中相应块的投影。则

```math
 \boxed{\left(\frac{\mathcal E\sum_{h,w}\mathrm{tr}(\Pi(h,w)V_h)}{HK^2}\right)^2
 \ll_\circ D\left(\frac{T}{HL}+\frac1K+\frac{\sqrt{QT}}{HK}\right).} \qquad (1)
```

按两频率坐标计量，所以分母多一份 $`K`$。各项非负，可任意缩小求和范围。按[第 640 轮](640-row-lift.md)，原允许分子有 $`b_v\gg1/L`$，故 (1) 也控制只取实际分子并用权 $`1/L`$ 的版本。要解释成比例，仍要求相应总质量达到 $`HK^2B^{-o(1)}`$。

## 非零有理差的重数

先固定与模数无关的 $`P`$ 个有序行对 $`(h,l)`$。令 $`\Delta=j/h-k/l`$。使用全部非零有符号分子，范围延至各模中心代表的公共包络。用 $`b(j)=\min(1/L,L/j^2)`$。记 $`n(\Delta)`$ 为每一有理值上 $`b(j)b(k)`$ 的和。则

```math
 \sum_{\Delta\ne0} n(\Delta)^2\ll_\circ P/L . \qquad (2)
```

分段取 $`|j|\asymp J,\ |k|\asymp J'`$。先不加权。记

```math
 s=(h,j)\asymp S,\qquad s'=(l,k)\asymp S',\qquad
 A=h/s=ad,\quad C=l/s'=bd,\quad d=(A,C)>0,
 \qquad v=j/s,\quad w'=k/s'.
```

设 $`N=J/S,\ M=J'/S',\ U=\min(N,M)`$，非空时均至少为正常数。此处 $`a,b`$ 是互素的有符号整数。令 $`E=bv-aw',\ R=(d,E)\asymp Z`$。既约非零差 $`\Delta=x/y`$ 满足

```math
 (E,ab)=1,\qquad y=|ab|d/R,\qquad E=\mathrm{sgn}(ab)xR,
 \qquad (xA-yv)(xC+yw')=-y^2vw' .
```

固定 $`s,s'`$ 和上述各尺度，记该组无权表示数为 $`n_0`$。先固定 $`v,w'`$，末式右边非零，故约数界给 $`n_0\ll_\circ NM`$。另由 $`|ab|\mid y`$，可取的 $`a,b`$ 只有约数级种。给定 $`R`$ 就确定 $`d,E`$，线性式至多给 $`O(U)`$ 个分子对。因此也有 $`n_0\ll_\circ ZU`$。

令 $`P_{ss'}`$ 数满足 $`s\mid h,s'\mid l`$ 的预定行对。逐行对，$`R\mid d`$ 只有约数级种，且 $`(R,ab)=1`$。由 $`bv\equiv aw'\bmod R`$，可先取范围较短的分子，另一分子只许一个余类。故

```math
 \sum n_0\ll_\circ P_{ss'}(NM/Z+U),\qquad
 \sum n_0^2\ll_\circ P_{ss'} NMU.
```

末式分别用 $`ZU,NM`$ 乘前式的两项。在 $`s,s'`$ 上用柯西，代价 $`O(SS')`$，而 $`\sum P_{ss'}\ll_\circ P`$。因此本频段无权平方和至多 $`O_\circ(PJJ'\min(J,J'))`$。乘以两份频段权的平方，利用 $`J^{3/2}b(J)^2\ll L^{-1/2}`$，在二范数中合计对数个尺度，得 (2)。

## 固定网格上的平方迹

行排列按长度 $`H/C`$ 取同层网格，各格为 $`I`$，用空位补齐并按二的幂取整，故 $`P=\sum_I|I|^2\ll_\circ H^2/C`$。只数实际非零行。设 $`G_I=\sum_{h\in I} V_h`$。同格行对与两分子按 $`\Delta\bmod m`$ 合并，实际权 $`b_j b_k`$ 的和记为 $`\mu(t)`$。则

```math
 \sum_I \mathrm{tr}(G_I^2)=\sum_{t\bmod m}\mu(t)|S(\alpha t)|^2,
 \qquad S(z)=\sum_{r\in I_u}e_m(z/r).
```

零差放宽到全部单位行对。用[第 679 轮式 (1)](679-phase-frame.md)取行权一，按完整正交除以 $`m`$，得 $`\mu(0)\ll_\circ H/L`$，包括非零进位。其余差的平方和满足

```math
 \mathcal E\sum_{t\ne0}\mu(t)^2\ll_\circ P/L+P^2/(QL).
```

有理相等用 (2)。有理不等而模相等时，清分母的非零整数被 $`qu`$ 整除，只付约数级种模数组。换成公共包络后两份分子权的总和各为常数量级。此处行对来自固定网格，不依赖这组模数。

由[第 676 轮](676-arc-strips.md)的倒数能量，$`\mathcal E\sum_t|S(\alpha t)|^4\ll_\circ QLK^2`$，因为模 $`m`$ 的碰撞必给模 $`q`$ 的碰撞。故联合柯西给出

```math
 \mathcal E\sum_I\mathrm{tr}(G_I^2)
 \ll_\circ HK^2/L+KP+K\sqrt{QP}. \qquad (3)
```

## 每段的端点可以逐模改变

把自选矩形按行长分层，取行长介于一个网格长度的一半和一倍之间的层。固定 $`q,u,w`$，本层命中 $`w`$ 的行段不交，各由至多两个网格块覆盖，每个网格块只被用常数次。因 $`V_h`$ 半正定，可以直接放宽到这两个块。

对本层命中 $`w`$ 的各段合计投影秩，再按 $`K^{-1}\sum_w`$ 平均，结果至多 $`O_\circ(D\min(C,T))`$。确实行长下界和上轮式 (1) 的面积项给 $`O_\circ(DC)`$，其附加项给总秩 $`O_\circ(DT)`$。不要求逐个 $`w`$ 都满足第一个上界。

用 $`\mathrm{tr}(\Pi G_I)\le\sqrt{\mathrm{rank}\Pi}\sqrt{\mathrm{tr}(G_I^2)}`$，按两种模数、第二频率和本层各段合用柯西。由 (3)，本层归一化贡献的平方至多任意小幂乘

```math
 D\min(C,T)\left(\frac1{HL}+\frac1{CK}
       +\frac{\sqrt Q}{\sqrt C HK}\right).
```

分别用 $`T,C,\sqrt{CT}`$ 支配最小值，再合并各层得 (1)。

## 两侧的量级

记 $`j_*=\kappa+\ell-p-0.10`$，有 $`D\le B^{j_*}`$。在上轮允许的范围，(1) 右侧三项的指数分别小于 $`-24,-5.05,-12.9`$。中心取 $`T=B^{1.9}`$ 时为 $`-36.2,-16.1,-23.65`$，故捕获比例至多 $`B^{-8.05+o(1)}`$。

单看相位覆盖，令 $`T_*=HL/D`$。当 $`T\le T_* B^{-\varepsilon}`$ 且 $`\varepsilon>0`$ 固定时，第一项省幂，第三项至多 $`\sqrt{D}\theta\sqrt L\le B^{-0.94}`$。反过来，将行等分成约 $`T_*`$ 段，每段原分子向量至多 $`O_\circ(D)`$ 个，直接投到它们张成的空间就能全部覆盖，且满足上轮式 (1) 在该段数下的秩限制。对完整矩阵，取 $`|j|\le L\log B`$ 只增加对数倍的秩，所漏每行权至多 $`O(1/\log B)`$。中心 $`T_*\asymp B^{38.1}`$。**上轮移出实际核的估计不适用于这一段数。** 反过来，捕获相位很少也不能推出实际配对的下界。

有限核对取非零 $`|h|,|l|\le16,\ |j|,|k|\le9`$，在 328,704 个非零差上核对约分、线性同余与因式分解。再取 $`(q,u)=(23,4),(29,5),(31,6)`$，$`\alpha=1`$，行和第一频率取绝对值至多 11 和 8 的单位，分三组交错行，取第 640 轮段长 $`\lfloor q/7\rfloor`$。九次平方迹与差频合计的偏差均小于 $`6\cdot10^{-12}`$。仅检验恒等式。

下一步改看实际配对。保留行与第二频率的乘积余类，检验能否在每个余类内根据行相位选一个例外子空间，再在不同余类间控制投影代价。

[PhaseGroupsB.lean](../lean/PhaseGroupsB.lean) 的 `B33.bphasegroups_factor`、`B33.bphasegroups_sum`、`B33.bphasegroups_gcd`、`B33.bphasegroups_scale`、`B33.bphasegroups_layer`、`B33.bphasegroups_window` 核验分数差因式分解、两种重数界的合并、约分尺度、平方迹归一化、分层及全窗指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/PhaseGroupsB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
