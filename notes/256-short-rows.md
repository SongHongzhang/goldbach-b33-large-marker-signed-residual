# 把反演权的正交估计延伸到很短的因子

**第 256 轮，2026-12-16。** [第 253 轮式 (2)](253-conductor-reassembly.md)要求两个因子都超过 $U$。在[上轮](255-paired-edges.md)的删点问题中，最大素因子本身就可能不超过 $U$。以下给出更短的下限，并处理按符号选点的行权。

## 新下限

令 $G=\exp((\log L)^3)$， $Z=G^4$。给定固定的 $A,K>0$，设

```math
T(m)=\sum_{\substack{st=m\\s,t>Z}}a_s b_t w_s(t),\qquad
|a_j|,|b_j|,\mathrm{BV}(w_j)\le L^K\tau(j)^K .
```

行变差计入上确界。取[第 249 轮](249-short-interpolation.md)的 $H$ 充分大，则

```math
[T,V]\ll_{A,K,\delta} nL^{-A}.
\qquad (1)
```

证明沿用第 253 轮的小导子重组、变差分离和乘法大筛。只改以下三处。

一、剔除 $g=(d,n)>G$。满足条件的 $st$ 为 $n$ 的某个大约数的倍数。由第 253 轮式 (4) 后的欧拉乘积，取 $\theta=1/\log L$，这些整数至多有

```math
n\sum_{g\mid n,\ g>G}\frac1g
\le n G^{-\theta} L^{O(1)}.
```

用柯西和固定阶约数矩，计入所有表示和绝对权后仍有任意次对数节省。对 $g\le G$ 的小导子，原证明的 $Y=\exp(L^{\delta/2})$ 满足 $G\le Y^{1/3}$，该部分不需新估计。

二、在第 253 轮式 (5) 中，现在 $MN\ll n/g$， $M,N\ll n/Z$。对 $L^C < f\le G$ 仍用含 $F^{1/2}$ 的变差界。首项仍至多 $nL^{O(1)-C/2}$。第二、三项合计，略去固定对数幂，分别至多

```math
n Z^{-1/2} G^{1/2}G^{1/2}=n/G,\qquad
\sqrt n\, G\, G^{1/2}G^{1/2}=\sqrt n\,G^2 .
```

最后一个 $G^{1/2}$ 来自 $\sum_{g\le G}\tau(g)^{O(1)}/\sqrt g\ll G^{1/2}L^{O(1)}$。有关 $h$ 的权按 $\tau(h)^{O(1)}/h$ 合计。于是这部分仍可先定 $C$，再定约数截点指数 $J$。

三、对 $f>G$ 用截后变差 $O(L^{1+2J})$。前三项的合计界依次为

```math
L^{O(1)+2J}\left(\frac nG+\frac{n\sqrt G}{\sqrt Z}+D\sqrt n\right).
```

最后一项照旧对 $g^{-3/2}h^{-2}$ 加权求和。最后取 $H$ 足够大，得 (1)。

## 按最大素因子的行选点

以下写 $P=P^{-1}$， $R=H_{-1}=P-V$。对 $m>1$ 写 $p=P^+(m)$ 为最大素因子， $s=m/p$。若函数 $J(m)$ 一致有界，且对每个 $s$，在递增素数 $p>Z$ 上的 $J(sp)$ 可延伸为变差至多 $L^K\tau(s)^K$ 的行权，则

```math
[JR,V],\quad[J|R|,V],\quad[JP,V],\quad[JV,V]\ll_{A,K,\delta}nL^{-A}.
\qquad (2)
```

只在 $p\ge P^+(s)$ 且 $sp < n$ 的素数上要求这个条件。按最大素因子的值计，一数只有一个表示。先看两个例外。

* $p\le Z$。取 $\sigma=1-1/\log Z$，这样的正整数至多 $n^\sigma\prod_{q\le Z,\ q\ {\rm prime}}(1-q^{-\sigma})^{-1}\ll n^\sigma(\log Z)^{O(1)}$。因为 $q^{1-\sigma}\le e$，一次项由素数倒数和控制，高次项一致可和。再用固定阶约数矩即可。
* $s\le Z$。若 $p\le n/D$，则 $m\le Zn/D=n^{1/2+o(1)}$。若 $p>n/D$，则 $s<B$ 且 $s$ 不含标记，故 $P=0$，第 249 轮插值给 $V=P$。

在其余点取 $b_t$ 为素数指示， $a_s=1$。按第 253 轮末节将 $sp$ 的除数分为 $d,pd$， $d\mid s$。先设 $p\nmid s$。现在还要用

```math
C_U(pd)=C_U(d)-C_{U/p}(d).
```

第二项随 $p$ 只在 $U/e$ 处改变， $e\mid d$。因此每行仍只有固定次约数幂个分段。每段上 $P,V,R$ 都是 $\log p$ 的仿射函数，绝对值与变差受 $L\tau(s)^{O(1)}$ 控制。只需在素数位置使用真值，段间可以作常值延伸。另对 $p\mid s$ 逐点修正。由 (1) 即得 (2)。

下列条件可以任取固定个数作交、并或补集。

* 对 $\omega(m)$、 $m/\mathrm{rad}(m)$ 或最小素因子作截断。对 $p\nmid s$，前两项分别为 $\omega(s)+1$ 和 $s/\mathrm{rad}(s)$，最后一项沿行单调。
* 某个除数落入预定的至多固定次对数个区间。只需遍历 $d,pd$。
* $P,V,R$ 的任意固定实线性组合非负。每段上只需一次比较。

在这些条件下，对 $J$ 作行选择，可以逐行比较反射的两种写法。例如仍可在每行任取一个素数区间 $I$，有

```math
\sum_{s>Z}\max_I
\left|\sum_{\substack{p\in I,\ p\ {\rm prime},\ p>Z\\p\ge P^+(s),\ sp < n}}
J(sp)R(sp)\big(P(n-sp)-R(n-sp)\big)\right|
\ll nL^{-A}.
```

确实对每行选取达到最大值的区间，再乘该行的符号，这两个操作满足 (1) 的条件。

## 双侧删除还差什么

若 $J$ 是上述指示，置 $E=JR$。则

```math
[R-E,R-E]-[R,R]=[E,E]-2[E,P]+O_A(nL^{-A}).
```

即使知道 (2)，也不可随意删除两侧。仍要控制等号右边的两个反射或它们的组合。下一步对第 255 轮的两种窗口直接筛三个整数，允许少数素数整除乘积，不预先固定小素因子部分。

## 严格核验范围

[ShortRows.lean](../lean/ShortRows.lean) 中 `B33.row_maximum`、`B33.row_sign`、`B33.short_factor_reserve`、`B33.large_prime_zero`、`B33.sign_balance` 核验逐行取符号、仿射函数的符号区间、指数余量、短商界和反射差的代数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ShortRows.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计与原命题尚未形式化。
