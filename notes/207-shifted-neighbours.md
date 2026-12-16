# 保留两个左商的相位估计近邻对和

**第 207 轮，2026-12-16。** [第 204 轮](204-merged-frequencies.md)直接计数时，除了等频项还要付出区间长度乘模数上限的平方。保留实际移位相位后，这项可以消掉。两个左商允许不同，甚至每对模数可以各选自己的差值区间。

## 逐对取绝对值的位置

写 $L=\log(2n)$， $B=n^{0.573976}$。固定正整数 $Z\le n^{0.641}$，满足 $\tau(Z)\ll1$、 $Z\nmid n$。固定任意整数 $|t|,|u|\le n$。对 $b,c\le B$， $(bc,Z)=1$，令

```math
 P_{bc}(J)=\frac1{bc}
 \sum_{\substack{k\bmod b,\ l\bmod c\\ Z(k/b-l/c)\in J}}^{*}
 \mathrm e\left((Zt-n)k/b-(Zu-n)l/c\right).
```

$J$ 为圆上的区间，端点可开可闭。星号可表示两边均限单位类，也可只限一边或均不限。对任意固定 $C>0$ 有

```math
 \boxed{\displaystyle
 \sum_{b,c\le B,\ (bc,Z)=1}\tau(b)^C\tau(c)^C
 \sup_{|J|\le n^{-0.2}}|P_{bc}(J)|\ll_C L^{O_C(1)} .}
 \qquad (1)
```

这包括左商段自然尺度 $1/(\eta T)$。绝对值在对分子求和之后、合计两分母之前。由分部求和，也允许在每段内乘上关于频率差的有界变差权，右端乘以统一的上确界与变差之和。

在[上一轮](206-upper-denominator.md)中 $Z=pV$，其素因子均为固定正幂以上。若 $Z\mid n$，回到完整 Ramanujan 和，按该轮 $\sum_{b\le n}(b,v)/b$ 的上界处理。此时 $Z$ 至多有 $\tau(n)$ 种，每种至多 $n/Z$ 个 $t$， $Z>n^{0.627}$，故可在删频前略去。以下只讨论 $Z\nmid n$。

## 完整网格上的相位

先不限单位类。写 $g=(b,c)$， $D=bc/g$。差映射的核是同时把 $k/b,l/c$ 增加 $i/g$ 的 $g$ 种平移。相位因子乘 $\mathrm e(Z(t-u)i/g)$。若 $g\nmid t-u$，每个纤维和都是零。其余情形有唯一模 $D$ 的解

```math
 Z(t+v)\equiv n\pmod b,\qquad Z(u+v)\equiv n\pmod c .
```

取 $-D/2 < v\le D/2$。两项的相位合为 $-vZ(k/b-l/c)$，故

```math
 P_{bc}(J)=\frac1D\sum_{j/D\in J}\mathrm e(-vj/D),\qquad
 |P_{bc}(J)|\ll\min\left(|J|+\frac1D,\frac1{1+|v|}\right).
 \qquad (2)
```

求和在模 $D$ 的完整网格上，第二界由几何级数得到。与只使用 $|J|+1/D$ 相比，关键在于 $v$ 的取值受两个约数条件同时控制。

## 短段上的约数矩

记 $N_t(v)=n-Z(t+v)$。由 $Z\nmid n$ 知它从不为零。对 $n^{0.1}\le H\le B^2$ 和任意固定 $A>0$ 有

```math
 \sum_{|v|\le 2H}\tau(|N_t(v)|)^A\ll_A H L^{O_A(1)}.
 \qquad (3)
```

给出初等证明。对 $1\le m\le n^2$，先剥去所有大于 $n^{0.025}$ 的素因子，按重数最多八十枚。其余素因子按重数逐个相乘，一旦乘积超过 $n^{0.025}$ 就另起一组。每组至多 $n^{0.05}$，至多八十一组，空时补一。用约数函数的次乘性，取约数数目最多的一组，得

```math
 \tau(m)^A\ll_A\sum_{\substack{d\mid m\\d\le n^{0.05}}}\tau(d)^{81A}.
```

这里 $|N_t(v)|\le n^2$ 对充分大的 $n$ 成立。每个 $d$ 所给的同余至多有 $1+4H(d,Z)/d$ 个解。以 $\sum_{a\mid d,\ a\mid Z}a$ 放大 $(d,Z)$，写 $d=aj$，再用 $\tau(aj)\le\tau(a)\tau(j)$ 及 $\tau(Z)\ll1$，只余 $\sum_{j\le n}\tau(j)^{81A}/j$。固定次约数矩给出 (3)。

## 先按代表元合计

$1/D$ 在所有 $b,c$ 上带权只花对数幂，由第 204 轮等频估计。对 $|v| < n^{0.1}$ 用 (2) 的第一界。固定 $v$ 后必须有

```math
 b\mid |N_t(v)|,\qquad c\mid |N_u(v)|.
```

故这部分除了已计的 $1/D$，只花 $n^{0.1-0.2+o(1)}$。对 $H\le |v| < 2H$， $H\ge n^{0.1}$，用第二界，按所有可能的约数放大，得到

```math
 \frac1H\sum_{|v|\le2H}\tau(|N_t(v)|)^{C+1}\tau(|N_u(v)|)^{C+1}
 \ll_C L^{O_C(1)}
```

由柯西及 (3) 即得。合计倍比段完成全网格估计。

最后对单位条件作莫比乌斯反演。完整模数 $b$ 缩为 $d\mid b$ 时，有额外系数 $\mu(b/d)d/b$，而圆上的频率和相位不变。即使原来的区间依赖 $b,c$，在缩短网格上仍可用上确界。合计原模数时

```math
 \sum_{d\mid b,\ b\le B}\tau(b)^C d/b\ll \tau(d)^C L^{O_C(1)} .
```

另一侧同理，证明 (1)。

## 与左商和的距离

(1) 对任意两个固定的左商都成立。但把两份左商权逐项放回，先对 $t,u$ 取绝对值，仍会花两份质量。下一步改在一个模数上对整个左商段作傅里叶变换，再用同样的代表元求和，检验可否对每个模数删除任意选取的短弧。仍只涉及 $S_1$，未给 $S_0$ 和其它区域的合计。

## 核验范围

[ShiftedNeighbours.lean](../lean/ShiftedNeighbours.lean) 核验同余相容条件、两相位合并、几何级数与模长、非零条件、缩短网格和平均中的代数。

按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ShiftedNeighbours.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化，完整冻结命题未证。
