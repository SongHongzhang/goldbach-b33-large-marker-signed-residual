# 截去大奇异值后，局部目标只需四次矩形

**第 564 轮，2026-12-17。** 对[第 554 轮](554-shared-row.md)的共用行权矩阵，给出一组只含四次矩形的充分条件。过去两端均低且列对数指数在 $`5.5`$ 与 $`11.4`$ 之间时，还要估六次循环。这里在这个区间把第一列按奇异值分开。小奇异值部分直接估计，剩余矩阵才调权取迹。

**带符号的四次矩形仍待证明。** 以下结论不要求先作[第 557 轮](557-rare-rows.md)的高低层分拆，也不声称原矩阵未经修改就能用四次迹。

## 每个行坐标对应一个矩阵

记 $`C_q=C_q(h,h')`$，先限 $`B^{5.5}<C_q<B^{11.4}`$。按[第 517 轮](517-integer-row.md)展开两份局部平均。固定 $`q,h`$ 和一份局部变量 $`\xi`$，取矩阵 $`X=X_{h,\xi}`$，行是第一列频率 $`k`$，列是小模数对 $`s=(u,v)`$。列中放入

```math
 {\bf1}_{(k,gu)=1}\,\beta_{u,k}\,
 \mathcal K_g(b\xi/((qu)^2 k))\, e_{qu}(-bv/(ghk)).
```

保留 $`(h,uv)=1`$ 等原支集，非单位处为零。除以统一尺度 $`\sqrt K B^{o(1)}`$ 使列范数至多一，截频损失照旧。其余局部因子、行相位、第二列相位及列权放在依赖 $`w`$ 的对角矩阵 $`D_{h,\xi,w}`$，模长至多小幂。行权 $`\gamma`$ 仍单独保留。因此原矩阵的 $`h,h'`$ 块由

```math
 D_{h,\xi,w}^* X_{h,\xi}^* X_{h',\xi'} D_{h',\xi',w'}
```

乘回统一尺度的平方后，对全部合格列对求和，再对 $`\xi,\xi'`$ 独立取原平均。只在非零进位上使用。

写 $`A=X^*X`$，$`A_o`$ 为置零对角后的矩阵。令

```math
 \phi_{h,\xi}=L^{-4}\|A_o\|_{\rm HS}^2,\qquad
 \Phi_q(h)=\mathbb E_\xi\phi_{h,\xi}.
```

由[第 563 轮](563-two-divisors.md)第一列的六次完整矩和凸性，

```math
 \left\langle\sum_h\Phi_q(h)^3\right\rangle\ll_\circ L^{-2}. \qquad (1)
```

这里 $`A_o`$ 正是[第 561 轮](561-endpoint-energy.md)的异对内积。行相位已提出，第一列权不依赖 $`h,v`$，其余限制在模平方后放宽，故该轮所用的 $`F`$ 控制 $`\phi`$。

## 同一矩阵的两部分

令 $`V=X{\bf1}_{A\le2}`$，$`W=X{\bf1}_{A>2}`$，用谱投影定义。对归一特征向量 $`e`$ 及特征值 $`\lambda>2`$，对角元素至多一给出

```math
 \|A_o e\|^2\ge|\langle e,A_o e\rangle|^2
 \ge(\lambda-1)^2\ge\lambda^2/4 .
```

因而 $`\|V\|_{\rm op}\le\sqrt2`$，并有

```math
 2\|W\|_{\rm HS}^2\le
 \mathrm{tr}((W^*W)^2)\le4L^4\phi_{h,\xi}. \qquad (2)
```

先在两端都用 $`V`$。每个列对对原二次型的贡献至多 $`O_\circ(KL^2)`$，因为每端行权向量范数至多 $`O_\circ(L)`$。用 $`\langle\sum C_q^2\rangle\ll_\circ H^2K^2/Q`$，相对 $`N_1U`$ 总共只付

```math
 \ll_\circ B^{p-5.5}L^{-2}\ll B^{-0.4}. \qquad (3)
```

若不先分开，直接用完整 Gram 阵的对角，中心的元素平方和界会有 $`B^{199}`$，而四次重复项需要严格低于 $`B^{198.5}`$。

## 只对余项调权

令 $`M'`$ 为从原矩阵减去两端均用 $`V`$ 后的余项，已取回局部平均。每对坐标上有

```math
 \|M'_{h,h'}\|_{\rm HS}^2
 \ll_\circ K^2 C_q^2 L^4\left(\Phi_q(h)+\Phi_q(h')\right). \qquad (4)
```

确实，两个混合项用 $`\|W^*V'\|_{\rm HS}^2\le2\|W\|_{\rm HS}^2`$ 及其交换式。双大项满足

```math
 \|W^*W'\|_{\rm HS}^2
 \le\|WW^*\|_{\rm HS}\|W'W'^*\|_{\rm HS},
```

由 (2) 和两倍乘积界足够。对角乘子的算子范数只花小幂，列对合计用三角不等式，局部平均用凸性。这些投影在每个 $`h,\xi`$ 上只作一次，与另一端无关。

设 $`X_0=B^{-1}L^{-2}`$。按 $`\Phi`$ 分成最低层 $`[0,X_0]`$ 及其上各倍比层，将较高层放在左侧，$`X`$ 表示其上端。使用第 557 轮的矩形调权法，同层也取两个副本。记左右实际维数为 $`m,n`$，矩形的元素平方和为 $`D_q`$，写 $`F_0=H^2K^4L^4/Q`$。由 (4) 及 (1)，

```math
 \langle D\rangle\ll_\circ F_0 X,\qquad n\ll_\circ N_1,\qquad
 \langle m/N_1\rangle\ll_\circ
 \begin{cases}
 1 & X=X_0,\\[2pt]
 L^{-2}/(HX^3)&X>X_0 .
 \end{cases}
```

按实际行列能量调权得到 $`Y`$，只要求第 557 轮的

```math
 \left\langle\frac{\sqrt{mn}}{N_1}
 \max(0,Z_{22})^{1/4}\right\rangle\ll_\circ U B^{-\eta},
 \quad Z_{22}=\sum_{i\ne i',\,j\ne j'}
 Y_{ij}\overline{Y_{i'j}}Y_{i'j'}\overline{Y_{ij'}},\qquad \eta>0 .
```

同侧不同指完整行权下标不同。按该轮证明，重复项开根取平均再除以 $`U`$ 后，其四次方至多

```math
 \ll_\circ \frac{F_0^2}{N_1 U^4}\, X^2\langle m/N_1\rangle.
```

写 $`z_0=\log_B(F_0^2/(N_1 U^4))`$，最低层指数至多 $`z_0-4\ell-2<-0.9`$，较高各层至多 $`z_0-d+1<-4`$。故重复项全部可吸收。

小列对数 $`C_q\le B^{5.5}`$ 仍用第 554 轮原矩阵的四次条件，$`C_q\ge B^{11.4}`$ 由第 563 轮移出。这样不再需要六次条件。下一步区分余项中只出现一次大奇异值和出现两次的部分，检验前者能否由单侧平方直接控制。

[RowPolarB.lean](../lean/RowPolarB.lean) 的 `B33.brpolar_tail`、`B33.brpolar_split`、`B33.brpolar_absorb`、`B33.brpolar_norm`、`B33.brpolar_budget` 核验大特征值的标量估计、三项平方比较、交叉项吸收、主项归一化及两类重复项的余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RowPolarB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
