# 先把使用同一行权的第二列频率合起来

**第 554 轮，2026-12-17。** [前两轮](553-shift-count.md)显示逐项配对很难兼顾共用的权。这里回到[第 517 轮](517-integer-row.md)式 (1)，保留有符号频率、全部互素条件、原分离权及[第 513 轮](513-shift-range.md)的实际局部平均。先扣掉整数乘积相同的项。以下不使用后续的四元组或相位删项。

## 行权的矩阵

固定 $`q`$，用 $`a=(h,u,v)`$ 作下标。写

```math
 P_q(h,k,w)=\sum_{u,v}\gamma_a R_a(k,w)
```

即把行权单独提出，缺项补零。对 $`a'=(h',i,j)`$ 令

```math
 M_{aa'}=\sum_{w,w'}^* \sum_k\overline{R_a(k,w)}R_{a'}(k,w'),
 \qquad q\mid h^2w-h'^2w',\quad h^2w\ne h'^2w' .
```

星号只指上述条件和原频率盒。按[第 534 轮](534-weighted-rectangle.md)记其列对数为 $`C_q(h,h')`$。固定 $`q,h,h'`$，由于 $`K^2=o(Q)`$，任意两个列对交叉相乘都在整数上相等，故非空时全是同一本原对的有符号整数倍。即使各倍数的权相互不同，仍能先合计，因为 $`\gamma_a`$ 不随 $`w`$ 改变。

可将矩阵按列对数分段，每段独立估计。矩阵厄米，因 $`2K < q`$，$`h=h'`$ 的整块为零。置

```math
 N_1=HL^2,\quad r_0=HK/Q,\quad C=K r_0^2 L^4,\qquad
 U=HK^3L^2 B^{-p}/Q,\qquad N_1 U=Q C B^{-p}.
```

下标数 $`O_\circ(N_1)`$。第 517 轮非零进位对 $`V`$ 的贡献取模后至多 $`O_\circ((Q C)^{-1} Q^{-1}\sum_q|\gamma^*M\gamma|)`$。因此逐素数的二次型只需在平均上比 $`N_1U`$ 小一个固定幂。中心 $`N_1=B^{73},U=B^{81}`$。

## 两个二矩

记 $`D_q=\sum_{a,a'}|M_{aa'}|^2`$。全段及任意列对数分段均有

```math
 Q^{-1}\sum_q D_q\ll_\circ D_{\rm all}=H^2 K^4 L^4/Q . \qquad (1)
```

确实 $`|M_{aa'}|\ll_\circ K C_q(h,h')`$，而[第 518 轮](518-row-difference.md)给出 $`Q^{-1}\sum_{q,h,h'} C_q^2\ll_\circ H^2K^2/Q`$。

限制到 $`C_q(h,h')\le B^{5.5}`$ 时有

```math
 Q^{-1}\sum_q D_q\ll_\circ D_{\rm low}=B^{11}H^2 L^4 K . \qquad (2)
```

展开两份局部平均并用凸性。固定局部变量，第二列的因子在 $`k`$ 和外取模。第一列是第 518 轮的 $`Z(f)`$ 或其共轭，与 $`w,w'`$ 无关。对倍数求和后平方，付 $`C_q^2\le B^{11}`$。放宽行对后，第 534 轮式 (2) 证明中的频率重数二矩与完整四矩，恰给

```math
 Q^{-1}\sum_{q,u,i,h,h',v,j}|Z(f)|^2\ll_\circ H^2L^4K .
```

这里相对于该轮的平均少除一个 $`Q`$。共用的单位和第一列权仍依原量词。最后取回局部平均。没有分别对每个素数套用倒数能量的平均界。

## 按实际行能量调权

对任一段，若 $`D_q=0`$ 就取零矩阵。否则置

```math
 R_q=D_q/N_1,\quad p_a=1+\sum_{a'}|M_{aa'}|^2/R_q,\qquad
 Y_{aa'}=M_{aa'}/\sqrt{p_ap_{a'}} .
```

于是 $`\sum_a p_a\ll_\circ N_1`$，$`|\gamma^*M\gamma|\ll_\circ N_1\|Y\|_{\rm op}`$，且每行 $`d_a=\sum_{a'}|Y_{aa'}|^2\le R_q`$。权只依赖矩阵，不用 $`\gamma`$。这里 $`R_q`$ 表示行能量尺度，不是原像大小。

令 $`Z_4(q)`$ 为 $`\mathrm{tr}\,Y^4`$ 中四个下标两两不同的部分。它为实数。相邻下标相等时为零，任一对相对下标重合的项形如两个模平方之积，故

```math
 \|Y\|_{\rm op}^4\le\mathrm{tr}\,Y^4
 \le Z_4(q)+2\sum_a d_a^2
 \le Z_4(q)+2D_q^2/N_1.
```

在 (2) 的范围内，重复项开四次根后按素数平均，至多为 $`O_\circ(D_{\rm low}^{1/2}N_1^{-1/4})`$。代入第 513 轮指数，得到

```math
 \frac{D_{\rm low}^2}{N_1 U^4}\le B^{-0.2},\qquad
 \frac{D_{\rm all}^6}{N_1^5 U^{12}}\le B^{-7}.
```

所以低段的一个充分条件是对全部允许权及某个 $`\delta>0`$ 有

```math
 Q^{-1}\sum_q \max(0,Z_4(q))^{1/4}\ll_\circ U B^{-\delta}.
```

这四个互异下标指 $`(h,u,v)`$，不强制四个 $`h`$ 互异。与[第 528 轮](528-fibre-tail.md)在每个乘积原像内部取迹不同，这里的每条边都先把第二列合计完，各边的乘积原像可以不同。中心全段的 $`D_{\rm all}^2/(N_1 U^4)=B^{45}`$，上述四次估法不够。第二个指数不等式提示改取十二次迹，但多重相等的交集还须估计。

[GramCutB.lean](../lean/GramCutB.lean) 的 `B33.browcube_weight`、`B33.browcube_rows`、`B33.browcube_scale`、`B33.browcube_window` 核验行权比较、重复项的标量上界、归一化与整个参数邻域的指数余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/GramCutB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
