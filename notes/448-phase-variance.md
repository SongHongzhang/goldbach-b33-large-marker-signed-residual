# 三维振荡与随分母变化的窗宽

**第 448 轮，2026-12-17。** [第 447 轮](447-mean-decay.md)已经控制较宽窗内的分子平均。对分子差，要考虑三维泊松后的变换值随实频率衰减。以下仍限于中心尺度和素数小模数。

## 窗宽

在[第 445 轮](445-continuous-arcs.md)取 $d\le B^{53.3}$，将每个窗的 $Z$ 独立换成

```math
 1\le Z_d\le \min(B^{1.5}, B^{106.96}/d^2).
```

$Z_d$ 先固定，不随 $q,j$ 或分子变化。其余条件不变， $v$ 为乘窗后的逆变换。则

```math
 \boxed{\frac1{Q^2J^2}\sum_{q,j}|S_{qj}(v)|\ll B^{-0.01}.} \qquad (1)
```

例如分母为 $B^{53.3},B^{53},B^{52.73}$ 的尺度时，可以分别取宽度指数 $0.36,0.96,1.5$，再除以 $T=B^{112}$。因 $4B^{1.5+106.6}< T$，不同中心的窗仍不相交。

## 一个与线性相位无关的界

令 $P(x)=x_1x_2x_3$， $V$ 如[第 443 轮](443-numerator-spread.md)。对所有实向量 $\xi$ 及 $Y=1+|y|$ 有

```math
 \left|\int V(x)\mathrm e(yP(x)-\xi\cdot x)\,dx\right|
 \ll B^{o(1)}Y^{-3/2}. \qquad (2)
```

取模平方，写两点为 $x+h$ 与 $x$。固定 $h$ 后，线性相位之差为常数。设两点的中点是 $(a,b,c)$。对 $x$ 求差相位 $P(x+h)-P(x)$ 的梯度，得到

```math
 G=(ch_2+bh_3,\ ch_1+ah_3,\ bh_1+ah_2).
```

用 $aG_1-bG_2-cG_3=-2bch_1$ 及轮换，因中点仍在 $[1,2]^3$ 内， $|G|\gg|h|$。各阶导数均为 $O(|h|)$。在 $|y||h|\ge1$ 时，用向量场 $G\cdot\nabla/(2\pi i y|G|^2)$ 分部积分四次。可在稍大的正盒内操作，分母仍远离零。结合平凡界，内积分至多 $B^{o(1)}(1+|y||h|)^{-4}$。对有界的 $h$ 积分，得 $O(B^{o(1)}Y^{-3})$。开方即得 (2)。

## 方差和合计

改写第 445 轮的方差计算。对固定 $y$，三个频率截点增加因子 $Y$，但由 (2)，每个变换系数同时获得因子 $Y^{-3/2}$。超出截点任意小幂的尾部仍由普通分部积分处理。用 $P_0$ 表示该轮公因子分组后的长度积， $f$ 为本原导子。乘积正交的预算变为

```math
 \frac{P_0^2}{f^3} f
 \left(1+\frac{Y^3f^2}{P_0}\right)\frac{Y^3 f^3}{P_0}Y^{-3}
 =f(P_0+Y^3f^2).
```

这里 $P_0\le T$， $f\le d$ 且 $Y^3d^2\ll B^{106.96+3}< T$。因此分子方差仍为 $O(B^{o(1)}dT)$，与零实频率的上界相同。通过连续 Parseval，所有分子差的平方长度至多

```math
 B^{o(1)}\sum_{d\le B^{53.3}} d Z_d\ll B^{106.96+o(1)}.
```

[第 443 轮式 (4)](443-numerator-spread.md)于是给出相对 $B^{-0.02+o(1)}$。尾部截断同第 445 轮，最窄的窗也有宽度 $1/T$。分子平均项沿用第 447 轮。在约数合并前给每个 $a_d(y)$ 各乘 $\psi(y/Z_d)$，其导数界和衰减仍一致，所以低频重组和高频删项均不变，得到 (1)。

扩大后的总测度仍只有 $O(B^{-5.04+o(1)})$。这个估计只处理圆上的一部分。下一步检查平方自由小模数的公因子是否改变两次平方中的预算。

[PhaseVariance.lean](../lean/PhaseVariance.lean) 的 `B33.bpvrz_gradient`、`B33.bpvrz_increment`、`B33.bpvrz_inverse`、`B33.bpvrz_volume`、`B33.bpvrz_range`、`B33.bpvrz_end` 核验梯度乘积、差分中点、线性消元、变换尺度、宽度窗口和三个端点。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/PhaseVariance.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
