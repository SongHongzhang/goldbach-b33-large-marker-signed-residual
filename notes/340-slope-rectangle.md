# 两个长变量与可删的奇异值

**第 340 轮，2026-12-16。** [上轮](339-prime-shear.md)允许指定频率随差商变化的同余条件。本轮把格点写成两个长变量。在一个固定素数处，另一侧模数会变。把变模数的核、权和素数限制一并装入矩阵，可以删去任意指定的一段奇异值。以下为纸面估计。

## 两个方向都长于平方根

取上轮 $R=1$， $\lambda=M=\lfloor B^2\rfloor$， $P=\lambda M$。固定左端素数 $u$，写 $v=u-jk$，取 $d\equiv\lambda k\bmod P$。精确换元为

```math
d=\lambda x,\qquad k=x+My,\qquad
\frac{bk}{j^2d}=a\left(1+\frac{My}{x}\right),
\qquad a=\frac b{j^2\lambda}.
```

每个 $(k,d)$ 唯一确定整数 $x,y$，反向也唯一。令

```math
X=DB^{0.01}/\lambda,\quad Y=H/M,\quad U=X/M.
```

有 $0 < |x|\le X,\ 0 < |k|\le H,\ |y|\le 2Y$。三种长度 $X,Y,U$ 的中心指数为 $56.01,72,54.01$，都大于 $42.5$。固定 $k$ 时，两个模数都固定，但 $y$ 也由 $x$ 决定。以下只在 $u$ 处使用完整和估计。

按 $s\bmod M$ 分矩阵。行标为上述范围的 $x\equiv s\bmod M$，列标为上述范围的 $k\equiv s\bmod M$。行列数为 $O(U),O(Y)$。置

```math
F(x,k)=\mathcal K_u(ak/x),\qquad
C(x,k)=\gamma_u\overline{\gamma_v}\,D a_{uv}(\lambda x)\,
 \mathcal K_v(ak/x).
```

不允许的 $v$ 处令 $C=0$。记号 $a_{uv}$ 见[第 338 轮](338-prime-triangle.md)。两矩阵的元素均为 $O(1)$。对上轮 (1) 的非对角部分除以 $Q^3/j$，除可忽略尾项外得到

```math
\frac{P}{QHD}\sum_u\sum_{s\bmod M}\sum_{x,k} F(x,k) C(x,k).
\qquad (1)
```

矩阵依赖 $u,s$。若每块的和能省 $B^{5.1}$，以 $UY$ 为基准，则合计后仍足够，因为 $PMUY/(HD)=B^{0.01}$。

## 可在原和中删去的两部分

任取每块的矩阵 $E$，要求 Frobenius 范数 $\lVert E\rVert_F\ll\sqrt{UY}$。以下任一种选择，在 (1) 中用所列矩阵替代 $C$，合计绝对代价均小于 $O(B^{-5.1})$。

- 直接用 $E$，秩至多 $B^{29}$。
- 用 $\beta_{(k-x)/M} E(x,k)$，其中 $|\beta_y|\le1$ 可依赖 $u,s$，秩至多 $B^9$ 的要求施加在 $E$ 上。

例如先删掉 $C$ 最大的 $\lfloor B^{29}\rfloor$ 个奇异值对应的部分。对余矩阵逐项乘任意单位相位 $\overline{\beta_y}$ 后，再删掉最大的 $\lfloor B^9\rfloor$ 个奇异值对应的部分，再把相位乘回去。截取奇异值和乘单位相位都不增加 Frobenius 范数。这个操作直接应用于原矩阵，未假设变模数的核本身可分离。

## 第一项的乘法正交

矩阵 $F$ 是完整单位群矩阵的子矩阵，因 $2H,2X < u$ 且已排零。用乘法特征对角化，完整矩阵的奇异值为

```math
\left|\sum_{t\bmod u}^*\mathcal K_u(at)\chi(t)\right|
 =\frac{|\tau_u(\chi)|^2}{\sqrt u}\le\sqrt u .
```

在二阶和中换 $at=zw$，得到两份同一特征的 Gauss 和。故若 $E$ 的秩为 $r$，则

```math
\left|\sum_{x,k}F(x,k)E(x,k)\right|
\le \sqrt u\,\sqrt r\,\lVert E\rVert_F
\ll UY\sqrt{\frac{ur}{UY}} .
```

取 $r\le B^{29}$，计入 (1) 的 $B^{0.01}$ 后仍省超过 $B^{5.9}$。

## 第二项的四次迹

记 $Z(x,k)=F(x,k)\beta_y$， $y=(k-x)/M$。有

```math
\frac{\mathrm{tr}((ZZ^*)^2)}{U^2Y^2}
\ll \frac1U+\frac{\sqrt u\log u}{Y} .
\qquad (2)
```

左边分子是全部行内积的模平方之和。同一行的项至多共花 $O(UY^2)$。不同两行写作 $x,x+Mh$，其中 $0 < |h|\le 2U$。固定 $h$，行内积为

```math
\sum_y \beta_y\overline{\beta_{y-h}}\,
 T_x(y),\qquad
T_x(y)=\mathcal K_u\left(a\frac{x+My}{x}\right)
 \mathcal K_u\left(a\frac{x+My}{x+Mh}\right).
```

二阶和为实数。将求和区间统一为 $|y|\le 2Y$，每行两端至多增减 $O(U+1)$ 项， $k=0$ 也只付一项。总平方误差至多 $O(U^4)$，除以 $U^2Y^2$ 后为 $O(B^{-35.9})$，可由 (2) 的第二项吸收。

对不同的行标 $x,z$， $T_x,T_z$ 中共有四个互异的仿射变换。不同标号的零点分别为 $-x/M,-z/M$。同一标号下两个分母之差为 $Mh\ne0\bmod u$。故由 [Fouvry、Kowalski 与 Michel 推论 3.3](https://arxiv.org/pdf/1405.2293#page=18)，偶数秩取二、乘积取四，任意加性扭曲的完整和均为 $O(\sqrt u)$。若零点处的延拓约定不同只影响有限项。完成区间得到

```math
\left|\sum_{|y|\le 2Y}T_x(y)\overline{T_z(y)}\right|
\ll \sqrt u\log u .
```

对角用 $O(Y)$。于是由行 Gram 矩阵的最大绝对行和界，对固定 $h$ 有

```math
\sum_x\left|\sum_{|y|\le 2Y}\beta_y\overline{\beta_{y-h}}T_x(y)\right|^2
\ll (Y+U\sqrt u\log u)Y .
```

合计 $O(U)$ 种 $h$ 即得 (2)。最后对奇异值取 Hölder，得到

```math
\left|\sum_{x,k} Z(x,k)E(x,k)\right|^4
\le r\,\mathrm{tr}((ZZ^*)^2)\,\lVert E\rVert_F^4 .
```

取 $r\le B^9$，右侧相对 $(UY)^4$ 至多为 $O(B^{9-29.49})$，再开四次方并计入 $B^{0.01}$ 即得第二项。

## 余下的检验

这些界控制了低秩部分，也允许以两指标之差对应的单变量相位作调整。变模数核的其余部分仍可有很大的秩。下一步把 $v$ 作为固定端，对换两侧的行投影，检查两次删项能否合并，尤其要核对一次投影是否会破坏另一侧的范数预算。

[SlopeRectangle.lean](../lean/SlopeRectangle.lean) 的 `B33.rect_lattice`、`B33.rect_change`、`B33.rect_distinct`、`B33.rect_fourth`、`B33.rect_budget` 核验同余换元、仿射变换、互异条件、四次方代数估计与指数预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SlopeRectangle.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。奇异值、完整和与解析估计未形式化，完整命题未证。
