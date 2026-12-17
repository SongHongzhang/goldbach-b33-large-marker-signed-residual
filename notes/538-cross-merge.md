# 同时保留四个公因子

**第 538 轮，2026-12-17。** [第 537 轮](537-height-merge.md)在分子和分母各保留一个公因子。两个交叉公因子也能放入同一个估计，但要另外处理有理频率相同的情形。

## 结论

用[第 534 轮](534-weighted-rectangle.md)的行对、$`W`$ 和原始四元组 $`s=(u,v,i,j)`$。写

```math
 t=(u,i),\quad e=(v,j),\quad a_1=(v,i),\quad a_2=(j,u),\quad
 G=(uv,ij)=te a_1a_2,\quad G_0=L^2 B^{-12.4}.
```

因 $`(u,v)=(i,j)=1`$，四个因子两两互素。以下删项均在第一列频率合计之后进行。

1. 在形成加权矩形之前可移出全部 $`G\ge G_0`$ 的四元组，其对第 517 轮 $`V`$ 的归一化贡献至多 $`O_\circ(B^{-p-0.04})`$。若 $`G_0\le1`$ 则全部已估。
2. 余下 $`G<G_0`$ 的矩形仍用第 534 轮的预算。可以按 $`x=v/u,y=j/i`$ 的积 $`xy`$ 或商 $`x/y`$ 整组合并。特别是[第 537 轮](537-height-merge.md)两列斜率的商 $`\lambda/\mu=xy/(x'y')`$ 可指定任意 $`B^{46.7}`$ 个模 $`q`$ 的值。这里还未乘有限域筛选的补权。

## 分段的频率二矩

取 $`t\asymp T,e\asymp E,a_1\asymp J_1,a_2\asymp J_2`$，写 $`X=EJ_1J_2`$，因而 $`G\asymp TX`$。令 $`n_*(f)`$ 按本段计[第 518 轮](518-row-difference.md)的频率，仍要求 $`f\bmod q\ne0`$。证明

```math
 \mathcal E\sum_f n_*(f)^2
 \ll_\circ \frac{H^4L^2 T}{QX^2}
 \left(1+\frac{QX}{H^2T}\right). \qquad (1)
```

写 $`u=tU,i=tI`$，两份表示用波浪区分。仍以 $`D,D'`$ 表示两处有理差。

**两差非零且 $`ID-UD'\ne0`$。** 固定 $`e,a_1,a_2`$ 及其另一份。每份 $`v,j`$ 分别是 $`ea_1,ea_2`$ 的倍数。故两份分子共至多 $`O(L^4/(E^4J_1^2J_2^2))`$ 种。由模 $`U,I`$ 的碰撞，

```math
 [a_2,\tilde a_2]\mid v\tilde h-\tilde v h,\qquad
 [a_1,\tilde a_1]\mid j\tilde h'-\tilde j h',
```

其中方括号表示最小公倍数。两模分别整除 $`U,I`$，相应的两个分子都是单位。先定 $`h,h'`$，另两个分母各限一类。模数至多 $`O(L)`$，所以分母选择至多

```math
 O\left(\frac{H^4}{[a_1,\tilde a_1][a_2,\tilde a_2]}\right).
```

对 $`e,\tilde e`$ 付 $`O(E^2)`$，另外两组各用 $`\sum_{r,s\ll L}1/[r,s]\ll_\circ1`$，这是写出最大公因子后对三个倒数求和。这样保留了 $`X^{-2}`$。再按第 518 轮，清分母后 $`U,I`$ 各为非零差分子的约数，$`qt`$ 为另一非零分子的约数。乘 $`T/(QL^2)`$ 即得首项。

**恰一差为零。** 例如 $`D=0`$，则 $`v=\tilde v,h=\tilde h`$。固定 $`u,i`$ 后，$`a_1,a_2`$ 及另一份只有约数级种。先选 $`v`$，至多 $`O(L/J_1)`$ 种。$`e,\tilde e`$ 都整除它，$`j,\tilde j`$ 各至多 $`O(L/(EJ_2))`$ 种。剩余非零差又确定约数级个 $`q`$。平均后至多

```math
 O_\circ\left(\frac{H^3L^3}{QJ_1 E^2 J_2^2}\right).
```

因 $`LJ_1\ll L^2=o(H)`$ 足够。另一侧同理。

**有理等式。** 固定 $`u,i`$，四个分母仍只有 $`O_\circ(H^2)`$ 种。第一份分子至多 $`O_\circ(L^2/X)`$ 种，因 $`a_1,a_2`$ 是固定小模数的约数，求和 $`e\asymp E`$。由第 537 轮，$`\tilde e`$ 整除非零有理频率的既约分子，故也只付约数级。给定 $`\tilde e,\tilde a_1,\tilde a_2`$，比较两个可行解的分子差 $`\Delta v,\Delta j`$，有

```math
 I\tilde h'\Delta v=U\tilde h\Delta j,\qquad
 \tilde e\tilde a_1\mid\Delta v .
```

因 $`\tilde a_2\mid U`$，且 $`\tilde h'`$ 与对应的 $`\tilde j`$ 互素，$`I\tilde h'`$ 与 $`\tilde a_2`$ 互素。故 $`\tilde a_2\mid\Delta v`$。合并后间距至少为 $`\tilde e\tilde a_1\tilde a_2`$，另一分子随之确定。这给出 $`O_\circ(H^2 L^2(1+L/X)/X)`$。除以 (1) 的首项得 $`Q(X+L)/(H^2T)`$。由 $`QL=o(H^2)`$ 得 (1)。这里必须保留间距估计中的一。

## 大公因子先移出

由 (1) 与完整四矩，如第 537 轮有

```math
 \mathbb E W^{-1}\sum_{s\ {\rm in\ block}} G |F_s|^2
 \ll_\circ \frac{H^2L^4 K}Q
 \left(1+\frac{QX}{H^2T}\right)^{1/2}. \qquad (2)
```

本段四元组数至多 $`O_\circ(L^4/(TX))`$。确实，先计两个有公因子 $`t`$ 的分母，再按有理等式段的第一份分子计数。对 $`G\ge G_0`$ 部分用柯西，移出整段的平方相对于 (2) 中的 $`H^2L^4K/Q`$ 至多付

```math
 O_\circ\left(\frac{L^4}{(TX)^2}
       \sqrt{1+\frac{QX}{H^2T}}\right)
 \ll_\circ \frac{L^4}{G_0^2}=B^{24.8}.
```

因为 $`G_0 B^5\le H^2/Q`$，而 $`TX\gg G_0`$。同频率平方直接用段大小的平方，至多付 $`O_\circ(Kr_0^2L^4 B^{24.8})`$。第 534 轮的两项预算给出结论一，倍比段数只付任意小幂。

在 $`G<G_0`$ 上，(2) 的括号有界。$`xy=vj/(ui)`$ 恰约去 $`a_1a_2`$，$`x/y`$ 恰约去 $`te`$，表示数分别至多 $`O_\circ(a_1a_2),O_\circ(te)`$。二者都不超过 (2) 允许的权，且 $`\sum_s G\ll_\circ L^4`$。照第 537 轮逐组使用柯西与有理比值间距即得结论二。两种合并可分别使用，尚未给出对两种分组任意叠加的算子界。

小例中，两对既约小模数均在 2 至 14，共 10000 组，核对了三个公因子恒等式。另取 $`2\le u,i\le10`$、$`1\le v,j\le14`$、$`1\le|h|,|h'|\le7`$，保留互素条件及非零有理频率。277864 份表示中，固定分母和三个因子后有 31444 对同频率解，其中 1480 对含非平凡交叉因子，均满足上述间距整除性。实验不代替计数证明。

下一步在两列分别处理倒数差的重复表示，检查还可移出多少单独指定的斜率。

[CrossMergeB.lean](../lean/CrossMergeB.lean) 的 `B33.bcrmer_dvd`、`B33.bcrmer_step`、`B33.bcrmer_mass`、`B33.bcrmer_cap`、`B33.bcrmer_pow` 核验交叉整除、解间距、有理频率计数比值、大公因子截点与参数预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/CrossMergeB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
