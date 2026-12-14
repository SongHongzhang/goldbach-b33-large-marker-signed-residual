# 让两种符号都出现在实际入选的标记对中

**第 40 轮，2026-12-14。** [上轮](039-isolated-signs.md)的下界来自没有标记的整数。这次强制两侧都出现超过第二门槛的素数。将隔离除数的一个因子与较大的标记放在一起求平方，就能使用一块在[第 12 轮](012-two-short-divisors.md)范围之外的矩形。

## 同一行内的两种符号

设 $L=\log(2n)$， $U=\lfloor n^{1/16}\rfloor$， $B=\lfloor n^{1/3}\rfloor$， $C(k)=\sum_{d\mid k,\ d\le U}\mu(d)$。只取下列素数对

```math
n^{0.4845} < p\le n^{0.485},\qquad n^{0.483} < q\le n^{0.484}.
\qquad (1)
```

这里 $pq^{5/2}>n^{1.692}$，超过第 12 轮的 $n^{27/16}$。以每对 $(p,q)$ 为一行。对每个充分大的整数 $n$，除去满足 $\sum 1/(pq)=o(1)$ 的一组行，所有剩下的行对 $\sigma=\pm1$ 同时满足

```math
\#\{(u,v): pu+qv=n,\ u,v>B,\ C(u)=1,\ C(v)=\sigma\}
\gg\frac{n}{pq} L^{-2+0.012}.
\qquad (2)
```

例外是按素数对的倒数权衡量，可依赖于 $n$。矩形全体的倒数和趋于正常数，见[第 9 轮式 (7)](009-balanced-cutoff.md)及分部求和。乘以两边的对数后，每种符号在整个矩形中的质量都 $\gg nL^{0.012}$。

## 改造左侧隔离除数

取 $W=\log L$， $y=\exp(L^{0.8})$。沿用第 39 轮的右族 $\mathcal B_\sigma=\mathcal A_\sigma(n)$，每个 $b$ 在 $(U/2,U]$ 中且 $\mu(b)=\sigma$。左族 $\mathcal A$ 也在这个区间，取

```math
a=rd,\quad d=st,\quad
R < r\le 1.2R,\quad U/(2R) < d\le U/(1.2R).
```

其中 $r,t$ 是素数。让 $R$ 从 $n^{0.017}$ 开始按比值 $1.2$ 增长，只计 $1.2R\le n^{0.018}$。令 $s$ 为 $j$ 个互异素数的乘积，素数在 $(y,\exp(L^{0.9})]$， $j$ 为相邻整数 $\lfloor0.002W\rfloor,\lfloor0.002W\rfloor+1$ 中的偶数。要求 $(a,n)=1$。由于 $s=n^{o(1)}$， $t$ 比 $r$ 大，且 $r$ 比 $s$ 的每个素因子大，故分解唯一， $\mu(a)=1$。

与上轮式 (4) 一样， $s$ 的倒数和至少 $L^{0.006}$，固定 $s,R$ 后 $t$ 的倒数和 $\gg 1/L$。所有完整区间里的 $r$ 的倒数和 $\gg1$。要求与 $n$ 互素仅排除总倒数和 $O(L/y)$ 的素数。逐个 $a$ 选 $b$ 时，可再要求 $(a,b)=1$。故

```math
K_\sigma=\sum_{\substack{a\in\mathcal A,\ b\in\mathcal B_\sigma\\(a,b)=1}}\frac1{ab}
\gg L^{-2+0.012}.
\qquad (3)
```

两族仍满足 $\tau(a),\tau(b)\ll L^{0.002}$，每个素因子都大于 $y$。左侧额外引入的素因子并没有多花一次对数，因为 $r$ 在固定指数宽度内求和。

## 对计数作逐行平均

令 $N_{pq}$ 数所有 $0 < m < n$ 及 (3) 中的 $(a,b)$，要求 $pa\mid m$， $qb\mid n-m$。暂不要求商大于 $B$，也不要求约数唯一。证明存在绝对常数 $c>0$ 使

```math
\sum_{p,q}\left|N_{pq}-\frac n{pq}K_\sigma\right|\ll n^{1-c}.
\qquad (4)
```

固定一个 $R$。将差值乘任意模长至多一的 $\omega_{pq}$，令 $x=pr$。由于 $r< p$，每个 $x$ 对应唯一的 $p,r$。 $d$ 的区间只依赖 $R$，其权不依赖 $x$。注意 $r$ 与右侧 $b$ 可能不互素，故必须保留 $(x,qb)=1$，同时要求 $(d,b)=1$。这两个条件恰好恢复所需的互素性。左商与右商的剩余变量为 $k,l$，方程是

```math
xdk+qbl=n.
```

按第 12 轮的平滑与泊松步骤取 $\eta=10^{-5}$，在 $m/n$ 上平滑两端。有限计数和主项的端点误差均至多 $n^{1-\eta+o(1)}$，因为合并同一 $m$ 后重数至多是固定次约数幂，主项按调和和控制。对 $k$ 在模 $qb$ 的一个类上泊松，零频给出平滑积分乘 $n/(xdqb)$，恢复积分一后就是 (4) 的主项。

将 $x,q,d,b$ 分别按倍比尺度 $P,Q,D,J$ 分块。令 $H=PQDJ/n$， $T=Hn^{2\eta}$。按[第 7 轮](007-dense-rectangle.md)的分部积分尾界，只需保留 $1\le |h|\le T$。提出 $1/H$ 后，每项相位及振幅分别为

```math
e_{qb}(nh\overline d\,\overline x),\qquad
\frac{PQDJ}{xdqb}\widehat\psi\left(\frac{hn}{xdqb}\right),
```

其中 $e_v(t)=\exp(2\pi it/v)$， $\psi$ 是平滑截断。振幅在 $x$ 区间上的绝对上界与总变差之和为 $O(n^{2\eta})$。

在 $x,q$ 上用柯西，外权 $\omega_{pq}$ 随 $x,q$ 确定。内和模平方非负，故 $x$ 可以放宽到整段整数，并在每个内项上保留 $(x,qb)=1$。第 12 轮式 (5)、(6) 的完成求和此时原样适用。具体地，两个内项的公共模数为 $v=qb_1b_2$，差相位为 $e_v(A\bar x)$，有

```math
Ad_1d_2\equiv n\Delta\pmod v,\qquad
\Delta=h_1b_2d_2-h_2b_1d_1 .
```

对角 $\Delta=0$ 只有 $DJT n^{o(1)}$ 对，按三因子乘积计数即可。其余用 [Pascadi 引理 3.7](https://arxiv.org/pdf/2304.11696#page=10) 的完全和界和第 12 轮的区间展开，每段 $x$ 和的界为

```math
n^{o(1)}\left(\sqrt Q J+P\frac{(n\Delta,q)}q\right).
```

固定六个内变量，公因子比对 $q$ 求和至多 $n^{o(1)}$。这一计算仅用 $q$ 是素数且不整除 $d_i$，没有要求放宽后的 $x$ 是素数。计入变差，乘回柯西外因子及 $1/H$，与第 12 轮式 (7) 相同，本块非零频除以 $n$ 后的模平方至多

```math
n^{6\eta+o(1)}\left(\frac H{DJ}+\frac{H^2}Q+\frac{H^2\sqrt Q J}P\right).
\qquad (5)
```

现在 $P\ll n^{0.503}$， $D\ll n^{0.0455}$，且 $PD\ll n^{0.485+1/16}$， $Q\ll n^{0.484}$， $J\le n^{1/16}$。三项依次为

```math
\frac{PQ}n\ll n^{-0.013},\quad
\frac{(PD)^2QJ^2}{n^2}\ll n^{-0.296},\quad
\frac{(PD)D Q^{5/2}J^3}{n^2}\ll n^{-0.0085}.
```

这里把 $r$ 并到外层，第一项增大，第三项减少一个 $r$ 因子。三个指数都能吸收 $6\eta$。对各尺度和 $R$ 求和后，选取差值的符号为 $\omega_{pq}$ 即证 (4)。

## 从加权重数到不同的解

对固定 $(a,b)$，先看全部 $a\mid m,b\mid n-m$ 的数列，长度 $n/(ab)+O(1)$。由上轮式 (2) 及其隔离论证，除去比例 $o(1)$ 后， $a,b$ 分别是 $m,n-m$ 在 $(U/\exp(L^{0.01}),U]$ 中的唯一除数，并且 $C(m)=1,C(n-m)=\sigma$。这里取完整区间 $0 < m < n$，上轮的计数只要求数列足够长、步长符合条件。还可删去 $m\le n^{0.9}$ 或 $n-m\le n^{0.9}$，再损失 $o(1)$ 比例。

每个坏点至多对应四个标记对，因为 $m$ 或 $n-m$ 各至多有两个超过 $X=n^{7/16}$ 的素因子。因此坏重数 $B_{pq}$ 满足

```math
\sum_{p,q}B_{pq}=o(nK_\sigma).
```

这是先在整条数列上计坏点，再用标记数上界。无需对已经限定了 $p,q$ 的短数列应用稀疏支集估计。若 $N_{pq}-B_{pq}< nK_\sigma/(2pq)$，则

```math
\frac{nK_\sigma}{2pq}
\le\left|N_{pq}-\frac{nK_\sigma}{pq}\right|+B_{pq}.
```

由 (3)、(4)，这些行的 $1/(pq)$ 之和为 $o(1)$。取两种符号的坏行并集仍然如此。在其余行中，每个好点的 $a,b$ 唯一。取 $u=m/p,v=(n-m)/q$，两者均超过 $B$，且因 $p,q>U$，有 $C(u)=C(m),C(v)=C(n-m)$。这证明了 (2)。

## 与原积分的关系

上述点的两个商也小于 $n^{2/3}$。任一侧不可能有另一个大于 $n^{59/128}$ 的素因子，否则它与已经选定的标记及隔离除数的乘积超过 $n$，因为 $1/16+0.483+59/128>1$。这不排除较低门槛以上的其他标记。

将每个商的短除数求和后，原积分中加法频率恰好相加为 $n$ 的这些项各带 $(\log p)(\log q)C(u)C(v)I_n(0)$。宽弧总长度 $\ll B^2L^2/n=o(1)$，所以 $I_n(0)=1-o(1)$。因此下界对这一组真实入选项也成立。它没有控制频率和不等于 $n$ 的项，更没有确定整行正负相抵的结果。

## 严格核验范围

[AttachedPrime.lean](../lean/AttachedPrime.lean) 的 `B33.attached_budget`、`B33.attached_unique`、`B33.no_extra_marker`、`B33.deficient_rows` 核验指数预算、外层分解唯一性、额外标记排除和坏行计数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/AttachedPrime.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。泊松求和、完全和界、计数和渐近估计属于纸面推导。下一步要检验原莫比乌斯权中能提取中等大小因子的部分是否也能这样逐行消去。
