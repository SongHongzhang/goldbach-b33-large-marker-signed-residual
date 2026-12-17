# 保留两端列频率的最大公因子

**第 591 轮，2026-12-17。** 在[上轮](590-incidence-rows.md)的非负标量矩阵中，先保留每行自己的次数，再估计三次范数。将两端列频率同时缩短，可以把第二列重复余类的门槛提高到 $`B^{18}`$。

## 三次范数的行权

取 $`B^{15.5}<R_q(\rho)\le B^{18}`$，分成 $`R_q(\rho)\asymp T`$ 的段。沿用上轮每段的 $`n_h,z_h,s_h`$ 与加法权，新段也一并计入。整数相同的部分仍由[第 589 轮](589-small-fibres.md)控制。只看上轮的 $`f`$，把两端的列频率记为 $`w,w'`$。可按对称条件分段，以下仍用 $`f`$ 表示某一段的实对称非负条目矩阵。

记 $`C_{hj}`$ 为本段两端不同整数、同余的列对数。设给定 $`h,w`$ 后本段另一端至多有 $`O_\circ(M)`$ 种选择。中间行至多付 $`O(T)`$。于是

```math
 f_{hj}\ll_\circ G^2 A T C_{hj}/\sqrt{s_hs_j},\qquad
 d_h=\sum_j f_{hj}\sqrt{s_j/s_h}
 \ll_\circ G^2 A T M n_h/s_h .
```

对任意向量以两倍乘积界得 $`|v^* f v|\le\sum_h d_h |v_h|^2`$。对每个单位特征向量应用，乘相应特征值的平方再相加，便有

```math
 \|f\|_3^3\le\sum_h d_h(f^2)_{hh}
 \ll_\circ G^6 A^3 K M T^2\sum_{h,j}C_{hj}^2 . \qquad (1)
```

这里用 $`n_h/s_h^2\le K/T`$，少付了上轮的 $`T^{1/6}`$。直接先取 $`\max d_h`$ 会损失这一步。

## 缩短后的原像

按 $`t=(|w|,|w'|)\asymp D`$ 分段。写 $`w=ta,w'=tb_1`$，缩短后用完整盒 $`0<|a|,|b_1|\ll_\circ K/D`$。原像是同一模数下 $`h^2a\equiv\rho/t`$ 的全部解，记大小为 $`m`$。两端在这个盒里仍给出不同的整数。对同一对行，列比值只有一个，因为 $`K^2=o(Q)`$。故本段 $`C_{hj}\ll_\circ D`$。

若 $`m\le B`$，给定 $`h,w`$ 后，$`t`$ 是 $`w`$ 的约数，故可取 $`M=B`$，并以原有 $`\langle\sum C_{hj}^2\rangle\ll_\circ W_0`$ 代入 (1)。

若 $`m>B`$，可取 $`M\ll T`$，并有

```math
 \boxed{\left\langle\sum C_{hj}^2\right\rangle
 \ll_\circ W_0\left(\frac{Q}{T H^{3/2}}\right)^{1/2}.} \qquad (2)
```

为证明此式，固定 $`t`$ 后遍历缩短盒中的首端 $`h,a`$。只保留 $`h^2ta`$ 所在原像在原盒中属于本段的首端，要求 $`ta`$ 仍在原盒内。对 $`t`$ 合计，这些首端数逐素数至多 $`O_\circ(HK/T)`$，因为每个原首端仅有约数级个 $`t`$，再用[第 528 轮式 (1)](528-fibre-tail.md)。

每个首端的延拓数至多为 $`m`$。估计延拓数平方和时，保留 $`m>B`$，放宽原盒限制。每个余类给出 $`m^3`$。单个整数最多有约数级个表示，故其中至少固定比例的有序三元组给出三个互异整数。具体地，最大表示数为 $`d`$ 时有 $`m(m-d)(m-2d)`$ 的下界。三个互异整数对应三个不同的有理平方类，见[第 559 轮](559-short-normal.md)的提升。因此该轮短法向量的计数只须取互异部分，对每个 $`t`$ 的平均代价为

```math
 O_\circ\left(\frac{H^{3/2}(K/D)^3}{Q}\right).
```

故先用 $`C_{hj}^2\ll_\circ D C_{hj}`$，再对首端、素数和 $`t`$ 用柯西，得到

```math
 \left\langle\sum C_{hj}^2\right\rangle
 \ll_\circ D\left(\frac{HK}{T}\cdot D
 \frac{H^{3/2}(K/D)^3}{Q}\right)^{1/2}.
```

即为 (2)。若保留三个整数中有相等的项，会多出随 $`D`$ 增长的费用。

## 合并

沿用上轮的 $`b`$，置 $`a_0=3b+2x-d-3\kappa`$。对 (1) 开六次根，用 $`\langle G^6\rangle\ll_\circ1`$ 和赫尔德。平均后除以 $`U`$ 再取六次方，令 $`r=\log_B T`$，两种上界的指数依次为

```math
 a_0+2r+1<-12,\qquad
 a_0+3r+(x-3d/2-r)/2<-0.6 .
```

两式在 $`r=18`$ 处检验即可。按三次范数合计对数段，开根后的余量仍大于 $`0.06`$，可按第 589 轮合并两列重复与顶点筛选。

在五个素数的小盒上另核对 76784 个列对的缩短、296 个满足 $`m\ge4d`$ 的原像的互异三元组下界，以及 62150 个正行对与倍比段的本原比值计数。最后一项固定首列为正。有限检验不涉及渐近余量。

截点以上仍需改进行和或平方和。下一步检查三个互异整数的计数能否也限制每个原始首端命中大原像的次数，并保留两层原像大小。

[LayerCubeB.lean](../lean/LayerCubeB.lean) 的 `B33.blayercu_distinct`、`B33.blayercu_row`、`B33.blayercu_sign`、`B33.blayercu_scale`、`B33.blayercu_window` 核验三个互异整数的计数下界、行权吸收、带符号特征值比较、短列归一化与全窗余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/LayerCubeB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
