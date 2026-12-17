# 按实际行能量归一，同时移出两种重复

**第 527 轮，2026-12-17。** [第 526 轮](526-walsh-mask.md)的模型说明，先把第二列权放宽为任意向量，再用六次矩估算子范数，会遇到重数问题。这里回到[第 517 轮式 (1)](517-integer-row.md)的实际平方。每个整数乘积只留一个向量，原权在归一化时已经固定。所得条件不要求第 520 轮的六次迹界。

## 一列对应一个整数

参数和权沿用第 517 轮。按[第 520 轮](520-sixth-trace.md)记原像大小 $`R`$、$`r_0=HK/Q`$、$`n_0=L^2r_0`$ 和平均 $`\mathbb A=Q^{-2}\sum_{q,\rho}`$。固定 $`q,\rho`$。在原像内按整数 $`m=h^2w`$ 合并，定义

```math
 y_m(k)=\sum_{h^2w=m}P_q(h,k,w),\quad
 a_m^2=\sum_k|y_m(k)|^2+R L^4,\qquad
 Z_{km}=y_m(k)/a_m,\qquad
 e=\frac{\sum_m a_m^2}{K n_0^2}.
```

取正根，空原像全取零。$`P_q`$ 含第二列相位、分离权和完整 $`D_g`$。整数列数至多 $`R`$。由于约数界，$`|y_m(k)|\ll_\circ L^2`$。故每列二范数不超过一，每行模平方和也至多 $`B^{o(1)}`$，后一项正是加上 $`R L^4`$ 的用处。置 $`G=Z^*Z`$。第 517 轮的 $`V`$ 满足

```math
 V\ll\frac{\mathbb A\,\|Za\|_2^2}{K n_0^2}
 \le\mathbb A\,e\,\|G\|_{\rm op}.
```

没有对不同原像重新选原权。矩阵 $`Z`$ 本身允许依赖原像。

## 只剩互异整数与互异频率

固定偶数 $`j\ge 2`$。令

```math
 U_j=\sum_{\mathbf m,\mathbf k}^{*}
 \prod_{i=1}^j \overline{Z_{k_i m_i}} Z_{k_i m_{i+1}},
 \qquad m_{j+1}=m_1.
```

星号要求整数乘积各自互异，第一列频率也各自互异。写 $`x=\|G\|_j`$。有逐原像的比较

```math
 x\ll_\circ |U_j|^{1/j}+R^{1/j},\qquad
 |U_j|^{1/j}\ll_\circ x+R^{1/j} .\qquad (1)
```

为证明此式，先考虑任意一族厄米矩阵 $`A_t`$ 及独立等概率符号。沿[第 523 轮](523-distinct-word.md)的高斯分部积分，有

```math
 \left(\mathbb E\left\|\sum_t\epsilon_t A_t\right\|_j^j\right)^{1/j}
 \ll_j\left\|\sum_t A_t^2\right\|_{j/2}^{1/2}.
```

具体地，$`j=2`$ 用正交。其余偶数阶，设 $`X`$ 为同一族的标准实高斯和，$`b=\mathbb E\,\mathrm{tr}\,X^j`$。分部积分产生 $`j-1`$ 个位置。特征基上把 $`|\lambda_i|^d|\lambda_l|^{j-2-d}`$ 按权 $`d/(j-2)`$ 和 $`1-d/(j-2)`$ 界为两个 $`j-2`$ 次幂的平均。于是 $`b\le(j-1)\|\sum A_t^2\|_{j/2} b^{1-2/j}`$。条件期望转回符号即得所需界。

展开 $`\mathrm{tr}\,G^j`$，对两类重复作容斥。

- 含 $`m`$ 等号时，先将所有 $`k`$ 等号各用一族独立符号表示。固定这些符号，它们在 $`k`$ 空间只插入对角酉。每个整数位置对应 $`A_m=Z_{\cdot m}Z_{\cdot m}^*`$，合计为 $`ZZ^*`$。按第 523 轮对每个非单点的整数等号组用符号筛。组内每个位置都是一个符号和，组间无需在应用赫尔德时独立。
- 只含 $`k`$ 等号时，转到整数空间，对 $`Z`$ 的各行做同一论证。行向量的平方长度至多为一个任意小幂。

两种情形都用到 $`A_t^2\ll_\circ A_t`$ 的半正定比较。总和的非零谱均与 $`G`$ 相同，秩不超过 $`R`$。迹及期望各用一次赫尔德，每个非单点组内的位置至多付

```math
 B^{o(1)}\|G\|_{j/2}^{1/2}
 \le B^{o(1)} R^{1/(2j)}x^{1/2}.
```

单点付 $`x`$。每个非空交集至少有两个前一类位置。因此 $`x`$ 超过充分大常数乘适当小幂乘 $`R^{1/j}`$ 时，所有容斥误差合计至多 $`x^j/2`$，其余情形各项至多 $`B^{o(1)}R`$，得 (1)。

## 加权以后所需的阶数

由第 517 轮的整数等式估计及第 520 轮的 $`\mathbb A R^2\ll_\circ r_0^2`$，

```math
 \mathbb A e\ll_\circ B^{-p-0.97}+K^{-1}
 \ll B^{-p-0.97+o(1)},\qquad
 \mathbb A\, R e\ll_\circ 1.
```

第一式的附加项来自 $`R^2 L^4`$。第二式直接用 $`R\ll K`$ 和 $`|y_m(k)|\ll_\circ L^2`$，从而 $`Re\ll_\circ R^2/r_0^2`$。取 $`j=30`$，用赫尔德得

```math
 \mathbb A\,e R^{1/30}
 \le(\mathbb A e)^{29/30}(\mathbb A\,R e)^{1/30}
 \ll_\circ B^{-p-0.035}.
```

这里 $`p\le27.02001`$。若只在 $`R\le B^7`$ 上平均，取 $`j=8`$ 时误差指数加 $`p`$ 至多 $`-0.97+7/8<-0.09`$。所以新的局部充分条件为

```math
 \boxed{\sup_{\rm original\ weights}\mathbb A\, e\,|U_{30}|^{1/30}
 \ll_\circ B^{-p-\delta},\qquad \delta>0.}
```

也可在小原像上改用八次式。仍需证明互异循环中的抵消，开根在平均以内。下一步按原像大小分段，检验能否用乘法特征分离平方映射的两个主项，降低较大原像的代价。

[RowEnergyB.lean](../lean/RowEnergyB.lean) 的 `B33.browen_scale`、`B33.browen_row`、`B33.browen_average`、`B33.browen_interp`、`B33.browen_cost` 核验补项归一化、单行计费、加权和谱插值的代数恒等式及三十次和八次预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RowEnergyB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。矩阵与解析推导未形式化，完整命题未证。
