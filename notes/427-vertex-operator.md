# 用整个邻点矩阵删去短和偏大的特征

**第 427 轮，2026-12-17。** 回到[第 425 轮](425-vertex-character.md)的大素数、最大伸缩与对称全组。每处可独立指定一批模该素数的特征，允许根据全部数据选取。只要求集合不随该处的两个邻点变化。记选集为 $\mathcal C_u$，假设

```math
 \sum_{\chi\in\mathcal C_u}|S_u(\chi)|\le W,\qquad
 W=J B^{15.95+o(1)}.
```

断言在四个互异素数的矩形中，**任一点**落入所选集合的总贡献可以删去。只看每个矩阵元的大小不足以直接处理恰有一个顶点受限的估计。

## 一处受限时保留整张矩阵

取[第 424 轮](424-edge-rectangle.md)变号后的对称形式。由顶点及指标坐标映到有序异素数对的矩阵记为 $V$，

```math
 (Vx)_{up}=H^{-1/2}\sum_{m\in\mathcal J} f_{up}(m)x_{um},
 \qquad (Xy)_{up}=y_{pu}.
```

于是 $\Vert V\Vert\ll1$， $A=V^* X V$ 为实对称矩阵， $\mathrm{tr}(A^2)\ll J^2$，最后一式按秩一块逐项平方即得。令 $L=VV^*$，第 $u$ 块为 $F_u(p,q)/H$。将这一块只保留指定特征所得的矩阵记为 $D_u$，其直和记为 $D$。先保留 $p=q$。

令 $Y_{pz}=\mathcal K_u(apz)$， $a=-C/j$， $z$ 走所有模 $u$ 单位， $p$ 走允许的邻点。则

```math
 D_u=\frac{Y\,{\rm diag}\left(\sum_{\chi\in\mathcal C_u}
 S_u(\chi)\chi(z)\right)Y^*}{H(u-1)},\qquad
 YY^*=u I-(1+1/u)\mathbf1\mathbf1^*.
```

后一式由[第 418 轮](418-reciprocal-shift.md)的零频去掉 $z=0$ 而得，包括对角。因而 $\Vert D\Vert\ll W/H$。在包含对面重复的矩形中，指定一个顶点受限的和为

```math
 \begin{aligned}
 \mathrm{tr}(DXLXLXLX)
 &=\mathrm{tr}\left((V^* X D X V)A^2\right),\\[2pt]
 \left|\mathrm{tr}(DXLXLXLX)\right|&\ll W J^2/H.
 \end{aligned}
```

按正半定矩阵 $A^2$ 的特征基取迹即可， $D$ 无须正定。若要只取四点互异，可先将 $D$ 的对角置零，代价是其范数界至多翻倍。这已排除受限点两邻点重合。最后删去受限点和对面重合的项，此时受限点的两邻点互异，由第 425 轮的逐项界代价至多 $O(WJ^3/(H\sqrt Q))$。这两种代价的指数均小于 $-9$。

## 同时删除

对四个顶点作容斥。若一次交集指定 $r\ge2$ 个顶点，回到四点互异的和，受限点处用 $O(W/\sqrt Q)$，其余至多两点先合回 $F$，用第 425 轮的均方。代价为

```math
 O\left((W/\sqrt Q)^r J^{(4-r)/2}\right).
```

最坏为 $r=2$，指数至多 $-4.1684+o(1)$，在 $UE^4$ 预算内。以上均为每个模 $j$ 的类上的结论，还允许在每一处选不同集合。

特别地，可选所有 $|S_u(\chi)|\ge J B^{-1.45}$ 的特征。因 $M^6\gg u$，参考第 425 轮用六个整数之积计重，有

```math
 \sum_\chi |S_u(\chi)|^{12}\ll J^{12} B^{o(1)}.
```

在所选集合上除以 $(JB^{-1.45})^{11}$ 即得所需的 $W$。平凡特征也在内。

## 再比较两个顶点

单点删选后，合回的每个顶点在四点互异时与 $F$ 相差 $O(W/\sqrt Q)=o(1)$，故均方仍为 $O(J)$。此时可把第 425 轮的双点阈值降低为 $JB^{-1.58}$。确实每对至多留下 $B^{22\cdot1.58+o(1)}$ 个超过该阈值的特征对。照用生成森林， $r$ 个非孤立点的每种交集代价为

```math
 O\left(J^{2+r/2}Q^{-r/2}
 B^{22\cdot1.58(r-1)-1.45r+o(1)}\right).
```

对 $r=2,3,4$，指数均小于 $-4.20$。从而还需估计的和只含

```math
 |S_u(\chi)|/J < B^{-1.45},\qquad
 |D_{uv}(\chi,\psi;\pm1)|/J < B^{-1.58}.
```

这里带双下标的 $D_{uv}$ 是第 425 轮的短和，与上文的块矩阵区分。此结论没有控制这些剩余特征合计时的相位。下一步把各素数联合处理，检查能否由不同分母间的间距同时改进两个阈值。

[VertexOperator.lean](../lean/VertexOperator.lean) 的 `B33.vtop_cycle`、`B33.vtop_collapse`、`B33.vtop_energy`、`B33.vtop_single`、`B33.vtop_joint` 核验矩形矩阵的循环迹恒等式、短和质量的高次矩界、有限和绝对值界和两批指数预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/VertexOperator.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
