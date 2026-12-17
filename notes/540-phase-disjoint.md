# 指定邻频之间的相位重合可以移出

**第 540 轮，2026-12-17。** [第 539 轮](539-lattice-cut-row.md)已处理两列各自的重复表示。本轮把两列合起来，直接移出一批频率之间相等或相反的大素数参数。这里的参数只指显式相位在模 $`q`$ 部分的系数，分离权仍可取复数。

## 逐频率的删项

沿用[第 534 轮](534-weighted-rectangle.md)和[第 538 轮](538-cross-merge.md)的未筛选矩形，移出短方向。写 $`M=B^{30}, X=x/h,Y=y/h'`$，$`x=v/u,y=j/i`$，在模 $`q`$ 下令

```math
 \Phi_s(k)=\frac{X-Y}{k}+\frac{X^{-1}-Y^{-1}}{\rho},\qquad
 \rho=h^2w=h'^2w'.
```

给每个 $`k`$ 预先指定至多 $`J=B^{1.8}`$ 个邻频 $`l`$，可以包括 $`k`$。允许依赖 $`s`$，须先于 $`q,h,h',w,w'`$。删去 $`\Phi_s(k)=0`$，以及有另一位置 $`(s',l)\ne(s,k)`$ 满足

```math
 \Phi_s(k)=\pm\Phi_{s'}(l)
```

的项。对正负号同时检查。特别可分成每组至多 $`J`$ 个频率的任意固定分组，组内所有剩余参数非零，且没有两处相等或互为相反数。

令 $`b_s(k)`$ 为删项指示函数，已移出的行上取零。以 $`G_s=(uv,ij)`$ 为权，证明

```math
 \boxed{\mathbb E\sum_{s,k}G_s b_s(k)
 \ll_\circ r_0^2 K L^4
 \left(\frac{J L^4}{HM}+\frac1K\right).} \qquad (1)
```

## 先固定列，再确定素数

把待比较的第二份小分数同时乘以所选符号，记为 $`z,z'`$。设

```math
 E_x=x-\frac{k}{l}z+\frac{k}{w}(x^{-1}-z^{-1}),\quad
 E_y=y-\frac{k}{l}z'+\frac{k}{w'}(y^{-1}-z'^{-1}).
```

对零值只保留各自第一份的两项。由 $`\rho`$ 的两个表示，比较条件给出

```math
 h'E_x=h E_y,\qquad w E_x^2=w'E_y^2\pmod q .
```

若第二式的有理差非零，给定 $`s,s',k,l,w,w'`$ 后，只有约数级个素数。每个这样的素数，即使两个差都在模 $`q`$ 下为零，$`h'/h`$ 仍至多有两个选择，因为其平方为 $`w/w'`$。每个方向由上轮行格界至多付 $`O_\circ(H/M)`$。故合计至多

```math
 O_\circ\left(Q^{-2}L^4\cdot L^4 K J K^2 H/M\right).
```

第一份已用 $`\sum_s G_s\ll_\circ L^4`$。这就是 (1) 首项，零值检验还可省去第二份和邻频数。

若有理差为零，但 $`E_x,E_y`$ 不全为零，则 $`w/w'`$ 是有理平方。上轮已证明这会推出整数行乘积相同，矛盾。故只需估两个有理式同时为零。对零值检验，这要求 $`k=-wx^2=-w'y^2`$，同样不可能。

## 同频率的反射

若 $`k=l`$，第一式在有理数上等价于 $`x=z`$ 或 $`k=wxz`$，另一式同理。两边都取相同分数会回到原位置，故至少一边反射。

若只有一边改变，以 $`x`$ 侧为例。固定 $`x=v/u`$，写 $`z=r/s_0`$ 为有符号既约数。用 $`\mathrm{den}`$ 表示正分母，则

```math
 \sum_z\frac1{\mathrm{den}(xz)}
 =\sum_z\frac{(v,s_0)(u,|r|)}{u s_0}\ll_\circ1.
```

确实两组最大公因子可分别按约数展开，分子合计至多 $`O_\circ(L^2)`$。给定 $`z`$，非零 $`w`$ 是上述分母的倍数，$`k`$ 随之确定，另一列任取。总计每个 $`s`$ 至多 $`O_\circ(K^2)`$ 种。

若两边都反射，先固定 $`k`$。因 $`r\mid ku`$，分子只有约数级个选择，分母至多 $`O(L)`$ 种。两侧都选定后列也确定，总计 $`O_\circ(K L^2)`$ 种，仍足够。

## 异频率的两个整除条件

现在 $`k\ne l`$。沿用 $`x=v/u,z=r/s_0`$，写

```math
 N=k u r-l v s_0,\qquad D=u r-v s_0.
```

$`E_x=0`$ 给出 $`w v r N=k l u s_0 D`$。$`N,D`$ 任一个为零都会使另一个为零，进而推出 $`k=l`$。因此

```math
 r\mid k l u v,\qquad
 N\mid k l u(l-k)v(ku)^2 .
```

第一式由模 $`r`$ 约去 $`s_0^2`$ 得到。第二式先用 $`kD-N=(l-k)v s_0`$，得到 $`N\mid k l u(l-k)v s_0^2`$。因 $`(r,s_0)=1`$，$`ku`$ 是 $`N,s_0`$ 的整数线性组合，故可把 $`s_0^2`$ 换为 $`(ku)^2`$。两个被除数都非零。给定 $`r,N`$ 即可解出 $`s_0,w`$。另一边同理。两边合计每个 $`s`$ 只有 $`O_\circ(KJ)`$ 种。

这样两种有理零差共至多付 $`O_\circ(K^2)`$。再选 $`h,h'`$，以非零整数 $`h^2w-h'^2w'`$ 的约数确定 $`q`$。结果为 $`O_\circ(L^4K^2 H^2/Q^2)`$，即 (1) 第二项。

## 删项后保留的估计

置 $`\eta=JL^4/(HM)+1/K`$。原平方中删项逐项取模，归一后至多付 $`O_\circ(\eta)`$。设 $`\Delta F_s=\sum_k b_s(k) f_s(k)`$。由 $`|\Delta F_s|^2\ll_\circ K\sum_k b_s(k)`$ 及 (1)，

```math
 \frac{\mathbb E W^{-1}\sum_s G_s|\Delta F_s|^2}{H^2L^4K/Q}
 \ll_\circ \frac{K^3}Q\eta .
```

同频率平方至多 $`O_\circ(K r_0^2 L^8\eta)`$，因为每个 $`k`$ 的删项数至多 $`O(L^4)`$。代入参数，

```math
 B^p\eta\ll B^{-8},\qquad
 K^3\eta/Q\ll B^{-0.1},\qquad L^4\eta\ll B^{10}.
```

由三角不等式，原同频率界及带 $`G_s`$ 的短和二矩仍够用。特别是第 539 轮的四类斜率删项仍可施加在这些剩余位置上。这里没有把随 $`k`$ 变化的限制当作原短和的分离权。

在 $`2\le u,v,s_0,|r|\le12`$、$`1\le|k|,|l|\le12`$、$`k\ne l`$ 下遍历两份既约分数，对给出整数 $`1\le|w|\le30`$ 的 9976 组异频解核对了两个整除条件和原有理等式。其中 4428 组 $`r<0`$，4796 组频率异号。只作有限验证。

下一步在整个加权矩形中直接对所有 $`k\ne l`$ 检验一批指定的参数比值。此时可以在两份频率均已出现后再估命中项。

[PhaseDisjointB.lean](../lean/PhaseDisjointB.lean) 的 `B33.bphdis_map`、`B33.bphdis_same`、`B33.bphdis_cut`、`B33.bphdis_line`、`B33.bphdis_budget` 核验相位改写、同频反射分解、异频分子与线性式的整除关系、参数余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/PhaseDisjointB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
