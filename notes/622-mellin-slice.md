# 完整平方中的一批乘法特征

**第 622 轮，2026-12-19。** 回到[第 517 轮](517-integer-row.md)的 $`V`$。使用[第 513 轮](513-shift-range.md)的参数、实际局部平均、分离权与 $`6a+4c+\gamma < 5.1`$。**这次从未删项的平方开始。** 不先限制进位、行对或原像数。记 $`N=HK^2L^2`$。令

```math
 F_q(k,\chi)=\sum_{h,w}\chi^2(h)\chi(w)P_q(h,k,w),\qquad
 V(\mathcal S)=\frac1Q\sum_q\frac{qK}{(q-1)N^2}
 \sum_{\chi\in\mathcal S_q}\sum_k |F_q(k,\chi)|^2 .
```

取模 $`q`$ 的全体乘法特征时，帕塞瓦尔给出原来的 $`V`$。这里 $`\chi^2(h)=\chi(h)^2`$，来自 $`\chi(h^2w)`$。每个素数可任取至多 $`m`$ 个特征，允许依赖全部权和每个特征的实际贡献。得到

```math
 \boxed{V(\mathcal S)\ll_\circ
 \min\left(\frac mK,\frac{m^{3/4}Q^{1/4}}{K^{3/2}}\right).} \qquad (1)
```

特别地，取 $`m=B^{15.5}`$ 得到 $`V(\mathcal S)\ll_\circ B^{-p-0.11}`$。可以先取能量最大的这些特征。余下特征的能量总和仍未估到目标。

## 两个矩阵共用同一行

先固定小模数对 $`u,v`$，再展开 $`D_g`$ 并固定局部变量。设 $`A,T`$ 分别为两个相位矩阵，行下标均为 $`h`$，列分别为 $`k,w`$。它们的模数分别是 $`qu,qv`$，分子为 $`-bv/g,-bu/g`$，和[上轮](621-slope-cost.md)的矩阵一样在非单位上补零。原条件保证分子在各自的模数下是单位。固定的模 $`g`$ 两个二阶和分别进列乘子，剩余模 $`g`$ 行相位进行乘子。因此本对的整列输出为

```math
 y_\chi=D_1 A^{\mathsf T} D_0 D_{\chi^2} T D_2 x_\chi,
 \qquad (x_\chi)_w=\chi(w),\quad (D_{\chi^2})_{hh}=\chi^2(h).
```

这里 $`D_1,D_2,D_0`$ 是各列或行的对角权，模长至多为任意小幂，不依赖 $`\chi`$。它们包含其余互素条件。先在全频率盒定义 $`x_\chi`$，第二列的截断留在 $`D_2`$ 中。用普通转置保留原相位方向。

记 $`a_{qu},t_{qv}`$ 分别为对应模数上对单位分子取上确界的四次奇异值范数。两者控制算子范数。由上轮式 (2) 与柯西，

```math
 \frac1{QL^2}\sum_{q,u,v} a_{qu}^2 t_{qv}^2\ll_\circ H^2 K .
```

这里每个模数对均先用真实单位，再用上确界，故可以放宽小模数对的限制。单个 $`\chi`$ 有 $`\|x_\chi\|^2\ll_\circ K`$，从而 $`\sum_{\chi\in\mathcal S_q}\|y_\chi\|^2\ll_\circ m K a_{qu}^2 t_{qv}^2`$。

## 保留第二列各输入之间的内积

以 $`X`$ 的各列为入选的 $`x_\chi`$，以 $`C(\nu)=\sum_w\nu(w)`$ 表示完整第二列短和。因 $`K^2=o(Q)`$，由[第 620 轮](620-fibre-windows.md)的带权四次矩取权一，$`\sum_\nu|C(\nu)|^4\ll_\circ q K^2`$。每个商特征在有序对中至多出现 $`m`$ 次，因此

```math
 \|XX^*\|_{\rm HS}^2=\|X^*X\|_{\rm HS}^2
 =\sum_{\chi,\chi'\in\mathcal S_q}|C(\chi/\chi')|^2
 \le m\left(m\sum_\nu |C(\nu)|^4\right)^{1/2}
 \ll_\circ m^{3/2}Q^{1/2}K .
```

第一列及中间的对角乘子只用算子范数，第二列对迹用柯西，得

```math
 \sum_{\chi\in\mathcal S_q}\|y_\chi\|^2
 \ll_\circ a_{qu}^2\|TD_2X\|_{\rm HS}^2
 \le a_{qu}^2\|T^*T\|_{\rm HS}\|D_2XX^*D_2^*\|_{\rm HS}
 \ll_\circ a_{qu}^2 t_{qv}^2 m^{3/4}Q^{1/4}K^{1/2}.
```

关键是 $`D_2`$ 共用，$`D_{\chi^2}`$ 在第二列输出之后，不影响这一步。

## 放回归一化

先用凸性取回局部平均，再对小模数对使用柯西。其总数和求和本身各付一次 $`O_\circ(L^2)`$。于是两项的公共因子为

```math
 \frac K{N^2}L^4 H^2 K=K^{-2}.
```

分别乘 $`mK`$ 和 $`m^{3/4}Q^{1/4}K^{1/2}`$ 即为 (1)。全窗中 $`p-\kappa<-12.98`$，故第一项在 $`m=B^{12}`$ 时还能省 $`B^{0.98}`$。第二项在 $`m=B^{15.5}`$ 时有 $`p+3(15.5)/4+x/4-3\kappa/2<-0.11`$。

在四个小素数、三对小模数上，核对了 840 个变换值、帕塞瓦尔及 36 组输入内积比较，最大绝对误差低于 $`3\cdot10^{-13}`$。检验只涉及有限和。

这里把 $`D_{\chi^2}`$ 当作等距变换，丢掉了第一列接收到的输出之间的差异。下一步检验能否保留这些行乘子，估计各列 $`D_{\chi^2}TD_2 x_\chi`$ 之间的内积，再对第一列使用四次奇异值和。

[MellinSliceB.lean](../lean/MellinSliceB.lean) 的 `B33.bmelslice_separate`、`B33.bmelslice_swap`、`B33.bmelslice_gram`、`B33.bmelslice_norm`、`B33.bmelslice_window` 核验特征分离、矩阵分组、商重数、归一化和全窗指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/MellinSliceB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
