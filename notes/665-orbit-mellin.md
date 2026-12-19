# 共同伸缩的四阶扭曲与精确平方和

**第 665 轮，2026-12-19。** 先不加[第 664 轮](664-gauss-grid.md)的商对限制。共同伸缩发生在特征群上，其变换的指标是原域非零元。固定 $`\xi,\zeta`$，写

```math
 M_{\xi,\zeta}(A)=M_\xi(A,A/(\xi\zeta)),\qquad
 C_\xi(v)=\sum_Y G(Y)G(Y/\xi)Y(v).
```

令 $`X=A/Y`$，则另两核的指标为 $`Y/\xi,X/\zeta`$。于是

```math
 \boxed{\sum_A M_{\xi,\zeta}(A)A(v)=C_\xi(v)C_\zeta(v).}
```

若从固定的 $`A_0`$ 出发，把两行积同时乘 $`t`$ 并用 $`t(v)`$ 求和，右侧还要乘 $`\bar A_0(v)`$。这里 $`t`$ 是特征，$`v`$ 是域元素。

## 两份四阶和

展开高斯和，再对 $`Y`$ 正交，得到

```math
 C_\xi(v)=\frac N{q^2}\sum_{abcd=v}\xi(cd)e_q(a+b+c+d)
 =\frac Nq\sum_z \xi(z)\mathcal K_q(z)\mathcal K_q(v/z).
```

用 [Fouvry、Kowalski、Michel 第 3.4 节所引 Katz 定理 8.4.2](https://arxiv.org/pdf/1405.2293#page=19)，上列为 $`(1,1,\xi,\xi)`$、下列空，列间不交，秩四，非零元上光滑、权零。故 $`|C_\xi(v)|\le4N/\sqrt q`$，包括 $`\xi=1`$。按 $`v`$ 直接用帕塞瓦尔，令 $`d_0=1-q^{-2}`$，则

```math
 \sum_v |C_\xi(v)|^2=N(N-2d_0+{\bf1}_{\xi=1}d_0^2).
```

只有 $`Y=1`$ 或 $`Y=\xi`$ 时模平方有损失，两者相同时加回交项。

## 同一频率上的双商平方

记 $`S(v)=\sum_z\mathcal K_q(z)^2\mathcal K_q(v/z)^2`$。二阶和为实数。对 $`\xi`$ 正交得 $`\sum_\xi |C_\xi(v)|^2=N^3S(v)/q^2`$。两个商独立，双商平方和恰为此值的平方。由[第 630 轮式 (2)](630-kernel-isometry.md)，核平方的变换在主特征、二次特征和其他特征上的模长依次为 $`N-1/q,1,\sqrt q`$。故

```math
 \sum_v S(v)^2=\frac{(N-1/q)^4+1+(N-2)q^2}{N},
 \qquad
 \sum_v\left(S(v)-\frac{(N-1/q)^2}N\right)^2
 =\frac{1+(N-2)q^2}{N}.
```

最后再对 $`A`$ 用帕塞瓦尔，

```math
 \boxed{\sum_{\xi,\zeta,A}|M_{\xi,\zeta}(A)|^2
 =\frac{N^4}{q^4}\big((N-1/q)^4+1+(N-2)q^2\big).}
```

这给出完整均方的主项 $`\sim q`$，与逐项平方根界的尺度相同。未限制四个盒系数非零，不能由此推出筛选后仍有同样的下界。

## 留下的权

反演后，[第 663 轮式 (1)](663-phase-loop.md)变为

```math
 \mathbb E_q\frac{q^2}{D_q N^5}
 \sum_{v,\xi,\zeta} C_\xi(v)C_\zeta(v)
 \sum_A \bar A(v)L(A^2/(\xi\zeta))
 W(A)W(A/\xi)W(A/\zeta)W(A/(\xi\zeta)).
```

$`L`$ 保留高斯相位、公共单位与短三角和。对该式所需的单侧上界仍缺。下一步在两侧先卷积盒权，检验原盒中两对频率乘积之比的贡献。

对 $`5\le q\le31`$ 的九个素数，逐一对照 72,536 个变换值、每个频率的单商平方和及各素数的完整平方和。误差除以一与参考值模长的较大者，均小于 $`8\cdot10^{-14}`$。这只检查相位和常数。

[OrbitMellinB.lean](../lean/OrbitMellinB.lean) 的 `B33.borbitmellin_factor`、`B33.borbitmellin_defect`、`B33.borbitmellin_grid`、`B33.borbitmellin_mass`、`B33.borbitmellin_variance` 核验有限群卷积分解、主特征重合修正、双商平方、总量归一化及去均值恒等式。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/OrbitMellinB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
