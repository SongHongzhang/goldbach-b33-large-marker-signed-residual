# 由第一列频率的分母限制本原行

**第 580 轮，2026-12-17。** 在[第 554 轮](554-shared-row.md)原二次型中移出整数等式后，以下两部分分别足够小，可以在调权之前移出。

1. 行公因子 $`(|h|,|h'|)\ge B^{9.6}`$。
2. 给定本原列对 $`(a,b_1)`$ 及小模数四元组 $`(u,v,i,j)`$ 后指定至多 $`B^{65.9}`$ 个素数，取这些素数上的项。

允许取上述位置的子集，选择不依赖第一列频率 $`k`$。第二项包括预定至多 $`B^{65.9}`$ 个有理行比值的检验，分子分母为多项式大小且在所用素数处可逆。此时[上轮](579-paired-ratios.md)的非零整除只多付约数级个素数。这里直接处理原二次型，未把上轮非负乘积上界的分拆当作删项。

## 按本原行高分段

用[第 513 轮](513-shift-range.md)的尺度与 $`6a+4c+\gamma<5.1`$ 的缩短条件。下文 $`a`$ 改指列坐标。先按[第 563 轮](563-two-divisors.md)移出列对数至少 $`B^{11.4}`$ 的整段。上述两个结论用于余下的 $`C_q\asymp T=B^\tau`$，$`0\le\tau\le11.4`$。置

```math
 A=K/T,\quad E=H^2 A^2/Q,\quad
 h=m r,\quad h'=m s_1,\quad m=(|h|,|h'|),\quad
 \max(|r|,|s_1|)\asymp V .
```

符号均保留。行边满足 $`q\mid r^2a-s_1^2 b_1\ne0`$，故 $`V\gg\sqrt{Q/A}`$，特别有 $`V\gg B^{0.4}L^2`$。以下先不加列对或素数限制，只保留本原行高这一段。

令 $`t=(u,i)\asymp D`$，$`u=tU_1,i=tI`$，取[第 518 轮](518-row-difference.md)的第一列短和 $`Z(f)`$。记

```math
 f=Iv/h-U_1j/h',\quad M=qtU_1I,\quad M_0=QL^2/D,\quad
 N=HV L^2,\quad \mathcal E=\frac D{QL^2}\sum_{q,u,i}.
```

频率仍按两项各自的模数计算，公共单位留在短和中。以 $`n(f)`$ 计 $`h,h',v,j`$ 的模频率重数。在本段内有

```math
 \boxed{\mathcal E\sum_f n(f)^2\ll_\circ N+N^2/M_0.} \qquad (1)
```

行对至多 $`O(HV)`$ 个。两份四元组作差时，若有理频率不同且两项分别作差都非零，照第 518 轮式 (2) 的证明，两项的差分子分别限制 $`U_1,I`$，继而非零组合限制 $`q,t`$。故至多付 $`O_\circ(N^2/M_0)`$。若仅一项的差为零，该侧分数既约、分子为正，行与分子均相同。固定小分母后，第二份至多还有 $`O(HL)`$ 种，素数受非零差限制。于是平均至多付 $`O_\circ(NHL/Q)`$，由 $`V\gg L^2`$ 足够。

## 有理频率相同

固定 $`u,i`$。把有理频率写成最简的 $`p_1/w`$，有

```math
 (Ivs_1-U_1jr)w=p_1 m r s_1,\qquad r\mid Iw,\quad s_1\mid U_1 w.
```

这里用 $`(r,vs_1)=(s_1,jr)=1`$。因而同一有理频率只可能来自约数级个本原行对。固定一对，令 $`z=Ivs_1-U_1jr`$。它非零，且 $`(v,j)\mapsto z`$ 单射。事实上，若两个值相同，则 $`r\mid I(v-\tilde v)`$，$`s_1\mid U_1(j-\tilde j)`$。至少一个除数远大于 $`L^2`$，故一侧相同，另一侧随即相同。取零分子对作比较亦得非零。

再按 $`m\asymp G\ll H/V`$ 分段。给定 $`z,m`$，同段满足 $`z'/m'=z/m`$ 的数对至多 $`O((|z|,m))`$ 个。对固定非零 $`z`$，有

```math
 \sum_{m\asymp G}(|z|,m)\le
 \sum_{d\mid |z|,\ d\ll G} d\,O(G/d)\ll_\circ G.
```

故每个本原行对的有理碰撞数至多 $`O_\circ(L^2 H/V)`$。分段间及不同本原行对之间的交叉项，用每个频率允许的段数及本原行对数作柯西，均只花小幂。合计 $`O(V^2)`$ 个本原行对得到 (1) 的第一项。

## 恢复实际行边

完整四次矩为 $`\mathcal E\sum_f|Z(f)|^4\ll_\circ M_0K^2`$。与 (1) 用柯西，乘回 $`L^2/D`$，按 $`D`$ 合计，得到

```math
 \left\langle\sum_{u,i,h,h',v,j}|Z(f)|^2\right\rangle
 \ll_\circ K L^4 HV\left(1+\sqrt{Q/(HV)}\right).
```

固定两份局部变量后使用，原平均最后取回。给定素数与行对，本原列对只有一个代表。令 $`P`$ 为入选的行边和小模数四元组个数的素数平均除以 $`EL^4`$。每个位置至多有 $`O(T)`$ 个共同倍数。对 $`Z`$ 求和用柯西，按第 554 轮的 $`N_1U`$ 归一，利用 $`KT EL^4/(N_1 U)=B^p/T`$，相对成本的平方至多为

```math
 \ll_\circ B^{2p}\frac Q{K^3}\ P\,\frac VH
 \left(1+\sqrt{Q/(HV)}\right). \qquad (2)
```

这里尖括号表示素数和除以 $`Q`$。第二列及不依赖 $`k`$ 的权在第一列合计后才取模。

第一种情形，非零差限制素数，故 $`P\ll_\circ V/H`$，且 $`V/H\ll B^{-9.6}`$。写 $`e=2p+x-3\kappa`$，(2) 中两个指数至多为

```math
 e-19.2,\qquad e-14.4+(x-2d)/2,
```

均小于 $`-0.16`$。第二种情形，每列对和每个指定素数至多给出两个行方向。上轮的间距证明给出

```math
 P\ll_\circ B^{65.9}\big(1/(HV)+V/(HQ)\big).
```

乘 $`V/H`$ 后第一项只付 $`B^{65.9}/H^2`$，第二项付 $`B^{65.9}(V/H)^2/Q`$。第二项连同根号在 $`V\asymp H`$ 时最大，且 $`H^2\gg Q`$。第一项的根号用 $`V\gg\sqrt{Q/A}`$。写 $`w_0=(x-\kappa+\tau)/2`$，三个指数

```math
 e+65.9-x,\quad e+65.9-2d,\quad e+65.9-2d+(x-d-w_0)/2
```

均小于 $`-0.07`$。这就得到两种结论。

若删去的是整条行边及其反向，剩余矩阵仍可按[第 577 轮](577-common-determinant.md)的整块估计重新调权。若选择随小模数而变，则只保证原二次型的误差界，不能直接继承整块的奇异值比较。下一步以固定本原列对下的最短模方向向量来选择整边。

[PrimitiveMassB.lean](../lean/PrimitiveMassB.lean) 的 `B33.bprimass_num`、`B33.bprimass_den`、`B33.bprimass_div`、`B33.bprimass_scale`、`B33.bprimass_budget` 核验分子碰撞、分母整除、行高归一化和两种删项的全窗余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/PrimitiveMassB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
