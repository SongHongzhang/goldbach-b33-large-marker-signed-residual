# 把奇数倍调制放进同一个矩阵

**第 600 轮，2026-12-17。** 沿用[第 599 轮](599-localized-blocks.md)的完整圆周相位、两步路径与三角核。现在可取

```math
 J=B^{16.6},\qquad W(t)=J(1-J\|t\|_{\mathbb T})_+ .
```

对整边删减后的厄米矩阵 $`Y`$ 进一步调权。取 $`Y^2`$ 的路径，乘 $`W(2d)`$，其中 $`d`$ 是完整中点相位之差，按圈计。保留首尾行绝对值不同且 $`d`$ 避开逐中点指定的至多 $`B^{0.08}`$ 个值的部分，记作 $`P`$。则

```math
 \boxed{\left\langle\|Y\|_{\rm op}\right\rangle
 \ll_\circ\left\langle\|P\|_{\rm op}^{1/2}\right\rangle+U B^{-0.02}.}
 \qquad (1)
```

若保留全部相位差，仍排除首尾同行，$`J`$ 可提高到 $`B^{17.8}`$。两种版本都只在零与半圈附近各半径 $`1/(2J)`$ 的区间有贡献。**两段带符号的路径和均未估计。** 这与[第 594 轮](594-two-labels.md)的未加核路径是不同的充分条件。

## 一段调制共用一个第一列

记 $`J=B^\lambda`$，$`16.6\le\lambda\le17.8`$。把上轮的调制下标 $`|r|\le B^{30}`$ 分为 $`|r|\le J`$ 和后续倍比段。以 $`T`$ 记段长尺度，首段取 $`T=J`$，其余取倍比上端，末段可截短。每段内 $`\tau_r\ll J^2/T^2`$。记 $`c_r=1-2r`$，它永不为零。

固定输出行 $`l`$ 和局部变量。把[第 564 轮](564-spectral-cut.md)的第一列矩阵扩为行标 $`k`$，列标 $`(r,m,n)`$。每列显式字符改用 $`e_{qm}(-c_r bn/(glk))`$，仍除以 $`\sqrt K`$，不含 $`k`$ 的对角因子先提出。对固定 $`l`$ 和第二列频率，取伴随即同时输出所有调制。分离权和模 $`g`$ 因子不随调制改变。

把 Gram 阵元素的模平方按 $`L^4T^2`$ 归一。比较两列 $`(r,m,n),(s,i,v)`$。记

```math
 a=(m,i),\qquad R=mi/a,\qquad
 z=(i c_r n-m c_s v)/a .
```

有 $`|z|\ll RT`$。每个非零整数 $`c_r n`$ 只有约数级种表示，因为 $`c_r`$ 是非零因子。固定 $`m,i,z`$，第一个乘积落在模 $`m/a`$ 的一个类中，取值范围为 $`O(LT)`$，第二个乘积随之确定。因此每个 $`z`$ 最多有 $`O_\circ(a T)`$ 种表示。特别地，$`z=0`$ 的总贡献为

```math
 \ll_\circ \frac{T\sum_{m,i}(m,i)}{L^4T^2}
 \ll_\circ (L^2T)^{-1},
```

因为按公因子枚举可用 $`\sum_{a\ll L}a(L/a)^2`$。这里包括不同调制下有理分数相等的情况。

## 非零差必须保留完整模数

令 $`\Psi_l`$ 为非零差部分归一后的平方和再取局部平均。与[第 561 轮](561-endpoint-energy.md)一样，先固定局部变量，按分母对取平均。每对的上界为

```math
 \ll_\circ \frac{1}{RT}\sum_{0<|z|\ll RT}
 \left|\frac1K\sum_k b_k\,e_{qR}(-bz/(glk))\right|^2.
```

只在 $`(l,mi)=1`$ 使用。第一列系数 $`b_k`$ 包括单位限制，对同一分母对不含 $`l,z,r,s`$。按 $`(|z|,|l|)\asymp S`$ 分段。频率碰撞给出

```math
 z\tilde l-\tilde z l\equiv0\pmod{qR},\qquad
 |z\tilde l-\tilde z l|\ll RTH=o(qR)
```

因为 $`\log_B H+30<x`$。所以仍为有理等式，每个频率在本段的重数为 $`O(S)`$。只取模 $`q`$ 会丢失右侧的 $`R`$。逐行至多有 $`O(RT/S)`$ 个差。取三次幂并合计输出行时，完整六次矩之前的因子为

```math
 \frac{(RT/S)^2 S}{(RT)^3 K^6}=\frac1{RTS K^6}.
```

按小分母对及局部变量用凸性，由[第 563 轮式 (1)](563-two-divisors.md)在第一列上的完整矩，

```math
 \left\langle\sum_l\Psi_l^3\right\rangle
 \ll_\circ T^{-1}(Q/K^3+L^{-2})\ll_\circ (T L^2)^{-1}.
 \qquad (2)
```

多出的 $`T^{-1}`$ 来自加长的分子范围，未对调制分别取算子范数。

## 输入输出的合并

取 $`X_0=(HL^2)^{-1/3}`$，$`y_l=(1+\Psi_l/(X_0 T^{-1/3}))^{1/2}`$。由 (2) 得 $`\langle\sum y_l^6\rangle\ll_\circ H`$。以元素平方和控制上述 Gram 阵的算子范数，除以 $`T`$ 再取局部平均，上界为

```math
 \ll_\circ L/\sqrt T+L^2\sqrt{\Psi_l}
 \ll_\circ T^{-1/6} L^2\sqrt{X_0}\,y_l .
```

首项用 $`\log_B H-4\ell<2\lambda`$。输入端仍用[第 596 轮](596-joint-square.md)的原矩阵。于是从固定行 $`h`$ 输入到 $`l`$ 的全部调制输出，竖直拼接得到

```math
 \left\|\begin{bmatrix}\sqrt{\tau_r}(Y^{(r)})_{lh}\end{bmatrix}_{r\ {\rm stacked}}
 \right\|_{\rm op}^2
 \ll_\circ \frac{J^2}{T^{7/6}}\,
 A C_{hl}^2\frac{x_h y_l}{p_h p_l}. \qquad (3)
```

确实，单个列对在每个调制下都使用同一个输入向量。输出矩阵乘回 $`\sqrt K`$，其平方范数的界含 $`T^{5/6}`$，再乘最大 $`\tau_r`$。用两端独立的局部平均与凸性，列对用三角不等式。这里未把同一列对换成随调制不同的列对。

每段分别把 $`y_l/G_1`$ 加到公共行权，另用上轮的 $`H x_hD_h/V`$。总权仍是 $`O_\circ(H)`$。上轮首尾同行的预算中，$`J`$ 由 (3) 换成至多 $`J^{5/6}`$。在 $`B^{30}<|r|\le B^{200}`$ 上，沿用上轮单独调制的证明，归一权使用该段实际总系数，其总量 $`O(J^2 B^{-30})`$ 也在此限内。更远尾部由上轮的联合平方和估计控制。

最后，$`5\lambda/6-14.88<-0.04`$。所以首尾同行的范数开根后平均至多 $`O_\circ(UB^{-0.02})`$。在第一种版本还可用[第 598 轮](598-full-phase.md)去掉指定差，因 $`16.6+0.08-16.74<-0.04`$。先对整个平方用非负傅里叶系数，再作两次扣除，即得 (1)。

## 有限检验和边界

在 $`q=1009,4001,10007`$ 的三个小盒中核对了 509089 次合并字符等式，最大数值误差小于 $`3\cdot10^{-15}`$。另有 27066 次非零差碰撞用整数核对提升。模数 $`70,81,130,187`$ 上用移动区间的分段积分核对三角核，偏差小于 $`10^{-11}`$。这些试算只核对有限恒等式。

新的峰高没有解决单列重复问题。下一步可先降低峰高，检验同一第二列余类在小原像处重复时，能否保留合并调制所得的节省。

[OddGramB.lean](../lean/OddGramB.lean) 的 `B33.boddgram_lift`、`B33.boddgram_mult`、`B33.boddgram_cost`、`B33.boddgram_merge`、`B33.boddgram_budget`、`B33.boddgram_window` 核验整除提升、差的重数恒等式、矩的归一化、乘积比较和全窗余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/OddGramB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
