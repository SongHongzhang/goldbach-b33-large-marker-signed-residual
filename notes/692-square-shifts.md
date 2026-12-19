# 平方乘子同时分离行、列和整数乘积

**第 692 轮，2026-12-20。** [第 690 轮](690-sparse-links.md)允许先平移余类再平方。现在改用乘法置换。目标是在交叉项中让所有行比都有较大高度，所有列比都不是有理平方。为此先在原和移出少量列，再让每个乘积余类自行选择可用的乘子。

## 先缩小原像

沿用[第 688 轮](688-mode-limit.md)的保留素数、保留余类和记号，$`\tau=B^{-m_0}`$。先在原和移出 $`w`$ 能被某个 $`j^2`$ 整除且 $`j>B^{6.1}`$ 的位置。因 $`w\ne0`$，其占比至多

```math
 f_q\ll_\circ \sum_{j>B^{6.1}}j^{-2}\ll B^{-6.1}.
```

这是所有小模数共用的选择。由 $`r_0<6.001`$，用[第 684 轮式 (3)](684-grid-modes.md)即可。可以先作第 688 轮的两步移出，再只对余下的这些位置用该式。

写 $`\mathcal P_z`$ 为剩下的全部位置 $`(h,w)`$，满足 $`h^2w=z\bmod q`$。在第 688 轮末节的矩阵中用

```math
 W_z^\circ=\frac{\sum_{(h,w)\in\mathcal P_z} Z_h Z_h^*}
                   {\max(\Lambda,\lambda_z)}
```

代替 $`W_z`$。分母仍按整盒取。该轮开根证明原样适用，因为每处的平方和只取所列原像，合计范数时仍用整盒上界。以下 $`T_z,y_z,t_z`$ 均用这一新收缩，归一化如第 690 轮。只须证明 $`\mathcal E_*\sum_z t_z\ll_\circ\tau`$。

## 逐余类分配乘子

设 $`N=\lceil B^{m_0}\rceil`$。选 $`N`$ 个不同素数，组成 $`\mathcal D`$，都不超过 $`O(N\log(2N))`$。这一数量界可由中心二项式直接得到。每个素数在 $`\binom{2n}n`$ 中的指数至多 $`\lfloor\log_p(2n)\rfloor`$，因为阶乘赋值中每层贡献至多一。因此 $`4^n/(2n+1)\le(2n)^{\pi(2n)}`$。

在每个余类 $`z`$ 去掉满足 $`a\mid hw`$ 对某一 $`(h,w)\in\mathcal P_z`$ 成立的 $`a\in\mathcal D`$。所去至多 $`O_\circ(R_0)`$ 个，因为保留余类的原像数至多常数倍 $`R_0`$。由[第 513 轮](513-shift-range.md)的参数及 $`1.199<\delta'\le r_0/2`$，

```math
 7.82< m_0<15.93,\qquad 2m_0+15+\kappa< x-0.1,\qquad
 d+m_0+6.1< x-12.
```

因此保留多于一半。令 $`c_a(z)`$ 为保留集上的均匀概率，在其余处为零。置 $`Y_a(t)=c_a(a^2t)y_{a^2t}`$，在整个模素数域上取基点 $`t`$。有

```math
 \sum_{a,t}Y_a(t)=\sum_z y_z,\qquad
 q\sum_{a,t}\|Y_a(t)\|^2\ll_\circ \frac1N\sum_z t_z .
```

第一式逐乘子换元，第二式由 $`\sum_a c_a(z)^2\le2/N`$ 与第 690 轮式 (1) 得到。对基点用柯西后，和该轮一样只需证明

```math
 \boxed{\mathcal E_* q\sum_t\sum_{a,b\in\mathcal D,\ a\ne b}
       \Re\langle Y_a(t),Y_b(t)\rangle \ \le\ O_\circ(\tau^2).} \qquad (1)
```

## 每一对实际原像必须满足的限制

取非零交叉项，令 $`(h,w)\in\mathcal P_{a^2t},\ (l,v)\in\mathcal P_{b^2t}`$。有

```math
 b^2h^2w-a^2l^2v=Jq,\qquad J\ne0.
```

若为整数等式，则 $`a\mid b^2h^2w`$，与 $`a\ne b`$ 及所选乘子矛盾。

写 $`h/l=A/C`$ 为既约比。若 $`\max(|A|,|C|)\le B^{7.5}`$，除掉两行的公因子平方后，左侧绝对值至多 $`O_\circ(B^{2m_0+15+\kappa})=o(q)`$。它仍被 $`q`$ 整除，故为零，矛盾。特别是不能同行或反号同行。

若 $`w/v`$ 是有理平方，则可写 $`w=e r^2,\ v=e s^2`$，其中 $`e`$ 为同一有符号平方自由整数，$`1\le r,s\le B^{6.1}`$。因 $`q\nmid e`$，

```math
 q\mid (bhr-als)(bhr+als).
```

两个因子的绝对值都小于 $`q`$，故其中一个为零，又给出已排除的整数等式。这也排除了同列。负的列比不在这一步的范围内。

式 (1) 尚未证明。平方乘子的配对只取短比，但按各余类的筛选重新加权，不能照搬无权删项的次数。下一步让各原像自行选乘子，用素数平均检验还能排除哪些预定的行列关系。

[SharedLensB.lean](../lean/SharedLensB.lean) 的 `B33.bsharedlens_prime`、`B33.bsharedlens_small`、`B33.bsharedlens_factor`、`B33.bsharedlens_weights`、`B33.bsharedlens_window` 核验素数整除矛盾、小差提升、平方差分解、对角权及全窗指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SharedLensB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
