# 先按两个小分数的商合计

**第 537 轮，2026-12-17。** [第 534 轮](534-weighted-rectangle.md)的矩形可以先合并同一有理数 $`z=(v/u)/(j/i)`$ 的全部表示。关键在于频率重数二矩还可以保留两个公因子，恰好抵消合并的损失。

## 带公因子的短和平方

沿用该轮的 $`\mathbb E,W,F_s,f_s(k),\mathcal B`$。写 $`t=(u,i)`$、$`e=(v,j)`$。证明

```math
 \boxed{\mathbb E\frac1W\sum_s te\,|F_s|^2
 \ll_\circ H^2L^4K/Q.} \qquad (1)
```

按 $`t\asymp T,e\asymp E`$ 分段。去掉列对后，继续要求 $`f\bmod q\ne0`$，这是[第 517 轮](517-integer-row.md)对所有原项给出的条件。写 $`u=tU,i=tI`$。用[第 518 轮](518-row-difference.md)的平均 $`\mathcal E`$，令 $`n_E`$ 只计本段且满足上述条件的表示。则

```math
 \mathcal E\sum_f n_E(f)^2\ll_\circ \frac{H^4L^2T}{QE^2}. \qquad (2)
```

比较两份四元组，记 $`D=v/h-\tilde v/\tilde h`$、$`D'=j/h'-\tilde j/\tilde h'`$ 为有理差。

- 若两差非零且 $`ID-UD'\ne0`$，固定两份四元组后，仍按第 518 轮的整除条件依次确定 $`U,I`$ 和 $`q,t`$，各只有约数级种。两次分子对各至多 $`O(L^2/E)`$ 种，乘 $`T/(QL^2)`$ 即可。
- 若恰一差为零，原界 $`O_\circ(H^3L^3/Q)`$ 已足够，因 $`E\ll L`$ 且 $`L^3=o(H)`$。
- 若 $`ID=UD'`$，固定 $`u,i`$。四个分母仍只有 $`O_\circ(H^2)`$ 种。确实，绝对乘积中只出现一次的素数必须整除 $`UI`$，否则清分母只剩一项模该素数非零。把乘积写为 $`d a^2 b^3`$，$`d\mid UI`$，合计 $`H^2d^{-1/2}b^{-3/2}`$ 再用约数界即可。

最后一类先定 $`v,j`$，有 $`O(L^2/E)`$ 种。非零有理数

```math
 Iv/h-Uj/h'=I\tilde v/\tilde h-U\tilde j/\tilde h'
```

约分后的分子仍被 $`\tilde e=(\tilde v,\tilde j)`$ 整除，因 $`(\tilde e,\tilde h\tilde h')=1`$。于是 $`\tilde e`$ 只有约数级个选择，$`\tilde v`$ 至多 $`O(L/E)`$ 种，$`\tilde j`$ 唯一。总计 $`O_\circ(H^2L^3/E^2)`$，由 $`QL=o(H^2)`$ 足够。此处若放回零频率，非零分子的约数界就不能使用。

按第 534 轮用 $`W`$ 消去列对，再用 (2) 与完整四矩，该段对 (1) 至多贡献

```math
 O_\circ\left(TE\,\frac{L^2}{QT}
 \left(\frac{H^4L^2T}{QE^2}\frac{QL^2K^2}{T}\right)^{1/2}\right)
 = O_\circ(H^2L^4K/Q).
```

## 合并后可用的矩阵

记 $`x=v/u,y=j/i,z=x/y`$。在 $`vi/(uj)`$ 中恰好约去 $`te`$，由 $`(u,v)=(i,j)=1`$ 逐素数可见。固定 $`z`$ 后，既约分子分母的高度 $`Z`$ 满足 $`Z\asymp L^2/(te)`$。于是可能的约数因子 $`te`$ 的取值个数至多 $`O(L^2/Z)`$，每次乘回后只需把两个整数分别分成两个因子。故同一 $`z`$ 的表示数至多 $`O_\circ(te)`$，右端可取任意一份表示的值。

令 $`G_z=\sum_{s:\,x/y=z}|F_s|`$，$`g_z(k)=\sum_{s:\,x/y=z}|f_s(k)|`$。逐组柯西并用 (1)，有

```math
 \mathbb E W^{-1}\sum_z G_z^2\ll_\circ H^2 L^4 K/Q,\qquad
 \mathbb E W^{-1}\sum_{k,z}g_z(k)^2\ll_\circ K r_0^2 L^4 .
```

第二式用 $`\sum_s te\ll_\circ L^4`$，因为两组最大公因子独立求和，各付 $`O_\circ(L^2)`$。因此第 534 轮的矩阵范数预算 $`B^{24.9}`$ 可以直接用于 $`z,z'`$ 上的非负矩阵。复制回四元组时还可逐项乘模长至多一的系数，须与 $`k,l`$ 无关。对有符号矩阵本身使用算子范数时，在每个组内先作带符号合计即可。

## 两个后果

固定行对，模 $`q`$ 写 $`X=x/h,Y=y/h'`$，$`A=X-Y,D=X^{-1}-Y^{-1}`$。第二组用撇号，令 $`\lambda=A/A',\mu=D/D'`$，分母非零。则

```math
 AD=2-Z_1-Z_1^{-1},\qquad Z_1=X/Y=zh'/h,\qquad
 \lambda\mu=AD/(A'D').
```

每个非零乘积值固定一端后，另一端至多两个 $`Z_1`$，因而至多两个 $`z`$，后一步用 $`L^4=o(Q)`$。行列度均有界，故可整批移出任意 $`B^{24.9}`$ 个 $`\lambda\mu`$ 值。

另对 $`z/z'`$ 指定任意 $`B^{46.7}`$ 个模 $`q`$ 的值。每个剩余类至多有 $`O(1+L^8/Q)`$ 个可能的有理比值。事实上分母至多 $`O(L^4)`$，值域有界，同余而不等的两个比值至少相隔常数乘 $`Q/L^8`$。因 $`46.7+\max(0,8\ell-x)<49.8`$，可用[第 536 轮](536-ratio-energy-fold.md)式 (1) 的单坐标版，取向量 $`G_z`$ 或 $`g_z(k)`$。故这些比值也可全部移出。两处均指未筛选矩形，误差为 $`O_\circ(\mathcal B B^{-0.08})`$。

商的重数已处理。若把商改为积，则约去的因子变成 $`(v,i)(u,j)`$，不能直接交换两个分子分母。下一步检查这两个交叉因子在频率碰撞中的整除条件。

[HeightMergeB.lean](../lean/HeightMergeB.lean) 的 `B33.bhmrg_dvd`、`B33.bhmrg_rat`、`B33.bhmrg_root`、`B33.bhmrg_weight`、`B33.bhmrg_scale`、`B33.bhmrg_range` 核验互素分母消去、双斜率乘积、二次原像、成组柯西、二矩归一化及长度比较。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/HeightMergeB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
