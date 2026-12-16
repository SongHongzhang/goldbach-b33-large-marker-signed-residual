# 任意行权的一侧估计可以换成逐对绝对平均

**第 321 轮，2026-12-16。** [上轮](320-middle-overlap.md)检验了每对模数内部过早分开取范数的代价。本轮保留每对内部的相位。利用原行的正性，可以去掉外层任意行权。关键是每个大素数都能单独选择一组权。以下是纸面归约。

## 回到没有伸缩的行

沿用[第 313 轮](313-primitive-rows.md)式 (2) 的参数及单位核， $q\sim Q$， $J,M,N,w$ 固定。四个尺度以 $B=n^{1/176}$ 为底的指数与中心相差至多 $\eta\le0.002$，分母仍取该轮的上限，或随邻域同比缩小。对一组允许的短权，定义

```math
v_j(m)=\sqrt{W(m/M)}\sum_l V(l) T_{qj}(blm),\qquad
G_{jk}=\sum_m v_j(m)\overline{v_k(m)},\qquad
D_q=Y_q/J^2,\quad Y_q=(qJ^2)^2/M.
```

这里 $W$ 是固定的非负光滑外窗， $b=\pm n/w$，短权可以随 $q$ 变化。同一个 $q$ 下保留全部允许的 $j$。记

```math
\begin{aligned}
U_q&=\frac1{Y_q}\max_{|\gamma_j|\le1}
 \left\|\sum_j\gamma_j v_j\right\|_2^2,\\ P_q&=\frac1{Y_q}\sum_{j,k}|G_{jk}|,\\ Z_q&=\frac1{J^2D_q^2}\sum_{m,m'}
 \left|\sum_j v_j(m)\overline{v_j(m')}\right|^2 .
\end{aligned}
```

每个量以 $Q^{-1}\sum_q$ 平均。下述三个目标等价，允许把正的 $\eta$ 和节省量换成更小的正常数。

- $U_q$ 的平均省一个固定正幂。
- $P_q$ 的平均省一个固定正幂。
- $Z_q$ 的平均省一个固定正幂。

这是临界估计之间的等价，三者均足以接回[第 303 轮](303-rational-residue.md)的 (R)，没有证明它们是原冻结命题的必要条件。

## 一个锚定行就够

记 $L=\max(1,\max_j G_{jj}/D_q)$，空族取一。由第 313 轮单行估计，

```math
L\ll n^{o(1)}\left(1+\frac{MN+N^2\sqrt{qJ}}{D_q}\right)
\ll B^{7\eta+o(1)}.
```

固定 $k$，选择 $\gamma_j$ 使 $\gamma_j G_{jk}=|G_{jk}|$，零点取零。于是

```math
\sum_j |G_{jk}|\le\sqrt{Y_q U_q}\,\|v_k\|_2,\qquad
U_q\le P_q\ll\sqrt{L U_q}. \qquad (1)
```

每个 $k$ 都能用相应的一组权，因为上界已经取了最大值。有限求和交换还给出

```math
Z_q=\frac{\sum_{j,k}|G_{jk}|^2}{J^2D_q^2},
\qquad P_q^2\ll Z_q\le L P_q .
```

最后一步用 $|G_{jk}|\le LD_q$。对 $q$ 合计用柯西。若第一项平均省 $B^{-\delta}$，只须再将邻域取到 $21\eta < \delta$，则第三项也省幂。反向无须用 $L$。这不声称在预定宽度的整个邻域中能保持原来的节省指数。由[第 317 轮](317-ratio-all-moduli.md)末节，第一项平均省幂后可以逐 $n$ 合计真实移位。

## 只在每对内部保留中段的相位

还可以用[第 319 轮](319-four-kernels.md)的区间检验 $P_q$。此处选择无伸缩，直接令 $P=T=1$， $H=D/M$，用 $W$ 作为泊松外窗。记 $C_{jk}$ 为[第 314 轮](314-conductor-split.md)式 (2) 在该选择下只取下列条件的和

```math
j\ne k,\quad g=(j,k) < B^{1/8},\quad e\mid g,\qquad
B^{-27.1}\le |W_{jk}(\xi,e)| < B^{-11.38}.
```

其余整对取零。则

```math
\frac1Q\sum_q\frac1{Y_q}\sum_{j,k}|G_{jk}-C_{jk}|\ll B^{-0.04}. \qquad (2)
```

确实，直接泊松时没有伸缩密度的校正，零频在单侧局部消失。对角和大公因子分别至多花 $O(L/J)$ 和 $O(L B^{-1/8})$。第 314 轮删去大素数处分量为主的部分用的是逐对绝对估计。第 315 至 317 轮的频率矩上界对空乘积仍成立，合并 $s=Ph$ 时只有一个表示，且不同大素数共用同一个窗。第 319 轮两端删项均已按绝对值合计。故 (2) 成立。这里没有用到要求最小因子尺度的频率权下界。

于是还可把上述等价目标换成

```math
\boxed{\frac1Q\sum_q\frac1{Y_q}\sum_{j,k}|C_{jk}|
\ll B^{-\delta}.}
```

甚至对 $C$ 的任意行权二次型只控制实部正部，也等价于这个目标。只需先用 (2) 恢复整个正半定矩阵，再用 (1)。直接对中段矩阵使用正性没有依据。这个论证没有把固定的非平凡伸缩下的正部界直接换成同一伸缩下的绝对平均。

下一步从 $Z_q$ 的长变量表达式出发，保留原三重和的长边系数界，检验能否把平方降成一次绝对平均并排除稀疏的长变量对。

[RatioGram.lean](../lean/RatioGram.lean) 的 `B33.gram_align`、`B33.gram_row`、`B33.gram_compare`、`B33.gram_center` 核验相位选择、复内积行估计、有限矩比较和临界尺度损失。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RatioGram.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
