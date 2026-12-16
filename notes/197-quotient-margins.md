# 同一右商上的两种分组估计

**第 197 轮，2026-12-16。** 在[第 191 轮](191-moving-layers.md)的完整移动带上，可以把短支移到实际长支的右商。给定光滑部分和粗因子后，仍可保留右长素数或右余因子中的一个。以下误差逐个充分大的偶数成立。

## 求和次序

固定一个右行和一列 $R=P,C$，写 $q=rQ$， $r$ 是长素数， $S=[Q]$， $[x]=\log_n x$。记 $v=n-pVt>0$， $s=s_y(v)\le E$， $P^-(a)>y$， $a\le A$，沿用[第 185 轮](185-upper-layers.md)的参数。令 $f(a,s,W)$ 为任意实权，满足 $|f|\le \tau(s)^B$，其中 $B\ge0$ 固定。特别可用

```math
 w=c_q\mu(a)C_{U/(aW)}(s),\qquad
 C_X(s)=\sum_{g\mid s,\ g\le X}\mu(g)
```

或它的任一符号部分， $c_q$ 在每行内为常数。 $W$ 仍遍历上段素数。取 $i=r$ 或 $i=Q$，在每个 $(W,i,a,s)$ 上记

```math
 D_{W,i,a,s}=\sum (\log p)(\log q)R(p)f(a,s,W)
 \left(\mathbf1_{qa\mid v}-\frac{\mathbf1_{a\mid v}}q\right).
```

内和保留全部位置条件和粗数商，按其余变量合计。对两种 $i$ 分别有

```math
 \boxed{\displaystyle \sum_W\frac1W\sum_{i,a,s}|D_{W,i,a,s}|
 \ll_{K,B} nL^{-K}}\qquad (K>0).
 \qquad (1)
```

这允许在两种分组中的任一种上检验分配。没有把 $r,Q$ 同时固定后再取绝对值。

## 反演只增加一个短模数

固定 $W$，将 $f$ 乘任意 $|z(i,a,s)|\le1$。对每个 $i,a$ 先在 $s>E$ 取零，再用[第 184 轮](184-smooth-projection.md)的除数反演，系数为

```math
 b(i,a,j)=\sum_{s'\mid j}\mu(j/s')z(i,a,s')f(a,s',W)
 \ll \tau(j)^{B+1}.
```

这里 $j$ 光滑，且 $qa$ 与 $j$ 互素，故两份模数成为 $qaj,aj$。若使用 $w$，截点 $agW\le U$ 中的 $g$ 来自 $g\mid s'\mid j$。固定 $W$ 后这些截点全部留在 $b$ 内。固定 $q,a,j$，两份计数连同 $1/q$ 分别至多有常数乘 $n/(qaj)$ 个表示，因每个左加数的表示数有界。于是 $j>E$ 的误差由[第 163 轮](163-smooth-switch.md)的光滑尾控制，为 $nL^{O_B(1)}\exp(-(\log L)^2)$。

令 $b'=aj$，其粗、光滑分解唯一。对充分大 $n$ 有

```math
 [b']\le0.004976,\qquad [qb']\le0.516451.
```

与[第 169 轮](169-same-quotient.md)不同，不能直接用 $[b']\le0.004975$。两种选法都把 $b'$ 全部和 $i$ 放在一起，合并乘积只有约数级表示。固定 $W$ 后，移动带及其余比较只给固定个乘积比较。按[第 161 轮](161-short-modulus.md)在两支同一倍比块使用同一频率，区间端点一致处理。短模数系数由 $\sum_q 1/q\ll1$ 控制到约数级。

## 重展左商

在共同截距的平方中，对 $\nu\le n^{0.001}$ 和任何正整数 $k$ 有

```math
 \frac{\mathbf1_{\nu\mid kqb'}}{kqb'}
 =\frac1q\frac{\mathbf1_{\nu\mid kb'}}{kb'}
```

因为每枚右标记素数都超过 $n^{0.05255}$。故小模密度逐项抵消，大模尾同第 161 轮。含短模的三项每对伸缩素数直接估同余，模数对至多 $n^{0.521427+o(1)}$。

在两份长模上，按[第 156 轮](156-same-difference.md)对同差合计。第二侧内组在 $i=r$ 时取 $Q$，在 $i=Q$ 时取 $Qb'$。另一侧全部留在外组，因此两种权都未跨组。第二外组指数超过 $0.29645$，第一外组超过 $0.507$。同差合并时，第二内组权不看伸缩素数，外组恢复表示只需约数界。移位与模数的大公因子、平滑及对角处理照旧。

写两原模数指数为 $x,y_0$，伸缩素数段指数为 $t_0\le0.0355$，移位指数 $1\le\beta\le1+t_0$， $h=x+y_0+t_0-1$。忽略可任取的小损失，内组指数 $0.1381 < u\le0.215526$。三项含同差代价为

```math
\begin{aligned}
 h-u+t_0&\le-0.034198,\\    2h-y_0&\le-0.379647,\\    \frac{\max(x,y_0)+y_0}2+1.5u-1+\frac{7\beta}{128}
 +\frac{(\beta/2-2u)_+}{4}+\frac{7(1+t_0-\beta)}{64}+t_0
 &\le-0.04645 .
\end{aligned}
```

所以可用[第 155 轮](155-rough-left.md)将粗数商换成 $C_T(t)$。此处 $V\le U/T$，没有新的上端项。

## 最后一次分组

写 $t=dk$， $d\le T$， $D=[dV]$。再消去小模密度，含短模的模数对至多 $n^{0.645976+o(1)}$。余下两模数指数 $x=[pdV]\le0.641$， $y_0=[qb']\le0.516451$，有 $0.507 < y_0 < x$。记 $c=0$ 或 $[b']$，对应 $i=r$ 或 $Q$。取内组总指数

```math
 u=\begin{cases} S+D+c,&S\in X,\\ S+c,&S\in Y.\end{cases}
```

由 $0.0582357 < D\le0.0625$ 有 $0.1963357 < u < 0.215526$， $x+y_0-1+0.038 < u$， $3u+x+y_0-1 < 0.804029$。两侧仍独立，故[第 114 轮](114-retained-root.md)给幂次节省。取 $z$ 为各格误差符号，再用 $\sum_W1/W\ll1$ 得 (1)。

## 高阶只取单素数

在 $k=\omega(s)\ge3$ 处取[第 193 轮](193-section-decay.md)的 $z=0$。由 (1)，这部分对 $S_1$ 的贡献可写成

```math
 -\sum_{\substack{pVt+qah=n\\s=s_y(h)\le E,\ \omega(s)\ge3}}
 (\log p)(\log q)P(p)
 \sum_W w\left(\mathbf1_{W\mid h}-\frac1W\right)+o(n).
```

$W$ 仍须和外参数一起通过完整移动带。因 $qa$ 粗， $s_y(h)=s_y(v)$，即使 $W\mid q$ 也可约去 $qa$。不加其它权时，倒数项按第 191 轮是 $o(n)$。但 (1) 只转移基准，不能把真实的 $W$ 整除条件也换成倒数。下一步利用左商中的一枚独立素因子，检验仅用单素数时，合并同一加数后两个符号是否仍然都很大。低三层、 $S_0$ 和其它区域仍保留。

## 核验范围

[QuotientMargins.lean](../lean/QuotientMargins.lean) 核验实际模数长度、同差三项、两次分组、商上整除、居中与取符号。按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/QuotientMargins.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化，完整冻结命题未证。
