# 用互补除数反复指定短商的符号

**第 32 轮，2026-12-14。** [上轮的比较项](031-local-model.md)在两个商都大于一时带符号求和为小量。这里构造两族短商，说明比较项的正部和负部各自都能比目标尺度大一个固定的对数幂。构造只依赖于 $N$，对整个 $N\le n\le 2N$ 同时有效。

## 结论

令 $V=N^{1/16}$， $L=\log N$， $U=\lfloor n^{1/16}\rfloor$，写

```math
C_x(a)=\sum_{d\mid a,\ d\le x}\mu(d).
```

存在绝对常数 $\eta,c>0$，使每个充分大的 $N$ 都有两组平方自由整数 $\mathcal A_+,\mathcal A_-$，满足

```math
\begin{aligned}
&2V < a\le N^{0.065},\qquad p\mid a\ \Longrightarrow\ p>\exp(c\sqrt L)
\quad(p\ {\rm prime}),\\ &C_U(a)=\sigma\quad(a\in\mathcal A_\sigma,\ \sigma=\pm1,\ N\le n\le 2N),\\ &\kappa_\sigma:=\sum_{a\in\mathcal A_\sigma}\frac1a\gg L^\eta .
\end{aligned}
\qquad (1)
```

这些短商全部落在上轮的内部区间。要求最小素因子很大，便于统一处理局部因子。作为背景，[Granville、Koukoulopoulos 和 Maynard 的论文](https://dms.umontreal.ca/~koukoulo/documents/publications/sieveweights.pdf#page=4)讨论了硬截断下孤立除数对莫比乌斯和的影响。下面直接构造满足 (1) 的整数，不调用孤立除数计数定理。

## 截点的精确变化

若 $a>1$ 平方自由， $x$ 为正整数，令 $y=\lfloor(a-1)/x\rfloor$。完整除数和为零，且 $de=a$ 时 $d>x$ 等价于 $e\le y$。因 $\mu(d)=\mu(a)\mu(e)$，得到

```math
C_x(a)=-\mu(a)C_y(a)=-\mu(a)C_y(b),
\qquad a=bh,\quad p\mid h\Rightarrow p>y.
\qquad (2)
```

最后一步仅需 $h$ 的全部素因子都大于 $y$。分子中减一使得每一层都保留弱不等号。

## 选取各层长度

取一个充分大的固定整数 $M>6$，稍后选定。这里 $\log_2$ 指以二为底的**一次**对数。置

```math
j_0=\log_2 V,\qquad
D=\left\lfloor\frac{\log_2 j_0}{2M}\right\rfloor,\qquad
2^{-M}j_i\le j_{i+1}\le j_i/32,\qquad Z_i=2^{j_i}.
```

从 $j_1$ 起都取整数， $0\le i < D$。于是 $j_D\ge\sqrt{j_0}$。固定一条长度序列，从 $a_D=1$ 开始逆序选取

```math
a_i=a_{i+1}h_i\in[Z_iZ_{i+1},1.2Z_iZ_{i+1}],
\qquad Z_{i+1}^{1.1}< p < Z_i^{0.9}\quad(p\mid h_i).
\qquad (3)
```

每个 $h_i$ 平方自由，各层的素因子范围互不相交。给定 $a_i,Z_i$，第一个区间唯一确定 $Z_{i+1}$，因为其可能值按二倍递增。再从 $a_i$ 取出所有不超过 $Z_{i+1}$ 的素因子，其乘积恰为 $a_{i+1}$。这就排除了不同层长和不同分解造成的重复。

令 $x_0=U$， $x_{i+1}=\lfloor(a_i-1)/x_i\rfloor$。一致有

```math
4^{-i-1} Z_i\le x_i\le 4^{i+1}Z_i .
```

起点显然。每步下界用 $x_{i+1}\ge a_i/x_i-1$，上界用 $x_{i+1}\le a_i/x_i$，并注意 $4^{D+1}=o(Z_D^{0.1})$。因此 $1\le x_{i+1}< Z_{i+1}^{1.1}$，(2) 可以反复使用。令 $i\ge1$ 的各层均取 $\mu(h_i)=1$，最外层取 $\mu(h_0)=(-1)^D\sigma$，便有

```math
C_U(a_0)=(-1)^D\prod_{i=0}^{D-1}\mu(a_i)=\sigma .
```

又 $a_0\le1.2V^{33/32}\le N^{0.065}$，且 $a_0\ge V Z_1>2V$。全部素因子大于 $Z_D$，满足 (1) 的粗糙度要求。

## 每层能留下多少倒数和

固定内层整数 $a_{i+1}$，写 $Y=Z_i$， $Z=Z_{i+1}$， $T=YZ/a_{i+1}$。由 (3) 或 $a_D=1$ 有 $Y^{0.99}\le T\le Y^{1.032}$。对于任一指定的 $\mu(h_i)$，构造 $h_i\in[T,1.2T]$，使

```math
\sum_{h_i}\frac1{h_i}\ge\frac{c_0}{\log Z}
\qquad (4)
```

且 $c_0>0$ 与 $M$ 和层数均无关。

先取平方自由的 $r\le Y^{0.10}$，所有素因子大于 $Z^{1.1}$。这些 $r$ 的倒数和 $\gg\log Y/\log Z$。确实，每个不超过 $Y^{0.10}$ 的正整数都可分成只含小素因子的部分、余下部分中的一个平方及一个这样的 $r$。前两种因子的倒数和分别至多为 $\prod_{p\le Z^{1.1}}(1-1/p)^{-1}\ll\log Z$ 和 $\sum_{k\ge1}k^{-2}$。与原来的调和和比较即得，素数倒数界见[第 29 轮](029-narrow-band.md)。

再选素数 $s\in[Y^{0.15},Y^{0.17}]$，根据所需符号选 $s'=1$ 或素数 $s'\in[Y^{0.19},Y^{0.20}]$。最后选素数 $t$ 使 $h_i=rss't\in[T,1.2T]$。由此必有 $Y^{0.51}< t < Y^{0.89}$，因为下端的指数至少为 $0.99-0.10-0.17-0.20=0.52$，上端不超过 $1.032-0.15+o(1)$。各因子均由大小唯一确定，所有素因子满足 (3)。由[第 9 轮式 (7)](009-balanced-cutoff.md)， $s,s'$ 所给的倒数和各有正常数下界， $t$ 的倒数和 $\gg1/\log Y$。乘起来即得 (4)。

固定长度序列，逐层应用 (4)，总倒数和至少为 $\prod_{i=1}^D c_1/j_i$， $c_1=c_0/\log 2$。对每个给定 $j_i$，可选的 $j_{i+1}$ 满足

```math
\sum_{2^{-M}j_i\le j\le j_i/32}\frac{c_1}{j}
\ge c_1(M-6)\log 2 .
```

只需先选定 $M$ 使右端至少为二，再取充分大的 $N$。对长度序列从最后一层起求和，利用分解的唯一性，得到 $\kappa_\sigma\ge 2^D\gg L^{1/(2M)}$。这证明 (1)，可取 $\eta=1/(2M)$。

## 对逐对比较精度的限制

取 $n\in[N,2N]$ 为偶数。对任意两种符号组合，限制 $a\in\mathcal A_\sigma$， $b\in\mathcal A_\tau$， $(a,b)=(ab,n)=1$。这些限制至多删去倒数和的 $o(1)$ 比例。事实上，对于 $m\le (2N)^2$，一族内与 $m$ 不互素者的倒数和至多为

```math
\sum_{\substack{p\mid m\\p>\exp(c\sqrt L)}} O(L/p)\ll L^2\exp(-c\sqrt L).
```

依次取 $m=n,an$ 即可。由上轮式 (2)，余下的每对均有

```math
S(a,b;n)=\mathfrak S(n)\prod_{p\mid ab}\frac{p-1}{p-2}\ge\mathfrak S(n).
```

所以 $C_U(a)C_U(b)nS(a,b;n)/(ab)$ 的正部与负部绝对量分别至少为常数倍的 $n\mathfrak S(n)L^{2\eta}$。仅给出逐对相对误差为 $o(1)$，然后按绝对值合计，无法据此得到 $o(n)$。这一步仍只涉及比较项。

## 严格核验范围

[FlipDivisor.lean](../lean/FlipDivisor.lean) 的 `B33.flip_cut`、`B33.flip_sum`、`B33.drop_factor`、`B33.flip_step` 依次核验截点、互补求和、删去粗因子及完整的单步递推 (2)。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/FlipDivisor.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。层长选择、调和质量和比较项下界为纸面论证，未证明真实素数对的带符号下界。
