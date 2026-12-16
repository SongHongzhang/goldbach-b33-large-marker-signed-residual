# 行列式商的多数相位达到平方预算

**第 416 轮，2026-12-17。** 沿用[上轮](415-parallel-residues.md)的 $E=B^{-5.07},\ M_1=jN,\ H=Q/j$ 和最大伸缩。本轮区分两种相位，它们的零频都回到原问题。

## 只在交叉项上加相位

固定 $(u,p)$，记 $c_h=C_{e,h}(u,p)$，这里 $h$ 走遍模 $j$ 的二维向量。先考虑

```math
 \sum_{h,k}c_h\overline{c_k}\,e_j(l\det(h,k)).
```

矩阵的行与行的内积在 $l(h-h')=0\bmod j$ 时为 $j^2$，否则为零，按两个坐标作完整几何和即得。各块大小 $(l,j)^2$，故矩阵的算子范数恰为 $j(l,j)$。按[第 414 轮](414-simple-block.md)的简单图和度数界，对所有素数对合计 $\sum |c_h|^2\ll QHM_1$。因此相对 $QHM_1^2$ 的代价为 $O((l,j)/N)$。即使 $l$ 为单位，在平衡片也未达到 $E^2$。例如在 $r\ge B^{2.43}$ 且 $l$ 为单位时，这个上界足以直接给出所需量级。它控制的是加相位后的量。

## 从原平方的每一行开始

另取 $l\bmod j$。在每行中，选一个短余类代表 $h$，写 $w=h+jz$。给该项乘上 $e_j(-l\det(h,z))$。改变代表只乘一行共用的单位复数。以第一项乘第二项的共轭， $w'=w+jd$，新增的相位为

```math
 e_j(l\det(h,d))=e_j(lm),\qquad m=\det(w,d).
```

因此这是可在原平方内实现的变换，非负性不变。两次删选和补对角照旧，误差一致。令 $\mathcal T_l$ 为上轮 $\mathcal T$ 中把每个有向配对加上这个相位后的平方和。若按共轭在前的矩阵约定，则将 $l$ 换成 $-l$。

对固定 $(u,p)$，按[第 410 轮](410-frame-shear.md)，给定 $m$ 至多有 $O(r)$ 个表示。因 $|m|\ll jN$，每个模 $j$ 余数至多 $O(rN)$ 个表示。对 $l$ 用完整正交，再在各余数内用柯西，得到

```math
 \frac1j\sum_{l\bmod j}\mathcal T_l
 \ll rN\cdot QHM_1 = QHM_1^2\,\frac rj .
```

故超过 $QHM_1^2r^2 E^2$ 的频率数至多为

```math
 \ll \frac{1}{rE^2},\qquad
 \frac{\#\{\text{例外频率}\}}{j}\ll B^{-0.85}/r .
```

对固定的公共实频率、长度片和实际核，例外集与素数权无关。其余频率都达到[第 412 轮](412-frame-multiplicity.md)对应的扭曲平方预算。没有证明存在一个例外集同时适用于所有实频率。

## 零频仍缺什么

这个证明只用了支集和模长，并没有调用二阶和的相位。把实际核暂换成常数一时上述频率计数依然成立，但在公共实频率为零、所有素数权为一时，原平方至少是总表示数的平方除以 $O(Q^2/N)$，因为长位置和余类共只有 $O(UVj^2)$ 个。这提示应当检验的额外条件是[第 409 轮](409-fixed-line.md)的逐线消去。下一步在相同的素数和格基上构造非常数实核，要求它是每个素模斜率的单值函数，并考察逐线傅里叶上界是否足以排除零频集中。

[DeterminantTwist.lean](../lean/DeterminantTwist.lean) 的 `B33.dttw_row`、`B33.dttw_cocycle`、`B33.dttw_edge`、`B33.dttw_norm`、`B33.dttw_density`、`B33.dttw_rows`、`B33.dttw_exponents` 核验行内相位差、三点相加、双线性核、变换预算、例外数、行数和中心指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/DeterminantTwist.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
