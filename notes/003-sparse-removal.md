# 宽弧换元与可以删掉的素数对

**第 3 轮，2026-12-14。** 以下为逐个 $n$ 的纸面估计。文末列出已经严格核验的有限引理及条件归约。目标是缩小[原问题](../README.md)的范围，尚未解决剩余的稠密素数对。

## 结论

记 $X=n^{7/16}$， $Y=n^{59/128}$， $B=B_2$。原式中两个标记都大于 $X$，至少一个大于 $Y$。有三类贡献可以单独控制。

| 删去的部分 | 取绝对值后的上界 |
| --- | --- |
| 至少一个标记为高次素数幂，合并整个部分后估计 | $n^{57/64+o(1)}$ |
| 两个标记为同一素数 | $n^{2/3+o(1)}$ |
| 互异素数中，每个较小素数最多配对 $\Delta$ 个较大素数 | $\Delta n^{2/3+o(1)}$ |

最后两行允许逐个素数对取绝对值。特别地，固定 $0 < \delta < 1/3$，令 $D=\lfloor n^{1/3-\delta}\rfloor$。原下界等价于只保留两个标记都是素数且 $|p-q|>D$ 时的下界。这里仍要保留原来的两个门槛和全部宽弧扣除。

## 先合并相同频率

把同一余因子的除数和写成 $C(a)=\sum_{d\mid a,\ d\le U}\mu(d)$。两个负号在原式中相消。定义

```math
S_b(t)=\Lambda(b)\sum_{B < a\le\min(B_3,n/b)} C(a)e^{2\pi i abt},
\qquad S_J=\sum_{b\in J}S_b .
```

只考虑有贡献的标记，故 $b\le n/(B+1)$。下文用到 $\tau(m)\le n^{o(1)}$ 对 $1\le m\le n$ 一致成立。取任意 $\eta>0$。对充分大的素数 $p$，有 $k+1\le 2^k\le p^{\eta k}$。其余有限多个素数各付一个常数，因为 $(k+1)/p^{\eta k}$ 有界。相乘即得约数界，因而 $|C(a)|\le n^{o(1)}$。

每个频率 $m=ab$ 的重数至多为 $\tau(m)$。先对相同频率用柯西，再在单位区间上用正交性，得到

```math
\int_0^1 |S_J(t)|^2\,dt
\le n^{o(1)}\sum_{b\in J}\frac nb.
```

全部标记的右端为 $n^{1+o(1)}$。对高次幂，用 $2\le k\le\log_2 n$。给定 $k$，置 $T=X^{1/k}$，则

```math
\sum_{p^k>X}p^{-k}\le\sum_{m>T}m^{-k}
\le T^{-k}+\frac{T^{1-k}}{k-1}\ll X^{-1/2}.
```

故高次幂部分的平方积分为 $O(n^{1+o(1)}X^{-1/2})$。把中间标记 $(X,Y]$ 的和记为 $S_M$，大标记 $(Y,\infty)$ 的和记为 $S_L$。原积分内的乘积是 $S_L^2+2S_MS_L$，另乘模长为一的相位。将每个和拆成素数与高次幂两部分。凡带高次幂的一项，都可在宽弧外用积分柯西，得到 $n^{1+o(1)}X^{-1/4}=n^{57/64+o(1)}$。

## 单个素数在宽弧上有多少能量

对素数 $p>X$，写 $S_p(t)=G_p(pt)$，其中 $G_p$ 的周期为一。要证

```math
\int_{[0,1]\cap W_n}|S_p(t)|^2\,dt
\ll n^{o(1)}\frac{HB}{p}. \qquad (1)
```

先用各条弧上的非负积分之和控制并集积分，允许端点弧延伸到实线上。对分母 $r\le B$、既约分子 $c$ 的一条弧，换元 $v=pt$ 后积分变为

```math
\frac1p\int_{|v-pc/r|\le Z/r}|G_p(v)|^2\,dv,
\qquad Z=pH/n .
```

按周期折回 $[0,1)$，中心变为 $(pc+jr)/r$，其中 $j$ 遍历所有整数。因为 $p>B$ 是素数，乘 $p$ 置换模 $r$ 的既约剩余类。每个既约分数 $m/r$ 恰好出现一次，只有 $r=1$ 时两个原端点给出两次。即使一条放大后的弧跨过多个周期，这个计数依然成立。因此只需对任意实数 $v$ 控制

```math
M(v)=\#\left\{(m,r)\in\mathbb Z\times\mathbb N:
1\le r\le B,\ (m,r)=1,\ |v-m/r|\le Z/r\right\}.
```

对 $Q/2 < r\le Q$，所有命中中心都在长 $4Z/Q$ 的区间内。不同中心之差的绝对值至少为 $1/Q^2$，因为交叉相乘后分子为非零整数。因此该组至多有 $1+\lfloor 4ZQ\rfloor$ 个中心。取 $Q=B,B/2,B/4,\ldots$ 求和有

```math
M(v)\ll \log(2B)+ZB\ll ZB.
```

最后一步用了 $p>X$，从而 $ZB=pHB/n$ 至少有 $n^{5/48}$ 的量级。单位区间上的正交性给出 $\int_0^1 |G_p|^2\le n^{o(1)}n/p$。乘上 $2\sup_v M(v)/p$ 即得 (1)。

## 稀疏配对与相等素数

取一对 $p\le q$。宽弧上对乘积使用 (1) 与积分柯西，其绝对积分至多为

```math
n^{o(1)}\frac{HB}{\sqrt{pq}}\le n^{o(1)}\frac{HB}{p}.
```

每个较小素数至多配对 $\Delta$ 个较大素数。只对较小端求调和和，就得到 $\Delta n^{2/3+o(1)}$，两种次序至多多出因子二。相等素数的宽弧估计同理，取 $\Delta=1$。

再看全圆。互异素数的方程 $pa+qb=n$ 使 $a$ 落在唯一的模 $q$ 剩余类里，所以每对至多有 $1+n/(pq)$ 个解。记满足配对限制且 $p < q$ 的集合为 $E$。由于 $p\le n/(B+1)$ 且 $q>Y$，可得

```math
\sum_{(p,q)\in E}\left(1+\frac n{pq}\right)
\le \frac{\Delta n}{B+1}+\frac{\Delta n}{Y}\sum_{p\le n}\frac1p
\ll \Delta n^{2/3}.
```

每个解的权至多为 $n^{o(1)}$。若两个标记相等，则全圆只在 $p\mid n$ 时有贡献，解数至多为 $n/p$，所以总贡献至多为 $n^{1+o(1)}/Y$。最后用全圆减去宽弧，两项都满足所需估计。

## 核验范围与剩余问题

[ArcPacking.lean](../lean/ArcPacking.lean) 中 `B33.scaled_packing`、`B33.fraction_gap`、`B33.band_count` 证明实数点集计数、整数行列式间距和单个分母区间的重数界。`B33.sum_sparse` 证明按较小端的配对数合并复数上界。

[Transfer.lean](../lean/Transfer.lean) 中 `B33.transfer` 与 `B33.split_rows` 证明条件归约。对任意有限双和，若删去部分的实部为 $o(n)$，则保留部分与原和的逐偶数单边下界等价。已在本地用原式的求和范围、权和积分检验这一实例。上述解析估计仍是纸面证明，Lean 实例仍以删去部分为小量作假设。

在[第 1 轮的环境](001-signed-overlap.md)分别执行以下命令。六条定理都只使用 `propext`、`Classical.choice`、`Quot.sound`。

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ArcPacking.lean
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/Transfer.lean
```

稠密部分每个素数可能配对远多于 $n^{1/3}$ 个素数。单包宽弧能量无法直接控制这些配对的总和。下一步要保留宽弧主项的符号，检验能否把一段稠密素数对化为全圆格点和。
