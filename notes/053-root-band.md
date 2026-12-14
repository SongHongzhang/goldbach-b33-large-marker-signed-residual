# 消去跨过平方根的整段右标记

**第 53 轮，2026-12-14。** [上一轮](052-log-window.md)把双线性估计推进到平方根附近，但越过平方根后还有一段短因子用不上这个估计。下面把这一段写回同一个截断莫比乌斯和，再从相反方向截断。由此可以消去横跨平方根的一个区间，较大标记仍可取到原题上端。

## 逐行估计

记 $L=\log(2n)$， $X=n^{7/16}$， $B=\lfloor n^{1/3}\rfloor$， $U=\lfloor n^{1/16}\rfloor$。对实数 $T$ 记

```math
C_T(a)=\sum_{d\mid a,\ d\le T}\mu(d),\qquad
Z_{pq}=(\log p)(\log q)\sum_{\substack{pa+qv=n\\ a,v>B}} C_U(a)C_U(v).
```

取任意固定 $0 < \delta < 0.0075$，令

```math
J=\left[\sqrt n\exp(-L^\delta),\ \sqrt n\exp(L^\delta)\right].
```

逐个充分大的整数 $n$，对素数 $p,q$ 有纸面估计

```math
\sum_{p>X}\max_I\left|\sum_{q\in I\cap J} Z_{pq}\right|
\ll_\delta n L^{2\delta-0.015}(\log L)^{O(1)}=o(n).
\qquad (1)
```

内层取任意区间，可以随 $p$ 变化。特别地可同时要求 $p>q$ 和 $pq>n/L^{51}$。结合[第 44 轮](044-mixed-diagonal.md)，原题按对称性只需考虑 $p>q>X,\ pq>n/L^{51}$ 中 $q$ 位于 $J$ 两侧的部分。低侧可以使用[第 51 轮](051-rough-count.md)的有界左权，因为 $L^\delta$ 最终超过任何固定倍数的 $\log L$。高侧的两个标记都超过平方根。两侧尚需合计得到单边下界。

## 从左商中选前缀

取

```math
Y=n^{0.043},\qquad V=U\exp(3L^\delta),\qquad Z=n^{0.109}.
```

充分大时 $U < V < Y^2$， $VY < Z$。取第 52 轮的 $Q_\star=\sup J$，有 $Q_\star\le n^{0.5005}$，对每个预先固定的 $K$ 也有 $Q_\star^2 U L^K/n < V$。故 $V < t\le Z$ 内的分离双线性权可用该轮式 (1)。像[第 47 轮](047-row-intervals.md)那样，先固定各 $I_p$ 和模长至多一的行权，最后选最大区间和相位。只在双线性估计中用几何和分离 $q\in I_p$，在后面的绝对值估计中直接放宽区间。

令 $a=D b$，其中 $D$ 收集 $a$ 中全部不超过 $Y$ 的素因子，计入重数。以 $P^+,P^-$ 分别表示最大与最小素因子，约定 $P^+(1)=1,\ P^-(1)=n+1$。

**当 $D>V$。** 把 $D$ 的素因子升序排列，取刚好超过 $V$ 的最短前缀乘积 $t$。写 $a=tk$，则

```math
V < t\le VY,\quad t/P^+(t)\le V,\quad
P^+(t)\le Y,\quad P^+(t)\le P^-(k).
```

这些条件反过来唯一恢复前缀，包括切在同一素数的重复出现之间的情况。展开 $C_U(a)$，把每个平方自由的除数写为 $d_1d_2$，其中 $d_1\mid t$， $d_2\mid k$， $P^-(d_2)>P^+(t)$。若切口素数在两边都有，则只归前面。每个非零权恰计一次，权为 $\mu(d_1)\mu(d_2)$。

以 $m=pk$ 为长变量。跨两侧的条件 $P^+(t)\le P^-(k)$， $P^+(t) < P^-(d_2)$， $d_1d_2\le U$ 和 $tk>B$ 分别是整数区间限制。依[第 17 轮](017-right-cancellation.md)分离，合并前对每个表示保留相应相位。给定 $t,m$ 后两侧表示数分别受 $\tau(t),\tau(m)^2$ 控制。因此这一整块的带符号和为 $O_A(nL^{-A})$， $A>0$ 可任取。

**当 $D\le V$。** 因 $Y^2>U$，平方自由的短除数至多取 $b$ 中一个素因子，故

```math
C_U(a)=C_U(D)-
\sum_{\substack{r\mid b,\ Y < r\le U\\r\ {\rm prime}}} C_{U/r}(D).
\qquad (2)
```

对 $Dr>V$ 的每个加数，取 $D$ 的最短前缀 $H$ 使 $rH>V$，置 $t=rH,\ k=a/t$。因 $r\le U < V$，前缀非空，仍有 $V < t\le VY$。从 $t$ 恢复唯一的大于 $Y$ 的素因子 $r$，要求它只出现一次。由 $k$ 恢复其中全部不超过 $Y$ 的素因子之积 $D'$。要求 $HD'\le V$， $P^+(H)\le P^-(k)$， $t/P^+(H)\le V$。这便恢复 $D=HD'$ 和所选的 $r$。若 $r\mid k$，所选的素数值仍只计一次。对 $C_{U/r}(D)$，照上面分成 $d_1\mid H$， $d_2\mid D'$， $P^-(d_2)>P^+(H)$， $rd_1d_2\le U$。新限制仍能逐个分离，故这些加数合计也是 $O_A(nL^{-A})$。

## 留下的权仍是同一个截断和

当 $D=1$，剩下的权是 $1$ 减去 $b$ 中不超过 $U$ 的不同素因子数，因 $P^-(b)>Y$ 而一致有界。此时 $pa$ 的每个素因子均大于 $Y$。

当 $D>1$， $C_U(D)$ 仅在 $U < D\le V$ 时可能非零。这时取 $E=D$。式 (2) 余下的加数仅在 $U < Dr\le V$ 时可能非零。这时 $D\le V/Y < U$， $C_U(D)=0$，所以取 $E=Dr$ 就有

```math
-C_{U/r}(D)=C_U(Dr).
```

因此每项均有 $E\mid pa$， $U < E\le V$， $pa/E$ 的每个素因子均大于 $Y$，权为 $C_U(E)$。给定 $pa$，至多有两个可能的 $p>X$，而给定 $p,a,E$，上述来源至多一个。这里的权没有逐点常数界的要求。

## 短段的移动截点二阶矩

对 $U\le W\le V$，证明

```math
\sum_{W < E\le 2W}|C_U(E)|^2\ll W\log L .
\qquad (3)
```

这里不能把[第 29 轮](029-narrow-band.md)二阶矩的 $O(U^2)$ 余项直接用于长度 $W$。写 $E=K R$， $R=\mathrm{rad}(E)$ 是不同素因子之积。则 $\mathrm{rad}(K)\mid R$，且 $C_U(E)=C_U(R)$。因

```math
\sum_{K\ge1}\frac{K^{1/2}}{K\mathrm{rad}(K)}
=\prod_p\left(1+\frac{1}{p(\sqrt p-1)}\right)<\infty ,
```

由 $K\mathrm{rad}(K)\mid E$， $K>L^D$ 的整数 $E$ 至多 $O(WL^{-D/2})$ 个。由 $|C_U(E)|\le\tau(E)$、柯西和四阶约数矩，取固定 $D$ 足够大，此部分至多 $O(W)$。

固定 $K\le L^D$，令 $M=W/K$。因 $R>1$ 且平方自由，完整除数和为零，补除数给出

```math
C_U(R)=-\mu(R)\sum_{\substack{h\mid R\\ Uh < R}}\mu(h).
\qquad (4)
```

对右边取模平方，去掉 $\mu(R)$，再放宽到 $M < R\le 2M$ 的全部整数。展开后对每对 $h,k$ 计 $[h,k]$ 的倍数，方括号表示最小公倍数。所得平方和等于

```math
\int_M^{2M}\sum_{h,k < x/U}\frac{\mu(h)\mu(k)}{[h,k]}\,dx
+O\big((1+2M/U)^2\big).
```

确实两下限合为 $R>U\max(h,k)$，端点每对仅费常数。对每个 $x$，内和一致有界。它正是第 29 轮二阶矩中的主系数，把截点换成 $\lceil x/U\rceil-1$ 即可。那里的主系数界来自绝对收敛的级数，与截点无关，截点小于一时内和为空。这里 $2M/U\le2\exp(3L^\delta)$，误差为 $n^{o(1)}$，而 $M\ge U/L^D$。故每个 $K$ 至多贡献 $O(W/K)$，相加得到 (3)。

## 右商取倍数时的一阶矩

对 $n^{0.48}\le x\le n^{0.52}$， $s\le n^{0.01}$，有

```math
\sum_{\substack{v\le x\\s\mid v}}|C_U(v)|
\ll \frac{x}{s}\tau(s)^3 L^{-0.015}.
\qquad (5)
```

先说明第 29 轮式 (4) 对 $n^{0.04}\le T\le U$ 和长度 $n^{0.3}\le x'\le n$ 仍有 $\sum_{w\le x'}|C_T(w)|\ll x'L^{-0.015}$。二阶矩的取整误差为 $O(T^2)$，非零支集的证明中只需 $T\exp(-L^{0.03})$ 和 $x'/T$ 均至少为 $n$ 的固定正幂。故同样的两个计数指数和支集节省均成立。

写 $v=sw$。把短除数中整除 $s$ 的素因子提出，再消去互素限制，得到

```math
C_U(sw)=\sum_{h\mid s}\mu(h)
\sum_{\substack{k\mid w\\ k\mid s^\infty}} C_{U/(hk)}(w/k).
```

这里 $k\mid s^\infty$ 表示 $k$ 的所有素因子都整除 $s$。展开右边后，对给定的 $j\mid w$、 $hj\le U$，系数中出现 $\sum_{k\mid j,\ k\mid s^\infty}\mu(j/k)$。在每个整除 $s$ 的素数上，这是完整的局部莫比乌斯和，故仅 $(j,s)=1$ 时留下 $\mu(j)$。

若 $k\le n^{0.01}$，则 $U/(hk)\ge n^{0.04}$， $x/(sk)\ge n^{0.46}$，可以使用上述一阶矩。其合计用

```math
\sum_{k\mid s^\infty}1/k=\prod_{p\mid s}(1-1/p)^{-1}\le\tau(s).
```

若 $k>n^{0.01}$，只用绝对约数和上界 $O(xL/(sk))$。此时 $1/k$ 的和不超过 $n^{-0.005}\prod_{p\mid s}(1-1/\sqrt p)^{-1}\le n^{-0.005}\tau(s)^2$。两部分给出 (5)。

## 筛标记并合计公因子

对 $q\in J$ 分成 $O(L^\delta)$ 个倍比段 $Q/2 < q\le Q$，令 $x=2n/Q$。固定 $v\le x$ 和 $E$，也允许 $E=1$ 以容纳 $D=1$ 的有界权。条件 $E\mid n-qv$ 要求 $s=(v,E)\mid n$，并将 $q$ 限制在模 $E/s$ 的一个剩余类。

取 $y=n^{1/(\log L)^2}$。沿这个剩余类把 $q$ 写成整数参数的一次式。对每个 $\ell\le y$ 且 $\ell\nmid 2nvE$ 的素数， $q$ 和 $(n-qv)/E$ 均不被 $\ell$ 整除。两个斜率模 $\ell$ 可逆，两根不同，因为 $\ell\nmid n$。照第 29 轮式 (3) 筛去这两个类，漏掉整除 $2nvE$ 的素数仍只损失 $O((\log L)^2)$ 的乘数。于是 $q$ 的可选数至多

```math
\ll \frac{Qs}{E L^2}(\log L)^6+n^{o(1)}.
```

这是对放宽后的全部行作一次计数。给定 $q,v$ 后左频率已定，不能再乘一遍 $p$ 的区间长度。乘回两个标记的对数，后一误差合计至多 $x(1+V)n^{o(1)}=o(n^{0.6})$。

写 $\mathcal E=\lbrace 1\rbrace\cup\lbrace E:U < E\le V\rbrace$，第一项给出每段至多

```math
\ll Q(\log L)^6
\sum_{E\in\mathcal E}\frac{|C_U(E)|}{E}
\sum_{s\mid(E,n)}s\sum_{\substack{v\le x\\s\mid v}} |C_U(v)|.
\qquad (6)
```

对 $s>n^{0.01}$ 先固定 $s\mid n$，用 $s\mid E$ 使 $1/E$ 的和至多 $O(L/s)$，对 $v$ 只用项数和逐点约数界。这样的 $s$ 仅有 $n^{o(1)}$ 个，故这部分为 $O(n^{0.99+o(1)})$。其余用 (5)，得到

```math
\ll n L^{-0.015}(\log L)^6
\sum_{E\in\mathcal E}\frac{|C_U(E)|}{E}\tau((E,n))^4 .
```

对任意固定正整数 $j$，

```math
\sum_{E\le 2W}\tau((E,n))^j
\le 2W\sum_{d\mid n}\frac{\tau(d)^j}{d}
\ll_j W(\log L)^{O_j(1)}.
```

最后一步逐素数至多花 $1+O_j(1/p)$，再如第 29 轮分 $p\le L$ 和 $p>L$。在每个 $W < E\le2W$ 中用柯西、上式和 (3)，含 $1/E$ 的和至多为 $(\log L)^{O(1)}$。这样的段有 $O(L^\delta)$ 个。再计入 $q$ 的 $O(L^\delta)$ 段，得到 (1)。这里一共只付两次 $L^\delta$，原因是 (4) 中仍然保留了符号。

## 严格核验范围

[RootBand.lean](../lean/RootBand.lean) 中 `B33.cutoff_rough_product` 核验 (2)， `B33.cutoff_radical` 和 `B33.cutoff_reverse` 核验去重和 (4)， `B33.band_prefix` 核验前缀的长度界， `B33.band_progression` 核验筛法前的整除和剩余类限制。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RootBand.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。逐行估计及解析输入仍属纸面论证。
