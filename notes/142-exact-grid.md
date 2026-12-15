# 在同一网格上同时分离所有精确分母

**第 142 轮，2026-12-16。** 沿用[上一轮](141-period-reflection.md)的两份右权和实际对角 $D$。在 $n\le N\le n^{C_0}$ 的任意整数网格上，令

```math
S_i(\theta)=\sum_{1\le m < n} B_i(m)e(m\theta),\qquad e(t)=\exp(2\pi\mathrm i t).
```

对 $M\mid N$，用星号表示约化剩余类，含 $M=1$ 的零类。定义

```math
E_M^\pm(h)=\frac1N\sum_{a\bmod M}^{*}
 e(-ah/M) S_1(a/M)S_2(\pm a/M).
```

以下是纸面估计， $J>0,C_0\ge1$ 固定。写 $c_M$ 为 Ramanujan 和，则

```math
\boxed{\displaystyle
\sum_{M\mid N}\max_{h\bmod M}
\left(|E_M^+(h)|+
\left|E_M^-(h)-\frac{c_M(h)}{N}D\right|\right)
\ll_J nL^{-J}.}
\qquad (1)
```

特别地，取 $h=0$ 时每个分母的主项系数为 $\varphi(M)/N$。分母个数不必受固定次对数控制。

## 先隔开有幂次节省的误差

设 $R=n^{10^{-8}}$，沿用上一轮的 $A_i,w_\pm,C_\pm$。将下式定义在所有整数上，含零点，

```math
T_\pm(z)=w_\pm(z)\sum_{r\le R}A_1(r)A_2(r)c_r(z).
```

由上一轮式 (2) 和大模尾界，对每个 $z\ne0$ 一致有 $C_\pm(z)-T_\pm(z)\ll n^{1-\delta}$，可缩小固定 $\delta>0$。展开 $E_M^\pm(h)$ 即对 $C_\pm(z)$ 施加核 $c_M(z-h)/N$。用 $|c_M(v)|\le\sum_{d\mid M,\ d\mid v}d$，有

```math
\sum_{|z|\le2n}|c_M(z-h)|\le\sum_{d\mid M}d(1+4n/d)\le5N\tau(M).
```

此界包括 $z=h$。所以非零点的误差在合计分母后仍省幂次。差的真实零点为 $C_-(0)=D$，和在零点无解。另须扣回 $T_-(0)$。由上一轮式 (3) 有

```math
|T_-(0)|\le n\sum_{r\le R}\varphi(r)|A_1(r)A_2(r)|\ll_J n L^{-J}.
\qquad (2)
```

这里用 $\sum_{r\le R}\varphi(r)/r^2\ll L$ 并预留对数。由 $\sum_{M\mid N}\varphi(M)=N$ 可知扣回后的总误差仍满足 (1)。

## 小模层共用一次正交

若对 $T_\pm$ 也用前面的核绝对和，就会在仅有对数节省时引入 $\sum_{M\mid N}\tau(M)$。改为先展开 $c_r(z)$。每个约化相位 $\xi=b/r$ 对应 $w_\pm(z)e(\xi z)$。写 $F(t)=\sum_{1\le m < n}e(mt)$。对这一相位，分母 $M$ 的贡献在取绝对值后至多

```math
\frac1N\sum_{a\bmod M}^*|F(a/M+\xi)|^2 .
```

这是因为和的变换给出复平方，差的变换给出模方，平移只带模一系数。合并所有分母，右边恰为

```math
\frac1N\sum_{0\le k < N}|F(k/N+\xi)|^2=n-1.
```

最后一步只用窗口长度小于 $N$。这也是先用真实整数窗并补上人工零差的原因。乘回系数后用 (2) 中的绝对和得到 (1)。

这个证明还允许两份序列分别截在 $[1,n)$ 内的任意整数区间。上一轮两个开窗再与给定区间及另一侧的平移或反射相交，仍是区间。正交处改用两个窗口变换的柯西不等式，上界仍是 $n-1$。 $D$ 只计交集。

式 (1) 保留同一分母内的带符号合计。若要求任意逐频率乘子，第一步对幂次误差所用的核界就没有保证。

## 核验范围

[ExactGrid.lean](../lean/ExactGrid.lean) 核验分组取范数、复乘积与相位合计、回扣恒等式、同余间距和核的长度预算。

按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ExactGrid.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化，完整冻结命题未证。
