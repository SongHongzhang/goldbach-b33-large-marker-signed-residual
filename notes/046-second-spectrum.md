# 第二次平方中的模数平均

**第 46 轮，2026-12-14。** [上轮](045-high-rows.md)计数时，特意给短除数添了一个素因子，使它比 $U$ 长。现在回到任意短变量，补上长度接近 $U$ 时的缺口。做法是在[第 15 轮](015-two-stage-dispersion.md)的第二次平方中保留两个外变量的平均。两份短变量的公因子既会缩短求和，也会引入剩余类条件，下面分别计入。

## 可用的双线性估计

令 $X=n^{7/16}$， $U=\lfloor n^{1/16}\rfloor$， $B=\lfloor n^{1/3}\rfloor$， $L=\log(2n)$，并记

```math
P_I(y)=\sum_{\substack{qb=y,\ b>B\\q\in I,\ q\ {\rm prime}}}
(\log q)\sum_{j\mid b,\ j\le U}\mu(j).
```

对任何区间 $I\subseteq(X,n^{0.468}]$，常数 $A,C>0$，任意满足 $|\alpha_m|\le L^C\tau(m)^C$， $|\beta_t|\le L^C\tau(t)^C$ 的复系数，有逐整数纸面估计

```math
\left|\sum_{\substack{mt < n\\ n^{0.0005}\le t\le n^{3/32}}}
\alpha_m\beta_t P_I(n-mt)\right|\ll_{A,C} nL^{-A}.
\qquad (1)
```

[第 27 轮](027-pooled-energy.md)允许在较低的标记段取更长的短变量。这里的新范围包括 $n^{0.455} < q\le n^{0.468}$ 和完整的 $n^{0.0005}\le t\le U$。两端系数必须分离。特别地，按[第 28 轮](028-prime-boundary.md)在最小素因子处配对，对任意同样受约数幂和对数幂控制的 $\lambda_p$ 有

```math
\sum_{\substack{pa < n\\a>B}}\lambda_p
\left(C_U(a)-\mathbf1_{P^-(a)>n^{0.093}}\right)P_I(n-pa)
\ll_{A,C}nL^{-A}.
\qquad (2)
```

其中 $C_U(a)=\sum_{d\mid a,\ d\le U}\mu(d)$。事实上该轮配对产生的变量小于 $n^{0.0005+0.093}$。若 $p$ 为超过 $\sqrt n$ 的素数，则保留下来的左商至多有五个素因子，计入重数。右商仍有符号。

## 先限定要处理的长度

对 $t>n^{0.0626}$ 沿用[第 27 轮式 (2)](027-pooled-energy.md)及其恢复步骤。取出该轮的公因子 $s\le n^{0.00001}$ 后，短段上端的指数 $\xi$ 满足 $0.06254\le\xi\le3/32$。记 $q,j$ 的尺度指数为 $\rho,\iota$，归约后右端整数 $z$ 的指数为 $\zeta\ge0.9999$， $h_0=2\rho+\iota+\xi-\zeta$。用 $\rho\le0.468,\iota\le1/16$，五项分别为

```math
\begin{aligned}
\iota-\xi&\le-0.00004,\quad
2\rho+2\iota-\zeta-\xi\le-0.00144,\quad
h_0-\xi\le-0.0014,\\ 2h_0+(\xi-\rho)/2&\le-0.0024,\quad
2h_0-\rho\le-0.2833 .
\end{aligned}
```

同素数的处理只需 $t,t' < q$，至多一条素数同余的模数仍远小于 $z/T$，加回平均时仍有 $U^2 T/z\ll n^{-0.7}$。故该段成立。

对 $t\le n^{0.0626}$ 先作[第 17 轮末节](017-right-cancellation.md)的归约。那里先丢掉 $(qj,n)>n^{0.0001}$ 的项，再把公因子分别从 $m,t$ 端取出，最后用几何和分离区间。于是只需在该轮式 (2) 中估计

```math
\sum_{m\le2M}\alpha_m
\sum_q\gamma_q\sum_{\substack{j\le V\\(j,b_0z)=1}}\mu(j)
\sum_{\substack{t\sim T\\ mt\equiv z\bmod qj\\mt\ne z}}\beta_t ,
\quad M=z/T.
\qquad (3)
```

目标是将 (3) 控制在 $O_{A,C}(zL^{-A})$。此处 $n^{0.9999}\le z\le n$， $n^{0.06}\le V\le U$， $1\le b_0\le n^2$， $q\sim Q$ 为不整除 $z$ 的素数， $X\le Q\le n^{0.468}$， $|\gamma_q|\le L^C$。倍比段取上端的一半到上端。短段上端至少为 $n^{0.0004}$。

可以在证明内和的平方界时只处理平方自由的 $t$，允许把下端再降到 $n^{0.0003}$。确实，唯一写成 $t=f^2 t_0$， $t_0$ 平方自由。若 $f>n^{0.00001}$，用 $mt\ne z$，模数 $qj$ 都是非零整数的约数，按 $f$ 求和代价 $\ll zn^{-0.00001+o(1)}$。其余把 $f^2$ 并入 $m$，得到 $M'=Mf^2$， $T'=T/f^2$。新外权的平方和仍至多 $ML^{O_C(1)}$，因为只支于 $f^2$ 的倍数。以 $\tau(f^2)^C$ 归一化短权后，若内和平方有任意次对数节省，则乘回的尺度是

```math
\sqrt{MM'}T'\tau(f^2)^C=z\tau(f^2)^C/f .
```

按[第 8 轮](008-one-small-modulus.md)的约数矩，求和只花固定次对数。以下在新尺度上仍记 $M,T,t$。

## 第一次平方

用第 17 轮的非负光滑上界，对 (3) 在 $m$ 上作柯西。目标是对任意 $D>0$ 将内和平方和控制在 $O_D(MT^2L^{-D})$。其中 $t=t'$ 由排除 $mt=z$ 给出 $MTn^{o(1)}$。 $t\ne t'$ 时，放回被排除的等号仍不可能命中，且两个素数不同。

把 $j$ 分成 $j\le n^{0.0002}$ 和其上的倍比段，分别估计平方。写 $j_1=gu,j_2=gv$， $g=(j_1,j_2)$，则 $g,u,v$ 两两互素， $g\mid t-t'$。泊松零频按[第 17 轮式 (3)](017-right-cancellation.md)，这次在 $g\le n^{0.0001}$ 时用受限莫比乌斯和，因为初段上端和其余段两端除以 $g$ 后至少为 $n^{0.0001}$。更大的 $g$ 用 $\sum g^{-2}$ 的尾部。初段非零频尺度指数至多 $2(0.468)+0.0004+0.0626-0.9999=-0.0009$，可略去。

其余段记 $j_i\sim J$，固定 $g$。置

```math
R=J/g,\quad K=T/g,\quad H_0=Q^2J^2/(gM),\quad H=H_0 n^\eta,
\quad x=q_1u,\quad w=q_2,\quad t'=t-gk .
```

只需 $0 < |h|\le H$ 的频率， $0 < |k|\le K$。如 $H < 1$ 则跳过。按[第 15 轮式 (5)](015-two-stage-dispersion.md)，有整数 $Z,l,b$ 满足

```math
tl=1+gZ,\qquad t'Z=k+wvtb.
```

提出 $1/H_0$ 后，除去光滑因子，余下相位是 $e_{wvt}(hzZ\bar x)$。光滑因子是常数倍的

```math
\frac{Q^2R^2}{xwv}\widehat\Psi\left(\frac{hM}{gxwv}\right)
e\left(\frac{hz}{gxwvt}\right).
```

在 $x\asymp QR,w\asymp Q$ 上，对 $Q^2R/(xw)$ 的第 $i$ 阶导数为 $O_i(n^{i\eta})$，因为 $z=MT$。

## 第二次平方及所需的节省

对 $(x,w,t)$ 用柯西。原支集上 $x$ 唯一确定 $q_1,u$，而 $w$ 的权 $\gamma_w$ 与 $v$ 无关。记 $P_0=Q^2RT$， $P_1=RKH$，记内层 $(v,k,h)$ 之和的模平方合计为 $\mathcal B$。所求的非零频上界为 $n^{o(1)}\sqrt{P_0\mathcal B}/H_0$。因

```math
P_0 P_1/H_0=(MT^2/g^2)H,
```

只需对某个固定 $\delta>0$ 证明

```math
\mathcal B/P_0\ll (RK)^2 g^2 n^{-\delta}.
\qquad (4)
```

这给出 $MT^2 n^{-\delta/2+o(1)}/g$，可以合计 $g$。

固定 $t$，在内和先按 $c=(t,t')=(t,k)$ 分组，只有 $\tau(t)$ 种，允许分别平方。令

```math
t=cf,\qquad t'=cd,\qquad k=ca,\qquad d=f-ga .
```

两份短变量都平方自由，故 $(c,f)=(c,d)=(d,f)=1$。又 $(d,v)=(c,v)=1$， $(a,d)=1$。以下用 $\rho,\iota,\xi,\zeta,\gamma,\chi$ 表示 $Q,J,T,z,g,c$ 的以 $n$ 为底的对数，写

```math
h_\star =2\rho+2\iota+\xi-\zeta-\gamma,\qquad u_\star =\iota+\xi-2\gamma .
```

即 $H_0,RK$ 的指数。忽略的平滑损失均可令 $\eta$ 足够小来吸收。

先看第 15 轮的逐模完成界。碰撞项是该轮全部碰撞的子集，对每个 $t$ 至多 $P_1n^{o(1)}$ 对，贡献相对于 (4) 的指数至多 $h_\star -u_\star -2\gamma\le-0.0014$。其余项每组 $k$ 都少一个 $c$ 因子，所以该轮式 (6) 中的 $P_1^2$ 可改成 $P_1^2/c^2$。其中 $1/Q$ 项因 $2h_\star -\rho\le-0.22$ 总是足够。若

```math
2h_\star +(\xi-\rho)/2-2\chi-2\gamma\le-0.001,
```

则逐模界已足够。否则由 $\rho\le0.468,\ \iota\le1/16,\ \xi\le0.0626,\ \zeta\ge0.9999$ 可得

```math
\chi+2\gamma < 0.024,\qquad \xi>0.04,\qquad\iota>0.05 .
\qquad (5)
```

这里只在能用逐模界的组里完成单个变量。以下处理 (5) 中尚未解决的组。

## 两个互素模数

在固定 $t,c$ 的内和中，先用[第 43 轮](043-modulus-average.md)的分色平均分开 $d$ 和 $v$ 的素因子。应用柯西把染色平均放到平方外面，权至多 $n^{o(1)}$。因此两组内项还满足 $(d_1d_2,v_1v_2)=1$。这里 $t'$ 与 $v$ 的互素限制本来就在内层。

原支集上 $x,w$ 都与 $c$ 互素，并且

```math
Z\equiv-\bar g\bmod c,\qquad dZ\equiv a\bmod wvf.
```

第二式是将 $t'Z=k+wvtb$ 的各项同时除以 $c$。因 $(c,wvf)=1$，中国剩余定理给出

```math
e_{wvt}(hzZ\bar x)
=e_c(-hz\overline{gwvfx})\,
 e_{wvf}(hza\overline{cdx}).
\qquad (6)
```

先固定 $x,w$ 模 $c$ 的两个单位类，第一项并入内系数。模一的因子约定为一。将两个外变量用非负光滑上界放宽到这些类中的整数。内项按 (6) 定义，保留 $(x,wvf)=1$， $(d,w)=1$，其余不涉及外变量的条件全部保留。原来 $w$ 是大素数， $x=q_1u$，所以这些条件恰好包含原有的交叉限制，特别是 $q_1\ne w$ 和 $(u,v)=1$。只依赖外变量的其他限制可在放宽时去掉。这里不用对新增的整数重建原来的 $l,Z$。

展开后第二项的相位差为

```math
e_{ws}\left(z\Delta\,\overline{rx}\right),\qquad
r=cd_1d_2,\quad s=fv_1v_2,\quad
\Delta=h_1a_1d_2v_2-h_2a_2d_1v_1.
\qquad (7)
```

恰有 $(r,s)=1$ 和 $(crx,sw)=1$。 $\Delta=0$ 与原来的分数碰撞等价，因为两边的分子、分母都已约去 $c$。扩大的外层也只有 $O(Q^2R)$ 对，直接对所有剩余类合计平凡界即可。以下只估非零差。

## 同一差值有多少组表示

如第 43 轮，将两项振幅的乘积按 $Q^2R/(xw)$ 作光滑傅里叶展开，截在 $n^{3\eta}$，每个系数有界，尾部可任意幂次小。固定一项、两个剩余类及差值的符号，将系数按 $(|\Delta|,r,s)$ 合并为 $b'$。有

```math
\|b'\|_2^2\ll n^{o(1)} H^2\left(Y^2+HY\right),\qquad Y=RK/c.
\qquad (8)
```

为证此式，固定 $r,s$，因 $c,f$ 已定， $d_i,v_i$ 至多有 $n^{o(1)}$ 种分解，且 $a_i$ 随即确定。可先对这些分解用柯西，再对每种分解分别估计同一差值上的重数。写 $A=|a_1|v_2$， $B'=|a_2|v_1$。在 $h_1,h_2$ 的方程中，两个系数的绝对值为 $A d_2,B'd_1$。分色和 $(a_i,d_i)=1$ 保证 $(A,d_1)=(B',d_2)=1$。故

```math
(A d_2,B'd_1)\mid (A,B')(d_1,d_2).
```

两个 $d_i$ 都与 $T/c$ 同阶。沿同一直线的整数解之差是约去系数公因子后的方向向量的整数倍，所以每个差值的重数至多

```math
\ll 1+H\,\frac{(A,B')}{\max(A,B')}.
```

乘以 $O(H^2)$ 个频率对，再合计 $A,B'\ll Y$。每对 $A,B'$ 的分解数仍为 $n^{o(1)}$，而对 $B'\le A$ 有 $\sum_{B'\le A}(A,B')/A\le\tau(A)$。交换次序处理另一半即得 (8)。直接把一个频率的长度当成重数上界会损失这里的节省。

## 模数平均的全部代价

用 [Lichtman 定理 1.8](https://arxiv.org/pdf/2309.08522#page=5)，光滑变量依次为 $w,x$，同余模数 $q_0=c$，大参数为 $z$，其余变量为 $|\Delta|,r,s$。条件 $(crx,sw)=1$ 与两单位类正是该定理的条件。这里按原文陈述调用一般同余模数的版本。原文[第 9 节](https://arxiv.org/pdf/2309.08522#page=35)和[第 10 节](https://arxiv.org/pdf/2309.08522#page=42)有些步骤只详写了模一的情形，作者将一般情形指向 Drappeau 第 4.2.3 节。本轮没有独立重证这部分。 $r,s$ 的尺度在 (5) 下都超过一，按倍比段分开。导数条件按第 43 轮，先选定理中的任意小损失参数，再取充分小的 $\eta$。记

```math
\begin{aligned}
p_\star &=\rho+\iota-\gamma,\qquad w_\star =\rho+p_\star ,\\ r_\star &=2\xi-\chi,\qquad s_\star =\xi-\chi+2(\iota-\gamma),\\ v_\star &=h_\star +u_\star +\xi-2\chi,\qquad m_\star =r_\star +s_\star .
\end{aligned}
```

这些依次给出 $x$、 $xw$、 $r$、 $s$、差值上界和 $rs$ 的尺度指数。差值上界取常数倍的 $H(K/c)(T/c)R$。有 $v_\star \le m_\star$，且 $H/Y\le g c n^\eta$。故 (8) 的指数至多 $2(h_\star +u_\star -\chi)+\gamma+\chi+O(\eta)$。

固定 $t$ 后，(4) 允许的平方和尺度为 $Q^2R(RK)^2g^2$ 再乘一个负幂。按模数平均定理的平方比较，两个单位类合计至多花 $c^4$，定理外因子再花 $c^3$，其第一组和再花 $c$。三组统一计入 $c^8$。同第 43 轮，对只含 $z$ 的素因子的下标用计数界，各子序列范数用 (8)。例外项中 $\theta$ 的系数为 $2\rho-r_\star -m_\star >0$，故可用 $\theta=7/32$ 作上界。置

```math
E=2(h_\star +u_\star -\chi)+\gamma+\chi+8\chi-2(w_\star +2u_\star +2\gamma).
```

归一化后的各项指数满足

```math
\begin{aligned}
E+\theta(\zeta+v_\star )+\rho+s_\star +m_\star +p_\star +r_\star &\le-0.027,\\ E+\theta(\zeta+v_\star )+\zeta+v_\star +r_\star +s_\star &\le-0.027,\\ E+\rho+s_\star +2\theta(w_\star +r_\star /2)
+(1-\theta)m_\star +(1-2\theta)(p_\star +r_\star ) &\le-0.179,\\ E+2p_\star +v_\star +r_\star &\le-0.406 .
\end{aligned}
```

例如第一行展开为 $(39\rho+90.5\iota+106.5\xi-74.5\gamma+41\chi)/16-2\zeta$，代入 $\chi\le0.024$ 即可。所有小幂损失都能吸收。合计 $t$ 和各 $c\mid t$ 即得 (4)。这就补足了第一次平方的非零频，结合零频、对角和前面的还原证明 (1)。

## 严格核验范围

[SecondSpectrum.lean](../lean/SecondSpectrum.lean) 的 `B33.two_components` 核验 (6) 前的两条同余，`B33.cross_gcd` 核验 (8) 所用的公因子整除，`B33.shared_part_switch` 和 `B33.second_spectral_cost` 核验逐模与模平均的指数和分界。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SecondSpectrum.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。外部模数平均定理和解析步骤尚未形式化。(2) 仍有一个带符号的商权。下一步在相同的标记范围检查余下小除数与长自由商的相关。
