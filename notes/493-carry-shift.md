# 取样后的整数和与两个倒数极点

**第 493 轮，2026-12-17。** 使用[第 492 轮式 (2)](492-field-sample.md)，仍在同对正频率满盒，$`55.99\le s\le56`$。只加[第 486 轮](486-scalar-mean.md)的限制，平移 $`t`$ 在每组内任选。

## 两段高位

固定 $`k_j,b_j`$，$`j=1,2`$。记 $`a_j=k'_j=(Dn_j+b_j)Y+y_j`$，$`0\le y_j < Y`$。令 $`C=a_1+a_2`$。取样权只用到 $`y_1+y_2\bmod Y`$ 和固定参数。这个余数至多九种，进位为零或一，故

```math
 C=(n_1+n_2)DY+(b_1+b_2)Y+y_1+y_2,\qquad
 \#\{C\}\le18(1+2K/(DY))\ll Q/K^2 .
```

在中心这是 $`O(B^5)`$。实际遍历 $`2\le C\le2\lfloor K\rfloor`$ 的可行整数，每个只取一次。用 $`a=a_1`$，$`a_2=C-a`$，则

```math
 \max(1,C-\lfloor K\rfloor)\le a\le\min(\lfloor K\rfloor,C-1),
 \qquad \lfloor a_j/Y\rfloor\bmod D=b_j.
```

这些条件唯一恢复低位、商和进位。由第一段高位可知 $`a`$ 至多 $`O(K/D+Y)=O(K/D)`$ 个。令 $`z_j=w'_j`$，用方括号取最小非负余数。两边都须满足

```math
 1\le z_j\le K,\qquad
 w_j=[\tau^2 a_j z_j/k_j]_q\in[1,K],\quad
 u\nmid k_ja_j,\quad v\nmid w_jz_j .
```

再加原有三行两列的全部限制。每组整数唯一给出原列对，不附加重数。

## 三处相位

把两段行对依次记为 $`(i,l),(l,r)`$，$`d_j,d'_j`$ 是对应前行减后行的 $`1/h,1/h'`$ 之差，在各自的域里计算。写 $`R=v/u`$。由[第 457 轮](457-ratio-cost.md)，大素数处的相位除去公共单位为

```math
 \sum_{j=1}^2 d_j\left\{
 \frac{R^{-1}}{\tau z_j}-\frac{R}{k_j}
 +\frac{R/\tau-R^{-1}k_j/(\tau^2z_j)}{a_j}\right\}.
```

小素数处除去各自的公共单位后，依次为

```math
 \sum_j(d'_j/a_j-d_j/k_j),\qquad
 \sum_j(d'_j/z_j-d_j/w_j).
```

最后一式须先取出整数 $`w_j`$ 再在模 $`v`$ 下求逆。模 $`q`$ 的公式不能直接搬过去。

两段 $`d_j`$ 在模 $`q`$ 下非零，且 $`0 < C < q`$。极点消失只可能在 $`\tau v^2 z_j=u^2 k_j`$。固定 $`q,u,v`$，每对 $`k_j,z_j`$ 确定一个比值。固定另一列和这对 $`k_j,z_j`$ 后，遍历 $`D`$ 个高位，每个高位至多 $`9(1+K/(DY))`$ 个 $`a_j`$，每个 $`a_j`$ 至多一个 $`w_j`$。乘回 $`O(Y)`$ 的取样权仍只有 $`O(K)`$。故退化项在四次方内除以 $`M^3P^2`$ 后平均至多 $`O(K^3/(QP))=O(1/K)`$。这里使用另一边列数 $`O(P)`$ 及端点权绝对值合计连同中间行至多 $`O(M^3)`$，先对每个比值计数，再取平均。

即使两个极点都保留，固定 $`z_1,z_2`$ 后，仅给模 $`q`$ 的完整相关付 $`\sqrt q`$ 已是 $`B^{42.5}`$，超过未检查两个盒时的 $`O(B^{39.5})`$ 个候选。这只是对补全预算的比较。下一步直接数同一组内能有几个满足两个盒的 $`a`$。

[CarryShiftB.lean](../lean/CarryShiftB.lean) 的 `B33.bchsz_digits`、`B33.bchsz_carry`、`B33.bchsz_pole`、`B33.bchsz_degenerate`、`B33.bchsz_size` 核验整数位拆分、进位、极点系数、退化判别及指数比较。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/CarryShiftB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
