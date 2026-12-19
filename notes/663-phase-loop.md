# 四个高斯和平方与两组对边的特征商

**第 663 轮，2026-12-19。** 展开[第 662 轮](662-two-box-truncation.md)的新条件。把四个核的特征写成方阵 $`\left(\begin{smallmatrix}X&Y\\ Z&U\end{smallmatrix}\right)`$。它们都可限为非主特征，总乘积的平方也可限为非主特征。还可同时要求 **$`Y/Z`$ 与 $`X/U`$ 远离主特征**。距离指在特征群任选一个生成元后，指数模 $`N=q-1`$ 的循环距离。

## 四个位置的相容方程

记 $`W=\widehat a`$，$`G(X)=\tau(\bar X)^2/q`$。对非零元 $`v`$，有

```math
 \mathcal K_q(v)=\frac{\sqrt q}{N}\sum_X G(X)X(v).
```

在核定义中以 $`v/x`$ 作为第二个加法变量，求乘法变换就得到两个同号高斯和。特别地 $`|G(X)|\le1`$，$`G(1)=1/q`$。写

```math
 \Delta=XYZU,\quad
 L(\Delta)=\sum_{h\ne0}\frac{\Phi(h)-1}{R}\Delta(\alpha^2/h^2)
 =\frac{\tau(\overline{\Delta^2})}R\Delta^2(\alpha) S_{\Delta^2}
```

其中 $`S`$ 是[第 659 轮](659-rectangle-characters.md)的三角加权短和。于是第 662 轮待估的量为

```math
 \mathbb E_q\frac{q^2}{D_q N^4}
 \sum_{X,Y,Z,U}
 L(\Delta) G(X)G(Y)G(Z)G(U)
 W(XY)W(ZU)W(XZ)W(YU). \qquad (1)
```

行积 $`A=XY,B'=ZU`$ 与列积 $`C=XZ,D'=YU`$ 满足 $`AB'=CD'=\Delta`$。反之固定 $`A,C,\Delta`$，解恰为 $`(X,A/X,C/X,\Delta X/(AC))`$，每个 $`X`$ 一解。四个积均在上轮的非主偶特征截断带。核特征本身只需四者奇偶性相同。

在 (1) 里作上述非主限制，再要求两个对边商的循环距离均大于 $`T`$，短版 $`T=\lfloor B^{37.29}\rfloor`$，长版 $`T=\lfloor B^{41.54}\rfloor`$。**限制后的实部上界 $`O_\circ(QK^3 B^{-27})`$ 仍足够**，此界未证。

## 去掉主特征

由帕塞瓦尔和[第 660 轮](660-root-convolution.md)的整数乘积计数，

```math
 \sum |W|^2\ll_\circ qK,\qquad \sum |W|^4\ll_\circ qK^2 . \qquad (2)
```

后式对原盒的变换成立，置零后仍成立。若 $`\Delta^2=1`$，则 $`|L|\le1`$。固定 $`\Delta`$ 按上面的解计数，$`\sum_A |W(A)W(\Delta/A)|\ll_\circ qK`$，列积同理。乘回前因子后两个值合计至多 $`O_\circ(qK^2)`$。

若 $`X=1`$，用 $`|G(1)|=1/q`$ 和 $`|L|\le 2q/R`$。对每个 $`U`$ 有 $`\sum_Y|W(Y)W(YU)|\ll_\circ qK`$，$`Z`$ 同理。四种位置合计同样至多 $`O_\circ(qK^2)`$。两处都按绝对值估计，可以最后在任意子集内去掉。

## 在一条商固定时重排

先不加任何非主限制。固定 $`\xi=Y/Z`$，用 $`A,B',Y`$ 作自由变量。于是 $`C=A/\xi,D'=\xi B'`$，且 $`X/U=A/(\xi B')`$。先固定 $`h`$，相位 $`\Delta(\alpha^2/h^2)`$ 可拆到两边。其余四份 $`G`$ 合成矩阵

```math
 M_\xi(A,B')=\sum_Y G(A/Y)G(Y)G(Y/\xi)G(\xi B'/Y).
```

矩阵 $`(G(A/Y))_{A,Y}`$ 在特征群上是卷积。其算子范数为 $`\max_v|\sum_XG(X)X(v)|\le 2N/\sqrt q`$，由上面的反演和[二阶核界](441-prime-pair-phase.md)得到。另一端为置换后的转置，中间对角范数至多一。因此 $`\|M_\xi\|_{\rm op}\ll q`$。由 (2)，两边权 $`W(A)W(A/\xi)`$ 和 $`W(B')W(\xi B')`$ 的二范数均至多 $`O_\circ(\sqrt q K)`$。

这一步先合计了所有 $`Y`$。对 $`h`$ 用 $`\sum |\Phi-1|/R\le 2q/R`$，再乘 $`q^2/(D_qN^4)`$，每个 $`\xi`$ 至多付 $`O_\circ(qK^2/R)`$。不能把行权的最大值估成 $`1/R`$。

还可以同时给 $`X/U`$ 加区间限制。因为它等于 $`A/(\xi B')`$，把区间指示在循环群上展开，每个频率只使左右权各乘一个单位相位。归一化系数在零频至多一，在距离 $`j\ge1`$ 处由有限几何级数至多常数乘 $`1/j`$，故总计至多损失对数。先删 $`Y/Z`$ 落在禁区的部分，再交换两组对边，删另一商落在禁区且首商在外的部分，得

```math
 \ll_\circ T q K^2/R \ll_\circ Q K^3 B^{-27}.
```

这也适用于每个商各自指定一个同长度区间。最后在余项内去掉主特征即可。

在 $`q=7,11,13,17,23,29`$ 上令 $`K_0=\lfloor q/5\rfloor,R=3`$，将主特征及模长不超过 $`1/2`$ 的盒系数置零。比较 (1) 未删项的单模数和与四次矩阵迹，省略双方共同的 $`D_q^{-1}`$。遍历 94 个非零公共单位，偏差除以一与原值模长的较大者后小于 $`8\cdot10^{-14}`$。这只核对相位和归一化。

下一步把两组对边商一起固定，检查能否利用四个核共享的伸缩来处理更多特征组合。

[PhaseLoopB.lean](../lean/PhaseLoopB.lean) 的 `B33.bphaseloop_match`、`B33.bphaseloop_lift`、`B33.bphaseloop_quotient`、`B33.bphaseloop_cost`、`B33.bphaseloop_window` 核验行列相容、解的参数化、商的重排、归一化及全窗指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/PhaseLoopB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
