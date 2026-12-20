# 同一基点上的实际向量与异乘子格拉姆矩阵

**第 698 轮，2026-12-20。** 沿用[第 697 轮](697-phase-lens.md)的逐分子表和全部支撑限制。这里直接在基点上合并正矩阵，给出一个不含原频率权的充分条件。它比只控制原二次型更强。

## 向量与两种归一化

固定保留的 $`q,u`$ 和基点 $`t`$。用 $`\eta=(a,h,w,i,c)`$ 标记可用乘子、行、第二频率、小分子与模 $`g`$ 的余类标签。满足 $`h^2w=a^2t\bmod q`$。沿用第 688 轮的 $`\lambda'_z=\max(\Lambda,\lambda_z)`$，$`z=a^2t`$。在 $`I_u`$ 上设

```math
 F(r,\eta)=\left(\frac{N c_a(P,i)}{L\lambda'_z}\right)^{1/2}
 {\bf1}_{r\equiv c\bmod g}\,
 \mathcal K_q(\alpha^2/(zr))\,e_{qu}(\alpha i/(hr)).
```

这里 $`P=(h,w)`$，$`c_a(P,i)`$ 是上轮的概率，核为实值。记同乘子子矩阵为 $`F_a`$。由各项定义，

```math
 F_aF_a^*=NQ S_{a^2t,a},\qquad
 T=\sum_{z,a}S_{z,a}=\frac1N\frac1Q\sum_t FF^* .
```

第一式用 $`Z_h`$ 列上的 $`L^{-1/2}`$，第二式逐乘子换元。令 $`\mathcal B=\mathcal E_* Q^{-1}\sum_t`$。因为 $`\|\xi_u\|^2\ll_\circ1`$ 且 $`N^{-1}\le\tau`$，若 $`\mathcal B\|F^*F\|_{\rm op}\ll_\circ1`$，则上轮所需的原二次型平均达标，无须再展开对 $`\xi_u`$ 的平方。

## 同乘子块可以整个提出

写

```math
 D=\bigoplus_a F_a^*F_a,\qquad W=F^*F-D .
```

由上轮 $`S_{z,a}\le O_\circ(1)/(QN)\,\mathrm{Id}`$，有 $`\|D\|_{\rm op}\ll_\circ1`$。因此只须 $`\mathcal B\|W\|_{\rm op}\ll_\circ1`$。例如以下任一项成立均足够，

```math
 \mathcal B\,\mathrm{tr}(W^4)\ll_\circ1,\qquad
 \mathcal B\,\mathrm{tr}(W^8)\ll_\circ1 .
```

这是因为 $`W`$ 为厄米矩阵，偶次迹控制最大绝对特征值的同次幂，平均总质量至多任意小幂。

不同乘子的内积只有相同余类标签才有贡献。除去两列前面的正系数，对应的和是

```math
 \sum_{r\in I_u,\ r\equiv c\bmod g}
 \mathcal K_q\left(\frac{\alpha^2}{a^2tr}\right)
 \mathcal K_q\left(\frac{\alpha^2}{b^2tr}\right)
 e_{qu}\left(\frac{\alpha}{r}(j/l-i/h)\right).
```

这说明上轮所限参数恰为相位差去掉 $`\alpha/r`$ 后的平方乘基点，再投到模素数域。不能用模素数值取代完整复合模数的相位。

## 每个中间频率上的质量

略去标签后每个基点有 $`O_\circ(NR_0L)`$ 列，因为乘积原像已截断。固定 $`r`$，每列仅有一个标签。用 $`Nc_a(P,i)\le2`$ 和 $`\lambda'_z\ge R_0(K/L)B^{-\delta'}`$，得到

```math
 |F(r,\eta)|^2\ll_\circ\frac{B^{\delta'}}{R_0K},\qquad
 \sum_\eta |F(r,\eta)|^2\ll_\circ\epsilon,\qquad
 \mathrm{tr}(F^*F)\ll_\circ M,
 \quad M=B^{p+0.10},\quad\epsilon=M/K .
```

等式 $`m_0+\ell+\delta'=p+0.10`$ 抵消了乘子数和分子数。中心列数不计标签的指数为 $`31.1`$，行平方和指数至多 $`-12.9`$。全窗 $`\epsilon< B^{-12.8}`$。

令 $`W_r`$ 为单行外积去掉同乘子块后的矩阵。四次迹中四个坐标完全相同的项合计至多 $`O_\circ(K\epsilon^4)=O_\circ(B^{-11.4})`$，因为单行外积与其块对角部分均为正矩阵，迹都等于行平方和，故 $`\|W_r\|_{\rm HS}\ll_\circ\epsilon`$。在二次迹中，同样估计只给 $`K\epsilon^2`$，中心指数为 $`14.2`$。这只是上界，不能由此否定二次迹方法。

异乘子矩阵的范数还未控制。下一步用随机符号估计八次迹展开中有重复中间频率的项，保留异乘子的全部相位限制。

[BaseGramB.lean](../lean/BaseGramB.lean) 的 `B33.bbasegram_scale`、`B33.bbasegram_trace`、`B33.bbasegram_mean`、`B33.bbasegram_window`、`B33.bbasegram_center` 核验列尺度、单特征值与四次迹、平均四次矩、全窗和中心归一化。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/BaseGramB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
