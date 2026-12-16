# 素数差商上的近等距与可删投影

**第 419 轮，2026-12-17。** 沿用[第 412 轮](412-frame-multiplicity.md)的最大伸缩，令

```math
 C=Aj,\quad H=Q/j,\quad M=jN,\quad E=B^{-5.07},\quad D_0=QHM .
```

本轮在原平方展开中直接操作，不先删除重复边。保留另一端素数随差商变化的事实。

## 两端有相同的分数

设 $u,p$ 是同一行中不同素数， $c=(p-u)/j$， $m=(st'-s't)/j$。由 $ut'-pt=ajm$，两端斜率为

```math
 z_u=-p/(jm)=-c/m\bmod u,\qquad z_p=u/(jm)=-c/m\bmod p .
```

令 $x=-1/m$， $|m|\ll M$， $m\ne0$。在模 $v=u,p$ 处，取[上轮](418-reciprocal-shift.md)平移参数 $tc/C$，把两个有限坐标同时除以 $c$ 后，算子就是 $U_{t/C}$，原核变为 $V_{Cc}(x)$。特征值为 $e_v(tc)$，两端的相位差为 $tjc^2/(up)=O(|t|/j)$。这给出共同小整数 $t$ 的近不变性。但若只在 $x$ 的短支集上对输入输出都作限制，对 $t\not\equiv0\bmod v$，算子范数至多为

```math
 O(M/\sqrt Q)\ll B^{-26.19}
```

因为各矩阵元均为 $O(1/\sqrt Q)$。直接在这两端删掉外部坐标会丢掉主项。

## 先固定一个素数

让 $c$ 走 $[-H,H]$ 中任意长为 $L$ 的整数等差数列 $I$，项数满足 $L\ge B^{58.9}$。取 $0 < |m|\le C_0M$，其中固定常数足以覆盖所有表示。定义实矩阵

```math
 F_u(c,m)=\mathcal K_u(-Cc/m)\qquad (c\in I).
```

在 $c=0$ 处仍用 $\mathcal K_u(0)=-1/\sqrt u$。可先将每列乘上任意相位 $e(\theta_m c)$ 得 $F'_u$，则

```math
 \boxed{\Vert (F'_u)^*F'_u-L\,{\rm Id}\Vert _{2\to2}
 \ll M\sqrt Q\log Q\ll L B^{-0.098}.} \qquad (1)
```

确实每列都是关于 $c$ 的 $V_{-C/m}$，不同列的参数不同。按上轮的双参数乘积变换，减去常数 $\mathbf1_{m=m'}$ 后，全部完整傅里叶系数均为 $O(\sqrt Q)$。公差是模 $u$ 单位，只会重新排列这些频率并乘相位。沿数列用几何和完成，即使带上任意实频率，每项误差仍为 $O(\sqrt Q\log Q)$。按最大绝对行和估计得 (1)。若 $L\asymp H$，相对误差可改为 $O(B^{-15.19})$。

## 可删的方向可以随差商转动

固定 $u$，其余素数处的权和表示条件全放到第二个向量。具体地，对 $p=u+jc$ 允许且不同于 $u$ 时，取

```math
 G_c(m)=\mathcal K_p(-Cc/m)
 \sum_{\text{该对素数和该 }m\text{ 的表示}} e(\xi(s'-s)+\eta(t'-t)).
```

其余 $c$ 令向量为零。使用第一处线性的内积，原平方交叉项即对 $\gamma_u\overline{\gamma_p}\langle F_u(c,\cdot),G_c\rangle$ 求和。按[第 410 轮](410-frame-shear.md)每个 $m$ 至多 $O(r)$ 个表示，[第 412 轮](412-frame-multiplicity.md)给出总数至多 $B^{o(1)}M$。故

```math
 \sum_{c\in I}\Vert G_c\Vert ^2\ll B^{o(1)}LrM .
```

对每个 $u$ 可将差商范围任意分成不交的上述数列。每组任选 $d\le r B^{6.15}$ 个方向，要求对每个 $c$ 都是标准正交组，并有形式

```math
 b_{\ell,c}(m)=b_\ell(m)e(\theta_{\ell,m}c)\qquad(1\le\ell\le d).
```

令 $P_c$ 为其张成空间的正交投影。选择可以在看到全部数据后做。由 (1) 对每个方向单独应用， $\sum_{c\in I}\Vert P_c F_u(c,\cdot)\Vert ^2\ll Ld$。因而

```math
 \sum_{c\in I}|\langle F_u(c,\cdot),P_c G_c\rangle|
 \ll B^{o(1)} L\sqrt{drM}\ll LMrE .
```

这里 $ME^2\ge B^{6.1589}$，有吸收次幂损失的余量。故可把 $G_c$ 改成 $(1-P_c)G_c$，总误差 $O(D_0rE)$。在零调制下也可删掉每组矩阵 $G$ 最大的这些右奇异方向，按向量取相应共轭。这个结论在取绝对值合计素数对时仍适用。

对整个差商区间取 $L\asymp H$ 时，短支集上的明显损失因此变成了对指定方向的节省。仍未证明实际第二端主要落在这些方向。下一步把每个表示所需的同余按差商展开，检查能否只靠 (1) 控制这部分变化，并保留第二端变模核。

[GapBand.lean](../lean/GapBand.lean) 的 `B33.gpbd_common`、`B33.gpbd_rescale`、`B33.gpbd_phase`、`B33.gpbd_mult`、`B33.gpbd_gram`、`B33.gpbd_cost`、`B33.gpbd_scales` 核验共同差商、缩放、相位差、重数与范数代价及指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/GapBand.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
