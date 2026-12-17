# 用两个投影作坐标，限制其余方向的重数

**第 488 轮，2026-12-17。** [上轮](487-phase-levels.md)将行差比变成直线斜率。这次在形成列频率 $X$ 之前，先在列的两项 $(A,C)$ 上做一次点线关联。两个方向都出现高重投影的点可以放进小网格，第三个方向仍在这个网格上给出直线。

## 改进的投影平方和

固定素数 $q\in[Q,2Q]$， $Q=B^{85}$。取[第 470 轮](470-slope-gram.md)的正频率满盒， $55.99\le s\le56$， $P=B^{4s-149}$。记不同方向 $R^2=(v/u)^2$ 的数目为 $S=B^{22+o(1)}$。每个非零比值 $\tau$ 给出平面点 $(A,C)$ 的一份公共重数 $\mu$，先不加两处互素条件。置 $m=\sum\mu$， $d=\sum\mu^2$。

对每个 $R$，仍只保留原来总重数至多 $2\sqrt d$ 的投影线。在此基础上允许再取任意列子集，包括加回互素限制。以 $\nu_R$ 计 $X=RA+C/R$ 的重数， $D_R=\sum_x\nu_R(x)^2$。则

```math
 \boxed{\mathbb E_{\tau,R}D_R\ll B^{o(1)}P^{3/2} S^{-1/8}.} \qquad (1)
```

这项改进只在方向平均后成立。乘 $R$ 不影响重数，所以下面用 $R^2 A+C$ 作投影。

## 固定点重数与线长

取点重数在 $[j,2j)$ 的 $n$ 个不同点。对一个方向，选取其中每条含有 $[v_0,2v_0)$ 个这类点的保留直线。这里的点数先按该层全集计算，直线是否保留仍看原来所有层的总重数。故 $j v_0\le2\sqrt d$。

按这些线覆盖的点数再次分层。设有 $J$ 个方向，各自覆盖 $[\delta n,2\delta n)$ 个点， $0<\delta\le1$。暂设 $v_0\ge \sqrt n S^{-1/8}$。则

```math
 \delta\ll \frac1J+\frac{n}{v_0^2 J^{1/4}}+\frac1{\sqrt{v_0}} . \qquad (2)
```

确实，若 $\delta J$ 有界，第一项已够。否则令 $r_x$ 为点 $x$ 被覆盖的方向数。由 $\sum_x r_x\ge n\delta J$ 和三次方均值不等式，

```math
 \sum_x r_x(r_x-1)(r_x-2)\gg n(\delta J)^3 .
```

这里用 $r^3\le5r(r-1)(r-2)+4r$，并取 $\delta J$ 大于充分大的常数。于是能固定两个不同方向，使落入这两个覆盖集的点与其余方向的选定直线至少有常数乘 $n\delta^3 J$ 次关联。

用固定的两个投影作坐标。线性变换可逆，每轴的取值数至多 $2\delta n/v_0$，余下方向的选定直线至多 $2J\delta n/v_0$ 条，既不水平也不竖直。由 [Stevens 与 de Zeeuw 定理 4](https://arxiv.org/pdf/1609.06284#page=3) 及上轮对少直线的补充，

```math
 n\delta^3 J\ll
  (\delta n/v_0)^2 J^{3/4} + J\delta n/v_0 .
```

小边长与线数之积为 $O(J(n/v_0)^2)\ll n S^{5/4}\ll q^2$，因为[第 457 轮](457-ratio-cost.md)给出 $n\le m\ll B^{80+o(1)}$。两项分别比较即得 (2)。

## 恢复所有层和方向

上述一层对方向平均的重数平方和至多常数乘 $j^2n(J/S)\delta v_0$。由 (2) 与 $\delta\le1$，

```math
 (J/S)\delta v_0
 \ll v_0/S+\sqrt n S^{-1/8}+\sqrt{v_0}.
```

中间项先取 $v_0$ 与 $n/(v_0 J^{1/4})$ 的较小者，再乘 $J/S$。若 $v_0<\sqrt n S^{-1/8}$，直接用中间项即可。代入 $jv_0\le2\sqrt d$、 $jn\le m$、 $j^2n\le d$，得到

```math
 j^2 n(J/S)\delta v_0
 \ll m\sqrt d/S + m\sqrt d\,S^{-1/8}+d^{3/4} m^{1/2}.
```

点重数的不同层在同一投影线会相遇，先用柯西损失至多对数因子。线长和覆盖数各自只有对数个尺度。最后用[第 459 轮](459-column-slopes.md)及第 457 轮的 $\mathbb E_\tau d\ll B^{o(1)}P$、 $\mathbb E_\tau m^2\ll B^{o(1)}P^2$。第一、二项中 $\mathbb E_\tau m\sqrt d\ll B^{o(1)}P^{3/2}$，第三项平均至多 $B^{o(1)}P^{5/4}$，证明 (1)。

## 回到指定大素数移位

上轮的行差比能量 $\mathcal E$ 与此处的重数无需独立。仍按 Hölder 在全部组上平均 $D_R^{3/4}\mathcal E^{1/4}$。每组三行各选 $Z$ 个总相位值时，在 $G(N)$ 的四次方内的新增代价改为

```math
 \ll B^{o(1)}
 \left[\left(\frac{Z}{M\sqrt P\,S^{1/8}}\right)^{3/4}+\frac ZP\right].
```

这里 $M=B^{129-2s}$， $Z\le B^{31}$，上轮另一次应用定理 4 时仍有 $PM^3Z\ll q^2$。取 $Z=B^{30.5}$，首项是 $B^{-321/16+o(1)}$，仍省过所需的 $20$。若要求保留四次方内 $B^{-22+o(1)}$ 的代价，可以取 $Z=B^{27.9}$。

下一步让选取的集合随列的局部余类而变。只控制 $X$ 的重数并未说明固定局部余类后还能有多少不同的投影值。

[ProjectionGridB.lean](../lean/ProjectionGridB.lean) 的 `B33.bpgdz_coord`、`B33.bpgdz_triples`、`B33.bpgdz_loss`、`B33.bpgdz_middle`、`B33.bpgdz_weights`、`B33.bpgdz_gain` 核验两个投影决定原点、三条不同方向的计数、密度不等式、取小、三项重数与指数比较。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ProjectionGridB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
