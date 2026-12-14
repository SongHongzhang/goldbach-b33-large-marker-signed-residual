# 按最小素因子分层，同时估计普通和与倒数和

**第 54 轮，2026-12-14。** [第 29 轮](029-narrow-band.md)用一个固定的最小素因子截点控制非零支集。把它改成分层截点，保留两个因子的粗数条件，可以提高支集节省。对短商直接估计倒数和，还能避免在商刚超过莫比乌斯截点时要求另一个因子足够长。

## 两个应用

令 $L=\log(2n)$， $U=\lfloor n^{1/16}\rfloor$， $B=\lfloor n^{1/3}\rfloor$，记

```math
C_T(a)=\sum_{\substack{d\mid a\\d\le T}}\mu(d),\qquad
z=\frac1{\log 2},\quad u=\frac z2,\quad
\eta=1-z+z\log z=0.08607133\ldots .
```

* [第 53 轮式 (1)](053-root-band.md)中，令 $J=[\sqrt n\exp(-L^\delta),\sqrt n\exp(L^\delta)]$，则对任意固定 $0 < \delta < \eta/4$ 有纸面估计

```math
\sum_{p>n^{7/16}}\max_I\left|\sum_{q\in I\cap J} Z_{pq}\right|
\ll_\delta n L^{2\delta-\eta/2}(\log L)^{O(1)}=o(n).
\qquad (1)
```

这里 $p,q$ 为素数， $Z_{pq}$ 同第 53 轮。比如可取 $\delta=0.021$。

* 对[第 30 轮](030-short-cofactor.md)的短商表示，在外层把商权取绝对值，逐整数有

```math
\sum_{a,b\le B}|C_U(a)C_U(b)|
\sum_{\substack{ap+bq=n\\ p,q\ {\rm prime}}}(\log p)(\log q)
\ll nL^{2-\eta}(\log L)^{O(1)} .
\qquad (2)
```

故在充分大的偶数上 $|\Re F(n)|$ 也有同一上界，因为第 30 轮的奇异级数至多为 $O(\log L)$。此处的绝对值放在短商表示中。原冻结下界要把负偏差压到 $o(n)$，仍需要符号抵消。

## 两种带粗数限制的权

用 $\Omega(m)$ 表示计入重数的素因子个数，令 $P^-(1)=+\infty$。对 $\lambda=z$ 或 $u$， $y\ge e$，写

```math
f(m)=\lambda^{\Omega(m)}\mathbf1_{P^-(m)\ge y},
\qquad R=L/\log y .
```

取 $y\le n^{0.01}$，有

```math
\sum_{m\le n}\frac{f(m)}m\ll R^\lambda,\qquad
\sum_{m\le x} f(m)\ll (x/L)R^\lambda\quad(n^{0.01}\le x\le n).
\qquad (3)
```

第一式由 $\prod_{y\le p\le n}(1-\lambda/p)^{-1}$ 和素数倒数和得到，因 $0 < u < 1 < z < 3/2$，二阶以上项只费常数。第二式按第 29 轮式 (2) 的证明， $f$ 完全乘性， $\sum_{p^j\le v} f(p^j)\log p\ll v$，所以 $\sum_{m\le x}f(m)\log m\ll x R^\lambda$。对 $m>\sqrt x$ 除去对数，较小的 $m$ 由第一式合计至多 $\sqrt x R^\lambda$。对最小素因子可能等于二的首层，下文用 $y=e$ 计算 $R$，在 (3) 中允许所有素数，所增欧拉因子有界。

## 分层支集

令 $n^{0.04}\le T\le U$。证明在 $n^{0.3}\le x\le n$ 上一致有

```math
\#\lbrace a\le x:C_T(a)\ne0\rbrace\ll xL^{-\eta},
\qquad
\sum_{\substack{a\le n\\ C_T(a)\ne0}}\frac1a\ll L^{1-\eta}.
\qquad (4)
```

对 $P^-(a)>n^{0.01}$ 直接用 (3) 的 $z$ 权上界一，取得 $O(x/L)$ 和 $O(1)$。其余按 $y=\exp(2^j)$， $j=0,1,\ldots$ 且 $y\le n^{0.01}$，取 $y\le P^-(a)< y^2$，首层向下包括二。可以截在 $n^{0.01}$。每层设 $H=z\log R$。

**当 $\Omega(a)\ge H$。** 用 $1\le z^{\Omega(a)-H}$，由 (3)，普通计数和倒数和分别至多为

```math
\ll (x/L)R^{z-z\log z},\qquad \ll R^{z-z\log z}.
```

**当 $\Omega(a)< H$。** 这次用 $1\le u^{\Omega(a)-H}$。若 $C_T(a)\ne0$，在最小素因子处使用[第 28 轮式 (3)](028-prime-boundary.md)，存在

```math
a=dc,\qquad T/y^2 < d\le T .
```

两个因子均满足本层的素因子下界。这里 $T/y^2\ge n^{0.02}$。以 $\lambda=u$ 使用 (3)，区间内分 $O(\log y)$ 个倍比段，得到

```math
\sum_{T/y^2 < d\le T} f(d)/d\ll (\log y) R^u/L=R^{u-1}.
```

普通计数中 $x/d\ge n^{0.3-1/16}$，故对 $c$ 用 (3) 第二式。估计倒数和时对 $c$ 直接用第一式，无论其上限多小。允许多次计入同一个 $a$。两种合计分别至多为

```math
\ll (x/L)R^{2u-1-z\log u},\qquad \ll R^{2u-1-z\log u}.
```

因 $z\log 2=1$，两个指数 $z-z\log z$ 和 $2u-1-z\log u$ 恰好相等，均为 $1-\eta\in(0,1)$。各层的 $R=L/2^j$ 形成几何级数，合计即得 (4)。

## 二阶矩和指定倍数

第 29 轮二阶矩对 $x\ge n^{0.3}$ 给出 $\sum_{a\le x}|C_T(a)|^2\ll x$。另有

```math
\sum_{a\le n}\frac{|C_T(a)|^2}{a}\ll L\log L.
```

确实， $1 < a\le T$ 时截断和为零。在 $T < a\le T^2$ 延用第 53 轮式 (3) 的证明，把其中的 $U$ 改为 $T$。对每个 $T\le W\le T^2$，大 $K$ 的删除仍由 $K\mathrm{rad}(K)\mid a$ 和约数四阶矩保证。小 $K$ 时令 $M=W/K$，移动截点的端点误差 $O((1+2M/T)^2)$ 现在仍是 $O(M)$，因为 $1\le M\le T^2$。故每段二阶矩至多 $O(W\log L)$。再往上用第 29 轮二阶矩，取整误差 $O(T^2)$ 可吸收。按倍比段相加即可。

与 (4) 用柯西，得

```math
\sum_{a\le x}|C_T(a)|\ll xL^{-\eta/2},\qquad
\sum_{a\le n}\frac{|C_T(a)|}a\ll L^{1-\eta/2}\sqrt{\log L}.
\qquad (5)
```

对 $s\le n^{0.01}$， $n^{0.48}\le x\le n^{0.52}$，把第 53 轮式 (5) 的证明中的一阶矩换成 (5)，有

```math
\begin{aligned}
\sum_{\substack{v\le x\\s\mid v}} |C_U(v)|
&\ll \frac{x\tau(s)^3}{s} L^{-\eta/2},\\ \sum_{\substack{a\le B\\s\mid a}}\frac{|C_U(a)|}a
&\ll \frac{\tau(s)^3}{s}L^{1-\eta/2}\sqrt{\log L}.
\end{aligned}
\qquad (6)
```

对第二式，写 $a=sw$，仍用

```math
C_U(sw)=\sum_{h\mid s}\mu(h)
\sum_{\substack{k\mid w\\ k\mid s^\infty}} C_{U/(hk)}(w/k).
```

当 $k\le n^{0.01}$ 时， $U/(hk)\ge n^{0.04}$，令 $w=kl$，用 (5) 中的倒数和，再按 $1/(sk)$ 相加。较大 $k$ 对 $l$ 用 $\sum_{l\le n}\tau(l)/l\ll L^2$，而 $\sum_{k\mid s^\infty,\ k>n^{0.01}}1/k\le n^{-0.005}\tau(s)^2$。这就证明了 (6)。将第一式代入第 53 轮式 (6)，其他步骤不变，即得 (1)。

## 短商的素数对上界

固定 $a,b\le B$，令 $g=(a,b)$，若 $g\nmid n$ 则无解。否则全部正整数解使 $p,q$ 处在两个一次式上，斜率分别是 $b/g,-a/g$，参数区间长度至多 $ng/(ab)$。先去掉 $p$ 或 $q$ 不超过 $y_0=n^{1/(\log L)^2}$ 的解。每对商这样的解至多 $2y_0$ 个，连同权总成本为 $n^{2/3+o(1)}$。

对 $\ell\le y_0$ 且 $\ell\nmid 2abn$ 的素数，两斜率模 $\ell$ 可逆，两根不同，因为同时为零会迫使 $\ell\mid n$。用第 29 轮式 (3) 的筛法，乘入两份对数，余下每对商的素数权之和至多

```math
\ll \frac{ng}{ab}(\log L)^6+n^{o(1)} .
```

合计后一项仍是幂次小量。对第一项用 $g\mathbf1_{g\mid n}\le \sum_{s\mid(a,b,n)}s$，得到 (2) 的左边至多

```math
\ll n(\log L)^6
\sum_{s\mid n}s\left(\sum_{\substack{a\le B\\s\mid a}}\frac{|C_U(a)|}a\right)^2
+n^{2/3+o(1)} .
```

对 $s>n^{0.01}$，括号内至多 $n^{o(1)}/s$。较小 $s$ 用 (6) 第二式，再用 $\sum_{s\mid n}\tau(s)^6/s\ll(\log L)^{O(1)}$，即得 (2)。这一估计允许 $a=b=1$，也允许两个素数相同。

## 严格核验范围

[RoughSupport.lean](../lean/RoughSupport.lean) 中 `B33.log_balance` 核验两种实指数相等及范围， `B33.split_count` 核验对任意有限非负权的双重上界， `B33.factor_majorant` 核验公因子上界代入后的分离与平方。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RoughSupport.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。渐近估计和完整冻结命题未形式化。
