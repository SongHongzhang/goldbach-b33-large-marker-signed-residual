# 两种移位均值都允许的共同短段

**第 472 轮，2026-12-17。** [上轮式 (1)](471-residue-sieve.md)在长度约 $B^{176}$ 的区间上给出一项同对平均的例外数。下面说明，只使用[第 468 轮](468-local-shift-gram.md)与[第 470 轮](470-slope-gram.md)中两侧移位的条件矩，即使同时施加，也无法降低这一指数。这里构造的是抽象函数，**没有**用实际的行列相位实现它。

## 构造

用上轮的 $q,R=(u,v)$ 及全部素数区间。取 $55.99\le s\le56$， $P=B^c$， $c=4s-149$，固定 $5\le\kappa<8.5$。在 $[B^{176},2B^{176}]$ 内选一段连续整数 $\mathcal J$，长

```math
 T=\left\lfloor B^{107-c/2+4\kappa}\right\rfloor .
```

指数至少为 $89.5$ 且小于 $103.53$，因此 $q,uv=o(T)$ 且 $T<quv$。对每个 $q,R$ 定义三个余类的函数

```math
 f_{q,R}(b,x,y)=2B^{-\kappa}
 \mathbf 1_{\{b,x,y\ \text{均为单位，且由同一}\ N\in\mathcal J\ \text{给出}\}} .
```

这里 $b,x,y$ 分别取模 $q,u,v$。令每个比值上的抽象归一化量都等于 $f$，并令抽象行差量 $Z=f^2$，确定项为零。

## 两个方向分别核对

固定一对单位 $(x,y)$。该对规定模 $uv$ 的一个余类。短段中符合的整数至多为 $1+T/(uv)$ 个，且对应互异的 $b$，否则两个整数之差为 $quv$ 的倍数。因而取单位类的概率平均有

```math
 \mathbb E_b Z^2=\mathbb E_b f^4
 \ll B^{-4\kappa}\frac{1+T/(uv)}q
 \ll B^{-c/2}=P^{-1/2}.
```

这满足第 470 轮式 (2)，甚至逐个 $q,R$ 均成立。取四次方根也满足该轮式 (1)，因为 $c/8\ge9.37$。即使在各比值上分别选择 $(x,y)$，先对 $b$ 取范数仍有效。

反向固定 $b$，至多有 $1+T/q$ 个局部对，故

```math
 \mathbb E_{x,y} f^4\ll B^{-4\kappa}\frac{1+T/q}{uv}
 \ll B^{-c/2}.
```

乘回 $O(B^{22})$ 即知局部未归一化四范数仍有余量，满足第 468 轮式 (1)，这里也可按比值选 $b$。若用全部剩余类的概率平均，两方向仍满足相同上界。

## 同时出现的例外

取任意 $N\in\mathcal J$。它至多有常数个素因子在所选小素数或大素数段内，因为它不超过 $2B^{176}$。在对 $q$ 和有序相异素数对取平均时，缺失的比例为 $o(1)$。因此

```math
 \mathbb E_{q,R} f_{q,R}(N\bmod q,N\bmod u,N\bmod v)
 \ge (2-o(1))B^{-\kappa}>B^{-\kappa}.
```

这样至少有 $T$ 个例外，限制为偶数也有同阶个数。这正好达到上轮式 (1) 在此区间长度上的 $QB^{22}P^{-1/2}B^{4\kappa}$ 一项。特别地，两个方向分别满足矩估计，不会强迫这些例外分散到不同整数上。

实际相位还要求同一列对同时满足大素数投影相等和局部行差的约束。下一步先固定一处局部余类，在另一处改变斜率，看能否进一步减少投影碰撞。

[ShiftFiberB.lean](../lean/ShiftFiberB.lean) 的 `B33.bshfz_span`、`B33.bshfz_inject`、`B33.bshfz_len`、`B33.bshfz_sides`、`B33.bshfz_cut` 核验等差数列跨度、短段内同余的唯一性、长度范围和两个条件矩的指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ShiftFiberB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
