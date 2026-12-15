# 合并两端后删去低于内组长度的频率

**第 173 轮，2026-12-16。** 用[第 172 轮](172-endpoint-sines.md)的公式表示较远区的 $S_1$，左侧取[第 164 轮](164-signed-endpoint.md)的 $-P$，即 $p$ 为一枚素数。保留 $S_0$ 和其他区域。以下给出逐整数的纸面估计，先加两个与移位有关的限制，再删去一整段正频率。

## 剩余区间

沿用 $s=pD,t=qJ,g=(s,t)$ 及公共素数分配后的 $x,y,M=xy$。写 $q=rR$， $r$ 为右侧长素数。记 $[v]=\log_n v$， $L=\log n$， $B_0=\exp(L^\epsilon)$，其中 $0 < \epsilon < 1$ 固定。用[第 159 轮](159-projected-bands.md)合并版的两条带，置

```math
I=\begin{cases}
RJ & [R]\in X=(0.1381,0.14805),\\  R & [R]\in Y=(0.2006,0.21055).
\end{cases}
```

则在[第 171 轮](171-denom-localization.md)加上 $(s,n),(t,n)\le B_0$ 后，第 172 轮的正弦公式可只取

```math
\boxed{\displaystyle
I n^{-\delta} < k\le (M/n)L^{102},\qquad (k,M)=1 }
```

其中 $\delta>0$ 任意固定。两步后总误差仍为 $o(n)$。因 $[J]=1/16+o(1)$，有 $0.2006-o(1)\le[I]\le0.21055$。取 $\delta=0.00005$ 就能删去全部 $k\le n^{0.2005}$。这里以及下文的删除均指带权合计，也可只删到这个固定截点。

## 与移位的公因子

在平滑前处理。以 $s$ 为例，按 $a\mid n,a>B_0$ 放大 $a\mid s$ 的贡献。由 $(av,m)\le(a,m)(v,m)$，第 171 轮的绝对值估计多一个因子

```math
Q(m)=\sum_{\substack{a\mid n\\a>B_0}}\frac{(a,m)}a
\le H(m)=\sum_{v\le n}\frac{(v,m)}v .
```

按公因子的约数展开，取 $\gamma=1/\log L$，得到

```math
\sum_{0 < m < n} Q(m)\le n\sum_{\substack{a\mid n\\a>B_0}}\frac{\tau(a)}a
\le n B_0^{-\gamma}\prod_{\ell\mid n,\ \ell\ {\rm prime}}
(1-\ell^{-1+\gamma})^{-2}.
```

由第 171 轮的素数分段，乘积至多为 $(\log L)^C$。取一份 $\sqrt Q$ 与 $H(m)H(n-m)$ 一起用约数矩，另一份用上式。柯西后可省任意对数幂。另一侧交换 $m,n-m$。新限制不看 $m$，故第 172 轮的绝对误差估计保持有效。

## 一次缩小两个模数

写 $e(v)=\exp(2\pi\mathrm i v)$， $H_0=M/n$。两端相加再除以 $\pi k$ 得到

```math
\frac1{H_0}\Im\left\{
e\left(-\frac{nk\bar x}{y}\right)
\frac{e(k/H_0)-1}{\pi k/H_0}\right\}.
```

这是因为 $y\bar y+x\bar x\equiv1\bmod xy$。括号中的商在零处光滑。也可交换两侧。保留第 172 轮的 $\Phi(k/M)^j$，它作为 $k/H_0$ 的函数每个固定阶导数至多为对数幂，由 $b/n\le L^{-100}$ 及 $j=\lceil L\rceil$ 即得。

用莫比乌斯反演展开 $(k,M)=1$。固定 $d\mid x,l\mid y,dl\mid k$，系数 $\mu(d)\mu(l)$。写

```math
x=dx',\quad y=ly',\quad k=dlk',\quad H'=x'y'/n.
```

则 $d\bar x$ 是 $x'$ 模 $y'$ 的逆元，故 $k\bar x/y\equiv k'\overline{x'}/y'\bmod1$。同时 $k/H_0=k'/H'$， $1/H_0=1/(dlH')$。要合计的外权只有 $1/(dl)$，两次调和和足够。

具体说明为何没有留下依赖频率的互素条件。固定 $g=g_xg_y f$ 的分配，写 $D_{\ast}=(D/g)g_x,J_{\ast}=(J/g)g_y$。因 $[p],[r]>0.29$，二者均不能整除 $dl\le n^{0.2105}L^{102}$。所以 $d\mid D_{\ast}$， $l=l_R l_J$ 分入 $R,J_{\ast}$。固定分法后，模数中各组如下。

| 带 | 左外 | 左内 | 右外 | 右内 |
| --- | --- | --- | --- | --- |
| $X$ | $p(D_{\ast}/d)$ | $1$ | $r$ | $(R/l_R)(J_{\ast}/l_J)$ |
| $Y$ | $p(D_{\ast}/d)$ | $1$ | $r(J_{\ast}/l_J)$ | $R/l_R$ |

由对应余数与已固定因子恢复完整 $D,J$，故 $A_U(D),A_U(J)$ 分别只看一组。原 $V,W$ 仍由完整除数唯一读出。平方自由、各自与 $g$ 的短余因子互素等条件在完整除数上检验。因 $D/g,J/g$ 均与 $g$ 互素，要求 $(x,y)=1$ 同时保证 $(D,J)=g$ 及跨侧素数互异。它等价于 $(d,l)=(x',l)=(y',d)=(x',y')=1$，前三项可各自保留。右侧同侧重复只需在素数位置作比较。与 $n$ 的限制中，所有大素数均超过 $B_0$，必须逐枚不整除 $n$，其余限制分别落在两短部。

将 $\log q$ 拆成和。所有乘积比较，包括 $k$ 的两个上界，都可按[第 60 轮](060-swap-means.md)用对数坐标分离，频率的虚幂留在内和。原 $R$ 的有限种素数构型按[第 148 轮](148-marker-weights.md)逐一处理。组内表示数至多约数级。下文可整体交换两个模数及其内外组，按缩小后的长度排序。

## 短频率的平方

在相交的倍比块上，左外、左内、右外、右内尺度分别为 $P,A,W,B$，取 $PA\ge WB$。暂记

```math
H=PAWB/n,\quad K\asymp k',\quad
a=[PA],\quad y_0=[WB],\quad u'=[AB],\quad \kappa=[K].
```

用 $\ll_\circ$ 容许任意小幂损失，以下指数忽略 $o(1)$。 $K/H\ll L^{102}$，两外组都含一枚未移除的长素数。以下从[第 71 轮](071-paired-factors.md)第一次泊松之后的平方开始。提出 $1/(dlH)$，在两外变量上柯西并平滑放宽，平方的预算为 $PW(AB)^2$，因 $PAWB/H=n$。振幅关于两个归一化外变量的固定阶导数为对数幂。在柯西之前把所有硬比较的虚幂留给各组系数，外组系数在柯西中消去。

记两份内变量为 $a_i,b_i$。沿用该轮的记号

```math
\begin{aligned}
c&=(a_1,a_2),\quad d_0=(b_1,b_2),\quad r_0=\mathrm{lcm}(a_1,a_2),\quad s_0=\mathrm{lcm}(b_1,b_2),\\  F&=r_0s_0,\quad D_i=(a_i/c)(b_i/d_0),\quad D_0=AB/(cd_0),\\  \Delta&=k_1'D_2-k_2'D_1,\quad M_{\ast} =Ws_0/P,\quad N_{\ast}=KD_0 .
\end{aligned}
```

这里只在一侧有非平凡内组，所以 $(r_0,s_0)=(D_1,D_2)=1$，并有 $(F,n)\le B_0^2$。完全碰撞按 $k_1'a_2b_2=k_2'a_1b_1$ 的约数计数，代价相对预算为 $\ll_\circ K/(AB)$。非零差先完成左外变量。零频按[第 86 轮](086-asymmetric-markers.md)保留 $(k_i',b_i/d_0)$ 两项，逐个频率求和后为 $\ll_\circ K^2/(WB)$。

非零频按 $|m|\asymp M_1,|\Delta|\asymp N$ 分段。对固定 $c,d_0$，按[第 65 轮式 (5)](065-row-spectrum.md)先固定两频率，差值重数平方和至多

```math
\ll_\circ D_0^2 K^2(N/N_{\ast})(1+K/D_0)^2 .
```

确实，一次和至多为 $O_\circ(N(K^2+D_0K))$，最大重数为 $O(1+K/D_0)$。光滑权在完成前对两个外变量分离，频率系数仅需有界，按差值合计即可。第二变换同该轮， $M_1\ll_\circ M_{\ast}$， $N\ll N_{\ast}$。用[第 61 轮式 (1)](061-spectral-average.md)，移位取 $n$。这里贝塞尔参数 $X_0$ 满足

```math
X_0^2\asymp\frac{M_1N}{M_{\ast}N_{\ast}}\frac KH,\qquad
\frac{M_{\ast}^2}{F}\asymp\left(\frac{WB}{PA}\right)^2\frac c{d_0},\qquad
\frac{N_{\ast}}{F}\asymp\frac K{AB}.
```

两个长度比的平方根能吸收 $X_0^{-7/32}$ 中来自分段的损失，仍须付出 $(H/K)^{7/64}$。照第 71 轮提出 $P\sqrt{r_0}$，在至多 $O_\circ(D_0^2)$ 组上用柯西，所得相对界为

```math
\ll_\circ
\frac{KAB}{\sqrt{PW}}(cd_0)^{-5/2}(1+K/D_0)
\left(1+\left(\frac{WB}{PA}\right)^2\frac c{d_0}\right)^{1/4}
n^{7/128}\left(1+\frac{cd_0\sqrt n}{(AB)^2}\right)^{1/4}
(H/K)^{7/64}.
```

## 三项余量

设 $h=[H_0]\le0.2105$， $u=[I]$， $\xi=[k]$， $\tau=[dl]$， $\zeta$ 为 $dl$ 中从内组移走的指数。于是 $0\le\zeta\le\tau$， $u'=u-\zeta+o(1)$， $[H]=h-\tau+o(1)$， $\kappa=\xi-\tau+o(1)$。由 $\rho>0.507$ 及两个完整除数都在上端， $y_0\ge0.5695-\tau-o(1)$。碰撞和第二零频的相对指数分别至多为

```math
\kappa-u'\le-\delta+o(1),\qquad 2\kappa-y_0\le-0.1485+o(1).
```

所以 $1+K/D_0\ll cd_0$。两个四次根共提出 $(cd_0)^{1/2}$ 后，剩下的公因子只需调和求和。因 $u' < 1/4$，非零频相对指数为

```math
\begin{aligned}
&\kappa+u'-(a+y_0-u')/2+7/128+(0.5-2u')/4+7([H]-\kappa)/64\\  &\quad=(1+h-\tau)/2+u'-0.8203125-57(h-\xi)/64+o(1)\\  &\quad\le-0.0045125+o(1).
\end{aligned}
```

其中 $\xi\le h+o(1)$。故三项均省固定幂次。固定 $g$、分配、系数 $\lambda$ 和分解数的损失均为 $n^{o(1)}$，按 $1/(dl)$ 合计仍省幂次。由此得到开头的截点。到 $k$ 与 $I$ 同阶时，碰撞估计不再保证节省。

## 核验范围

[ShortSines.lean](../lean/ShortSines.lean) 核验模逆互反、缩模、合并振幅、尺度恒等式、三项指数和固定截点的算术。按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ShortSines.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化，完整冻结命题未证。
