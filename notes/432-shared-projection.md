# 在取平方前合并大素数列

**第 432 轮，2026-12-17。** [最优相位比较](431-random-slice.md)仍须控制最坏剩余类。回到[第 337 轮](337-prime-gap-trace.md)式 (2) 之前，利用小模数核在不同类之间的乘法正交。以下针对交点附近的一个共同倍比盒，给出纸面归约。

## 原权的两个矩阵

沿用 $B=n^{1/176}$， $X,Y,N,Q,j$ 的指数分别在 $40,40,32,85,11$ 的 $0.0001$ 邻域内， $T=XYN$， $H=Q/j$， $L=T/Q$。固定平方自由 $j$ 及 [第 303 轮](303-rational-residue.md)的 $b=\pm n/w$。允许的素数 $q\sim Q$ 与 $jnw$ 互素。把三个共同权按 $t=xy\ell$ 合成 $c_t$，可附上该轮无窗口约数的指标。每边小于 $q$，故支集上 $q\nmid t$。逐模选择的光滑权先按[第 336 轮末节](336-fiber-sieve.md)展开。各固定频率的系数提到外面，归一化后与取绝对值所用相位、 $Q/q$ 和选取素数的指标一同并入 $|\gamma_q|\le1$。共同窗系数满足 $|c_t|\ll B^{o(1)}$，因为表示数至多为三重约数函数。三个频率可以用一致可和的系数上界还原。

取非负光滑紧支窗 $W$ 在全部乘积上为一。令 $e$ 遍历模 $j$ 单位，定义

```math
 \Phi_{tq}=\sqrt{W(t/T)/Q}\,K_q(bt/j^3),\quad
 V_{qe}=\gamma_q\,{\bf1}_{q\equiv e\bmod j},\quad
 U_{te}=T^{-1/2}\overline{c_t K_j^*(bt/e^3)},\quad
 Z=H^{-1}\Phi V .
```

小模数在非单位处取零，大素数核在零处仍取 $1/q$，以便使用完整变换。若 $S_q$ 为相应的三重和，则

```math
 \boxed{\frac{\sum_q\gamma_q S_q}{Q^2j}
 =\sqrt{\frac T{Qj^4}}\ \mathrm{tr}(U^* Z).} \qquad (1)
```

确实，右边的迹乘 $\sqrt{QT}H$ 就是分子。目标为左侧省固定幂，统一控制这一邻域就足以按第 303 轮合计。

## 共同左投影

有 $\Vert V\Vert\ll\sqrt H$，因为各列支集互斥，每列至多 $O(H)$ 项。并且

```math
 \Vert U\Vert\ll B^{o(1)},\qquad
 \Vert Z\Vert_{\rm F}^2\ll j . \qquad (2)
```

第一式看单位群上的矩阵 $K_j(ba/z)$。由[第 299 轮](299-merged-weights.md)的乘法变换，范数至多 $\sqrt j$。把 $z$ 换成 $e^3$ 的列重复至多 $3^{\omega(j)}$ 次，每个 $a$ 对应 $O(T/j)$ 行。两种重复各付重数的平方根，乘上 $|c_t|/\sqrt T$ 即得。

第二式写 $G=\Phi^*\Phi$，它在同类内是[第 338 轮](338-prime-triangle.md)矩阵的共轭。对角 $O(L)$，任意不同素数间都是 $O(1)$。即使不同类，第 337 轮式 (3) 左边的两处二阶和仍有一致界。无须引入整数差商，归一化后的频率权绝对和为 $O(1)$。故 $Z$ 的每列平方长度至多为 $O((HL+H^2)/H^2)=O(1)$。

先直接看全体素数， $\mathrm{tr}(G^2)\ll QL^2+Q^2\ll Q^2$。任取 $\Phi$ 的 $d$ 个奇异项，奇异值和至多为 $O(\sqrt Q d^{3/4})$。用 $\Vert U V^*\Vert\ll B^{o(1)}\sqrt H$，代入 (1)，代价为

```math
 \ll B^{o(1)}\sqrt{\frac T{Qj^3}}\,d^{3/4}.
```

当 $d\le B^{3.9}$ 时为 $O(B^{-0.074})$。更强地，令 $P$ 为左边即 $t$ 空间上**任意**秩至多 $d$ 的正交投影。由 (2) 得

```math
 \sqrt{\frac T{Qj^4}}\,|\mathrm{tr}(U^*PZ)|
 \le \sqrt{\frac T{Qj^4}}\Vert PU\Vert_{\rm F}\Vert PZ\Vert_{\rm F}
 \ll B^{o(1)}\sqrt{\frac {Td}{Qj^3}}. \qquad (3)
```

取 $d\le B^{5.9}$ 仍为 $O(B^{-0.049})$。这包括选择 $\Phi$ 的任意一组左奇异向量，也包括选取压缩以后 $Z$ 的左奇异向量。对 $\Phi$ 的任意右投影没有作此断言。

## 剩余目标

令 $s_i$ 为 $Z$ 的奇异值，取 $A=B^{2.55}$。因 $\sum s_i^2\ll j$ 且只有至多 $j$ 项， $s_i\ge A$ 与 $s_i\le A^{-1}$ 两段的奇异值之和均为 $O(j/A)$。乘 (1) 的系数及 $\Vert U\Vert$ 后共花 $O(B^{-0.049})$。只剩

```math
 \sqrt{\frac T{Qj^4}}
 \left|\sum_{A^{-1}< s_i < A}s_i\,v_i^*U^*u_i\right|,
 \qquad Z=\sum_i s_i u_i v_i^*.
```

例如对每个倍比段的左投影 $E$，只要 $\Vert EU\Vert_{\rm F}^2\Vert EZ\Vert_{\rm F}^2\ll jB^{5.95}$ 就足够。现有两界相乘只给出 $j^2 B^{o(1)}$。逐类柯西会从一开始就付出这个代价。下一步检验临界秩 $Qj^3/T$ 能否与真实小模数权同时对齐。

[SharedProjection.lean](../lean/SharedProjection.lean) 的 `B33.bscp_trace`、`B33.bscp_project`、`B33.bscp_high`、`B33.bscp_norm`、`B33.bscp_margin` 核验有限和四次界、投影乘积、上段奇异值估计、归一化平方和指数余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SharedProjection.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
