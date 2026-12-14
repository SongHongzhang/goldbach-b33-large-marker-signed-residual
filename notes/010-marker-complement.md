# 同时对标记与余因子取补集

**第 10 轮，2026-12-14。** 把两个截断同时写进狄利克雷卷积。新表示中的低模数项在小分母处有抵消，双侧删去也没有[第 9 轮](009-balanced-cutoff.md)的奇异级数修正。代价是引入一组含莫比乌斯卷积的新系数。

## 全圆的另一种表示

沿用[第 8 轮](008-one-small-modulus.md)的 $B,U,X,Y,L,C,P_Z$，其中 $P_Z$ 的素数取 $q>Z$。以 $\ast$ 表示 $m+m'=n$ 的加性相关，以 $\star$ 表示狄利克雷卷积。用 $f_{\le T}$ 表示只保留正整数 $k\le T$ 的函数， $f_{>T}=f-f_{\le T}$。令 $\mathbf 1(k)=1$， $\lambda(k)=\log k$，并记

```math
w=\mu_{\le U},\quad C=w\star\mathbf 1,\quad
b=C_{\le B}\star\mu-w,\quad k_Z=w\star\Lambda_{\le Z}.
```

对 $J\subset(0,n]$ 定义

```math
K_{Z,J}(m)=\sum_{\ell\mid m,\ \ell\in J} k_Z(\ell),
\qquad H_J(m)=\sum_{\ell\mid m,\ \ell\in J}b(\ell)\log(m/\ell).
```

省略 $J$ 表示取全段。取 $D=\sqrt n/L^K$， $K$ 为充分大的固定数， $T=n^{0.515}$， $S=n^{0.5095}$。定义

```math
\begin{aligned}
V&=H_{(T,n]},\qquad
W=K_{X,(D,n]}+H_{(D,T]},\\ M_+(m)&=\sum_{\substack{pd\mid m,\ X < p\le Y\\p\ {\rm prime},\ d\le U,\ pd>S}}
\mu(d)\log p .
\end{aligned}
```

本轮的纸面结论为

```math
F(n)=V\ast V+2W\ast V-M_+\ast M_++o(n).
\qquad (1)
```

第一项的每个模数都大于 $T$。第二项只有一侧在 $(D,T]$，因为 $UX\le\sqrt n$。最后一项两侧都在 $(S,n^{67/128}]$。仍须逐个大偶数控制三项合起来的负偏差。

## 两个截断的精确恒等式

由 $\mathbf 1\star\Lambda=\lambda$， $\mu\star\lambda=\Lambda$，有

```math
C_{>B}\star\Lambda_{>Z}
= -k_Z\star\mathbf 1-b\star\lambda+C_{\le B}\star\Lambda_{\le Z}.
\qquad (2)
```

展开左边，未截断乘积为 $w\star\lambda$，这一项与 $-C_{\le B}\star\Lambda$ 合起来正好给出 $-b\star\lambda$。又因 $C\star\mu=w$，可反过来写

```math
b=-C_{>B}\star\mu .
\qquad (3)
```

所以 $b(\ell)=0$ 对 $\ell\le B$ 成立。(2) 右边最后一项支于 $m\le BZ$，包括等号。等式保留了 $a=1$ 和所有素数幂。

以下用 $\simeq$ 表示两函数之差在 $1\le m < n$ 上的绝对和有幂次节省，即 $O(n^{1-c})$，其中 $c>0$ 固定。各频率权均为 $n^{o(1)}$，故可在相关任一侧作此替换。对 $Z=X,Y$，因为 $BZ\le n^{1/3+59/128}$ 且

```math
\sum_{p^j>Z,\ j\ge2}p^{-j}
\le Z^{-1/4}\sum_{p,\ j\ge2}p^{-3j/4}\ll Z^{-1/4},
```

左边换成素数标记时的误差至多 $n^{1+o(1)}Z^{-1/4}$。于是 $P_Z\simeq -K_Z-H$。这里 $k_Z$ 直接使用乘积 $dr$，即便 $d$ 与素数幂 $r$ 有公因子，等式 (2) 也适用。

## 小分母上的一致估计

对模数系数 $a$ 写 $\rho_a(r)=\sum_{\ell\le n,\ r\mid\ell} a(\ell)/\ell$。设 $R=n^{1/100}$。对 $r\le R$ 和任意 $A>0$，下列系数都满足

```math
|\rho_a(r)|\ll_A \frac{\tau(r)^2}{r}L^{-A}.
\qquad (4)
```

- $k_X$ 全段或截到 $\ell\le D$。
- $b(\ell)$ 或 $b(\ell)\log(n/\ell)$ 限在 $(B,n]$ 内任意子区间。
- $M=P_X-P_Y$ 去掉 $m/p>B$ 条件后的模数系数，全段或截到 $pd\le S$。去掉该条件只改动 $m\le BY$。

先记两个简单界。对 $v\mid r$， $n^{0.04}\le x\le n$，有

```math
\left|\sum_{d\le x,\ v\mid d}\frac{\mu(d)}d\right|
\ll_E \frac{L^{-E}}v,\qquad
\sum_{k\le n}\frac{(r,k)}k
=\sum_{e\mid r}\varphi(e)\sum_{e\mid k,\ k\le n}\frac1k
\ll L\tau(r).
\qquad (5)
```

前式写 $d=va$， $v$ 有平方因子时为零，否则用[第 5 轮](005-kernel-decay.md)的互素卷积， $x/v\ge n^{0.03}$。下文 $E$ 可比 $A$ 大任意固定常数。

对 $k_X$ 固定标记 $k\le X$，取 $v=r/(r,k)$。所求的 $d$ 即 $v$ 的倍数，截点 $U$ 或 $\min(U,D/k)$ 均大于 $n^{0.04}$。由 (5) 两式及 $\Lambda(k)\le L$ 即得。对 $M$ 同理，截点至少 $\min(U,S/Y)>n^{0.04}$，且 $p>r$。

对 $b$ 用 (3) 写 $\ell=aj$，权为 $-C(a)\mu(j)$。固定 $j$，令 $v=r/(r,j)$。此时 $a$ 区间可取为 $(A_0,A_1]$， $A_0\ge B$。空段跳过。按最小公倍数对调求和得

```math
\begin{aligned}
\sum_{\substack{A_0 < a\le A_1\\v\mid a}}\frac{C(a)}a
&=\log(A_1/A_0)\sum_{d\le U}\frac{\mu(d)}{[d,v]}+O(U/A_0),\\ \sum_{d\le U}\frac{\mu(d)}{[d,v]}
&=\frac1v\sum_{e\mid v}\varphi(e)
\sum_{\substack{d\le U\\e\mid d}}\frac{\mu(d)}d
\ll_E \frac{\tau(v)}v L^{-E}.
\end{aligned}
```

第一式中每个倍数列的调和和误差为 $O(1/A_0)$，第二式用 (5)。再按 $1/j$ 求和，误差至多 $O(LU/B)$，即使乘 $R$ 仍有幂次节省。主项再用 (5) 的第二式。分部求和加上 $\log(n/\ell)$ 至多损失 $O(L)$，故 (4) 全部成立。

## 哪些相关可以删去

在[第 7 轮式 (3)](007-dense-rectangle.md)的长度范围内，若两组模数系数满足 (4) 且模长为 $n^{o(1)}$，则相关为 $o(n)$。允许任一侧多乘一个相应的 $\log(m/n)$ 或 $\log(1-m/n)$。把 $H_J$ 中的 $\log(m/\ell)$ 展为 $\log(n/\ell)+\log(m/n)$ 即可应用。

为核查主项，用[第 9 轮式 (4) 与 (5)](009-balanced-cutoff.md)的分解。去掉有界积分因子及 $n$ 后，主项是 $\sum_r c_r(n)\rho_a(r)\rho_{a'}(r)$。当 $r>R$，用 $|\rho_a(r)|\le n^{o(1)}/r$ 和该轮尾界。其余用 (4) 和

```math
\sum_{r\le n}\frac{|c_r(n)|\tau(r)^4}{r^2}
\le \sum_{d\mid n}\frac{\tau(d)^4}d
\sum_{j\ge1}\frac{\tau(j)^4}{j^2}\ll L^{16}.
```

最后一步来自[第 8 轮](008-one-small-modulus.md)的约数矩界。这里需要保留 $1/r$ 和约数权，任意小幂的损失不足以与负对数配合。

写 $W_0=K_{X,(0,D]}+H_{(B,D]}$，则 $P_X\simeq-(W_0+W+V)$。先取 $s=t=0.515$，有 $27t<14$ 和 $33t<17$。故 $W_0\ast W_0,W_0\ast W,W\ast W$ 都为 $o(n)$。再用第 8 轮式 (1) 得 $W_0\ast P_X=o(n)$。具体地，系数由 $|k_X(\ell)|\le L\tau(\ell)$ 与 $|b(\ell)|\le 1+\tau(\ell)^2$ 控制。对 $\log(m/n)$，先把该轮估计限制在 $m$ 的任意子区间。主特征和小导子的 $y$ 仍在一个区间，大导子的精确分离写成两个前缀之差，估计一致。分部求和再损失 $O(L)$，选择该轮参数 $A=3,J=5$ 和相应的 $K$ 即可。因此 $W_0\ast V=o(n)$，从而

```math
P_X\ast P_X=V\ast V+2W\ast V+o(n).
```

最后令 $M_-$ 是删去余因子限制后 $M$ 中 $pd\le S$ 的部分。取 $s=0.5095,t=67/128$，有 $16t+11s=13.9795$ 和 $13t+20s=16.9946875$。由 (4) 及相减， $M_-\ast M_-$ 与 $M_-\ast M_+$ 均为 $o(n)$。由[第 6 轮式 (1)](006-large-denominators.md)， $F=P_X\ast P_X-M\ast M+o(n)$。代入即得 (1)。

## 核验范围

[Complement.lean](../lean/Complement.lean) 在任意实值算术函数 $w$ 上证明 (2)、(3)、初始区间的消失以及 $m>BZ$ 的简式，并核对两组长度不等式。按[第 1 轮的环境](001-signed-overlap.md)运行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/Complement.lean
```

六条定理的公理均在 `propext`、`Classical.choice`、`Quot.sound` 内。小分母估计、解析组合与原命题仍未形式化。
