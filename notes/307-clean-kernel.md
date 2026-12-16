# 同时延拓两个变量，消去单侧的全部局部零频

**第 307 轮，2026-12-16。** [上轮](306-mixed-cuts.md)保留完整行，先去掉大公因子。这次把模素数的核看成两个变量的函数。只改原点处一个值，可以使每一行和每一列的和均为零。以下给出带修正项的精确替换与纸面估计。

## 先看原行的整除投影

仍用上轮的 $j,k,g,j_1,k_1,D,E_{jk}$。取任意固定 $0 < \eta\le 0.001$，把[第 303 轮](303-rational-residue.md)的 $\varepsilon$ 限在 $\eta/10^8$ 以内。令 $\omega=\eta/100$。充分大时 $M,N,q,J$ 的 $B$ 指数与 $80,32,85,11$ 各相差至多 $\omega$， $\log_B w\le\omega$。

在完整的泊松展开中限制 $s\mid h$，其中 $s\mid j_1k_1$。这等于在泊松前把周期函数 $F_j(m)\overline{F_k(m)}$ 换成

```math
\frac1s\sum_{z\bmod s}F_j(m+zD/s)\overline{F_k(m+zD/s)} .
```

权 $W(m/M)$ 不移动。由中国剩余定理，这正是对 $p\mid s$ 的各个局部变量独立平均。每个这样的素数只出现在一侧，故该处换成 $-1/p^2$。令 $s_1=(s,j), s_2=(s,k)$，则两行分别缩模为 $qj/s_1,qk/s_2$，移位分别乘 $s_1^{-3},s_2^{-3}$，短变量仍保留原互素条件。上轮的行平方界适用于任意有界短权。缩模后首项不变，第二项减小，第三项仍小于首项，因为 $N < \sqrt q$。

因此限制 $s\mid h$ 的贡献逐对至多为 $s^{-2}n^{o(1)}$ 乘上轮的共同柯西界。用容斥写出 $(h,j_1k_1)=e$，所用的 $s$ 都是 $e$ 的倍数。归一化后， $e\ge B^\eta$ 的合计代价至多为

```math
B^{7\omega-2\eta+o(1)} .
```

完整行先做这个投影，再用上轮的绝对估计删去剩余部分中的零频与短频。这里和下文的 $7\omega$ 来自 $M^2N/(qJ)^2$ 与 $MN^2/(qJ)^{3/2}$ 的指数偏差。下一种处理可连剩余的小公因子也消去。

## 对称延拓

用[第 298 轮](298-unit-boxes.md)的双和在全部剩余类上定义 $K_p$，故 $K_p(0)=1/p$。对单位 $z$ 定义

```math
U_p(z;l,m)=K_p(zlm)-\mathbf1_{p\mid l}\mathbf1_{p\mid m}.
```

令 $S_p(y)=\sum_{u\bmod p}^{*} e_p(u+y/u)$。对所有 $l$，包括 $p\mid l$，精确地有

```math
\boxed{\sum_{m\bmod p} U_p(z;l,m)e_p(tm)
=\begin{cases}
 S_p(-zl/t),& t\ne0,\\ 0,& t=0 .
\end{cases}} \qquad (1)
```

当 $p\nmid l$，对 $m$ 正交后条件为 $uv=-zl/t$，零频无解。当 $p\mid l$，左边变成常数 $1/p$ 减去原点指示的变换，非零频给 $-1=S_p(0)$。互换 $l,m$ 同样成立。

原核只取两变量皆单位。写 $x=\mathbf1_{p\mid m},y=\mathbf1_{p\mid l}$，则

```math
(1-x)(1-y)K_p(zlm)
=U_p(z;l,m)-x/p-y/p+xy(1+1/p). \qquad (2)
```

对平方自由 $r$ 定义 $U_r(z;l,m)$ 为各 $U_p(z/(r/p)^3;l,m)$ 的乘积。它在两变量都是单位时等于 $K_r(zlm)$。

## 还需验证缩模后的行估计

对于 $q\mid r,\ r\mid qj$ 和单位 $z$，任意 $|v_l|\le1$， $l\asymp X$， $1\le X\le N$，有

```math
\sum_m W(m/M)\left|\sum_l v_l U_r(z;l,m)\right|^2
\ll n^{o(1)}(MX+X^2\sqrt r). \qquad (3)
```

对 $m$ 泊松。若 $p$ 不整除两短变量中的任一个，完整相关的单位部分用 [Maynard 引理 14.1](https://arxiv.org/pdf/2006.08250#page=69)，零点只添 $p^{-2}$。若至少一边的短变量被 $p$ 整除，该边局部函数为 $1/p-\mathbf1_{p\mid m}$，其绝对和至多二，另一边一致有界，故相关为 $O(1)$。于是仍可用 $n^{o(1)}\sqrt r\sqrt{(r,h,l-v)}$，这里 $l,v$ 是展开的两个短变量。按上轮对约数计数，得 (3)，因为 $X < \sqrt r$。原单位行与延拓行用的短权均可取任意子集。

## 大修正项可以整批丢弃

在 $j$ 的素因子上展开 (2)，三个修正项各自涉及的素数之积依次记为 $a,b,c$。记 $d=abc,\ j=dj'$。这些因子两两互素。把原移位改记为 $z=\pm n/w$。 $q$ 大于两变量的支集，所以该处直接用 $U_q$。每项系数为

```math
\lambda_{abc}=\frac{\mu(a)\mu(b)}{ab}\prod_{p\mid c}(1+1/p).
```

约束为 $ac\mid m,\ bc\mid l$，余核为 $U_{qj'}(z/d^3;l,m)$。先固定一个 $j$。用 (3) 时去掉平方外的 $ac\mid m$，将 $l=bc l'$ 代入核及权，取 $X=N/(bc)$。平方根再乘 $|\lambda_{abc}|$，至多为

```math
n^{o(1)}\left(
 \frac{\sqrt{MN}}{ab\sqrt{bc}}
 +\frac{N(qj)^{1/4}}{ab\cdot bc\cdot d^{1/4}}
\right)
\ll n^{o(1)} d^{-1/2}\frac{qJ}{\sqrt M} B^{7\omega/2}.
```

特别是 $xy$ 的系数虽不小，短边已缩小了 $c$ 倍。每行仅有约数级项。全体 $d\ge B^\eta$ 的加权行在平方范数开方后，相对 $qJ^2/\sqrt M$ 省 $B^{\eta/2-7\omega/2-o(1)}$。这一步先用三角不等式分行，不需交叉项同号。

## 小修正全都回到同一个问题

对固定 $a,b,c$ 合计 $j'$，把 $m=ac m'$ 也代回，得到

```math
M'=M/(ac),\quad N'=N/(bc),\quad J'=J/d,\qquad
w'=wa^2b^2c,\quad z'=\pm n/w'.
```

因为 $z(ac)(bc)/d^3=z'$，模 $qj'$ 的两变量均不再有互素删点。且

```math
\frac{(qj)^3 w}{(ac)(bc)}=(qj')^3w'.
```

所以原长度乘积与实际分母的关系不丢失。新的 $M',N',J'$ 的指数偏差至多为 $\eta+\omega$， $w'\le B^{2\eta+\omega}$。原来的共同短权仍为光滑倍比窗乘同一个幂，常相位可吸收。

综上，只需对这些缩放后的参数、任意 $|\gamma_{j'}|\le1$ 和某个统一的 $\sigma>0$ 有

```math
\boxed{\left(\sum_m W(m/M')
\left|\sum_{j'\sim J'} \gamma_{j'}\sum_l V'(l)
 U_{qj'}(z';l,m)\right|^2\right)^{1/2}
\ll \frac{q(J')^2}{\sqrt{M'}} B^{-\sigma}.} \qquad (4)
```

权可吸收 $j'$ 的筛选，仍要求 $qj'$ 平方自由且与 $nw'$ 互素。事实上乘回系数及尺度只付

```math
\sum_{a,b,c}|\lambda_{abc}|\frac{\sqrt{ac}}{d^2}
\ll \sum_{d\ge1}\frac{\tau(d)^{O(1)}}{d^{3/2}} < \infty .
```

由 (1)，对 (4) 展开平方后，只出现于一个模数的素数上，完整相关的零频严格消失。任意局部频率无须再扣去非单位短变量或 $m=0$ 项。除去原问题的单位条件依靠 (2) 与 (3)，单独延拓而忽略修正并不能推出结论。

## 核验与下一步

[CleanKernel.lean](../lean/CleanKernel.lean) 的 `B33.clean_masks`、`B33.clean_shift`、`B33.clean_volume`、`B33.clean_discount`、`B33.clean_support`、`B33.clean_frequency` 核验修正恒等式、移位、尺度、指数折扣、支集预算与正交后的方程。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/CleanKernel.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。[有限检验](../scripts/clean_kernel.py)用 `python -B scripts/clean_kernel.py` 检验不超过 43 的所有素数、单位参数一，式 (1) 与 (2) 各 8257 对，复数绝对误差均小于十亿分之一。有限检验只用于查错。解析归约未形式化，(4) 及完整命题未证。下一步用 (1) 把平方写成普通 Kloosterman 和的平移相关，检验完整的公共素模平均能保留哪些相位。
