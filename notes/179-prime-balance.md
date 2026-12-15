# 每个短因子上的两段素数精确抵消

**第 179 轮，2026-12-16。** [上一轮](178-ratio-interval.md)借助短因子的莫比乌斯和消去短支。本轮把这个消去提前到固定短因子之后。这样可以先按符号选择左列，最终仅在一处改变符号。以下为纸面推导。

## 两段都计素数

采用[第 160 轮](160-switch-left.md)的四个右行、系数 $c_q$ 和非负左列 $P,C$。写 $[x]=\log_n x$， $L=\log(2n)$， $U=\lfloor n^{1/16}\rfloor$， $T=\exp((\log L)^2)$。记

```math
A=0.05255,\quad D=0.057525,\quad \delta=1/16-D=0.004975.
```

固定 $b\le n^\delta$，写 $H_b=1/16-[b]$。取两组素数及其倒数和

```math
\begin{aligned}
I_b&=\{W:D < [W]\le H_b\},& u_b&=\sum_{W\in I_b}1/W,\\  J&=\{W:A < [W]\le D\},& v&=\sum_{W\in J}1/W,\qquad \theta_b=u_b/v .
\end{aligned}
```

对正整数 $h$ 写 $\nu_I(h)=\sum_{W\in I}\mathbf1_{W\mid h}$。令 $\sigma=c_q\mu(b)$， $F_\sigma(p)$ 在 $\sigma\ge0$ 时取 $C(p)$，否则取 $P(p)$。则较远区的修正项满足

```math
\boxed{\displaystyle
S_1=\sum_{pVt+qbh=n}(\log p)(\log q)|\sigma|F_\sigma(p)
\big(\nu_{I_b}(h)-\theta_b\nu_J(h)\big)+o(n).}
\qquad (1)
```

求和取正整数解， $(p,q)\in\Omega$ 及原标记构型见[第 130 轮](130-second-gap.md)和[第 148 轮](148-marker-weights.md)。取素数 $n^{0.0582357} < V\le U/T$， $P^-(t)>n^{0.0355}$，允许 $t=1$。无联合带限制。 $S_0$ 及其它区域不变。

由[第 9 轮式 (7)](009-balanced-cutoff.md)分部求和，对所有这样的 $b$ 一致有

```math
\theta_b=\frac{\log(H_b/D)}{\log(D/A)}+O_K(L^{-K}),\qquad K>0 .
```

因为 $D^2>A/16$，上段倒数和的最大主项严格小于下段主项，所以充分大时 $v>0$ 且 $0\le\theta_b < 1$。上段为空时直接取零。用实际比值的好处是无须在短区间内使用相对误差。

## 先撤掉联合带

从[第 161 轮式 (1)](161-short-modulus.md)开始。那里的左列已经按 $\sigma$ 选择，保留的是[第 159 轮](159-projected-bands.md)含 $B=[b]$ 的带。记 $d=1/16-[V], e=1/16-[W], M=\max(d,e), G=1.0855-[pq]$。由该轮式 (2)

```math
6e\le3M+4d+3e+4G < 0.02985,\qquad 7d < 0.02985.
```

因此 $B\le e < \delta$， $W\in I_b$，且 $[V]>0.0582357$。反过来，两组均有 $bW\le U$，因为 $D+\delta=1/16$。下段全部在原带外。

在两组上都先用长短差，分别乘 $1,-\theta_b$。说明补入的差为 $o(n)$。按右行和 $\mu(b)$ 的符号拆开，系数在 $b$ 上有界。按[上一轮的补带证明](178-ratio-interval.md)，两支用共同频率重展左商。小模投影的消去逐项成立，混合模数长度只减小，两个长模数仍取 $RbW$ 或 $R$ 为内组，其中 $q=rR$。这些步骤允许只依赖于 $b$ 的任意有界权。恢复两个无权商后，在计数减密度中使用原子积窗口。

这里要保留实际的 $B$。写 $a\le T$ 为左侧重展因子， $a_0=[a]\le0.000015$， $z=G+d+e-a_0-B$， $S=[R]$。若完整除数的窗口未命中，第 159 轮的下一窗口是 $[0.21055-z,0.263105+z/3]$。两带的较小子积指数至多 $0.21554$，较大者超过 $0.2432$。若仍不命中，则小者在下端以下，大者在上端以上。前者消去 $a_0+B$，后者只用 $a_0/3\le0.000005$，两者合起来正好给出原带的必要条件，参数仍为 $G+d+e-B$。故补集均有可用子积。所有新增比较均不看自由商，允许逆向恢复粗数左商。

## 短支没有端点误差

撤带后固定 $p,V,t,q,b$，记 $m=pVt$。除去共同系数，短支为

```math
\frac{\mathbf1_{b\mid n-m}}q\left(u_b-\frac{u_b}{v}v\right)=0 .
```

在固定 $n$ 的有限和里，若上段多收一枚素数 $W$，倒数和与下段系数分别增加 $1/W$ 和 $1/(Wv)$，两处变化恰好抵消。因而这里不需要在左长素数上作模平均，也不要求按 $b$ 抵消。长支取 $h=(n-m)/(qb)$ 就得到 (1)。

这项精确等式只对补带后的短支成立。对实际计数，跨过同一个素数时括号的变化是 $\mathbf1_{W\mid h}-\nu_J(h)/(Wv)$，仍可正可负。直接删掉负段不能给出下界。下一步先合并右商的光滑除数，再比较两段的非负质量。

## 核验范围

[PrimeBalance.lean](../lean/PrimeBalance.lean) 核验原带覆盖、下段上端、对数间距、比值范围、有限倒数和、换列、消项与单点跳变。按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/PrimeBalance.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化，完整冻结命题未证。
