# 两行两频率的带符号矩形

**第 529 轮，2026-12-17。** 用[第 527 轮](527-row-energy.md)的真实向量 $`y_m(k)`$，保留局部平均和两列权。本轮给出另一条局部充分条件，只用两个不同整数、两个不同频率。它不含向量长度的倒数。没有证明它与上轮的十二次迹条件等价。

## 两个尺度的预算

记 $`C=K n_0^2`$，$`r_0=HK/Q=B^r`$。按 $`R\le B^7`$ 与 $`R>B^7`$ 分小、大原像，分别用下标 $`s,b`$ 限制原平均 $`\mathbb A`$，分母不变。置 $`J_s=r_0^2,J_b=r_0`$。[第 520 轮](520-sixth-trace.md)和[第 528 轮](528-fibre-tail.md)给出 $`\mathbb A_i R^2\ll_\circ J_i`$。定义实数

```math
 U=\sum_{m\ne m'}\sum_{k\ne l}
 \overline{y_m(k)}y_{m'}(k)y_m(l)\overline{y_{m'}(l)} .
```

一个充分条件是对两段、全部允许的分离权，有某个 $`\delta>0`$ 使

```math
 \boxed{\mathbb A_i U\ll_\circ
 C^2 B^{-2p-\delta}/J_i .}\qquad (1)
```

左边只需上界。中心时小、大原像两项的指数分别需严格低于 $`126,132`$。没有对每个矩形取模。

确实，在[第 517 轮式 (1)](517-integer-row.md)的 $`V`$ 中先移去整数相等项。余下对各原像中的整数对及外平均一并用柯西。设

```math
 D=\sum_{m\ne m'}\sum_k |y_m(k)y_{m'}(k)|^2,\qquad
 U+D=\sum_{m\ne m'}|\langle y_m,y_{m'}\rangle|^2\ge0.
```

则 $`V\ll_\circ B^{-p-0.97}+\sum_i C^{-1}(J_i\mathbb A_i(U+D))^{1/2}`$。下文证明

```math
 \frac{(J_i\mathbb A_i D)^{1/2}}{C}
 \ll_\circ B^{-p-0.17}.\qquad (2)
```

小原像上，$`D\ll_\circ R L^4\sum_m\|y_m\|_2^2`$，用第 527 轮平均能量，成本的指数加 $`p`$ 至多 $`(p+7-\kappa-0.97)/2<-3`$。大原像若只用 $`D\ll_\circ K L^8R^2`$，中心只得 $`-26`$，差一个指数单位。

## 每一行的短和

为估计大原像，固定 $`h,q`$，用无权和

```math
 T_{qu}(z)=\sum_{0<|k|\ll K,\ (k,gu)=1} e_{qu}(z/k).
```

取完整有符号频率盒，模 $`q`$ 自动可逆。定义

```math
 \Delta_q(h)=\frac1L+
 \frac1{L^2}\sum_{u}\sum_{0<|a|\ll L}
 \frac{|T_{qu}(-ba/(gh))|}{K}.
```

这里 $`u`$ 取原范围，并要求 $`(h,u)=(g,u)=1`$。$`b`$ 为同一 $`q`$ 内的公共单位。则

```math
 \sum_k |P_q(h,k,w)|^4\ll_\circ K L^8\Delta_q(h),\qquad
 \frac1Q\sum_q\sum_h\Delta_q(h)^4
 \ll_\circ H/L^4+QL/K^2 .\qquad (3)
```

对第一式，先按[第 513 轮](513-shift-range.md)展开局部平均。固定局部变量和 $`u`$，提出与 $`v`$ 无关的列权并用模长界。剩下是 $`\sum_v c_v e_{qu}(-bv/(ghk))`$，系数含第二相位和全部其他条件，不含 $`k`$。用平凡界的平方乘模平方，再对 $`k`$ 求和。$`v=v'`$ 给 $`O_\circ(K L^3)`$，每个非零差 $`a=v-v'`$ 至多有 $`O(L)`$ 对，给 $`O_\circ(L^3|T_{qu}(-ba/(gh))|)`$。最后按 $`u`$ 用四次幂赫尔德付 $`O(L^3)`$，局部变量用凸性即得。

第二式用四次幂凸性。固定 $`q,u,a`$，非零差 $`a`$ 在模 $`q`$ 下可逆，$`h`$ 的像在模 $`q`$ 下互异，因而在模 $`qu`$ 下也互异。即使 $`a`$ 在模 $`u`$ 下不互素也成立。补到整个模 $`qu`$，对每个 $`u`$，由完整正交和[第 514 轮](514-scale-window.md)的倒数能量平均，

```math
 \frac1Q\sum_q\sum_{z\bmod qu}|T_{qu}(z)|^4\ll_\circ QL K^2.
```

这里有理等式按约数界计，非零整数差只要求被 $`q`$ 整除，$`K^2=o(Q)`$。这给出 (3)。

## 固定行再数大原像

写 $`A_q(h)=\sum_{w:\,R_q(h^2w)>B^7} R_q(h^2w)`$。由第 528 轮逐素数尾界，

```math
 \sum_h A_q(h)\ll_\circ HK,\qquad
 \max_h A_q(h)\ll_\circ K\sqrt H.
```

第一式恰是大原像的平方和。第二式因为固定非零 $`h`$ 后，所有 $`w`$ 的像互异，对至多 $`O(K)`$ 个像用柯西。也可以对 $`R\asymp T`$ 的一段取 $`KT`$ 与 $`HK/T`$ 的较小值，两者交于 $`T=\sqrt H`$。

逐原像用 $`D\le R\sum_{m,k}|y_m(k)|^4`$。因同一整数有约数级个表示，用 (3) 的第一式还原各行，再对权 $`A_q(h)`$ 用赫尔德，得

```math
 \begin{aligned}
 \mathbb A_b D
 &\ll_\circ\frac{K L^8}{Q^2}\sum_{q,h} A_q(h)\Delta_q(h)\\[2pt]
 &\ll_\circ K L^8 r_0
 \left(\frac{H/L^4+QL/K^2}{\sqrt H}\right)^{1/4}.
 \end{aligned}
```

代入 (2)，两项指数加 $`p`$ 分别为

```math
 p-\kappa/2-r+(d/2-4\ell)/8<-1,\qquad
 p-\kappa/2-r+(x+\ell-2\kappa-d/2)/8<-0.17 .
```

中心后一项是 $`-3/16`$。因此同频率项可以全部移出，(1) 还需真正的异频率估计。下一步先检查哪些指定的频率对可由同一估计一起移出，再按两个整数中各自的短和展开。

[RowDiagonalB.lean](../lean/RowDiagonalB.lean) 的 `B33.bkdiag_pass`、`B33.bkdiag_height`、`B33.bkdiag_mom`、`B33.bkdiag_scale`、`B33.bkdiag_range` 核验两种计数的合并、四次幂凸性、两段归一化及全部余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RowDiagonalB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。矩阵与解析推导未形式化，完整命题未证。
