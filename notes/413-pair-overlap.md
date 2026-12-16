# 同一短余类内可以删去重复的素数配对

**第 413 轮，2026-12-17。** 取[上轮](412-frame-multiplicity.md)的最大伸缩 $P=\lfloor B^{41.7}\rfloor$。令

```math
 H=Q/j,\quad M_1=jN,\quad M_0=M_1 B^{-5.14}/3,\quad
 r=\max(1,X/Y),\quad D_0=Q^2N=QHM_1.
```

展开[第 408 轮](408-frame-average.md)的原平方，除去对角。先按[第 410 轮](410-frame-shear.md)删掉 $0 < |m| < M_0$ 的配对，代价 $O(D_0B^{-5.14+o(1)})$。在余下的配对中，按有序素数对 $(u,p)$ 和第一个短向量的模 $j$ 余类分组。设组的大小为 $b_i$。本轮证明

```math
 \boxed{\sum_i b_i(b_i-1)\ll B^{o(1)} QH rN^2 .}\qquad (1)
```

故可删去大小至少二的整组，由素模 Weil 界，这次相对于 $rD_0$ 至多花 $B^{o(1)}N/j\ll B^{-5.69}$。这符合上轮放宽后的要求。保留项中每个短余类内每对素数至多出现一次。这里只删展开后的项，不能把剩下的矩阵当作非负定矩阵。

## 两条同余的相容性

一次表示写成 $w=(s,t),\ w'=w+jd,\ d=(x,y)$，其中 $u=as+bt,\ p=u+jc,\ c=ax+by$。另一表示用下标二，第一表示也用下标一，记

```math
 w_1=w,\quad w_2=w+je,\quad d_1=d,\quad d_2=d+f,\qquad
 m_i=\det(w_i,d_i).
```

$d_1,d_2,e,f$ 全在固定倍数的 $X\times Y$ 矩形内。两份长整数可以不同。每个 $w_i$ 本原，所以存在唯一 $h_i\bmod |m_i|$ 使 $d_i\equiv h_iw_i$，由把 $w_i$ 补成整基可见。于是 $c\equiv h_i u\bmod |m_i|$。令 $g=(m_1,m_2)$，因 $u$ 与 $g$ 互素，两 $h_i$ 在模 $g$ 下相等。因此

```math
 f\equiv jh_1 e\bmod g,\qquad g\mid\det(e,f).
```

固定短向量，至多有 $O(QHg/|m_1m_2|)$ 对 $(u,c)$。这是因为给定 $u$ 后 $c$ 只有一个最小公倍数下的余类，且 $M_1^2\ll H$。长整数由上轮等式唯一恢复。以下估计相容且不同的短向量组的权重和，权为 $g/|m_1m_2|$，略去 $B^{o(1)}$。最大伸缩保证 $M_0$ 比 $N^2$ 和 $j$ 都大固定幂次。

## 两个方向不平行

设 $\delta=\det(d_1,d_2)\ne0$。固定 $d_1,d_2,e$ 后， $w\mapsto(m_1,m_2)$ 是单射，像为指数 $|\delta|$ 的仿射格。

先设 $\det(e,f)\ne0$，则 $g$ 只有约数个候选且 $g\ll N$。令 $b$ 是两个 $d_i$ 四个坐标的最大公因子。要求两 $m_i$ 都被 $g$ 整除后，若非空，所得格的指数至少是 $|\delta|g/(g,b)$。确实原线性像模 $g$ 的大小是每个矩阵元在加法群中阶数的倍数，故也是这些阶的最小公倍数 $g/(g,b)$ 的倍数。新格的周期包含 $g|\delta|\mathbb Z^2$，由伴随矩阵可见。

在 $|m_i|\asymp A_i$ 的盒上， $g|\delta|\ll N^2\ll M_0\le A_i$（端片可从 $M_0$ 起分）。用完整周期覆盖后，乘 $g/(A_1 A_2)$ 得代价 $O(b/|\delta|)$。对两方向求和有

```math
 \sum_{\delta\ne0}\frac b{|\delta|}\ll B^{o(1)}N ,
```

这里对所有方向对求和。将两向量同时除以 $b$，因非平行必有 $b\ll Y$。缩小后的盒内每个非零行列式至多有 $B^{o(1)}N/b^2$ 种表示。具体地，把第一向量除以自身公因子，该因子整除行列式。固定所得本原向量 $(l,h)$，若 $l\ne0$，第二向量有 $O(1+X/(b|l|))$ 种，先求和 $l,h$ 即可。若 $l=0$ 则 $|h|=1$，至多 $O(1+Y/b)$ 种。再按非零行列式求倒数和，计入 $1/b$ 后求和 $b$。最后有 $O(N)$ 个 $e$，总计 $O(N^2)$，仍略去次幂损失。

若 $\det(e,f)=0$，直接用单射以及

```math
 \sum_{0 < |m_1|,|m_2|\ll M_1}\frac{(m_1,m_2)}{|m_1m_2|}
 \ll \log^3(2M_1).
```

此式按公因子分组即得。平行的 $(e,f)$ 至多 $O(rN\log B)$ 对，包括一向量为零的情形。再选 $d$，总计 $O(rN^2)$。下节给出所用的方向计数。

## 两个方向平行

写 $d_i=k_i v$， $v$ 本原， $0 < |k_i|\le L_v$。这里 $L_v$ 是在上述放大短盒内沿 $v$ 的最大正整数倍数，以下简记 $L$。有 $L\ge1$ 且 $L\ll X$。满足 $L\ge z$ 的方向数至多 $O(X/z+N/z^2)$，由盒内整数点计数并去掉原点即得。因此

```math
 \sum_v L_v^2\ll rN\log B,\qquad
 \sum_v L_v^3\ll X^3\ll rN^2.
```

写 $m=\det(w,v),\ \ell=\det(e,v)$，则 $m_1=k_1m,\ m_2=k_2(m+j\ell)$。给定 $m$ 有 $O(jL)$ 个 $w$，给定 $\ell$ 有 $O(L)$ 个 $e$，因为解沿 $v$ 平移。

若 $\ell\ne0$，逐素因子比较指数得

```math
g\le(k_1,k_2)(k_1,m+j\ell)(k_2,m)(m,j\ell).
```

前一因子至多 $L$，再用非零 $a$ 时 $\sum_{1\le k\le L}(k,a)/k\ll \tau(|a|)\log(2L)$。求和 $m$ 用

```math
 \sum_{m\ne0,-j\ell}\frac{(m,j\ell)}{|m(m+j\ell)|}
 \ll\frac{B^{o(1)}}{j|\ell|}.
```

只计本题有限范围，利用 $j|\ell|\le |m|+|m+j\ell|$ 拆成两项及同一约数界。乘回 $O(jL)$，固定 $v,e$ 的代价为 $O(L^2/|\ell|)$，再对 $e$ 求和得 $O(L^3)$，均略去次幂损失。

若 $\ell=0$，令 $e=kv$， $|k|\le L$。此时 $g=|m|(k_1,k_2)$。在模 $|m|$ 下有 $k_1v\equiv h_1w$ 及 $k_2v\equiv h_1(w+jkv)$。相减后用 $v$ 本原得到 $k_2-k_1\equiv jkh_1$，故

```math
 (k_2-k_1)w\equiv jkk_1v\bmod |m|.
```

当 $k_2\ne k_1$，沿 $w=w_*+zv$ 计数，至多 $O(1+jL(m,k_2-k_1)/|m|)$ 个。因 $|m|\ge M_0/L$，乘回权后对 $m$ 求和得

```math
 \ll B^{o(1)}\frac{(k_1,k_2)}{|k_1k_2|}
 \left(1+\frac{jL^2}{M_0}\right).
```

这里对第二项用 $(m,k_2-k_1)/|m|$ 的和再乘 $L/M_0$。合计 $k_1,k_2$ 只损失对数，再计 $k$ 得 $O(L+jL^3/M_0)$。若 $k_2=k_1$，不同表示必有 $k\ne0$，并且 $|m|\mid jkk_1$。只有约数个 $m$，每个用 $O(jL)$ 个 $w$，权为 $1/|k_1m|\le L/(M_0|k_1|)$。对 $k,k_1$ 求和仍在上述预算中。按方向合计即证 (1)。

这个结论允许把剩余和看作按短余类分组的带权简单图。边的权含两个不同模数的核，所有图仍使用同一组素数系数。下一步检查能否按整行去掉重合，同时保留原平方的非负性，并估计这样做的额外代价。

[PairOverlap.lean](../lean/PairOverlap.lean) 的 `B33.povl_compat`、`B33.povl_image`、`B33.povl_limit`、`B33.povl_parallel`、`B33.povl_step`、`B33.povl_harmonic`、`B33.povl_ratio`、`B33.povl_scales` 核验相容性、像格逆关系、平行行列式、同向同余、倒数分拆、合计与尺度。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/PairOverlap.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
