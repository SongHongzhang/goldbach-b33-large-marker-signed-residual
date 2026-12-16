# 三个素数的环与共同余数

**第 338 轮，2026-12-16。** [第 337 轮](337-prime-gap-trace.md)的双素数和带有一对任意共轭权。利用两端权来自同一个向量，可换成三个素数之间无此权的环和。三个顶点出现相同局部参数的条件由一个整数控制。以下为纸面充分条件。

## 固定差商和四次迹的预算

仍令 $Q,j,T$ 的中心指数为 $85,11,112$，偏差至多 $0.0001,0.0001,0.0003$。记 $H=Q/j,\ D=Q^2/T,\ L=T/Q$。取上轮的完整窗，在每个单位类 $e\bmod j$ 上定义

```math
G_{uv}=\frac1Q\sum_t W(t/T)
 K_u(bt/j^3)\overline{K_v(bt/j^3)} .
```

只用允许的大素数， $b=\pm n/w$。各块 $G_e$ 正半定，大小为 $O(H)$，对角元为 $O(L)$。当 $u\ne v$ 时写 $c=(u-v)/j$，有

```math
G_{uv}=\sum_{d} a_{uv}(d)
 \mathcal K_u\left(\frac{bc}{j^2d}\right)
 \mathcal K_v\left(\frac{bc}{j^2d}\right)+O(B^{-1000}),
\qquad a_{uv}(d)=\frac{T}{Q\sqrt{uv}}\widehat W\left(\frac{dT}{uv}\right).
\qquad (1)
```

这里 $0 < |d|\le DB^{0.01}$，两项分别用本地模逆，参数来自上轮 (3)。有 $a_{uv}(d)\ll_A D^{-1}(1+|d|/D)^{-A}$，故非对角为 $O(1)$。

固定 $c$ 再对 $(u,c)$ 用柯西，去掉共轭权后，足够证明 $\sum_{u\ne v}|G_{uv}|^2\ll jH^2 B^{-10.01}$，求和只在同类中。两频率相等的部分只花 $O(jH^2/D)$。但模 $u(u-jc)$ 完成后的平方根尺度为 $B^{85}$，超过 $D$。[Wu 与 Xi 的引理 3.1](https://arxiv.org/pdf/1603.07060#page=16)要求移出的因子不大于区间长，这里两个素因子都太大。[Blomer 与 Pascadi 的定理 1.1](https://arxiv.org/pdf/2607.24311#page=1)估计两个区间上的可分双线性和。这里只有一个逆元变量，固定差商也没有固定模数。

另一充分条件为 $\sum_e\mathrm{tr}(G_e^4)\ll jH^4 B^{-20.01}$。用最大特征值的四次幂不超过迹，再对类用 Hölder 即得。每个块中重复指标的环至多贡献

```math
O\left(H^3(1+L)+H^2(1+L^2)+HL^4\right).
```

三个不同顶点时至多有一个自环，两个不同顶点时至多有两个。各项均有余量。下面再少用一个顶点。

## 用三次迹保留符号

对每块的最大特征值 $\lambda_e$，空块取零，有

```math
\lambda_e^3\le\mathrm{tr}(G_e^3),\qquad
E_j\ll QH\sum_e\lambda_e
\le QH j^{2/3}\left(\sum_e \mathrm{tr}(G_e^3)\right)^{1/3}.
```

这是对上轮的完整 $E_j$ 估计，依赖于同一个向量给出两端权。仅对已删除某些频率的矩阵不能默认此步成立。因 $QjH^2=Q^3/j$，只需

```math
\sum_e \mathrm{tr}(G_e^3)\ll jH^3 B^{-15.01}.
\qquad (2)
```

开立方后节省的指数大于 $5.003$，超过 $T/(Qj^2)$ 的指数。重复顶点每块至多花 $O(H^2L+HL^3)$，相对 $H^3$ 省超过 $B^{46.99}$。

## 每个顶点的两处参数

取同类中互异的有序三元组 $q_1,q_2,q_3$，下标按模三循环。设

```math
c_i=(q_i-q_{i+1})/j,\qquad
z_i=c_i/d_i,\qquad R=q_1d_2+q_2d_3+q_3d_1 .
```

每个 $d_i$ 取 (1) 的范围。在 $q_i$ 上，两处参数为 $bz_{i-1}/j^2,bz_i/j^2$，差为

```math
\frac b{j^3}\frac{q_{i-1}d_i+q_{i+1}d_{i-1}}{d_{i-1}d_i}
\equiv\frac {bR}{j^3d_{i-1}d_i}\pmod {q_i}.
```

故当 $R=0$ 时三个顶点同时同参。当 $R\ne0$ 时，因 $|R|\ll QDB^{0.01}<Q^2$，至多一处同参。

还可为每个顶点预指定至多 $B^{69.8}$ 个模 $q_i$ 单位组成的集合 $\mathcal A_i(q_i)$，允许依赖 $j,b$。在任一顶点有 $z_i/z_{i-1}\in\mathcal A_i(q_i)$ 时整项删去。确实，固定 $q_i,q_{i-1},d_i,d_{i+1}$ 和一个指定比值 $s$，剩下

```math
c_i d_{i-1}\equiv s c_{i-1} d_i\pmod {q_i}.
```

左边为非零整数，大小至多 $HDB^{0.01}$。它至多取 $O(HDB^{0.01}/Q)$ 个值，因为 $HD/Q>B^{46.99}$。每个值由约数界只给 $B^{o(1)}$ 对因子，且 $c_i$ 决定 $q_{i+1}$。用 (1) 的权逐项估计，全部删项相对 $jH^3$ 花费至多

```math
B^{o(1)} B^{69.8+0.03}/Q\ll B^{-15.16}.
```

例如可排除全部 $s=a/f$， $0 < |af|\le B^{69.7}$，它们的数目只多一个对数因子。于是 (2) 只剩下面的单侧估计

```math
\boxed{\Re\sum_e\sum_{q_1,q_2,q_3}\ \sum_{d_1,d_2,d_3}^{\circ}
\prod_{i=1}^3
 a_{q_i q_{i+1}}(d_i)
 \mathcal K_{q_i}(bz_{i-1}/j^2)\mathcal K_{q_i}(bz_i/j^2)
\ll jH^3 B^{-15.01}.}
```

圆圈表示三处都不在指定集合中。取集合含一时， $R$ 与三素数之积互素。这个上界仍待证。下一步检查能否在取迹之前同时让差商和频率含有指定因子，尤其检查改变对角后还能否使用奇次迹。

[PrimeTriangle.lean](../lean/PrimeTriangle.lean) 的 `B33.triangle_cubic`、`B33.triangle_trace_term`、`B33.triangle_residue`、`B33.triangle_local`、`B33.triangle_ratio`、`B33.triangle_height` 核验非负数列的三次估计、共同余数、局部差、比值同余的域运算和指数预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/PrimeTriangle.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。谱分解和解析归约未形式化，完整命题未证。
