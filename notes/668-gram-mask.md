# 只控制一侧向量的内积总量

**第 668 轮，2026-12-19。** 沿用[第 667 轮](667-scale-filter.md)的同一整盒、实际行和实矩阵 $`F`$。此前要求两处指数互为相反数。现在只要一个位置的向量有足够小的内积总量，另一位置用原四次迹即可。这样还能让条件随另两个频率变化。

## 直接按回代需要选择尺度

沿用[第 513 轮](513-shift-range.md)的指数和 $`6a+4c+\gamma < 5.1`$。定义

```math
 c_0=2(p-\ell+0.10)+(x-d)/2-\kappa,\qquad
 \rho=B^{-\max(0,c_0)},\qquad
 \mathcal B=HK^3+QHK+\sqrt{QH}K^3\rho .
```

全窗 $`c_0 < 9.236`$。中心 $`c_0=9.2`$，所以 $`K\rho=B^{30.8}`$，$`Q\rho=B^{75.8}`$。把三项分别除以 $`HK^4`$，再开根除以 $`L`$，所得指数加回 $`p`$ 后依次为

```math
 p-\ell-\kappa/2,\quad p-\ell+(x-3\kappa)/2,\quad
 p-\ell+\tfrac12((x-d)/2-\kappa-\max(0,c_0)).
```

三者均至多 $`-0.10`$。这是允许任意小幂损失的界。记 $`T=\mathbb E_q\sum_h V_h(f)`$。由[第 666 轮](666-box-fibre.md)的回代，$`T\ll_\circ\mathcal B`$ 足够。若 $`c_0\le0`$，[第 641 轮](641-column-trace.md)已给出这一界。

## 一个向量条件

对每个素数，给第一盒的每个 $`k`$ 指定两个实欧氏空间中的向量 $`x_k,y_k`$，各自范数至多一。它们不随 $`h,w,v`$ 改变。设

```math
 P_q(x)=\sum_{k,k'}|\langle x_k,x_{k'}\rangle|,\qquad
 \mathbb E_q P_q(x)\ll_\circ K^2\rho. \qquad (1)
```

对 $`y`$ 不要求 (1)。可在每个 $`h,w,v`$ 选择算子范数至多一的实线性映射 $`U=U_{h,w,v}`$，把四核和的每项乘上

```math
 m(k,k';h,w,v)=\langle x_k,U y_{k'}\rangle.
```

写 $`g_k=F_{kw}F_{kv}`$。先合计 $`k,k'`$，加权和为 $`\langle\sum_k g_k x_k,U\sum_{k'}g_{k'} y_{k'}\rangle`$。定义

```math
 E(x)=\mathbb E_q\sum_{h,w,v}\left\|\sum_k g_k x_k\right\|^2
 =\mathbb E_q\sum_{h,k,k'}\langle x_k,x_{k'}\rangle C_h(k,k')^2.
```

对第二式用内积的绝对值。[上轮加权列对](667-scale-filter.md)只用到权与行无关、非负、对称、有界。因而

```math
 E(x)\ll_\circ HK^3+QHK+\sqrt{QH}K\,\mathbb E_q P_q(x)
 \ll_\circ\mathcal B,\qquad E(y)\le T .
```

末步直接用 $`|\langle y_k,y_{k'}\rangle|\le1`$。由柯西，加权和先合计 $`k,k'`$ 再取模，总代价 $`\ll_\circ\sqrt{\mathcal B T}`$。若将此类权线性组合，各项的界一致且系数绝对值之和至多任意小幂，记从 $`T`$ 中减去这些项后的量为 $`T_*`$。则

```math
 \boxed{T_*\ll_\circ\mathcal B\quad\Longrightarrow\quad
 T\ll_\circ\mathcal B\quad\Longrightarrow\quad
 \mathbb E_q A_{\rm orig}^2\ll_\circ B^{-p-0.10}.} \qquad (2)
```

第一步用 $`a\sqrt{\mathcal B T}\le(T+a^2\mathcal B)/2`$。也可交换同侧两位置或交换两盒。若两个权都按同一方向表示，逐项相乘可取向量和算子的张量积。内积随之相乘，其中一个第一侧满足 (1) 即可。复空间也可用，取内积实部后用实部与虚部分量组成实向量，所得实内积模长不超过原内积模长。

## 任意幂的乘积

给定固定个数的条件，每个都形如

```math
 k^a(k')^b w^c v^d\in J,
```

此处四个整数仅作幂次，可逐素数选择。$`J`$ 是[上轮](667-scale-filter.md)的循环区间，可逐行选取，长度至多 $`\lfloor N\rho\rfloor`$。每个条件中至少一处指数与 $`N`$ 的公因子至多任意小幂。则可以在 (2) 中移出这些条件的并集。乘积不必只含比值，也能针对共同伸缩选区间。

先看第一处 $`a`$ 满足公因子要求的情形。对 $`k^a(k')^b`$ 取区间，中心可任意依赖 $`h,w,v`$。用上轮的系数上界 $`B_j`$，以 $`M=\lfloor N\rho\rfloor`$ 构造。记 $`Z=\sum B_j\ll\log q`$。在复内积对第一变量线性的约定下，选

```math
 x_k(j)=\sqrt{B_j/Z}\,\chi_j(k^a),\qquad
 y_{k'}(j)=\sqrt{B_j/Z}\,\overline{\chi_j((k')^b)} .
```

若移位区间的系数为 $`b_j`$，取对角元 $`\overline{b_j}/B_j`$，分母为零时取零。则 $`Z\langle x_k,U y_{k'}\rangle`$ 恰是指示函数。向量内积为 $`W((k/k')^a)/Z\ge0`$。映射 $`j\mapsto aj\bmod N`$ 的每个非空原像有 $`\gcd(a,N)`$ 个点，故主特征的总系数 $`\ll_\circ\rho`$。其余用上轮八矩与相同重数，得到

```math
 P_q(x)\ll_\circ K^2\rho+K(D_q N\rho)^{1/4}.
```

由 $`(Q\rho)^{1/4}\le K\rho`$ 以及 $`\mathbb E_q D_q\ll_\circ1`$，满足 (1)。

对并集用容斥。每个非空交集中任选一个条件，按其中合格的位置确定第一侧。其余条件都可以按这一方向展开，即使其第一侧指数为零也有单位向量表示。张量积保留选中条件的 (1)。因此任意固定多个上述幂条件可以合用。若区间另有对 $`w,v`$ 的任意依赖，则只在所有条件都能按同一方向分解时使用这一步。

## 整数区间

取 $`x_k`$ 为 $`k`$ 所在组的单位坐标向量，各组大小至多 $`K\rho`$，则 $`P_q(x)\ll_\circ K^2\rho`$。取 $`y_{k'}=1`$，可以逐 $`h,w,v`$ 选一个组移出。对固定整数网格的每个二分尺度分别用这一结论，任意长度至多 $`K\rho`$ 的整数区间每层至多用两组。因此可随 $`h,w,v`$ 选取整数区间。这里没有让区间任意依赖 $`k'`$，否则第二向量可能不再固定。

剩余四核和的单侧上界仍未证明。下一步让区间随 $`k'`$ 单调移动，检查能否对两侧同时二分并保持算子范数有界。

[GramMaskB.lean](../lean/GramMaskB.lean) 的 `B33.bgrammask_expand`、`B33.bgrammask_tensor`、`B33.bgrammask_absorb`、`B33.bgrammask_slice`、`B33.bgrammask_window`、`B33.bgrammask_scale` 核验向量平方展开、张量积内积、交项吸收、权的比较及两种尺度的全窗指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/GramMaskB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
