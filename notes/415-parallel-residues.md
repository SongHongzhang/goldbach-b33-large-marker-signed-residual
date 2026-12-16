# 平方展开后可删去平行余类及指定行列式余数

**第 415 轮，2026-12-17。** 取最大伸缩。仍用[上轮](414-simple-block.md)的简单图矩阵 $C_{e,h}$，保留实际素数类 $e$ 与短余类 $h$。令 $M_1=jN,\ H=Q/j,\ E=B^{-5.07}$， $Q^2N=QHM_1$。这次对不同短余类先相加，记

```math
 \mathcal T=\sum_e\sum_{u,p\equiv e\bmod j}
 \left|\sum_h C_{e,h}(u,p)\right|^2 .
```

由算子范数不超过 Hilbert–Schmidt 范数和类间柯西，非对角留下的二次型至多 $O(H\sqrt{j\mathcal T})$。按[第 412 轮](412-frame-multiplicity.md)，一个新的**充分条件**为

```math
 \mathcal T\ll QH M_1^2 r^2 E^2 .\qquad (1)
```

这个条件可能强于上轮的范数目标。以下只在 $\mathcal T$ 展开后删项。

## 余类间可以排除哪些关系

两次出现的短坐标用 $w_1,w_2$ 表示，差向量为 $d_1,d_2$， $m_i=\det(w_i,d_i)$，详见[第 413 轮](413-pair-overlap.md)。两份表示共享 $(u,p)$，但此处不要求 $w_1,w_2$ 同余。取模 $j$ 可逆的二阶矩阵 $G$。则可以删去

```math
 \det(Gw_1,w_2)\bmod j\in\mathcal A,\qquad
 |\mathcal A|\le F=\lfloor r^2 B^{0.8}\rfloor .
```

矩阵 $G$ 可以按下文的两个本原方向分别选定。集合 $\mathcal A$ 可依赖 $w_1,d_1,d_2,m_2$，不依赖两个素数及长坐标。特别地，取单位矩阵和零余数，模 $j$ 平行的所有短余类都可删去。这里平行只指行列式为零剩余类。总共至多

```math
 B^{o(1)} QH M_1^2 F/j \qquad (2)
```

项。每项模长有界， $F/j\ll r^2 B^{-10.1999}$，符合 (1)。若不限制余数，取 $F=j$ 的计数只回到不含节省的量级。

## 先固定第二个方向，再平均第一个坐标

由第 413 轮的两条同余，固定短向量后，素数对及长坐标有 $O(QH(m_1,m_2)/|m_1m_2|)$ 种。此界不要求余类相等。写 $d_i=k_i v_i$， $v_i$ 本原， $1\le k_i\le L_i$， $L_i$ 是固定倍数短盒内沿 $v_i$ 的最大正整数倍数。取 $\det(b_i,v_i)=1$，写

```math
 w_i=q_i b_i+l_i v_i,\qquad m_i=k_iq_i,\qquad
 0 < |q_i|\ll M_1 .
```

固定 $q_i$ 后 $l_i$ 在长度 $O(jL_i)$ 的区间中。固定 $w_1,d_1,v_2,k_2,q_2$。每个指定余数给出一个关于 $l_2$ 的同余，其系数为 $\det(Gw_1,v_2)$。因此可选 $l_2$ 至多

```math
 \ll F L_2\,(\det(Gw_1,v_2),j).
```

而对 $k_2,q_2$ 求和有

```math
 \sum_{k_2,q_2}\frac{(m_1,k_2q_2)}{|k_2q_2|}
 \ll B^{o(1)} .
```

按乘积计数，重数是约数级，再用公因子倒数和即得。

现在固定两个方向和 $k_1$。令 $A=\det(Gb_1,v_2)$， $D=\det(Gv_1,v_2)$。因 $G$ 可逆， $v_2$ 本原， $(A,D,j)=1$。剩余的公因子平均满足

```math
 \sum_{q_1,l_1}\frac{(Aq_1+Dl_1,j)}{|q_1|}
 \ll B^{o(1)}j L_1 .
```

确实按 $a\mid j$ 用 $a$ 加权数 $a\mid Aq_1+Dl_1$。令 $b=(a,D)$，则 $b\mid q_1$，给定 $q_1$ 后至多有 $O(jL_1 b/a)$ 个 $l_1$。对非零 $b$ 倍数求倒数和，恰好补回 $1/b$。这说明为什么不能在平均前直接用最坏公因子。

合计 $k_1$ 只多一个对数。每个方向对花 $B^{o(1)}Fj L_1 L_2$，又 $\sum_v L_v\ll N$，因为本原方向和正整数倍恰好枚举非零向量。乘回 $QH$ 即得 (2)。

## 同一行列式及其他稀疏配对

按[第 410 轮](410-frame-shear.md)及第 412 轮，每个 $(u,p)$ 的表示至多 $B^{o(1)}M_1$ 个，每个给定的 $m_2$ 至多 $O(r)$ 次。因此对每个第一表示，即使看过两个素数，也可任意删去至多 $\lfloor r B^{6.1}\rfloor$ 个第二行列式商。相对 $QHM_1^2$ 的代价至多 $B^{o(1)}r^2 B^{6.1}/M_1$，小于 (1) 预算。这涵盖 $m_1=m_2$，可与 (2) 按并集一道删除。余下的带符号和仍缺估计。下一步检验非零行列式相位的完整有限变换，并与实际稀疏支集上的预算比较。

[ParallelResidues.lean](../lean/ParallelResidues.lean) 的 `B33.padr_coordinates`、`B33.padr_det`、`B33.padr_primitive`、`B33.padr_forced`、`B33.padr_column`、`B33.padr_square`、`B33.padr_scales` 核验本原方向坐标、行列式、互素系数、强制整除、同余系数与两处指数余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ParallelResidues.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
