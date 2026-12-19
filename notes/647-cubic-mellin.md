# 三次曲线在完整伸缩下的精确二矩

**第 647 轮，2026-12-19。** 对[第 646 轮](646-cubic-trace.md)的函数 $`f(z)=\sum_s\eta(s((s-1)^2-z))`$，设 $`q`$ 为奇素数，$`a,b`$ 为非零域元素。则

```math
 \boxed{\sum_{t\ne0}f(at)f(bt)
 =q^2{\bf1}_{a=b}-(q+1)-q\sum_{\mathrm{ord}(\rho)=4}\rho(a/b).}
```

最后一和在 $`q\equiv3\bmod4`$ 时为空。二次特征没有产生亏项。

## 单独计算一个点

记 $`N=q-1`$，所有乘法特征包括主特征 $`\epsilon`$ 在零处取零。定义 $`J(\alpha,\beta)=\sum_y\alpha(y)\beta(1-y)`$。先固定 $`s`$。零没有贡献，一给出 $`\eta(-z)`$，其余令 $`z=(s-1)^2t`$。所以

```math
 M_\chi=\sum_{z\ne0}\chi(z) f(z)
 =J(\chi,\eta)J(\eta,\chi^2)+N\eta(-1){\bf1}_{\chi=\eta}.
```

第二个和的变量是 $`s`$，因 $`\chi^2(-1)=1`$。若仅有一个特征为主，雅可比和为负一。两个都非主时，展开平方模，写第一个指标为 $`ty`$，第二个为 $`y`$，内和为

```math
 \sum_{y\ne0,1}\beta((1-ty)/(1-y))
 =\begin{cases}q-2&t=1,\\-1-\beta(t)&t\ne1.\end{cases}
```

第二行用分式线性变换，其像恰好漏掉一和 $`t`$。乘 $`\alpha(t)`$ 合计，得平方模为 $`q-N{\bf1}_{\alpha\beta=\epsilon}`$。且 $`J(\alpha,\bar\alpha)=-\alpha(-1)`$，把自变量换成 $`y/(1-y)`$ 即得。

故 $`M_\epsilon=1`$，$`M_\eta=q\eta(-1)`$。四阶时第二个雅可比和为 $`-\eta(-1)`$，故 $`|M_\chi|^2=q`$。其余非主特征的平方模均为 $`q^2`$。把平方模乘 $`\chi(a/b)`$ 求和再除以 $`N`$，由特征正交得到开头的式子。若加进 $`t=0`$，因 $`f(0)=-1`$，另加一。

## 带原符号的权

对任意一批保留边 $`j`$，以 $`W_j,P_j,\lambda_j`$ 表示上轮的参数。固定复权 $`c_j`$，记 $`C(z)=\sum_{\lambda_j=z}c_j\eta(W_j)`$。由 $`\rho^2=\eta`$ 得 $`\eta(W_j)\rho(\lambda_j)=\rho(4P_j)`$。于是

```math
 \sum_{t\ne0}\left|\sum_z C(z)f(tz)\right|^2
 =q^2\sum_z|C(z)|^2-(q+1)\left|\sum_z C(z)\right|^2
 -q\sum_{\mathrm{ord}(\rho)=4}\left|\sum_j c_j\rho(4P_j)\right|^2.
```

四阶修正甚至不含 $`W_j`$。这里先固定删边，再用完整函数伸缩，不能在伸缩后逐次删去 $`tz=1`$ 仍用等号。[第 645 轮](645-spectral-cover.md)的九边循环取的是 $`t=1`$。四标量共同伸缩保持 $`\lambda`$ 不变，不能凭此加入伸缩平均。

在从 3 至 179 的 40 个奇素数上，用复数浮点核对 3224 个特征系数和平方模，绝对误差分别小于 $`10^{-8},10^{-7}`$。另用整数核对全部 3224 个非零比值的相关。下一步计数固定三个短频率后出现的参数重合。

[CubicMellinB.lean](../lean/CubicMellinB.lean) 的 `B33.bcubmel_shift`、`B33.bcubmel_ratio`、`B33.bcubmel_quadratic`、`B33.bcubmel_parseval`、`B33.bcubmel_four` 核验伸缩换元、分式线性反解方程、二次特征修正、正交后的系数合并与四阶乘积关系。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/CubicMellinB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
