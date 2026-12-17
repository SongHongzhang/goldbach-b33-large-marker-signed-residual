# 两列的差共享同一个行列式

**第 577 轮，2026-12-17。** [上轮](576-scaled-cycles.md)的八次迹条件可以降到六次。先按[第 563 轮](563-two-divisors.md)从原二次型中移出 $`C_q\ge B^{11.4}`$。余下矩阵在新的行权下只须检验六个行绝对值互异的带符号循环。**这个循环估计仍未证明。**

本轮把第一列频率和第二列的共同倍数一起放在矩阵的行上。两列短和的差有不同的分母，但在同一对小模数下，两个分子源于同一个行列式。这样能保留两列频率重数之间的联系。

## 一个端点上的两列

沿用[第 513 轮](513-shift-range.md)参数，$`6a+4c+\gamma<5.1`$。先限 $`C_q(h,h')\asymp T=B^\tau`$，$`4.5\le\tau\le11.4`$。本节另用 $`a,b_1`$ 表示本原列坐标。由[第 554 轮](554-shared-row.md)，两列对坐标写成 $`(at,b_1t)`$，$`a,b_1`$ 非零有符号，绝对值至多 $`O_\circ(A)`$，$`A=K/T`$。取 $`0<|t|\ll_\circ T`$ 的公共完整盒，各端按原来的频率支集补零，两个端点共用同一个 $`t`$。同一本原比值的任意非零倍数都保持非零进位。

固定 $`q,h,a`$ 和局部变量 $`\xi`$。以小模数对 $`s=(u,v)`$ 为列下标，取[第 564 轮](564-spectral-cut.md)的第一列向量 $`X_s(k)`$，第二列向量 $`V_s(t)`$ 取相应的第二列权、单位限制、模 $`g`$ 的第二列因子和相位 $`e_{qv}(-bu/(ghat))`$，除以 $`\sqrt T`$ 及统一的小幂因子。第一列已按 $`\sqrt K`$ 归一。保留 $`(h,uv)=1`$ 等限制。不依赖 $`k,t`$ 的行相位放在对角乘子上。

取以 $`(k,t)`$ 为行的矩阵 $`Z`$，每列为 $`X_s\otimes V_s`$。另一端取 $`Z'`$。于是矩阵块 $`M_{hh'}`$ 由 $`Z^*Z'`$ 两侧乘上对角乘子，乘回 $`KT`$ 与小幂因子，再对两份局部变量取原平均得到。这里用的是完整的列对合计。若先逐倍数取模，就不能使用下面的 Gram 阵。

对不同的 $`s=(u,v),s'=(i,j)`$，写

```math
 f_{ss'}=\langle X_s,X_{s'}\rangle,\quad
 g_{ss'}=\langle V_s,V_{s'}\rangle,\qquad
 \Delta=vi-ju,\quad S=(|\Delta|,|h|).
```

两个小分数既约，故 $`\Delta\ne0`$。第一列短差分子为 $`\Delta/(u,i)`$，第二列为 $`-\Delta/(v,j)`$，同时换号无影响。由于 $`(h,uvij)=1`$，两个分子与 $`h`$ 的公因子都是 $`S`$。这里只需要和 $`h`$ 取公因子，第二列暂不把 $`a`$ 合并到 $`h`$ 中。

## 让一列的重数由另一列承担

定义

```math
 P_h=L^{-4}\mathbb E_\xi\sum_{s\ne s'} |f_{ss'}|^6/S,\qquad
 G_{h,a}=L^{-4}\mathbb E_\xi\sum_{s\ne s'} S^{1/2}|g_{ss'}|^2 .
```

第一列用完整小模数支集，不加第二列限制，故 $`P_h`$ 与 $`a`$ 和邻行无关。下式的期望和求和只用两列都允许的项。由赫尔德和 $`|g_{ss'}|\ll_\circ1`$，

```math
 L^{-4}\mathbb E_\xi\sum_{s\ne s'} |f_{ss'}g_{ss'}|^2
 \ll_\circ P_h^{1/3}G_{h,a}^{2/3}. \qquad (1)
```

确实将第一因子取成 $`(|f|^6/S)^{1/3}`$，余项的 $`3/2`$ 次幂为 $`S^{1/2}|g|^3`$。两列共用的局部变量不需要独立。

所需的两个完整矩界为

```math
 \left\langle\sum_h P_h\right\rangle\ll_\circ L^{-2},\qquad
 \left\langle\sum_{h,a}G_{h,a}^{24}\right\rangle
 \ll_\circ A(Q/T^{24}+L^{-2}). \qquad (2)
```

核对重数如下。按[第 561 轮](561-endpoint-energy.md)固定一列的两个小分母，记公因子为 $`s_0`$，$`R=L^2/s_0`$，短差分子记为 $`z`$。每个非零 $`z`$ 至多有 $`O_\circ(s_0)`$ 个表示，$`|z|\ll R`$。按 $`S=(|z|,|h|)`$ 分倍比段。每行至多有 $`O_\circ(R/S)`$ 个这样的分子。固定 $`a`$ 时，$`z/h`$ 的模碰撞提升成有理等式，因为 $`HR=o(Q)`$。第二列只在 $`a`$ 为所用模数的单位时出现。公共单位及固定的 $`a`$ 可以消去。每个频率的表示数至多 $`O_\circ(S)`$。

第一列用第 563 轮式 (1) 的六次完整矩，频率重数直接由 $`1/S`$ 抵消。分母对平均后只付 $`Q/K^3+L^{-2}\ll L^{-2}`$。第二列对每个固定 $`a`$ 用该式的四十八次完整矩。先对分母对和局部变量用凸性，再对一段中的短差取二十四次幂。相对于完整矩，额外因子至多

```math
 S^{12} S^{-(24-1)} S=S^{-10}.
```

三项分别来自权、每行的分子数及频率重数。系数允许依赖 $`a`$，故合计 $`a`$ 时付 $`O_\circ(A)`$。至此得到 (2)，不需要 $`HA=o(Q)`$。

## 第二列只在实际边上计费

令 $`E=H^2 A^2/Q`$，$`J=1+A/\sqrt H`$。按[第 559 轮](559-short-normal.md)，给定 $`q,h,a`$ 后边数至多为 $`d_q(h,a)`$，其一、二次和的平均分别至多 $`O_\circ(E),O_\circ(EJ)`$。因此

```math
 \frac1E\left\langle\sum_{h,a} d_q(h,a)G_{h,a}^{2/3}\right\rangle
 \ll_\circ \left[\frac{AJ}E(Q/T^{24}+L^{-2})\right]^{1/36}
 \ll_\circ B^{-1.14}. \qquad (3)
```

对 $`d_q^2,d_q,G^{24}`$ 分别用 $`1/36,34/36,1/36`$ 次幂。$`AJ/E`$ 的两个指数为 $`x-2d-\kappa+\tau`$ 和 $`x-5d/2`$，均小于 $`-29.72`$，因为 $`d\ge45.889,\kappa\ge37.299`$。括号内的另一因子至多常数乘 $`B^{-11.6}`$。

令 $`x_h=(1+P_h^{1/3}/X_0)^{1/2}`$，其中 $`X_0=(HL^2)^{-1/3}`$。由 (2)，$`\langle\sum x_h^6\rangle\ll_\circ H`$。用上轮的 Schatten 范数记号。对 $`Z^*Z`$ 的对角用六次范数，其余部分用元素平方和开根。由 (1) 和柯西，

```math
 \mathbb E_\xi\|Z\|_{12}^2
 \ll_\circ L^{1/3}+L^2 P_h^{1/6}G_{h,a}^{1/3}
 \le x_h\, R_{h,a}\cdot O_\circ(1),\qquad
 R_{h,a}=L^{1/3}+L^2\sqrt{X_0}\,G_{h,a}^{1/3}.
```

对两份局部变量独立平均，按 $`\|Z^*Z'\|_6\le\|Z\|_{12}\|Z'\|_{12}`$，得到

```math
 \|M_{hh'}\|_6^2\ll_\circ x_h x_{h'}\, b_{hh'},\qquad
 b_{hh'}=K^2T^2 R_{h,a}R_{h',b_1}.
```

本原代表在每个无序行对上选一次，反向交换两坐标。用两倍乘积界及 (3)，再用 $`T^2 E=W_0`$，得到本段

```math
 \left\langle\sum_{h,h'} b_{hh'}\right\rangle
 \ll_\circ K^2 W_0\big(L^{2/3}+L^4 X_0 B^{-1.14}\big). \qquad (4)
```

## 与小列对数合并

对 $`C_q< B^{4.5}`$，直接令 $`b_{hh'}=\|M_{hh'}\|_{\rm HS}^2`$。因 $`x_h\ge1`$，上述矩阵块比较仍成立。第 554 轮式 (2) 的证明将原截点换成 $`4.5`$，故小段的总平均至多 $`O_\circ(B^9 H^2 L^4 K)`$。被移出的边置零。

取 $`D_h=\sum_{h'} b_{hh'}`$，$`D=\sum_h D_h`$。不再分段取迹。按上轮的加法权，

```math
 G_*=(H^{-1}\sum_h x_h^6)^{1/6},\qquad
 p_h=x_h/G_*+HD_h/D,\qquad
 Y_{hh'}=M_{hh'}/\sqrt{p_h p_{h'}}.
```

零矩阵略去。上轮的行拼接证明只用块比较和 $`\langle G_*^6\rangle\ll_\circ1`$，所以[第 575 轮](575-block-cycles.md)的 $`F_3`$ 满足

```math
 \left\langle F_3^{1/6}\right\rangle
 \ll_\circ H^{1/6}(\langle D\rangle/H)^{1/2}.
```

记 $`v=x+2p-d-2\kappa`$，此处 $`p`$ 为目标指数。右端除以 $`U`$ 再取六次方，小段与 (4) 两项对应的指数依次为

```math
 \begin{aligned}
 d+3(2x+2p-d-5\kappa+9)&< -0.25,\\[2pt]
 d+3(v-4\ell+2\ell/3)&< -18,\\[2pt]
 d+3(v-(d+2\ell)/3-1.14)&< -1.32 .
 \end{aligned}
```

综上，用第 575 轮式 (1) 即得新的充分条件。令 $`Z_6`$ 为本轮 $`Y`$ 的六次迹中，六个行绝对值两两不同的部分。只须对所有允许权及某个固定 $`\eta>0`$ 证明

```math
 \boxed{\left\langle\max(0,Z_6)^{1/6}\right\rangle
 \ll_\circ U B^{-\eta}.}
```

第二列的节省已经在整块内使用。尚未对剩余带符号循环作估计。下一步检验同一行列式上的平均对单个端点的原平方能提供多少节省。

[DetCycleB.lean](../lean/DetCycleB.lean) 的 `B33.bdetcycle_num`、`B33.bdetcycle_gcd`、`B33.bdetcycle_weight`、`B33.bdetcycle_mom`、`B33.bdetcycle_mix`、`B33.bdetcycle_range`、`B33.bdetcycle_budget` 核验行列式换号、互素消因子、带权三次方、重数损失、赫尔德配比及全窗指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/DetCycleB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
