# 两个零商移出后逐差计数

**第 503 轮，2026-12-17。** 仍用[第 501 轮](501-shift-triangle.md)的同对正频率满盒及补偿权，$`55.99\le s\le56`$。在[第 502 轮](502-lift-carry.md)移出 $`t=0`$ 与 $`h=0`$ 后，对每个 $`q`$ 和每个固定 $`0<\Delta< H_0`$，两份第一列中仍可取的有序对数 $`E_\tau(\Delta)`$ 满足

```math
 \boxed{\mathbb E_\tau E_\tau(\Delta)\ll B^{o(1)}P^2/q .} \qquad (1)
```

负差对称。这是在两个商均非零下的结论。没有对单个比值 $`\tau`$ 断言均匀。

## 两种斜率

写 $`r(z)`$ 为格 $`b\equiv za\bmod q`$ 的非零整数向量 $`(a,b)`$ 的最小最大范数。置 $`R=q/(4K^2)`$。若 $`r(z)>R`$，在最大范数至多 $`Y`$ 的盒内，非零格点数至多

```math
 \ll Y^2/q+Y/R . \qquad (2)
```

若 $`r>Y`$ 则没有点。否则按与最短向量的行列式分直线。行列式是 $`q`$ 的倍数，故至多 $`1+O(Yr/q)`$ 条线，每条至多 $`O(Y/r)`$ 点。

设两方向为 $`x,x+\Delta`$。取上轮的 $`A,C,U,V`$，则

```math
 \Delta k_1k_2\equiv A-C,\qquad z=(x+\Delta)/x=A/C=V/U\pmod q .
```

- 若 $`r(\Delta)\le R`$，取最短向量 $`(a,b)`$。因 $`|a\Delta-b|\le R(H_0+1)< q`$，必有 $`a\Delta=b`$。同理 $`a(A-C)=b k_1 k_2`$。由于 $`a\ne0`$，得到 $`t=0`$。
- 若 $`r(z)\le R`$，同样有 $`aA=bC`$ 和 $`aV=bU`$，因为两处交叉乘积差的绝对值都至多 $`2RK^2< q`$。于是 $`AU=CV`$，给出 $`h=0`$。

所以余下两种斜率都能用 (2)。尤其第二个判断是两份有理表示共同给出的。

## 两次用格点数

先写 $`k_1=jd,k_2=je`$，$`(d,e)=1`$。按 $`L\le\max(d,e)<2L`$ 分段。固定方向差，有

```math
 b'=dk'_2-ek'_1\equiv\Delta\, jde\pmod q .
```

因 $`j\max(d,e)\le K`$，$`(jde,b')`$ 在大小 $`O(KL)`$ 的盒内。每个正整数 $`jde`$ 至多有 $`B^{o(1)}`$ 种三因子分法。固定这三因子和 $`b'`$ 后，由互素性，两个分子的整数解沿至少一个方向以不小于 $`L`$ 的步长变化，至多 $`O(K/L)`$ 种。故每段四元组数至多

```math
 \ll B^{o(1)}\left(\frac{K^2L^2}q+\frac{KL}R\right)\frac KL
 \ll B^{o(1)}K^4/q .
```

再固定这四个整数，用 (2) 数 $`(U,V)`$，此时 $`Y=K^2`$，得到 $`O(K^4/q)`$ 对。分解两个乘积，再付约数损失。每组八个整数至多给出两个 $`\tau`$。合计并除以 $`q-1`$ 就得到 (1)。

## 可多移出多少差

预选至多 $`J`$ 个差，可按 $`q,u,v,N`$ 选，须独立于 $`\tau`$、三行、标量和取样参数。先移出两种零商，再将 (1) 代入上轮式 (2)，新增归一化代价至多

```math
 \ll B^{o(1)}\sqrt{J/H_0}.
```

因此 $`J\ll B^{23}`$ 时至多 $`B^{-20.5+o(1)}`$，可与前两轮删项并用。一般可取 $`J\le B^{24-\varepsilon}`$，相应调整确定项。这里省下的是预选差的费用。取样后再根据相关大小挑选同样多的差，不能直接套用 (1)。

下一步检查能否在保留线性相位的同时，让仿射匹配在更多输入上独立，以控制取样后挑选的差。

[CleanShiftB.lean](../lean/CleanShiftB.lean) 的 `B33.bcdwz_det`、`B33.bcdwz_cross`、`B33.bcdwz_slope`、`B33.bcdwz_box`、`B33.bcdwz_norm`、`B33.bcdwz_range` 核验小行列式为零、两处短表示导致零商、格点数合并及指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/CleanShiftB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
