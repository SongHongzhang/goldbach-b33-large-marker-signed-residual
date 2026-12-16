# 短频平方和的共同例外整数

**第 325 轮，2026-12-16。** [上轮](324-ratio-spectrum.md)式 (2) 对各模数取同一个整数产生的移位。下面估计哪些整数可能使这个充分条件失效。以下是纸面论证。

## 固定尺度与权

在 $X\le n\le2X$ 上取 $B=X^{1/176}$。固定 $M,N,Q,J$，以 $B$ 为底的指数与 $80,32,85,11$ 分别相差至多 $0.0001$。固定符号、分母 $w$、外窗以及上轮允许的短权。短权可以随 $q$ 变化，但对所有 $n$ 相同。令 $Z(n)$ 表示上轮式 (2) 左侧，仍有 $(nw,D)=1$ 和 $b=\pm n/w\bmod D$，其中 $D=q[j,k]$。

```math
\boxed{\#\{n: Z(n)\ge B^{-0.01}\}\le B^{38.05}.} \qquad (1)
```

在这个集合中，若要求所选整数间任两个不同元素的比值都不能写成分子分母各不超过 $B^{27.01}$ 的正分数，则至多能选出 $B^{27.04}$ 个。结论均对充分大的 $X$ 成立。

## 单位平均与单点预算

对每组 $q,j,k$，记 $a_h(b)$ 为上轮的完整加性系数， $H=D/M$。有

```math
a_h(b)=a_{h/b}(1),\qquad
f(s)=|a_s(1)|^2/N^2,\qquad
\sum_{s\bmod D} f(s)\ll B^{o(1)} .
```

第一式在完整和中把变量乘 $b$，第二项估计使用上轮的 Parseval 与[四核界](319-four-kernels.md)。取 $0 < |h|\le H B^{0.001}$，其余尾部任意省幂。随单位 $b$ 变化， $h/b$ 遍历与 $D$ 有相同公因子的剩余类。每个点的概率至多为 $B^{o(1)}(D,h)/D$。故

```math
\mathbb E_b^* H\sum_{h\ne0}|\widehat W(h/H)| f(h/b)
\ll B^{o(1)} H^2/D .
```

这里用了 $\sum_{0 < |h|\le Y}(D,h)\le2Y\tau(D)$。此外，由上轮的逐点完整和界，在实际采样点处总有 $f(h/b)\le B^{o(1)}N^2g/D$，其中 $g=(j,k)$。以下只在这些点用逐点界。

## 计算碰撞

按 $g\asymp G$ 分段，写

```math
D_0=QJ^2/G,\quad K=D_0 B^{0.001}/M,\quad U=N^2G/D_0.
```

记 $\mathcal A$ 为本段的求和除以 $QJ^2$，故 $\mathcal A 1\ll1$。只需 $0 < |h|\le C K$，其中 $C$ 是绝对常数。对任意 $T$ 个不同目标整数形成的集合 $\mathcal X$，每组模数定义 $R(s)$ 为其中 $(n,D)=1$ 且 $s=\pm wh/n\bmod D$ 的 $(n,h)$ 对数，符号固定。只计 $(w,D)=1$ 的模数。则

```math
\mathcal A\sum_s R(s)^2
\ll B^{o(1)}(TK+T^2K^2/D_0). \qquad (2)
```

确实，重合要求 $D\mid hn'-h'n$。若为整数等式，固定 $h,n'$，其积非零，因子分解给出至多约数级的 $h',n$。若差非零，则每个四元组只许约数级个 $D$。给定 $D$，先选 $q\mid D$，再选 $j,k\mid D/q$，总重数仍为约数级。归一后可用 $1/D_0$，得到 (2)。

## 两次使用重数

若 $\mathcal X$ 全由例外组成，对 $n$ 求和后至少有一段满足

```math
T B^{-0.01-o(1)}\ll K\mathcal A\sum_s f(s) R(s).
```

在 $R(s)>0$ 处的 $f$ 的平方和至多为 $B^{o(1)}U$。柯西和 (2) 给出

```math
T^2\ll B^{0.02+o(1)}(U K^3 T+U K^4 T^2/D_0).
```

带上 $B^{0.02}$，第二项中 $T^2$ 的系数至多为 $B^{-41.97}$，第一项中 $T$ 的系数至多为 $B^{38.03}$，均另有 $B^{o(1)}$。吸收即得 (1)。

若集合满足短分数限制，由 $CK < B^{27.01}$，整数等式只剩完全相同的对。因此对每个 $s$ 用 $R(s)\le 1+R(s)(R(s)-1)$，第一项用总质量，第二项只须计算非零差。得到

```math
T B^{-0.01-o(1)}
\ll B^{o(1)}K(1+U T^2K^2/D_0).
```

只须先取 $T=\lceil B^{27.03}\rceil$ 个。括号中第二项为 $o(1)$，因为 $U K^2\le B^{11.01}$， $D_0\ge B^{106.87}$。于是 $T\ll B^{27.02+o(1)}$，矛盾。这证明第二个结论。

整数等式的代价比偶发同余大得多。以上只控制固定权族的一个充分条件，不能确定某个给定整数是否例外。下一步回到[第 300 轮](300-conductor-mean.md)的原三重和，直接比较不同目标整数在同一模数下的命中次数。

[RatioIncidence.lean](../lean/RatioIncidence.lean) 的 `B33.incidence_product`、`B33.incidence_mass`、`B33.incidence_absorb`、`B33.incidence_powers` 核验约分后的整除、平方质量与重数的柯西估计、吸收二次项及指数预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RatioIncidence.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
