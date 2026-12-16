# 在四个顶点各自合计指标的矩形条件

**第 424 轮，2026-12-17。** 沿用[上轮](423-prime-projection.md)的 $P,H,U,C,E$。本轮从该轮式 (3) 的完整双线性和出发。取

```math
 0 < |m|\le U B^{0.01}
```

的任一分组，每组 $\mathcal J$ 含有 $J\le B^{26.82}$ 个指标。这里需要对**一种**分组完成下文的估计。 $P\ge B^{31.2}$ 时最终可取一整组，因为 $2U B^{0.01}\ll B^{26.8105}$。允许任意分组也便于检验较小的伸缩。

## 两个方向的行向量

对模 $j$ 的一个素数类 $e$，取其中全部允许素数。对 $u\ne p$ 及 $m\in\mathcal J$ 记

```math
 f_{up}(m)=\mathcal K_u(-Cp/(jm)),\qquad
 g_{pu}(m)=\mathcal K_p(Cu/(jm)).
```

它们的参数分别等于 $-Cc/m$ 在两个素数处的值， $c=(p-u)/j$。把 $f_{uu},g_{uu}$ 设为零。对每个固定 $u$，以 $f_{up}$ 为行的矩阵范数为 $O(\sqrt H)$，对固定 $p$ 的 $g_{pu}$ 同理。

先说明上轮的大奇异值删选。对未分组的全差商矩阵，若 $F^{\ast}F$ 的特征值 $\lambda>2L$，则 $L\lambda\le2(\lambda-L)^2$。故把这些列方向投掉仅花 $O(HU B^{-15.96})$ 的单素数误差平方，限制到允许的行也成立，和另一端作柯西仍在预算内。**在这里分组后不必实际删去这些方向**。每组直接用[第 419 轮](419-gap-band.md)的逐项完成，误差矩阵范数至多 $O(J\sqrt Q\log Q)=o(H)$，限制行只能减小范数。故下文保留原二阶和。

## 交换端点

定义矩阵 $A=A_{e,\mathcal J}$，行按 $(u,m)$ 编号，列按 $(p,n)$ 编号。每个块为秩至多一的矩阵

```math
 A_{up}=H^{-1} f_{up} g_{pu}^{*}.
```

它先逐 $p$ 在指标方向取内积，交换 $p,u$ 后逐 $u$ 合成，故 $\Vert A\Vert _{2\to2}\ll1$。这个界还未给出所需的幂次节省。以下是新的**充分条件**，

```math
 \boxed{\sum_{e,\mathcal J}{\rm tr}((AA^{\ast})^2)\ll j U E^4 .}\qquad (1)
```

为核对权，在上轮式 (3) 中把 $(xy)^{-1/2}\widehat W(z/(xy))$ 对 $x,y$ 光滑截断后作双傅里叶级数。任意阶导数对 $z$ 快速衰减。提出每个模式的可和上界后，素数权可改写成两端各自模长至多一的向量 $\alpha,\beta$，指标权满足 $|a_m|\le(1+|m|/U)^{-2}$，因此 $\sum_m |a_m|^{4/3}\ll U$。

除去一个 $H$ 因子，每组的双线性和恰是 $A$ 与 $(\overline{\alpha}\beta^{\mathsf T})\otimes{\rm diag}(\overline{a_m})$ 的矩阵元配对，取后者的共轭。后者的奇异值是 $\Vert\alpha\Vert_2\Vert\beta\Vert_2 |a_m|\ll H|a_m|$。对全部块取直和，按 Schatten 范数的 Hölder 不等式，原和的绝对值至多

```math
 \ll H\,(jUE^4)^{1/4}(jH^{4/3}U)^{3/4}=QHUE .
```

这里也可直接在两组奇异向量上展开配对，两侧换基内积模长的乘积由各自模平方平均控制，所得权矩阵的行和与列和均至多一，再用标量 Hölder 即可。因此 (1) 足以推出上轮式 (3)，无需把这一条件当作必要条件。

## 四个不同的素数

令 $F_u(p,q)=\langle f_{up},f_{uq}\rangle$， $G_p(u,v)=\langle g_{pu},g_{pv}\rangle$，都是实数。精确展开得

```math
 {\rm tr}((AA^*)^2)=H^{-4}
 \sum_{u,v,p,q} F_u(p,q) F_v(p,q) G_p(u,v)G_q(u,v).
```

由于相邻点不能相同，重复只可能为 $u=v$ 或 $p=q$。第一种有 $G_p(u,u),G_q(u,u)\ll J$，对每个 $u$ 又有

```math
 \sum_{p,q}|F_u(p,q)|^2\ll H^2J ,
```

由行矩阵的范数平方乘其模平方和即得。因此两种重复合计至多 $O(J^3/H)$。对各组求和，每类至多花

```math
 O(U B^{2(26.82)+0.01}/H)\ll U E^4 B^{-0.06}.
```

所以 (1) 中可只保留四个互异的素数，要求其总和的单侧上界。最大伸缩中心处， (1) 平均到每个类的预算为 $B^{-3.98}$，此处的指数只指中心。

若每组关于变号对称， $G_p(u,v)=F_p(u,v)$，将 $A$ 的列指标 $n$ 改为 $-n$ 后便是实对称矩阵，四次迹不变。原双线性和则必须相应地把指标配对从 $m,m$ 改成 $m,-m$。

[第 339 轮](339-prime-shear.md)先对同一条边的两端取同一个指标再求四次迹。本轮把同一个指标留在同一顶点的两条边上，四个顶点可以各自求和，不要求相邻点共用一个指标。对平坦权，先按组在边上缩并的 Schatten 四次范数也受本轮对应的界控制，损失至多为配对时的 $J^{3/4}$ 倍。确实把检验矩阵张量上 $J$ 维单位阵，其 Schatten $4/3$ 范数正好乘这个因子。未得反向估计。

下一步固定对面两个顶点，比较另外两点对同一对指标的贡献。先对每个顶点按乘法特征展开，找出平凡特征和相等指标的准确代价，再检验剩下的带符号四边和。

[EdgeRectangle.lean](../lean/EdgeRectangle.lean) 的 `B33.edrc_clip`、`B33.edrc_isom`、`B33.edrc_rectangle`、`B33.edrc_kyfan`、`B33.edrc_repeat`、`B33.edrc_norm`、`B33.edrc_budget` 核验大特征值截断、算子乘积、四边配对、四次幂、重复顶点和尺度预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/EdgeRectangle.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
