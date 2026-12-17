# 在取样后只保留高位字符

**第 548 轮，2026-12-17。** [第 547 轮](547-shared-rotation.md)的斜率可以对准显式大素数相位。还可让高位字符带一个可调的整数频率。关键是先估一侧的向量误差，最后才配对。

## 对准相位

记原项 $`f_s(k)=a_s(k)e_q(\lambda t)`$，$`t=\Phi_s(k)`$，其中 $`\lambda`$ 是[第 517 轮](517-integer-row.md)两行相乘后显式指数的公共单位。按 $`\overline{P_q(h,k,w)}P_q(h',k,w')`$ 的次序为 $`b/g`$。小模数相位、局部平均和全部原权均留在 $`a_s(k)`$ 中。以下平移另记为 $`\tau`$。

在取样前，每个行对可指定一个整数 $`1\le |r|\le B^{27.9}`$，两侧共用，取斜率 $`c=\lambda/r\bmod q`$。记 $`D=B^{29.9}`$，$`P\asymp Q/D`$，$`M=P^2`$。若入选第 $`j`$ 侧，对应唯一图点 $`iP+[i^2]_P`$，则

```math
 \frac{[ct]_q}q+\frac{\tau}M
 \equiv\frac iP+\frac{[i^2]_P+jT+v+\varepsilon}M\pmod1 ,
 \quad 0\le v < T_q,\quad 0\le\varepsilon < 1 .
```

$`\varepsilon`$ 来自取整。末项分子小于 $`2P`$。于是将该行对两侧同乘 $`e_M(r\tau)`$ 后，显式指数均可换为 $`e_P(ri)`$，单项误差 $`O(|r|/P)`$。公共因子在内积中消失。

还允许将 $`[ri]_P/P`$ 向下取到步长 $`1/U`$ 的网格，$`U=\lceil B^{27.1}\rceil`$。两步总误差为 $`O(B^{-27.1})`$。只对显式字符作替换，所有筛选仍用原参数。

## 为什么一侧的精度足够

记 $`N=KL^4`$。把单行对相位重数 $`n(t)`$ 当作系数使用上轮方差估计，连同均值和[第 544 轮](544-phase-mass.md)，有

```math
 {\bf E}_\tau\mathbb E W_*^{-1}\left(\sum_t n(t)H_j(t)\right)^2
 \ll_\circ r_0^2(N^2+DN).
```

这控制补权后单侧绝对值和的平方，也控制先逐频率取绝对值和、平方后相加的量。因此替换造成的向量误差平方和相对 $`\mathcal B`$ 至多为

```math
 O_\circ\left(B^{2p-54.2}(1+D/N)\right)\ll_\circ B^{-0.15}.
```

用到 $`2p-54.2 < -0.15`$ 及 $`2p+29.9-\kappa-4\ell < -0.05`$。若 $`r=1`$ 且不做最后的网格取整，则即使直接估两侧配对的绝对误差，平移平均后的相对指数 $`2p-(x-29.9)`$ 也小于 $`-1`$。还可不平均，对单侧误差平方用每侧至多 $`P`$ 个相位及重数二矩，得到指数 $`2p+3(29.9)-x-\kappa-4\ell < -25`$。

将[第 545 轮](545-affine-sample.md)的 $`X`$ 同乘上述逐行公共单位，再与替换后的两侧向量比较。其范数不变。固定原权时，单侧误差及同频率平方仍在预算内。对替换后的交叉和先定义原权上确界，再在它不超过中位数的事件上积分，即得相同的中位数充分条件。这里没有把固定原权的期望误差换成上确界的期望。

两侧高位字符只留下差 $`i'-i`$（若作最后取整则保留两个格点）。入选条件仍依赖完整相位。下一步检查共同平移下两个图点相同或不同，对高位差的费用有何影响。

[PhaseCoverB.lean](../lean/PhaseCoverB.lean) 的 `B33.bphcover_lift`、`B33.bphcover_square`、`B33.bphcover_pair`、`B33.bphcover_cost`、`B33.bphcover_range` 核验网格余量、平方比较、配对恒等式、单侧误差归一与全参数余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/PhaseCoverB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
