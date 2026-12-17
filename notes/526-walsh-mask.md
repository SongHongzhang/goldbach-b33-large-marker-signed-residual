# 单块完全正交仍不能控制六次矩

**第 526 轮，2026-12-17。** [第 525 轮](525-pinch-ring.md)留下两种分块。这里构造一个模一矩阵，同时满足两种单块的完全正交、异块各项的平方根界及平方和的自然尺度。两个分块六次矩仍然都超出预算。

## 尺度和结论

取 $`B`$ 为四的正整数次幂，$`K=B^{40}`$，$`n=n_0=B^{28}`$。列标签 $`u,m,v`$ 各有 $`B^{11}, B^6,B^{11}`$ 种。这些只是中心尺度下的抽象标签。构造 $`K`$ 行、$`n`$ 列的模一阵 $`X`$，记 $`G=X^*X`$，$`M`$ 按[第 520 轮](520-sixth-trace.md)删去 $`u`$ 相同或 $`m`$ 相同的位置。则

```math
 \begin{aligned}
 &P_uG=P_mG=K I,\qquad M=G-KI,\qquad |M_{ij}|\le2\sqrt K,\\[2pt]
 &\|M\|_2^2=n^2K,\qquad P_u(M^2)=P_m(M^2)=M^2,\\[2pt]
 &\frac{\|P_u(M^2)\|_3^{1/2}}{Kn}
 =\frac{\|P_m(M^2)\|_3^{1/2}}{Kn}
 =\frac{\|M\|_6}{Kn}= B^{-27+4/3}.
 \end{aligned}
```

这可以放在总质量为一的任意平均上，每个点取相同矩阵。因此只凭以上单块和逐项数据，不能推出第 525 轮所需的两个平均界。另一方面，本例的算子范数除以 $`Kn`$ 只有 $`B^{-28.5}`$。

## 两个标签的最高位

各标签按二进制串编号。取 $`s`$ 为 $`u`$ 的最高位，$`c`$ 为 $`u,m`$ 两个最高位的异或，$`i`$ 为这两个标签的其余位拼在一起，$`j`$ 为 $`v`$ 的编号。设

```math
 b=B^{17}/4,\qquad w=B^{11},\qquad t=\sqrt B,\qquad
 n=4bw,\qquad K=4bw^2t^2 .
```

于是 $`i,j`$ 分别有 $`b,w`$ 种。行指标为 $`(\alpha,\beta,\epsilon,\eta,z)`$，前两者在与 $`i,j`$ 同维的二进制空间中遍历，两个符号独立取正负一，$`z`$ 遍历 $`r=K/n`$ 个数。取符号 $`\zeta_z`$，正负个数分别为 $`(r\pm r/t)/2`$，均为整数。均值为 $`1/t`$。定义矩阵元素

```math
 \epsilon^c (-1)^{\alpha\cdot i+\beta\cdot j}
 \left(\mathrm i^{|\alpha|}\zeta_z
 \eta^{\mathbf1_{\beta\ne0}}\right)^s .
```

这里 $`|\alpha|`$ 是一的个数，点积模二，$`\mathrm i`$ 是虚数单位。

## 非零奇异值的重数

不同 $`c`$ 的内积由 $`\epsilon`$ 消去。同一 $`c,s`$ 内由字符正交得 $`KI`$。固定 $`c`$，从 $`s=0`$ 到 $`s=1`$ 的块跨过了两个最高位，故两种标签都不同。这一块等于

```math
 D=\frac Kt U\otimes P,\quad P_{jl}=\frac1w,\quad
 U_{ii'}=\frac1b\sum_\alpha
 (-1)^{\alpha\cdot(i+i')}\mathrm i^{|\alpha|}.
```

因 $`\eta`$ 的平均只留 $`\beta=0`$，$`P`$ 是秩一正交投影。$`U`$ 由归一化字符矩阵共轭一个对角酉矩阵得到，故为酉。按位展开，每个因子为 $`1+\mathrm i`$ 或 $`1-\mathrm i`$，所以 $`|U_{ii'}|=1/\sqrt b`$。由此 $`|D_{ij,i'l}|=K/(t\sqrt b\,w)=2\sqrt K`$。

每个 $`c`$ 对应的 $`M`$ 只有 $`D,D^*`$ 两个非零块。平方后在四个 $`(c,s)`$ 上各有一份 $`(K/t)^2 I_b\otimes P`$。它同时固定 $`u,m`$，所以两次分块各自保留全部平方。非零奇异值 $`K/t`$ 的重数为 $`4b=B^{17}`$。代入二范数和六范数即得开头的各式。

同频率部分不会解释这次超支。由[第 522 轮](522-variance-cut.md)的半正定比较，$`\|G\|_{\rm op}\le 2K`$ 给出

```math
 \frac{\|\sum_k A_k^2\|_3^{1/2}}{Kn}
 \ll \frac{(n K n^{1/3})^{1/2}}{Kn}=B^{-88/3}.
```

故换成异频率部分，两个超支指数都不变。以上模型没有规定真实的整数原像、互素限制和相位，不能据此否定原算术和或第 520 轮的充分条件。

下一步回到[第 517 轮](517-integer-row.md)的实际平方，保留第二列权和局部平均，在每个整数乘积内先形成第一列频率向量。试用这些向量的实际能量承担归一化，减少小奇异值重数的代价。

[WalshMaskB.lean](../lean/WalshMaskB.lean) 的 `B33.bwalshm_sign`、`B33.bwalshm_bit`、`B33.bwalshm_tensor`、`B33.bwalshm_size`、`B33.bwalshm_budget` 核验符号数目、逐位模方、张量乘法的标量步骤、模方与总平方和尺度及三个成本指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/WalshMaskB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。矩阵与解析推导未形式化，完整命题未证。
