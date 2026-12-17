# 用列对数给矩形加权

**第 534 轮，2026-12-17。** [第 533 轮](533-carry-peak.md)把列对数保留在短和的二矩内。这里改变形成矩形时的柯西权，使列对数在二矩里直接消去。原来按整数合并的行也可以分开。

## 一个共同的预算

沿用[第 529 轮](529-row-rectangle.md)和[第 517 轮](517-integer-row.md)。在每个 $`q,\rho`$ 下取有序行对 $`a=(h,w),a'=(h',w')`$，要求

```math
 h^2w\equiv h'^2w'\equiv\rho\pmod q,\qquad h^2w\ne h'^2w'.
```

以下 $`\mathbb E X=\mathbb A\sum_{a,a'} X`$ 包括行对求和。记 $`C_q(h,h')`$ 为固定两行的第一坐标后，整个频率盒中满足上述条件的 $`(w,w')`$ 数，此时 $`\rho`$ 随列对变化。写

```math
 r_0=HK/Q,\quad C=K r_0^2 L^4,\quad
 W=C_q(h,h')+r_0\,{\bf1}_{R_q(\rho)>B^7}.
```

每个入选行对都有 $`W\ge1`$。令 $`f_s(k)`$ 为 $`\overline{P_q(h,k,w)}P_q(h',k,w')`$ 中四元组 $`s=(u,v,i,j)`$ 的项，$`F_s=\sum_k f_s(k)`$。保留原局部平均、两列分离权与所有单位条件，缺项补零。此处下标 $`s`$ 只在求和时指四元组。

令 $`A(k)=\sum_s f_s(k)`$。一个充分条件为，对全部允许权和某个固定 $`\delta>0`$ 有

```math
 \boxed{\mathbb E\frac1W\sum_{k\ne l}\overline{A(k)}A(l)
 \ll_\circ \mathcal B B^{-\delta},\qquad
 \mathcal B=C^2B^{-2p}/r_0^2.} \qquad (1)
```

左边只需上界。中心 $`\mathcal B=B^{126}`$，大小原像共用。它和未加权条件的左端不同。

首先 $`\mathbb E W\ll_\circ r_0^2`$。第一项给 $`Q^{-2}\sum_{q,h,h'} C_q^2`$，由[第 518 轮](518-row-difference.md)式 (2) 所用的列对计数即得。第二项用[第 528 轮](528-fibre-tail.md)的大原像二矩。第 517 轮的 $`V`$ 移出整数等式，再用带权柯西，有

```math
 V\ll_\circ B^{-p-0.97}+
 C^{-1}\left(\mathbb E W\cdot
 \mathbb E\frac{|\sum_k A(k)|^2}{W}\right)^{1/2}.
```

同频率项 $`\mathbb E W^{-1}\sum_k |A(k)|^2`$ 至多 $`O_\circ(\mathcal B B^{-0.34})`$。确实，小原像用 $`W\ge1`$，逐原像仍只付 $`O_\circ(R L^4)\sum_{a,k}|P_q(a,k)|^2`$，这里 $`P_q(a,k)=P_q(h,k,w)`$。行能量由第 517 轮式 (2) 控制。大原像用 $`W\ge r_0`$，未加权和由 $`R\sum_{a,k}|P_q(a,k)|^4`$ 控制，直接应用第 529 轮式 (3) 及其后的行计数。两项正是该轮式 (2) 平方后，小原像不变、大原像再除以 $`r_0`$。这说明额外的加数为何只放在大原像上。

## 短和的加权二矩

本轮的关键是

```math
 \boxed{\mathbb E\frac{\sum_s|F_s|^2}{W}
 \ll_\circ H^2 L^4 K/Q.} \qquad (2)
```

固定 $`q,h,h',s`$。对两份局部平均先用凸性。固定局部变量后，第二列的相位和权可在短和外取模。第 518 轮的 $`Z(f)`$ 与 $`w,w'`$ 无关，允许取共轭。所有可用列对的总权至多

```math
 \sum_{w,w'}^{*} W^{-1}\le C_q(h,h')/C_q(h,h')=1
```

（空集作零）。此后放宽到所有允许的 $`h,h',v,j`$。在 $`t=(u,i)\asymp T`$ 段，用第 518 轮的 $`\mathcal E,n(f)`$ 和 $`M_0=QL^2/T`$。式 (2) 左端该段至多

```math
 \begin{aligned}
 \frac{L^2}{QT}\mathcal E\sum_f n(f)|Z(f)|^2
 &\ll_\circ \frac{L^2}{QT}
 \left(\frac{H^4L^4}{M_0}M_0K^2\right)^{1/2}\\[2pt]
 &=\frac{H^2 L^4 K}{QT}.
 \end{aligned}
```

这里用该轮的频率重数二矩和完整短和四矩。放宽行以后包括零频率，无需逐频率上界。合计各段即得 (2)。

## 两种删项位置

第一，给每个行对任意指定至多 $`B^{24.9}`$ 个四元组，记为 $`E`$。选择可以依赖所有已固定的权，但对整个 $`k`$ 和使用同一集合。由 (2)，

```math
 \mathbb E\frac{|\sum_{s\in E}F_s|^2}{W}
 \le B^{24.9}\mathbb E\frac{\sum_s|F_s|^2}{W}
 \ll_\circ\mathcal B B^{-0.08}.
```

故在形成矩形前，用三角不等式即可移出这些项。直接在 $`V`$ 中取这一部分的行对模长，归一后至多 $`O_\circ(B^{-p-0.04})`$。例如固定任意两个坐标后，其余两个可以全取。也允许这两个坐标由余下两者决定。平方后的同频率项仍达标，因为删去部分的同频率平方和至多 $`O_\circ(Kr_0^2 B^{24.9} L^4)`$，这里对入选数同时用了 $`B^{24.9}`$ 和 $`O(L^4)`$ 两个上界。

第二，在 (1) 中把 $`\overline{A(k)}A(l)`$ 换成 $`f(k)^*P f(l)`$。矩阵指标是原始四元组，$`P`$ 对每个行对可选，要求 $`\|P\|_{\rm op}\le B^{24.9}`$。先允许 $`k=l`$，用 $`|F^*PF|\le B^{24.9}\sum_s|F_s|^2`$。减回的同频率项仍至多 $`O_\circ(Kr_0^2 B^{24.9}L^4)`$。前面若删过四元组，在此只需把相应位置补零。两项除以 $`\mathcal B`$ 后指数为

```math
 2p+24.9-4\ell+x-3\kappa<-0.08,\qquad
 2p+24.9-4\ell-\kappa<-5 .
```

因此这类矩阵对 (1) 的贡献在取行对模长后也达标。直接使用原始坐标避免了合并同系数时的重复表示，不能据此假定每个斜率在原始坐标上都是置换。

四元组总数至多 $`O(L^4)`$，其平方根的指数至多为 22。下一步用这段余量寻找跨行共用的有限域关联条件，减少 (1) 中须保留的四元组对。剩余带符号和仍待估计。

[MeterFibreB.lean](../lean/MeterFibreB.lean) 的 `B33.bmetfi_weight`、`B33.bmetfi_big`、`B33.bmetfi_sparse`、`B33.bmetfi_energy`、`B33.bmetfi_range` 核验列对权和大原像权的比较、删项平方、矩估计的归一化及全邻域余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/MeterFibreB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
