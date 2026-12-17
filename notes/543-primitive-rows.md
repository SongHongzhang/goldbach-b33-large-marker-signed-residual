# 让同一本原行的全部倍数共付一次

**第 543 轮，2026-12-17。** 仍从[第 534 轮](534-weighted-rectangle.md)的柯西不等式出发，把权改为

```math
 W_*=(|h|,|h'|) C_q(h,h')+r_0\,{\bf1}_{R_q(\rho)>B^7}.
```

原来的 $`\mathcal B`$ 不变。[第 542 轮](542-phase-bivar.md)允许依赖两处四元组及列对的有理比值表可增至 $`B^{30.9}`$，相对误差为 $`O_\circ(B^{-0.05})`$，仍可用该轮调整过的固定平移筛选。

## 总权

记 $`m=(|h|,|h'|)`$。仍有 $`\mathbb E W_*\ll_\circ r_0^2`$。大原像项未改，第一项为

```math
 Q^{-2}\sum_{q,h,h'} m C_q(h,h')^2 .
```

按[第 518 轮](518-row-difference.md)的列对平方计数，两组列的比值相同为有理数，共 $`O_\circ(K^2)`$ 种。固定四列与两行，素数整除非零行乘积差。此后用

```math
 \sum_{h,h'}m\ll \sum_{m\ll H}m(H/m)^2\ll_\circ H^2 .
```

所以第一项仍足够。第 534 轮的充分条件中分母改为 $`W_*`$。同频率、短和二矩及后续各个非负误差界由 $`W_*\ge W`$ 保留。这里是重新应用柯西，不对含符号的矩形作逐项单调比较。

## 逐方向的倒数权

固定素数、列对及一个允许的方向 $`h'/h\bmod q`$。不妨让第一非零坐标为正，把所有行坐标对约成互素整数对。不同本原对的行列式非零且被 $`q`$ 整除。按较大的坐标及其符号分区，以较小坐标除以较大坐标。商在 $`[-1,1]`$，不同商之间至少相隔常数乘 $`q/H^2`$。因 $`H^2>Q`$，本原对至多 $`O(H^2/Q)`$ 个。每个本原对的倍数合计付

```math
 \sum_{\text{倍数}} W_*^{-1}\le 2\sum_{m\ll H}1/m\ll_\circ 1,
```

因为入选位置上 $`C_q\ge1`$。这一计数甚至不需要短方向截断。早先在原平方层面作的删项仍照旧。

比值命中对应的非零差给出约数级个素数和每素数至多两个方向。因此相对预算至多付

```math
 O_\circ\left(\frac{B^{30.9} K^4 L^8 H^2}{Q^3\mathcal B}\right)
 =O_\circ(B^{2p+30.9-x})\ll_\circ B^{-0.05}.
```

筛选时用第 542 轮的计数抵消补权。有理零差支照搬该轮的整批行列式估计，不付表长。若仅问比值一，不筛选且 $`k\ne l`$，可用[第 541 轮](541-phase-ratio.md)更细的两线性式估计。此时 $`cd_1=k/l\ne1`$，非零差与零差合计至多

```math
 O_\circ\left(r_0^2 (K^2 L^8/Q+L^4)\right).
```

下一步以最后这个估计控制相位重数，检验能否在给定素数和行以后选择任意模关系。一般带符号矩形仍然开放。

[DirPopB.lean](../lean/DirPopB.lean) 的 `B33.bdirpop_det`、`B33.bdirpop_sep`、`B33.bdirpop_charge`、`B33.bdirpop_scale`、`B33.bdirpop_range` 核验同方向行列式的整除和间距、权比较、计数归一及指数范围。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/DirPopB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
