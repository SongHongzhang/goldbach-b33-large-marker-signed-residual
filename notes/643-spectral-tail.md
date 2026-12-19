# 只看无序列对矩阵的部分正特征值

**第 643 轮，2026-12-19。** 回到[第 641 轮](641-column-trace.md)的矩阵 $`U^*U=D+E`$ 和 $`A=\sum_h a_h a_h^*`$，这里 $`D`$ 取对角。记 $`H_0`$ 为行指标数，$`H_0\ll_\circ H`$。在同一参数窗内，令 $`\lambda_i`$ 为 $`E`$ 的正特征值降序列，不足补零。写 $`\mathbb E_q=Q^{-1}\sum_q`$。对[第 638 轮](638-packed-rows.md)的有理参数，有如下**充分条件**，尚未证明其左边满足所需的界。

```math
 \boxed{\mathbb E_q\sum_{B^{32.3} < i\le H_0}\lambda_i
 \ll_\circ HQ B^{2.8}
 \quad\Longrightarrow\quad
 \mathbb E_q A_{\rm orig}^2\ll_\circ B^{-p-0.09}.} \qquad (1)
```

这里 $`A_{\rm orig}`$ 是[第 514 轮](514-scale-window.md)的原量。此处另从完整的单侧平方出发，无需把行对筛选加到谱条件里。

## 分开行的整数碰撞

令 $`Z`$ 的列为 $`a_h`$。把 $`Z^*Z=G+J`$ 的各项按 $`h^2 k\equiv l^2 i\bmod q`$ 是否为整数等式分开。$`G`$ 是整数坐标上的格拉姆矩阵，算子范数至多 $`O_\circ(K)`$，因为固定 $`h,k`$ 后 $`l`$ 是非零整数的约数，随后 $`i`$ 唯一。对其余部分有

```math
 \mathbb E_q\|J\|_{\rm HS}^2\ll_\circ H^2 K^2/Q .
```

展开平方，同两行还满足 $`h^2w\equiv l^2v`$。消去行得 $`kv=wi`$，因为 $`K^2=o(Q)`$。按非零乘积计至多 $`O_\circ(K^2)`$ 组。行和频率指定后，$`q`$ 须整除非零的 $`h^2k-l^2i`$。这里可放大到统一的行和频率盒再计数。

取 $`Z=W(Z^*Z)^{1/2}`$，故 $`A=W(G+J)W^*`$。记 $`V`$ 为第 641 轮的极分解收缩。估计 $`\mathrm{tr}(A V E V^*)`$ 时，含 $`J`$ 部分按素数平均再除以 $`HK^4`$，绝对代价至多

```math
 O_\circ\left(\frac{HK}{\sqrt Q}\frac{\sqrt Q K^2}{HK^4}\right)=O_\circ(1/K).
```

而 $`V^*WGW^*V`$ 半正定，秩至多 $`H_0`$，算子范数至多 $`O_\circ(K)`$。在 $`E`$ 的特征基下，其对角权非负，各不超过此界，总和不超过此界乘 $`H_0`$。忽略负特征值，将权从小值移向大值，故迹至多 $`O_\circ(K\sum_{i\le H_0}\lambda_i)`$。由第 641 轮的对角界，得到

```math
 \mathcal T=\mathbb E_q H^{-1}\sum_h\|M_h\|_4^4
 \ll_\circ \frac1K+\frac Q{K^3}+
 \frac1{HK^3}\mathbb E_q\sum_{i\le H_0}\lambda_i .
```

## 只需中段

最前面 $`B^{32.3}`$ 项的总和逐素数至多 $`O_\circ(B^{32.3/2}\sqrt Q K^2)`$，用的是 $`E`$ 的平方范数。按第 638 轮先移出同频率与整除例外，在其余项上先合计小分母，再对实际核相关用柯西，得

```math
 \mathbb E_q A_{\rm orig}^2\ll_\circ 1/K+1/H+\sqrt{\mathcal T}/L .
```

这次不必移出标记，因为 $`\mathcal T`$ 覆盖整盒。代入 (1) 的假设，开根除以 $`L`$ 后，$`1/K`$、$`QB^{2.8}/K^3`$ 和最前面一段给出的指数加 $`p`$ 分别小于 $`-1.49,-0.09,-0.15`$。

列矩阵与公共单位无关。[第 631 轮](631-dilation-moment.md)式 (2) 给出显式描述。设 $`i=\{w,v\}`$，$`a=1/w,b=1/v`$，令 $`R_{s,i}=\eta((s-a-b)^2-4ab)`$。对 $`i\ne j`$ 有

```math
 E_{ij}=(R^*R)_{ij}-1-3/q-q^{-2},\qquad E_{ii}=0 .
```

末项来自删去 $`z=0`$。下一步检查能否用六次迹把 (1) 左侧换成一个明确的短频率循环和。

[SpectralTailB.lean](../lean/SpectralTailB.lean) 的 `B33.bspectail_pair`、`B33.bspectail_residual`、`B33.bspectail_clip`、`B33.bspectail_window` 核验碰撞消元、误差归一化、特征值截断与全窗指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SpectralTailB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
