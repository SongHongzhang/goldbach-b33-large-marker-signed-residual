# 同一个频率走两步的矩阵平方和

**第 587 轮，2026-12-17。** 从[第 585 轮](585-hyperbola-chords.md)的剩余整边和未筛顶点的总迹开始。把第一列频率固定为 $`k`$ 所得的厄米矩阵记为 $`Y_k`$，$`Y=\sum_k Y_k`$。下面选取公共权使

```math
 S=\sum_k Y_k^2,\qquad
 \boxed{\left\langle\mathrm{tr}(S^2)\right\rangle
 \ll_\circ W_0^2 L^8 K\ll U^4 B^{-1.98}.} \qquad (1)
```

尖括号是素数和除以 $`Q`$，$`W_0=H^2K^2/Q`$，$`U=HK^3L^2B^{-p}/Q`$。两步共用第一列频率，第二列的乘积余类可以不同。

## 端点的权

给[第 577 轮](577-common-determinant.md)的权添上常数和列对数平方和。记 $`C`$ 为剩余整边的对称列对数矩阵，取

```math
 p_h=1+x_h/G_*+HD_h/D+(H/W_0)\sum_j C_{hj}^2,\qquad
 A_{hj}=C_{hj}/\sqrt{p_h p_j}.
```

零矩阵略去。由[第 581 轮](581-balanced-grid.md)与第 585 轮逐素数有 $`\sum C_{hj}^2\ll_\circ W_0`$，故总权仍为 $`O_\circ(H)`$。每块只多乘两个不超过一的标量，整行范数上界保持。由行平方和与柯西，

```math
 \|A\|_{\rm op}\ll_\circ\sqrt{W_0},\quad
 \sum_j A_{hj}^2\le W_0/H,\qquad
 (A^a)_{hj}\ll_\circ W_0^{a/2}/H\quad(2\le a\le6).
```

最后一式对两端各用一次行范数。单边另有 $`A_{hj}\le B^{11.4}`$。

## 一次中点相消

三点依次为 $`(h,u,v),(l,m,n),(j,i,r)`$。按[第 564 轮](564-spectral-cut.md)展开四份独立的局部平均。中点的第一列相位 $`e_{qm}(-bn/(glk))`$ 与自身的共轭相乘为一。留下

```math
 {\bf1}_{(k,gumi)=1}\overline{\beta_{u,k}}
 |\beta_{m,k}|^2\beta_{i,k}
```

乘四个模 $`g`$ 的第一列局部因子。它只依赖 $`q,g,b,u,m,i`$、局部变量及 $`k`$，与三个行坐标和 $`v,n,r`$ 无关。其他单位限制、行相位及第二列全部在短和 $`Z_{umi}`$ 之外。此短和的相位为

```math
 e_{qu}(bv/(ghk))\,e_{qi}(-br/(gjk)).
```

对任意固定 $`m`$ 和局部变量，[第 518 轮](518-row-difference.md)与[第 554 轮式 (2) 的证明](554-shared-row.md)给出

```math
 \left\langle\sum_{h,j,u,i,v,r}|Z_{umi}|^2\right\rangle
 \ll_\circ H^2 L^4 K. \qquad (2)
```

中点只改变系数，完整四次矩先正交再去系数，端点频率碰撞数不变。两端的逆仍在各自模数上求取。

先按中点及列对用三角不等式，再用 $`A^2`$ 控制中间行及两个列对，合计 $`n`$ 付 $`O(L)`$，得

```math
 |S_{(h,u,v),(j,i,r)}|
 \ll_\circ (W_0/H)L\sum_m\mathbb E_\xi |Z_{umi}|.
```

这里取回四份局部变量的原平均。平方后用凸性，合计端点并取素数平均，右端至多付 $`O_\circ((W_0/H)^2 L^4 H^2 L^4 K)`$。左端平方和为 $`\mathrm{tr}(S^2)`$。除以 $`U^4`$ 后指数为 $`2x+4p-7\kappa<-1.98`$，得 (1)。

## 两次换色

恢复第 585 轮的顶点筛选。若六边第一列频率恰有两值且沿环只换两次，就分成长度 $`a,6-a`$ 的两条同频路径。暂时允许两值相同，也补回[第 586 轮](586-frequency-lines.md)按表计数移出的频率。固定所有小分母和局部变量，每段内部的第一列相位都消去，两段短和只用相反的端点相位。系数可不同。对乘积取模，用两倍乘积界，再放宽短和以外的顶点与列对限制。

内部四个小模数对共付 $`O(L^8)`$。若两段长度均至少二，路径权之积至多 $`O_\circ(W_0^3/H^2)`$。若有一段长一，再乘 $`B^{11.4}H/\sqrt{W_0}`$ 即可。由 (2)，补回后的和取模、取素数平均再除以 $`U^6`$，上界为

```math
 \ll_\circ \frac{L^8 W_0^3}{H^2 U^6} H^2 L^4 K
 (1+B^{11.4}H/\sqrt{W_0})
 \ll_\circ B^{-9.08}.
```

两个指数为 $`3x+6p-11\kappa`$ 和它加上 $`11.4+x/2-\kappa`$。再按第 585、586 轮的绝对值界扣除补入的项，只要求开六次根后的平均节省固定幂。六频全同的补项也在该范围内。

下一步把 (1) 用于同一频率在任意位置重复的情形。对每个频率共用一个随机符号，检验随机矩阵的六次迹能否同时处理不相邻的重复和已有的顶点筛选。其余带符号循环仍待估计。

[SquarePathB.lean](../lean/SquarePathB.lean) 的 `B33.bsqpath_cancel`、`B33.bsqpath_weight`、`B33.bsqpath_mix`、`B33.bsqpath_square`、`B33.bsqpath_window` 核验同频相消、行权比较、两倍乘积界、两种归一化及全窗余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SquarePathB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
