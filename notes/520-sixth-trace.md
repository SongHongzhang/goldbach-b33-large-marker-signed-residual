# 只用原像二次矩的六次迹条件

**第 520 轮，2026-12-17。** [第 519 轮](519-sign-floor.md)说明第一列合计后不能马上逐项取模。这里保留同一乘积下的矩阵内积，给出一个新的充分条件。六次迹条件尚待证明。

## 原像与保留的矩阵块

用[第 517 轮式 (1)](517-integer-row.md)的全部范围和权。固定 $`q,\rho`$，记

```math
 \mathcal R=\{(h,w):0<|h|\ll H,\ 0<|w|\ll K,\ h^2w\equiv\rho\bmod q\},
 \quad R=|\mathcal R|,\quad n=L^2R,\quad n_0=HKL^2/Q .
```

这里先不加小模互素条件。下文 $`\mathbb A=Q^{-2}\sum_{q\asymp Q}\sum_{\rho\bmod q}`$，仍只取素数。用 $`\ll_\circ`$ 略去任意小幂和截频损失。有

```math
 \mathbb A n^2\ll_\circ n_0^2. \qquad (1)
```

确实，非零整数差固定两行后只有约数级个可能的素数，零差逐模有 $`B^{o(1)}HK`$ 个行对。故 $`\mathbb A R^2\ll_\circ (HK/Q)^2+HK/Q`$，而 $`HK/Q`$ 为正幂。

从第 517 轮的 $`V`$ 先扣去第一小因子相同即 $`u=i`$ 的部分。它按 $`u`$ 是平方和，$`\beta_{u,k}`$ 可在每个平方外以模长界移出，正是[第 513 轮](513-shift-range.md)证明中只对 $`k`$ 用柯西后的估计，至多 $`B^{-p-0.15+o(1)}`$。再扣去 $`u\ne i`$ 且整数 $`h^2w=h'^2w'`$ 的部分。全体整数等式由第 517 轮控制，其中 $`u=i`$ 的部分可在同一估计内对各 $`u`$ 乘独立随机符号取期望得到。这两步均在展开 $`D_g`$ 前完成。

余项用第 513 轮公式将向量表示为模 $`g`$ 的局部变量 $`\xi`$ 的平均。直接对完整平方用柯西移出 $`\xi`$ 会损失对角的 $`1/g`$。这里对余项本身用极化。以下说明如何避免交叉变量的额外假设。

对每个 $`\xi`$，以 $`k`$ 为行，$`j=(h,w,u,v)`$ 为列。$`(h,w)\in\mathcal R`$，保留原小模数和互素条件。第一列向量阵为

```math
 X_{kj}=\mathbf1_{(k,gu)=1}\,d_{u,k}e_{qu}(-bv/(ghk)).
```

$`d_{u,k}`$ 包含 $`\beta_{u,k}`$ 及对应局部因子，只依赖 $`u,k`$ 和公共参数，允许模长 $`B^{o(1)}`$。第二列相位、其余权和局部因子合成向量 $`a_j`$，与 $`k`$ 无关，$`\|a\|^2\ll_\circ n`$。令 $`M(X)`$ 为 $`X^*X`$ 中只保留

```math
 u\ne i,\qquad h^2w\ne h'^2w'\quad\text{作为整数}
```

的矩阵，其余位置置零。它是厄米矩阵。两份局部变量产生的 $`X^*Y`$ 用同样方式删项。由复极化，它是 $`M(X+\mathrm i^jY)`$（$`0\le j<4`$）的有界线性组合。新权仍满足同样的列依赖和大小限制。故逐对局部变量均可用下述一致估计，再取原平均。无需在余项内强制两变量相同。

## 需要的六次迹

令 $`d_{u,k}`$ 逐 $`q`$ 任选，同一 $`q`$ 内共用，特别是不随 $`\rho`$ 改变。空矩阵的归一迹记零。一个充分条件为

```math
 \boxed{\sup_d\mathbb A\frac{\mathrm{tr}\, M(X)^6}{n^4}
 \ll_\circ K^3 B^{13.7}.} \qquad (2)
```

因为 $`Q^2K/(HK^2L^2)^2=1/(Kn_0^2)`$，余项的绝对值至多为常数与小幂乘

```math
 \begin{aligned}
 \frac1{Kn_0^2}\sup_d\mathbb A\,n\|M\|_{\rm op}
 &\le \frac{(\mathbb A n^2)^{5/6}}{Kn_0^2}
 \left(\sup_d\mathbb A\frac{\mathrm{tr}\, M^6}{n^4}\right)^{1/6}\\[2pt]
 &\ll_\circ K^{-1/2}n_0^{-1/3}B^{13.7/6}.
 \end{aligned}
```

这是赫尔德不等式与谱定理。两份局部变量可以固定后对所有模数平均，因 $`g`$ 在该估计中固定。写 $`D=\log_B n_0=x+5y-t_0-4a-3c-3\gamma`$，则

```math
 D>12,\qquad \kappa/2+D/3-p>2.31 .
```

所以加回 $`p`$ 后指数仍小于 $`-0.025`$。中心 $`D=28`$，若左端只有 $`K^3`$ 量级，节省超过目标 $`7/3`$ 个指数单位。这里没有假设每个原像都接近均值，也没有使用原像的高次矩。

## 为什么不用四次迹直接压范数

取第 519 轮的中心情形和随机列权。对每个 $`q`$，集中看 $`R\ge c HK/q`$ 的原像，$`c>0`$ 取充分小常数。它们合计包含 $`\gg HK`$ 个行，因为其余原像至多容纳 $`cq HK/q`$ 个行。每行的整数等式伙伴只有约数级个，故每个这样的原像有 $`\gg R^2`$ 个非零差行对。每对均可配四个互异素数，第 519 轮的计算给出

```math
 \mathbb E_d\sum_{j,l}|M_{jl}|\gg B^{-o(1)}n^2\sqrt K .
```

矩阵阶数至多 $`O(n)`$。逐项用柯西，再对特征值用柯西，得

```math
 \sum_{j,l}|M_{jl}|\ll n(\mathrm{tr}\,M^2)^{1/2}
 \ll n^{5/4}(\mathrm{tr}\,M^4)^{1/4}.
```

因此每个上述原像的 $`n(\mathrm{tr}\,M^4)^{1/4}`$ 期望至少为 $`B^{-o(1)}n^{7/4}\sqrt K`$。合计并取不低于期望的权，得到

```math
 \frac{1}{Kn_0^2}\sup_d\mathbb A\, n(\mathrm{tr}\, M^4)^{1/4}
 \gg B^{-o(1)}K^{-1/2}n_0^{-1/4}=B^{-27-o(1)} .
```

这只排除了逐原像用四次迹直接替换算子范数后寻求严格幂节省。下一步按展开 (2) 后六条边实际用了多少个不同的 $`k`$ 分类，先检验只用一个或两个的部分。

[SixthGateB.lean](../lean/SixthGateB.lean) 的 `B33.bsixgt_holder`、`B33.bsixgt_scale`、`B33.bsixgt_range`、`B33.bsixgt_powers`、`B33.bsixgt_pair` 核验六次幂分配、平方系数、邻域余量、中心指数和迹比较中的代数步骤。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SixthGateB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
