# 允许两个频率同时改变时的平移计数

**第 553 轮，2026-12-17。** 在[上轮](552-rigid-pairs.md)中心满盒固定行对与两套小模数，放开第一列权，让 $`k,l`$ 同时变成 $`k',l'`$。允许每个行对事后指定 $`B^{4.7}`$ 个非零模 $`q`$ 平移 $`c`$，所有小模数组合与频率共用。即使还允许反射，满足

```math
 d_{\rm new}=\epsilon d_{\rm old}+c,\qquad
 \epsilon\in\{1,-1\}
```

的原项在[第 551 轮](551-two-arcs.md)两段中的绝对质量合计至多 $`O_\circ(B^{180-0.05})`$。这里甚至允许有符号频率。因而无法覆盖上轮近零段的 $`B^{180-o(1)}`$ 下界。对八个小素数互异的原项，剩余两族权的下标仍固定行对和小模数组合，交换定向与取共轭已为两种符号覆盖。

## 改变一个位置的重数

仍用[第 543 轮](543-primitive-rows.md)的 $`W_*`$。写 $`x=v/u,y=j/i`$，在模 $`q`$ 下有

```math
 \Phi_s(k)=\frac1h\left(\frac xk+\frac1{wx}\right)
 -\frac1{h'}\left(\frac yk+\frac1{w'y}\right)
 =A_s/k+D_s/\rho .
```

固定行对及符号。令 $`P(z)`$ 计 $`(s,k,k')`$ 满足
$`\Phi_s(k')-\epsilon\Phi_s(k)=z`$ 且 $`X=1/k'-\epsilon/k\ne0`$ 的个数。使用[第 539 轮](539-lattice-cut-row.md)删项后的四元组，频率范围可放宽到整个非零有符号盒。证明

```math
 \mathbb E\,W_*^{-1}\sum_z P(z)^2
 \ll_\circ r_0^2 L^8 K^2 B^{-5}. \qquad (1)
```

用 $`x',y',Y`$ 表示另一份。记 $`b_0=1-\epsilon`$，

```math
 E_x=xX-x'Y+\frac{b_0}w(1/x-1/x'),\qquad
 E_y=yX-y'Y+\frac{b_0}{w'}(1/y-1/y').
```

碰撞给出 $`h'E_x=hE_y`$，从而 $`wE_x^2=w'E_y^2`$ 模 $`q`$。若后一差作为有理数非零，先固定两份四元组、四频和两列，清分母得约数级个素数。每个素数由 $`h^2w=h'^2w'`$ 至多给两个方向，第 543 轮的倒数权计数至多 $`O_\circ(H^2/Q)`$。总量除以 $`r_0^2 L^8 K^2`$ 后为

```math
 O_\circ\left(\frac{L^8 K^6 H^2}{Q^3 r_0^2L^8K^2}\right)
 =O_\circ(K^2/Q)=O_\circ(B^{-5}).
```

若有理差为零，按第 539 轮，$`w/w'`$ 不能是有理平方，故 $`E_x=E_y=0`$ 为有理等式。给定列与两套四元组，若 $`xy'\ne x'y`$，则两式确定 $`X,Y`$。对任意给定的非零有理值 $`a/b=1/k'-\epsilon/k`$，

```math
 (ak'-b)(ak+\epsilon b)=-\epsilon b^2,
```

故有约数级种表示。此处所有分子分母均为固定多项式量级。选两列、两行后，非零行乘积差确定约数级个素数。该支相对量至多 $`O_\circ(K^{-2})`$。

若 $`x/y=x'/y'`$，小模数组合只有 $`O_\circ(L^4)`$ 种。事实上 $`vi/(uj)`$ 的既约高度在 $`R`$ 段时有 $`O(R^2)`$ 个值，每值有 $`O(L^2/R)`$ 种共同倍数，每个乘积再按约数拆开。固定 $`k,k'`$ 后第一式已确定 $`Y`$。这次相对量至多 $`O_\circ(L^{-4})`$。这就得到 (1)。

## 零倒数差

反射时 $`X=0`$ 即 $`k'=-k`$，相位和为 $`2D_s/\rho`$。按第 539 轮，$`D_s`$ 在保留的四元组上单射。故增加的重数平方和逐行至多 $`O_\circ(K^2L^4)`$，加入 $`P`$ 后 (1) 仍成立。

平移时 $`X=0`$ 即 $`k'=k`$。若两处都不变，则 $`c=0`$，已排除。若恰一处不变，另一处对固定四元组必须满足 $`1/k'-1/k=t\ne0`$ 模 $`q`$，因为 $`A_s`$ 非零。取 $`a=t^{-1}`$，由抽屉原理有 $`1\le d_0\le\sqrt K`$ 和 $`0<|e|\ll q/\sqrt K`$ 使 $`e\equiv d_0a\bmod q`$。于是

```math
 d_0kk'+e(k'-k)=mq,\qquad
 (d_0 k+e)(d_0 k'-e)=d_0mq-e^2 .
```

由 $`K^2=o(Q)`$ 得 $`|m|\ll\sqrt K`$，右端模 $`q`$ 非零。按约数界仅有 $`O_\circ(\sqrt K)`$ 对。每个非零平移这一支至多付 $`O_\circ(r_0^2 L^8 K^{3/2})`$。

## 合计

其余情形在每对行上只需估计 $`\sum_z P(z)P(z+c/\lambda)`$，由柯西不超过重数平方和。这里 $`\lambda=b/g`$ 是第 551 轮的公共单位，固定行对内取同一值。乘回表长和三角核峰值，总量至多

```math
 O_\circ\left(r_0^2 L^8 K^2(B^{-5}+K^{-1/2})B^{4.7+1/4}\right)
 =O_\circ(B^{179.95}).
```

这限制了逐项送往固定短表中某个差值的方法，包括半圈最近的两个移位。它没有排除依赖每个四元组的平移表、整段近似匹配或对原权的整体估计。下一步回到完整行和，按实际共用权的下标组织矩阵。

[ArcDiffB.lean](../lean/ArcDiffB.lean) 的 `B33.btshift_square`、`B33.btshift_det`、`B33.btshift_div`、`B33.btshift_factor`、`B33.btshift_mass`、`B33.btshift_budget` 核验消去行比值、二元方程组、两种倒数因式分解、平移二矩比较与指数余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ArcDiffB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
