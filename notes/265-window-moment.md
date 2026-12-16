# 固定一个约数，按约分后素因子的跨度估计三次矩

**第 265 轮，2026-12-16。** [上轮](264-divisor-maximum.md)的 $Q(m)$ 可以先在每个整数上取最大值，再做带权平均。用这个估计，[第 257 轮](257-tolerant-sieve.md)的任意指定窗口都能用系数二，不需要先认出窗口来自哪一项反演。

## 指定窗口的删点定理

沿用[第 260 轮](260-smooth-cut.md)的 $R^\sharp$。令 $z=n^{1/(\log L)^2}$， $\omega_{\le z}$ 只计不超过 $z$ 的不同素因子。取固定 $0 < c\le0.007$、 $\gamma\ge0$，满足

```math
\gamma+c(1+\log(2/c)) < \epsilon_0=\eta/2 .
\qquad (1)
```

预先给定 $L^{\gamma+o(1)}$ 个区间，各包含于某个 $(Z,2Z]$， $n^{0.05}\le Z\le n^{0.6}$。令 $J$ 指示满足以下两条的整数 $m$。

* $\omega_{\le z}(m)\le c\log L+O(1)$。
* 至少有一个约数命中所给区间的并集。

则对所有充分大的偶数，

```math
\Re F(n)=[(1-J)R^\sharp,(1-J)R^\sharp]+o(n).
\qquad (2)
```

也可只删除符合[第 256 轮](256-short-rows.md)行变差要求的任一子集。

例如取 $\xi=0.015,\delta=0.0155$，可对 $[R_0,n/D]$ 取 $\gamma=0.0155$、 $c=0.0037$。由[第 263 轮](263-inner-window.md)的 $\log(2/0.0036)<6.4$，有 $0.0155+0.0037(1+6.4)<0.043$。这把近根处的上限从 $0.003\log L$ 提高到 $0.0037\log L$，且只需计到 $z$。本例还能同时保留第 262、263 轮的删点。

## 约数之间的比值

以下证明对任意固定非负整数 $K$、 $0 < t\le0.0035$，有

```math
\sum_{P^+(A)\le z}
\frac{\tau(A)\tau((A,n))^K t^{\omega(A)} Q(A)^3}A
\ll L^{2t+o(1)} .
\qquad (3)
```

求和包括一和任意次幂。记去掉 $Q(A)^3$ 的权为 $w(A)$。它关于 $A$ 乘性，且

```math
\sum_{e\ge1} w(p^e)=
\begin{cases}
2t/p+O(1/p^2),&p\nmid n,\\ O_K(1/p),&p\mid n .
\end{cases}
```

故无 $Q$ 时由欧拉乘积即得所需界。这里仍用 $\sum_{p\mid n}1/p=O(\log\log L)$。

对达到 $Q(A)$ 的窗口，选定其中一个约数 $d_0$。其余每个 $d$ 给出约分后的有序对 $u,v$，满足

```math
\frac d{d_0}=\frac uv,\quad (u,v)=1,\quad uv\mid\mathrm{rad}(A),\quad
uv>1,\quad |\log(u/v)| < \log P^-(uv).
\qquad (4)
```

确实 $1/T < d/d_0 < T$ 且所余素因子均至少为 $T$。因 $d_0$ 已固定，映射为单射。不再需要对 $d_0$ 或窗口位置求和。

按 $2^i\le\log p < 2^{i+1}$ 把素数分层，第一层 $i=0$ 也包括二。用 $N_{ij}(A)$ 表示所有满足 (4) 中整除、互素与对数条件，且最小和最大素因子分别在第 $i,j$ 层的有序对数。共有 $O((\log L)^2)$ 种层对，故

```math
Q(A)^3\le \left(1+\sum_{i\le j} N_{ij}(A)\right)^3
\ll (\log L)^6\left(1+\sum_{i\le j}N_{ij}(A)^3\right).
```

## 最大素因子付出的宽度

固定 $i,j$。记 $k$ 为 $A$ 在第 $i$ 至第 $j$ 层合计的不同素因子数。一个素因子可进分子、分母或两边都不进，所以

```math
N_{ij}(A)^3\le N_{ij}(A)\,9^k .
```

在保留的一对中先留空最大的素因子 $p$ 及其幂次，固定它在分子还是分母。给定 $A$ 的其余部分及其素因子在 $u,v$ 中的位置后，(4) 要求 $\log p$ 在一个长度至多 $2^{i+2}$ 的区间内，同时属于第 $j$ 层。由初等上界 $\sum_{p\le x}\log p\ll x$，每个对数长度为一的子段上 $\sum 1/p\ll2^{-j}$。所以这个空位合计 $9\sum_{e\ge1}w(p^e)$ 至多 $O_K(2^{i-j})$。该论证包括 $i=j$。

对余下的素数，区间外只有原权，第 $i$ 至第 $j$ 层每个出现的素数至多多出 $9\cdot3=27$ 倍。可以放宽其余所有位置限制。于是

```math
\sum_{P^+(A)\le z} w(A)N_{ij}(A)^3
\ll_K 2^{i-j} L^{2t+o(1)}
\exp\left(52t\sum_{p\ {\rm in\ layers}\ i,\ldots,j}1/p\right)
\ll_K L^{2t+o(1)}2^{-(1-52t)(j-i)} .
```

这里 $52t=2t(27-1)$，素数倒数和至多 $(j-i)\log2+O(1)$。因 $52t < 1$，合计给出 (3)。同一证明也给四次矩，此时用 $2t(3^4-1)<1$。

## 固定整个筛限以下的部分

写 $m=AM$，其中 $A$ 是全部 $z$ 光滑部分， $P^-(M)>z$。这比第 260 轮定义余权时用的 $Y$ 大。以下限制 $m/\mathrm{rad}(m)\le L^T$， $T$ 充分大。按第 257 轮可使其余点对反射的贡献小于任意预定的对数误差。又可限制

```math
\omega(M)\le k_0=\left\lceil\frac{\log L}{\sqrt{\log\log L}}\right\rceil .
```

确实，含至少 $k_0$ 个这类素因子的整数至多

```math
\frac n{k_0!}\left(\sum_{z < p\le n}\frac1p\right)^{k_0}
\le n\left(\frac{O(\log\log L)}{k_0}\right)^{k_0}.
```

该界有任意次对数节省，用固定阶约数矩即可。此时 $A\le L^T z^{c\log L+O(1)}=n^{o(1)}$。又因 $Y>L^T$，第 260 轮的粗因子 $l$ 平方自由。按一个约数在 $M$ 中的部分分组，窗口只发生缩放，故 $Q(m)\le2^{\omega(M)}Q(A)$。于是上轮式 (1) 给出

```math
|R^\sharp(m)|\ll L^{1+o(1)}Q(A)^3 .
\qquad (5)
```

## 指定窗口的反射

写 $E=JR^\sharp$。与 $|P|$ 配对，右侧仍为 $yq=n-m$， $q$ 为标记素数，权至多 $L|C_U(y)|$。每个窗口先放宽到 $(Z,2Z]$。来自 $A$ 的部分记为 $d\mid A$，令 $M=uv$， $Z/d < v\le2Z/d$， $u\le nd/(AZ)$。这覆盖每个命中点，每个 $A$ 只需至多 $\tau(A)$ 种 $d$。

对 $Auv+yq=n$ 用[第 261 轮式 (5)](261-rough-budget.md)的矩形，取 $g=(n,y)\le n^{0.01}$， $h=(A,g)$， $k=g/h$。较大 $g$ 的点仍可按第 257 轮删去。每种分配未筛主项至多 $nh/(Ay)$。现在 $u,v,q$ 都没有不超过 $z$ 的素因子，所以筛乘积为 $L^{-3+o(1)}$。给定 $A$ 后，合计 $y$ 与分配数的代价仍为 $\tau((A,n))^4L^{1-\epsilon_0+o(1)}$。因两边长至多 $n^{0.95+o(1)}$，所有取整误差合计的指数至多

```math
\max(1.5\cdot 0.5382,0.95+0.01)+o(1)<1.
```

这里已计入所有 $A,d$ 及窗口，个数合为 $n^{o(1)}$。由 (5) 合计两个原权、窗口和筛因子，

```math
[|E|,|P|]\ll nL^{\gamma-\epsilon_0+o(1)}
\sum_{\substack{P^+(A)\le z\\\omega(A)\le c\log L+O(1)}}
\frac{\tau(A)\tau((A,n))^4 Q(A)^3}A
+O(nL^{-10}).
```

在此和中乘入上界 $t^{\omega(A)-c\log L-O(1)}$，取 $t=c/2$。由 (3) 和 (1) 即得 $o(n)$。相对于第 257 轮，系数八变为二。新增的三次矩没有再产生固定的对数幂。

自反射可直接用第 257 轮。两侧 $\omega(m)\le c\log L+o(\log L)$，用 $L4^{\omega(m)}L^{o(1)}$ 的原界，取 $y=1$，筛权为 $0.01$，指数至多 $-1+\gamma+0.03+2c\log(400)+o(1)<0$。窗口指示沿最大素因子行只需遍历约数， $\omega_{\le z}$ 在素数不整除行号时只多一次阈值判断。因此 $[E,V^\sharp]=o(n)$，展开得 (2)。

在所举例子中，与第 263 轮的交叉项沿用上述自反射界。与[第 262 轮](262-two-prime-difference.md)不限光滑部分种数的删点配对时，放该轮的点在左，本轮放在右，仍用第 261 轮末节的交叉项界， $o(\log L)$ 的额外种数只产生 $L^{o(1)}$。重叠处只删一次。

这里还需一个预先给定的短窗口和种数条件。下一步把窗口改成随光滑部分移动的一族，区分由光滑部分给出的全部可能位置与实际命中的位置。一般余权反射的下界仍待证明。

## 严格核验范围

[WindowMoment.lean](../lean/WindowMoment.lean) 中 `B33.anchor_unique`、`B33.reduced_ratio`、`B33.anchor_width`、`B33.local_cube`、`B33.largest_band`、`B33.short_moment_cost` 核验约分、单射、窗口宽度、局部三次界与数值余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/WindowMoment.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。三次矩估计、反射估计与原命题尚未形式化。
