# 抽取完整行并限制乘积命中次数

**第 627 轮，2026-12-19。** 从[上轮](626-mellin-overlap.md)的原带权平方出发，先合计所有小模数对和真实局部平均。以下选择在固定全部权之后进行。取 $`P=K^2,N=HPL^2`$，按非零剩余类定义

```math
 v_h(\rho)=\sum_{h^2kw\equiv\rho\bmod q}P_q(h,k,w),\qquad
 V_q=\sum_h v_h .
```

其中 $`P_q`$ 见[第 517 轮](517-integer-row.md)。没有限制进位或行对。目标是使 $`\langle q\|V_q\|_2^2/N^2\rangle`$ 比 $`B^{-p}`$ 小固定幂，尖括号仍是素数和除以 $`Q`$。置

```math
 t=10.25-6a-4c-\gamma+\max(0,2\ell+\gamma+(x-d)/2-\kappa),
 \quad J=H B^{-t}.
```

全窗中 $`5.14<t<10.61`$、$`J>B^{40.7}`$。存在逐素数选出的行集 $`S_q`$ 和余类集 $`G_q`$，满足

```math
 \boxed{
 \left\langle\frac q{N^2}
 \left\|V_q-J{\bf1}_{G_q}\sum_{h\in S_q}v_h\right\|_2^2\right\rangle
 \ll_\circ B^{-p-0.24}.} \qquad (1)
```

行数至多 $`O_\circ(B^t)`$。任意两个不同入选行的平方比模 $`q`$ 的有理高度超过 $`B^{20.3}`$，高度取非零整数分子分母的最大绝对值的最小可能值。每个保留的余类至多被 $`O_\circ(B^{5.28})`$ 个入选行命中。上述界保留全部小模数求和，没有把采样结果再乘原平方的行关系掩码。

## 先选余类

令 $`I`$ 为覆盖所有乘积的完整有符号整数区间，去掉零，长度 $`O_\circ(P)`$。令 $`R_q(\rho)`$ 计 $`h^2y\equiv\rho`$ 的行与 $`y\in I`$ 对数。记全行数为 $`H_0`$，二次特征为 $`\psi`$。由[第 620 轮](620-fibre-windows.md)两侧去主特征的四次矩，

```math
 M_q(\rho)=\frac{H_0}{q-1}\left(|I|+\psi(\rho)\sum_{y\in I}\psi(y)\right),
 \qquad\sum_{\rho\ne0}|R_q(\rho)-M_q(\rho)|^2\ll_\circ HP .
```

此处 $`P`$ 可能远大于 $`\sqrt q`$，不能使用短列乘积提升。两侧均用该轮式 (2)，因区间权为一，去掉 $`\chi^2=1`$ 的项后，柯西与帕塞瓦尔给出右侧。取 $`G_q`$ 为满足 $`|R_q-M_q|\le B^{-9}R_q`$ 的余类。其上 $`R_q\ll_\circ HP/Q`$。其余处用 $`|V_q(\rho)|\ll_\circ L^2 R_q(\rho)`$，因为乘积是整数且只有约数级种表示。损失经归一化后至多

```math
 O_\circ\left(\frac{Q B^{18}}{HP}\right)\ll_\circ B^{-p-0.98}.
```

## 抽样与协方差

给行预定任意最大度数 $`D\le J/4`$ 的简单冲突图。可以同时禁止所有高度至多 $`B^{20.3}`$ 的平方比，每行至多为此增加 $`O(B^{40.6})`$ 个冲突，只须总度数仍满足条件。按[第 619 轮](619-isolated-edges.md)补足虚邻点，各行独立以概率 $`r\in[1/J,2/J]`$ 初选，取 $`r(1-r)^D=1/J`$。只保留孤立命中，指示为 $`X_h`$，则 $`\mathbb E JX_h=1`$。

给定任意向量 $`w_h`$，有

```math
 \mathbb E\left\|\sum_h(JX_h-1)w_h\right\|^2\ll J\sum_h\|w_h\|^2 . \qquad (2)
```

对角协方差为 $`J-1`$，邻点之间为 $`-1`$。不同且不相邻的两行若有 $`b`$ 个共同邻点，则协方差为 $`(1-r)^{-b}-1`$，因联合概率中这些邻点只禁止一次。由 $`rb\le1/2`$ 和伯努利不等式，此值至多 $`2rb\le4b/J`$。逐行合计共同邻点数至多 $`D^2`$。故绝对行和至多 $`J+D+4D^2/J\le2J`$。两倍内积模长至多为两平方范数之和，得到 (2)。

## 选出一份同时满足要求的样本

取 $`w_h={\bf1}_{G_q}v_h`$。由上轮第二部分的平方估计，

```math
 \left\langle\sum_h\|w_h\|^2\right\rangle
 \ll_\circ HP L^4\left(\frac1{gL^2}+\frac{\sqrt{Q/H}}K\right).
```

代入 (2)，再乘 $`q/N^2`$，得到

```math
 O_\circ\left(
 \frac{JQ}{HP}\left(\frac1{gL^2}+\frac{\sqrt{Q/H}}K\right)\right)
 \ll_\circ B^{-p-0.24} .
```

这里 $`t`$ 中取最大值，正是为同时支付两项。没有展开局部平均再独立选择各组行。

对总行集和每个保留余类对应的行集，最终命中数不超过初选数。若一组的初选期望为 $`\mu`$，由独立性，初选数 $`X`$ 满足 $`\mathbb E e^X\le\exp((e-1)\mu)`$，故超过 $`3\mu+200\log B`$ 的概率至多 $`B^{-200}`$。只有 $`O(Q)`$ 组。总期望至多 $`O_\circ(H/J)`$，单个余类至多 $`O_\circ(HP/(QJ))`$，且 $`t+2\kappa-x<5.28`$。对每个素数，这些计数限制与平方误差不超过该素数期望四倍同时成立的概率至少为 $`1/2`$，取充分大的参数即可。选出这样一份，再对素数平均，与移出的余类合并即得 (1)。

剩余目标是在这些抽样行上估计放大后的带符号和。不能仅凭命中数就推出固定幂节省。下一步检查同一份样本能否对数个行的乘积同时保持唯一性。

[ProductRowsB.lean](../lean/ProductRowsB.lean) 的 `B33.bprodrow_cov`、`B33.bprodrow_degree`、`B33.bprodrow_tail`、`B33.bprodrow_window` 核验协方差分式、双步次数、偏差平方及全窗抽样预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ProductRowsB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
