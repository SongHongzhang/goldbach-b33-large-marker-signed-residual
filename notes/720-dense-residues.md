# 从原和移出在模倒数上过密的频率

**第 720 轮，2026-12-20。** [第 719 轮](719-pair-labels.md)对共用标签 $`\lambda(1/r-1/x)\bmod qu`$ 给出逐模的区间长度 $`qu/M^2`$。若筛选系数有一个与 $`q,u`$ 无关的有理表示 $`\lambda=A_1/C_1`$，分子分母非零、有多项式高度且为所用模数的单位，则可改用

```math
 \boxed{D=\left\lfloor\frac{QL}{M}B^{-\nu}\right\rfloor,\qquad
 M=B^{p+0.10},\quad \epsilon=M/K.} \qquad (1)
```

中心长度指数从 $`41.8`$ 提到 $`64.3`$。这项系数是为频率对选择的标签，不要求它等于原相位中的有理单位。若要把原单位用于这里，须另核实它有跨素数的同一表示。[第 638 轮](638-packed-rows.md)仅要求每个素数内共用。

## 交换一次平方的方向

先证明一条适用于任意移出集的估计。逐 $`q,u`$ 取第一频率子集 $`E_{qu}`$，写 $`f_q=(LK)^{-1}\sum_u|E_{qu}|`$。如果

```math
 Q^{-1}\sum_q f_q\ll_\circ B^{-\nu} , \qquad (2)
```

则可以在各种位置、分子和余类筛选之前，先从原和移出这些频率。

用[第 633 轮](633-frame-gram.md)的完整分解，$`R=gL^2`$。只在第一列矩阵 $`X_h`$ 中保留待移出部分，记为 $`X'_h`$。每个 $`u,r`$ 至多有 $`O_\circ(L)`$ 个第二小模数，每个只有一个余类标签，单项模平方至多 $`O_\circ(g/K)`$，所以

```math
 \|X'_h\|_{\rm HS}^2\ll_\circ R f_q .
```

在[第 635 轮](635-column-traces.md)的迹配对上将柯西两因子取成 $`X'_h J_h`$ 和 $`M_h Y_h`$，其中 $`M_h`$ 为实际核，$`J_h`$ 是含实际 $`D_g`$ 的局部矩阵。前一份使用 $`J_h`$ 的算子范数界。第二份保持完整，记行平均为 $`\mathcal H`$，由[第 677 轮](677-residue-strips.md)及[第 688 轮](688-mode-limit.md)逐素数证明，

```math
 A_{\rm removed}^2\ll_\circ f_q S_Y,\qquad
 S_Y=R^{-1}\mathcal H\|M_hY_h\|_{\rm HS}^2
 \ll_\circ B^{-p-0.10+\nu}.
```

这里用的是第 677 轮在单侧平方上的估计。交换两盒后 $`u,v`$ 和两频率互换，列相位的符号变化只使代表取反，核的两个频率在乘积中对称，补列和同余对的估计不变。故 (2) 足够。此后对原和余下部分再照旧处理。第一频率限制只依赖 $`q,u,r`$，可将对应的权置零，后续所有完整盒上界仍可用，合并矩阵只需保留未移出的行。

## 一次合计素数与小分母

取 $`Q,L`$ 两盒，令 $`m_*=qu`$。只数短盒内模 $`m_*`$ 可逆的非零频率。固定频率 $`r`$，数所有 $`x\ne r`$ 使得 $`\lambda(1/r-1/x)`$ 的模代表落在 $`[-D,D]`$。等价地，对某个 $`|v|\le D`$ 有

```math
 qu\mid N,\qquad N=A_1(x-r)-C_1 rxv .
```

当 $`N=0`$ 时，$`x\mid A_1r`$，逐端只有约数级个可能的频率。它们无需计入下面的次数。余下的非零整数逐 $`r,x,v`$ 固定，所有 $`q,u`$ 合计只有约数级种选择。故其有向对总数至多 $`O_\circ(K^2 D)`$。

令 $`E_{qu}`$ 为非零整数对应的邻点超过 $`1/\epsilon`$ 个的所有频率。则

```math
 \frac1{QLK}\sum_{q,u}|E_{qu}|
 \ll_\circ\frac{\epsilon K^2D}{QLK}\le B^{-\nu}.
```

这里的算术计数只在最初的移出中用一次。它没有给循环的每一条边分别省下一个小分母。

## 从邻点到任意区间

在剩余频率的模逆值 $`\lambda/r`$ 中，任取长度 $`D`$ 的循环区间。若非空，固定其中一个点，则同一段的其余点都在它的邻点内，包含上面单独计过的零整数情形。故总数至多 $`O_\circ(1/\epsilon)`$。固定频率对的一端后，平移、反号都不改变这个界。

因此[第 714 轮](714-quot-bands.md)的二进分组满足第 719 轮两端要求。固定数目的不同有理系数可将起初的移出集取并，适用同一结论。筛选后的带权循环和平均上界仍未证明。

若只按总频率数估计，长度 $`QL/M`$ 的一段平均约有 $`K/M`$ 个点。式 (1) 与此相差 $`B^\nu`$。下一步先取单位系数，分离均匀项后再估计局部计数的波动。

[DenseResiduesB.lean](../lean/DenseResiduesB.lean) 的 `B33.bdenseresidues_exact`、`B33.bdenseresidues_count`、`B33.bdenseresidues_swap`、`B33.bdenseresidues_cost`、`B33.bdenseresidues_center` 核验零整数的整除、重频率计数、交换因子后的代价、平均归一化和中心长度。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/DenseResiduesB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
