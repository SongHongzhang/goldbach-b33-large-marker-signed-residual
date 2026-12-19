# 同时保留行与一个实际频率的二矩

**第 673 轮，2026-12-19。** 逐个素数，在[第 641 轮](641-column-trace.md)的四次迹中先固定 $`h,r`$，其中 $`r`$ 是第一盒的一个频率。这样得到的量在这两个指标上的均方根，与原来整个四次迹的平均上界同阶。由此可以对两份实际四核和同时限制行和频率。这里不需要短平移。

## 逐素数的界

仍用同一整盒 $`I`$ 和实际行，取[第 668 轮](668-gram-mask.md)的参数。设 $`\mathcal P`$ 为 $`I`$ 的任一分划，不随行变化。写

```math
 W_h(r,b)=K^{-2}\sum_{C\in\mathcal P}
 \left(\sum_{w\in C}F_{rw}F_{bw}\right)^2,\qquad
 Z_h(r)=K^{-1}\sum_{b\in I} W_h(r,b).
```

$`F`$ 仍随 $`q,h`$ 改变，$`b`$ 是第二个频率。则

```math
 \boxed{\frac1{HK}\sum_{h,r} Z_h(r)^2
 \ll_\circ \theta^2,\qquad \theta=\sqrt{Q/H}/K.} \qquad (1)
```

整盒取一块，先对 $`r`$ 用柯西，就有 $`H^{-1}\sum_h\|M_h\|_4^8\ll_\circ\theta^2`$。同一行内先给各块求平方再加，也有 (1)。这使[上轮](672-slice-major.md)的整个双二分上界可以一起使用。

## 固定一个频率的碰撞数

取任意实权 $`z(h,r)`$，满足 $`\sum z(h,r)^2\le HK`$。定义非零模坐标上的矩阵

```math
 A_{XY}=\sum_{\substack{h,r,b\\ h^2r=X,\ h^2b=Y}}z(h,r).
```

每行指标 $`h`$ 给出两个向量的外积，一边为 $`z(h,\cdot)`$ 的搬移，另一边是整盒指示的搬移。因而奇异值之和 $`\|A\|_1\ll_\circ\sqrt K\sum_h\|z(h,\cdot)\|_2\ll_\circ HK`$。这里不能假定 $`A`$ 半正定。

再算平方和。碰撞给出 $`h^2r=l^2t,\ h^2b=l^2a\bmod q`$。于是 $`ra=tb`$ 是整数等式，因为 $`K_0^2=o(Q)`$。固定 $`h,r`$，先选 $`a`$，再由非零乘积 $`ra`$ 分解出 $`t,b`$，最后 $`l`$ 在给定盒中至多有两种。因此给定 $`h,r`$ 后所有 $`(b,l,t,a)`$ 合计至多 $`O_\circ(K)`$ 种。两端对称，在展开中用 $`2|z(h,r)z(l,t)|\le z(h,r)^2+z(l,t)^2`$，得到

```math
 \|A\|_{\rm HS}^2\ll_\circ K\sum_{h,r}z(h,r)^2\le HK^2
 \quad\text{（允许任意小幂损失）}.
```

这一计数已经包含仅模相等的碰撞，无需先移出标记。若权依赖 $`b`$，固定三元组后的原像数不由这一步控制。

## 不对称矩阵与极分解

只取同块无序异对作为第 641 轮的列，仍写 $`U^*U=D+E`$。一次取遍各块，有 $`\|D\|_{\rm op}\ll Q,\ \|E\|_{\rm HS}\ll_\circ\sqrt Q K^2`$。在 $`UU^*=V(D+E)V^*`$ 中 $`V`$ 是收缩。分别用奇异值之和与算子范数对偶、矩阵项的柯西，

```math
 |\langle A,UU^*\rangle_{\rm HS}|
 \le \|A\|_1\|D\|_{\rm op}+\|A\|_{\rm HS}\|E\|_{\rm HS}
 \ll_\circ QHK+\sqrt{QH}K^3 .
```

相同列频率部分至多 $`O_\circ(K^2\sum|z|)\ll_\circ HK^3`$。异对部分在有序和中出现两次。故

```math
 \frac1{HK}\left|\sum z Z\right|
 \ll_\circ K^{-1}+Q/K^3+\theta\ll_\circ\theta.
```

取 $`z`$ 与 $`Z`$ 成正比，由对偶得 (1)。这也适用于双二分中任意小幂个固定分划的 $`W`$ 之和，按三角不等式合计即可。

## 两份迹之间可移出的关系

用下标 $`1,2`$ 表示同一素数的两份独立四元组和行。先令 $`\mathcal P=\{I\}`$，$`W_i=W_{h_i}(r_i,b_i)`$。方括号表示对两组三元组求和除以 $`(HK^2)^2`$。设 $`c_0>0,\ \tau\asymp\theta\rho`$，有如下纸面充分条件

```math
 \boxed{\mathbb E_q[{\bf1}_{\rm keep} W_1 W_2]\ll_\circ\tau^2
 \quad\Longrightarrow\quad
 \mathbb E_q A_{\rm orig}^2\ll_\circ B^{-p-0.10}.} \qquad (2)
```

保留条件可以同时避开下列关系。每边任选 $`r_i,b_i`$ 中一个，连同 $`h_i`$ 组成一个点。逐素数在两边点间指定有向关系，各点出度、入度至多 $`O_\circ(HK\rho^2)`$。只要两点命中，另两个频率任意。允许任意小幂个关系，并可再限制所移出的六元组。

确实，合计两个自由频率后得到两个 $`Z`$。由对称性可交换 $`r_i,b_i`$。每条边用端点平方的均值，由 (1) 得总成本 $`O_\circ(\rho^2\theta^2)`$。这一步可用非负性控制任意子集。加回后得到整迹平均的平方均值界，由素数柯西和第 668 轮得 (2)。若在移出的六元组中还对每一份的两个列频率指定有界段切片，且两个切片条件在给定六元组后各自独立，则分别用上轮的共同上界及 (1) 也能控制其代价。此处没有处理两份列频率相互依赖的切片。

例如可令两行的绝对值之差的模超过 $`H\rho^2`$，第一份与第二份的任意两个第一盒频率的绝对值之差的模超过 $`K\rho^2`$。中心分别为 $`B^{32.6},B^{21.6}`$，全窗指数分别大于 $`32.51,21.53`$。也可以要求行差与频率差同时落在一个矩形时才移出，矩形的两个整数边长之积至多 $`HK\rho^2`$。上述均为真实变量之间的限制。

式 (2) 左侧仍缺。下一步检验两个频率都保留时，能否在移出仅模相等的碰撞后，只对依赖两个频率的权付一次低秩代价。

[WeightedAnchorB.lean](../lean/WeightedAnchorB.lean) 的 `B33.bweightedanchor_expand`、`B33.bweightedanchor_count`、`B33.bweightedanchor_schur`、`B33.bweightedanchor_dual`、`B33.bweightedanchor_cost`、`B33.bweightedanchor_window` 核验外积平方展开、消元、权的平方分摊、对偶、归一化与全窗距离指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/WeightedAnchorB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
