# 四素数项的任意例外集与单个谱指标

**第 215 轮，2026-12-16。** [上一轮](214-signed-exceptions.md)直接处理了较远区的修正项。四素数项 $S_0$ 的右标记没有落在相同范围的内组。改将一组任意不同的移位放入平方，只取一个短除数进内组。平方后两个移位的组合可能很大，但在谱估计中可以把它当作一个指标。

## 结论

沿用[第 130 轮](130-second-gap.md)的 $S_0,S_1$ 与上一轮的 $N,L$。任取固定 $J,\epsilon>0$，

```math
 \boxed{\displaystyle
 \#\{n\in[N,2N]\cap\mathbb Z: |S_0(n)|>NL^{-J}\}
 \ll_{J,\epsilon} N^{0.08545+\epsilon}.}
 \qquad (1)
```

因此对该区域原来的 $\sum Z_{pq}$ 也有 (1)，由上一轮及第 130 轮的任意次对数误差即得。区域包括 $\rho>0.507$， $\alpha+\rho\le1.0855$， $\alpha-\rho\ge0.06255$，并可保留原有的固定乘积比较。这是纸面估计，仍可能漏掉指定偶数。

## 固定一行，把其它目标整数作为移位

按照上一轮分离左权，右列现在为

```math
 B_n(v)=\sum_{qj\mid v} b_n(q)\mu(j),\qquad
 n^{0.0394} < j\le n^{1/16}.
```

$q$ 由两枚不同素数相乘，每枚大于 $n^{0.24995}$， $n^{0.507} < q\le n^{0.511475}$。 $b_n$ 包括 $\log q$、原标记条件及固定分离项的虚幂。每份左权仍有 $O(NL^C)$ 的平方和。以下把右列取在 $1\le v\le 2N$，其余取零。

固定 $n_0$ 和 $R$ 个不同的非零移位 $z$，满足 $n_0,n_0+z\in[N,2N]$。设 $I_z$ 为任意区间，令

```math
 C_z=\sum_{v\in I_z} B_{n_0+z}(v+z)\overline{B_{n_0}(v)} .
```

要证对任意固定 $\sigma>0$，若 $R\ge N^{0.08545+\sigma}$，则任取 $M>0$ 有

```math
 \sum_z |C_z|\ll_{M,\sigma} NR L^{-M}.
 \qquad (2)
```

只需考虑充分小的 $\sigma$。按上一轮先扣同余密度，利用 $j$ 的两个截点和[第 5 轮](005-kernel-decay.md)得每个移位的密度贡献为 $O_M(NL^{-M})$。取任意模长不超过一的移位系数，估计计数减密度的加权和。

以下 $\ll_\circ$ 允许 $N^{O(\eta)+\epsilon_0}$， $\eta,\epsilon_0$ 依 $\sigma$ 取充分小。对每个 $I_z$ 先交两份正窗，再按[第 137 轮](137-shift-variance.md)用宽度 $N^{1-\eta}$ 内平滑。两端和短窗的总损失为 $O(RN^{1-\eta+o(1)})$。两模公因子 $g$ 必整除 $z$，可先删 $g>N^\eta$，固定一模用另一正数的约数界，密度同理。**不对外变量留下与各个移位有关的公因子截点。**

对移位列中 $q,j$ 的变动限制用[第 60 轮](060-swap-means.md)分离，原比较中的目标整数即 $n_0+z$，所以外部系数只随 $z$ 变化。此步在减密度之后，允许 $j$ 带虚幂。先取与支集相交的倍比块。固定 $g$，只取 $g\mid z$，按[第 71 轮](071-paired-factors.md)将其分配给两侧。约去后两模写成 $pa,w$， $(pa,w)=1$。其中 $p$ 是移位列的 $q$， $a$ 为约去公因子后的 $j$， $w$ 为整份固定列的约化模数。因 $g$ 很小，不会约去标记素数。

## 一次平方里的两种移位

设 $p,a,w$ 的尺度为 $P,A,W$，置 $N_0=N/g$， $H=PAW/N_0$。对 $v+z$ 的商泊松，零频消去密度。其余频率 $0 < |k|\le HN^{2\eta}$，尾项用固定高阶分部积分。相位为

```math
 \mathrm e_w\left((z/g) k\overline{pa}\right),\qquad
 \mathrm e_w(u)=\exp(2\pi i u/w).
```

在对 $p,w$ 作柯西前合计 $z,a,k$。按[第 138 轮](138-pooled-shifts.md)对两外变量平滑放宽，平移过的窗在原尺度上的中心有界，归一化导数只损失小幂次。计入第一泊松的 $1/H$ 后，内和平方对 $p,w$ 求和的预算为

```math
 P W A^2 R^2 .
```

确实 $PWA/H=N_0$。与等差移位不同，这里不把 $zk$ 当作长度 $RH$ 的连续变量。

两份内变量记为 $a_1=c d_1,a_2=c d_2$， $c=(a_1,a_2)$， $r=c d_1 d_2$。相位差为 $\mathrm e_w(\Delta\overline{rp})$， $(rp,w)=1$，其中

```math
 \Delta=(z_1/g) k_1 d_2-(z_2/g) k_2 d_1 .
```

完全碰撞时 $(z_1/g) k_1 a_2=(z_2/g) k_2 a_1$。先选左边三个因子，右边只有约数级种分解，包括符号，因为乘积非零且移位互异。故碰撞相对代价 $\ll_\circ H/(AR)$。其余对 $p$ 完成，零频用 $(\Delta,w)/w$，固定 $\Delta\ne0$ 合计 $w$ 仅花约数级，相对代价 $\ll_\circ H^2/W$。

## 单个大指标

现在逐个固定 $a_1,a_2,z_1,z_2,k_1,k_2$ 且 $\Delta\ne0$。用[第 61 轮](061-spectral-average.md)的谱和，取 $s=1$， $F=r$，大移位为 $|\Delta|$，第二个短指标只有 $\nu=1$。在该轮式 (1) 中可将 $\mathcal P$ 换成

```math
 \left(1+M'/r\right)^{1/2}|\Delta|^{7/64},
 \qquad (3)
```

这里 $|m|\asymp M'$ 是完成后的频率段。说明这一改动。第一端直接用该轮式 (2) 的谱大筛，第二端用式 (4) 以及[有限位置的 Kim–Sarnak 界](https://arxiv.org/pdf/2309.08522#page=4)，再用柯西。由于该式 (4) 中 $G=(r,\Delta)\le r$ 且短指标长度为一， $1+G/r\le2$，没有要求 $(r,\Delta)=1$。全纯谱、连续谱也按该轮末段的二次矩处理。仍用[谱公式与变换界](https://arxiv.org/pdf/2404.04239#page=15)和第 61 轮的归一化。

完成式含 $P S(m,\Delta\bar r;w)/w$，故谱界外须乘 $P\sqrt r$。光滑分离同[第 65 轮](065-row-spectrum.md)，这里只对固定的内变量分离。沿用第 71 轮的截频，设

```math
 M_{\ast} = W/P,\qquad Z_{\ast} = N_0 H A/c,\qquad
 M'\ll_\circ M_{\ast},\quad 1\le|\Delta|\ll_\circ Z_{\ast} .
```

因为 $r\asymp A^2/c$， $M_{\ast} Z_{\ast}\asymp W^2r$。贝塞尔参数平方与 $(M'/M_{\ast})(|\Delta|/Z_{\ast})$ 同阶。故变换的负幂由 $\sqrt{M'}|\Delta|^{7/64}$ 吸收，其中第二因子恰好抵消，不需对很小的非零差另做计数。正幂至多花小损失。对每份内变量，除以外部预算 $PW$ 后的贡献至多

```math
 \ll_\circ \frac{\sqrt{rM_{\ast}}}{W}\left(1+\frac{M_{\ast}}r\right)^{1/2}Z_{\ast}^{7/64}
 \ll_\circ \frac A{\sqrt{PW}}\left(1+\frac W{PA}\right)^{1/2}
 (NHA)^{7/64}.
```

用到了 $c\ll A$。这里已逐对取上界，合计内变量只需乘 $O_\circ(A^2 R^2 H^2)$。除去预算中的 $A^2 R^2$，还须付 $H^2$。

## 预算和例外数

记 $x,y$ 为两模指数， $u$ 为 $a$ 的指数， $h=x+y-1$。忽略 $O(\eta+1/L)$，有 $x,y\le0.573975$， $u\le0.0625$， $x-u\le0.511475$。碰撞、零频和非零频的相对指数依次满足

```math
 \begin{aligned}
 h-u-\log_N R&\le-\sigma,\\  2h-y&\le-0.278075,\\  2h+u-(x+y-u)/2+(y-x)_+/2+7(1+h+u)/64
 &\le-0.05193203125 .
 \end{aligned}
```

取小损失后均有余量，合计 $g\le N^\eta$ 也可吸收。得到 (2)。若把两个除数都放进内和，按同样的单指标放大，在 $x=y=0.573975$、 $u=0.125$ 处最后的预算为 $+0.04865390625$。这个计算只限制该放大法。

最后令 $\mathcal E$ 为 (1) 的例外集。若 $|\mathcal E|>1+N^{0.08545+\sigma}$，固定任一 $n_0\in\mathcal E$，其余整数减去 $n_0$ 就是 (2) 所需的不同移位。故上一轮右向量的内积矩阵每行绝对和至多

```math
 O_M(NL^C+|\mathcal E|NL^{-M}).
```

对角项直接用约数矩。以内积矩阵的行和控制二次型，可用 $2|b_i b_j|\le |b_i|^2+|b_j|^2$ 及共轭对称性得到。再用左权平方和，按上一轮末节合计分离系数并吸收含 $|\mathcal E|$ 的小项，推出 $|\mathcal E|\ll_J L^{O_J(1)}$，与假定矛盾。取 $\sigma < \epsilon$ 即证 (1)。

下一步检验此法在原素数标记上可用的最大范围。例外数界没有控制例外整数上的符号，也没有处理其它区域。

## 核验范围

[SparseShifts.lean](../lean/SparseShifts.lean) 核验碰撞整除、通分、短段比例、谱尺度、三个指数、双除数放大的预算及逐行合计。

按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SparseShifts.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化，完整冻结命题未证。
