# 最短的标记因子消去一整条交叉项

**第 73 轮，2026-12-14。** [第 20 轮](020-balanced-range.md)把较小标记在 $n^{7/16}$ 与 $n^{0.438}$ 之间的高端交叉项化成三个长标记因子和一个自由商。把最短的标记因子放入[第 71 轮](071-paired-factors.md)的左内组，可以同时控制碰撞和谱指数。以下结论沿用这两轮的纸面估计。

## 结论

用[第 16 轮](016-split-marker.md)的 $B,U,X,L$ 及标记函数 $P_I$。对任意两个区间

```math
I\subseteq (X,n/(B+1)],\qquad I'\subseteq(X,n^{0.438}],
```

逐个充分大的整数 $n$，对任意固定 $A>0$ 有

```math
\left|\sum_{m=1}^{n-1}P_I(m)P_{I'}(n-m)\right|
\ll_A n L^{-A}.
\qquad (1)
```

第一段不再限制上端为 $n^{0.58}$。取第 16 轮的 $R,S,T$，该轮式 (2) 中的 $R\ast T$ 因此消去，冻结题在纸面上只需证明

```math
\big((S+T)\ast(S+T)\big)(n)\ge-o(n)
```

对所有充分大的偶数成立。两侧现在都可要求标记超过 $n^{0.438}$。这是区间总和的结论，未在 (1) 中对每个 $p$ 独立选择 $I'$。

## 一个只依赖外变量的截点

由第 16 轮只须处理 $I\subseteq(n^{0.58},n/(B+1)]$。用第 20 轮式 (1)，写

```math
p=y_0x_1x_2x_3,\qquad M=pd,\qquad m=Mk .
```

标记 $p$ 已可为合数，左权为 $\mu(d)\mu_3(y_0)(\log p)/3$。条件为 $dy_0 < n^{0.0005}$， $p\in I$， $p>n^{0.59}$， $n^{0.99999} < m < n$，以及每个 $kx_i>n^{0.559}$。其余长度约束都由这些条件推出。确实，设 $a=\log_n k,\ b_i=\log_n x_i$，则 $a+\sum b_i\le1$。三条 $a+b_i>0.559$ 相加得到 $a>0.3385$，而 $p>n^{0.59}$ 给出 $a < 0.41$。于是 $dk>B$， $b_i>0.149$。任意两项之和小于 $0.441$，再得 $b_i < 0.292$。

按原顺序取第一个最小的 $x_i$，记为 $w$，取 $x=M/w$。左内变量为 $w$，左外变量为 $x$。三个下界恰好等价于

```math
kw>n^{0.559}
\quad\Longleftrightarrow\quad
\frac{Mk}{n}>\frac{x n^{0.559}}n .
```

因此 $Mk/n$ 的区间为 $(\max(n^{-0.00001},x n^{-0.441}),1)$，空区间直接跳过。特别地，端点与 $w$ 无关。

## 留下自由商再平滑

在 $P_{I'}$ 中放宽右商下截点，代价至多 $n^{0.438+1/3+o(1)}$。写右模数为 $qj$，其中 $q$ 为素数， $j\le U$。固定左表示，把上节区间与 $[2n^{-\eta},1-2n^{-\eta}]$ 相交，再同宽 $n^{-\eta}$ 的光滑概率核卷积，记为 $\psi_x$。每个左表示至多影响 $O(1+n^{1-\eta}/M)$ 个商。因 $M < n^{0.6615}$，表示数及右侧权为约数级，总代价省固定幂次。

对 $Mk+qjl=n$ 按 $\psi_x(Mk/n)$ 计数，减去下式，其中 $g=(M,qj)$，

```math
\mathbf1_{g\mid n}\frac{ng}{Mqj}\int_0^1\psi_x .
\qquad (2)
```

按[第 69 轮](069-twin-marker.md)的两侧固定参数估计，在计数及密度中删去大公因子，之后可补回。对完整密度，只需保留 $(M,n)\le n^\eta$。若 $q\mid M$，则 $g\mid n$ 不可能。其余有 $g=(M,j)$。左区间与 $j$ 无关，故按[第 65 轮](065-row-spectrum.md)末段，密度的右除数和等于

```math
\sum_{s\mid(M,n)}\mu(s)
\sum_{\substack{v\le U/s\\(v,M)=1}}\frac{\mu(v)}v .
```

内和有任意对数节省，外部调和和及约数矩只损失固定次对数。

为对计数减 (2) 使用第 71 轮，按[第 60 轮](060-swap-means.md)分离 $w$ 的最小性、 $p$ 的区间及乘积限制，保留指定的平局顺序。 $\log p$ 可拆成单因子对数。仅 $x$ 的表示内有 $d,y_0$ 和另两个长因子。对商泊松以后，将卷积中的指示函数积分放到平方外。固定积分点时，区间指示只在 $x$ 的权中，故在柯西后可以放宽；分配公因子后用未除去公因子的原外变量恢复端点。其余光滑因子及导数与第 71 轮一致。这样无需对随 $x$ 变化的端点求导。

## 三个指数

取右内组为 $1$，右外组为 $qj$。设

```math
\beta=\log_n M,\qquad \gamma=\log_n(qj),\qquad
u=\min_i b_i,\qquad h=\beta+\gamma-1 .
```

有 $\beta\le1-a,\ \gamma\le0.5005,\ 3u\le1-a$，故 $u < 0.2205$。第 71 轮的通用估计在这里直接重新代入三项指数。碰撞、零频、非零频依次满足

```math
\begin{aligned}
h-u&\le\gamma-a-u < -0.0585,\\ 2h-\gamma&\le\gamma-2a < -0.176,\\ \frac{\max(\beta,\gamma)+\gamma}2+u-0.8203125
& < -0.0188.
\end{aligned}
```

虽然左模数上端超过第 71 轮式 (2) 的统一范围，该证明在合计公因子前只用了 $H/(AB)$ 的幂次节省，其他两项已经在此逐一重算。右内组是单位时，右侧两份内变量的公因子为一，谱估计取 $s=1$，仍保留左最小公倍数对应的平方根。合计所有相交倍比段即得 (1)。

## 核验范围

[ShortestFactor.lean](../lean/ShortestFactor.lean) 中 `B33.redundant_ends` 核验冗余截点，`B33.shortest_cut` 核验端点换算，`B33.shortest_budget` 和 `B33.left_factor_form` 核验最长允许模数与实际模数下的三项指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ShortestFactor.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。第 20 轮的模平均、第 71 轮的谱估计和本轮的解析推导尚未形式化。剩余标记区的单边下界仍未证。
