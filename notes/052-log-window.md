# 把平方根前的固定幂次间隔缩到对数间隔

**第 52 轮，2026-12-14。** 在[第 48 轮](048-moving-short.md)的第二次平方中，分数相等的项决定了最短可用长度。这里把公因子留在短权里，并在相等的分数上按频率的实际权求和。这样可以只用对数幂支付临界项的损失。

## 结论与量词

沿用第 48 轮的 $X=n^{7/16}$， $B=\lfloor n^{1/3}\rfloor$， $U=\lfloor n^{1/16}\rfloor$， $L=\log(2n)$ 以及

```math
P_I(y)=\sum_{\substack{qv=y,\ v>B\\ q\in I,\ q\ {\rm prime}}}
\gamma_q \sum_{j\mid v,\ j\le U}\mu(j).
```

给定 $A,C>0$，有 $K=K(A,C)>0$。设 $X < Q_\star\le n^{0.5005}$， $I\subseteq(X,Q_\star]$， $|\gamma_q|\le L^C$。当 $|\alpha_m|\le L^C\tau(m)^C$， $|\beta_t|\le L^C\tau(t)^C$ 时，逐整数有纸面估计

```math
\left|\sum_{\substack{mt < n\\ V\le t\le n^{0.109}}}
\alpha_m\beta_t P_I(n-mt)\right|
\ll_{A,C} n L^{-A},
\qquad V=\max\left(n^{0.055},\frac{Q_\star^2 U}{n} L^K\right).
\qquad (1)
```

因此[第 51 轮式 (1)](051-rough-count.md)对 $Q_\star=\sqrt n/L^{K'}$ 也成立，其中 $K'$ 随所求的节省和权的幂次选取。先把该轮有限次区间分离的代价计入 $A,C$，再取 $2K'\ge K$ 且 $K'>51$，即可覆盖 $U < t\le n^{0.109}$。在 $p>q>X,\ pq>n/L^{51}$ 上仍有 $p>\sqrt n$，故左权仍在 $[-8,1]$ 内，左侧绝对质量仍为 $O(n)$。对更大的 $Q_\star$，式 (1) 会提高短端下限，不能直接作上述替换。

对 $n^{0.064}\le t\le n^{0.109}$，取[第 50 轮式 (3)](050-long-window.md)中的 $(\sigma,\ell,b)=(0.5005,0.064,0.109)$ 即可。以下只考虑到 $n^{0.064}$ 的一段。

## 短变量不除去与目标共有的因子

将原变量写成 $m_0,t_0,j_0$。如[第 17 轮](017-right-cancellation.md)去掉 $v>B$ 的限制，代价至多 $n^{0.5005+1/3+o(1)}$。始终保留 $m_0t_0 < n$。固定很小的 $\kappa>0$，删去 $s=(qj_0,n)>n^\kappa$，按 $s\mid m_0t_0$ 及每个频率的约数界，代价至多 $n^{1-\kappa+o(1)}$。余下 $q\nmid n$，且非零权使 $s$ 平方自由。

写 $t_0=l^2t$， $t$ 平方自由。先删去 $l>L^D$，其中 $D$ 随 $A,C$ 选取。实际频率 $r=m_0t_0$ 是某个这样的 $l^2$ 的倍数，故至多有 $O(nL^{-D})$ 个。每个 $r$ 的总绝对权至多 $L^{O_C(1)}(\tau(r)\tau(n-r))^{O_C(1)}$。两次柯西和[约数矩](008-one-small-modulus.md)使总代价至多 $nL^{O_C(1)-D/2}$。

令

```math
d_0=(s,t),\quad b=s/d_0,\quad j_0=b d_0 j,\quad
z=n/b,\qquad m=l^2m_0/b .
```

因 $(b,t)=1$，原同余保证 $m$ 为整数。只固定 $l$ 和平方自由的 $b\mid n$，不固定 $d_0$。反向要求 $l^2\mid bm$， $(b,t)=1$， $(j,n)=1$， $d_0\mid(t,z)$， $(d_0,b)=1$， $bd_0\le n^\kappa$， $bd_0j\le U$。这些条件正好恢复原来的分解。特别地， $d_0\mid mt$ 且 $d_0\mid z$， $(d_0,qj)=1$，所以

```math
bmt\equiv bz\pmod {bd_0qj}
\quad\Longleftrightarrow\quad mt\equiv z\pmod {qj}.
```

在外权上保留 $l^2\mid bm$，以 $\tau(b)^C$ 归一化。在短权上以 $\tau(l^2)^C$ 归一化。除去常数 $\mu(b)$，内权为 $\mu(j)$ 乘归一化的短权，再乘

```math
\mathbf1_{(b,t)=1}\!
\sum_{\substack{d_0\mid(t,z),\ (d_0,b)=1\\ bd_0\le n^\kappa,\ bd_0j\le U}}\mu(d_0).
\qquad (2)
```

总额外因子至多 $\tau(t)$。短段 $t\sim T$ 按上端点向下切分，有 $V/l^2\le T\le n^{0.064}$， $M=z/T$。用第 17 轮的几何和分离 $mt < z$，始终保留 $mt\ne z$。还原时对 $l\le L^D$ 逐个相加，对 $b$ 用 $\sum_{b\mid n}\tau(b)^C/b\ll L^{O_C(1)}$。总共只需固定次对数。若再把 $t$ 除以 $d_0$，下面式 (6) 会多付一个 $d_0$，而 $d_0$ 未必只有对数大小。

## 在第一次平方中删项

按第 48 轮式 (2) 在 $m$ 上用柯西，对 $q\sim Q$、 $X\le Q\le Q_\star$ 估计光滑平方和。目标是 $MT^2 L^{-D_1}$，其中 $D_1$ 在 $D$ 及还原成本确定后选取。记

```math
g=(j_1,j_2),\qquad c=(t,t').
```

仍按第 48 轮删除 $t=t'$，以及 $t,t',t-t'$ 中有一个的 $z$ 素因子部分超过 $n^\kappa$ 的项，代价有固定幂次节省。现在还要删去 $g$ 或 $c$ 大于 $L^{D_2}$ 的项。

对 $c$，固定公因子候选 $c$ 后，至多有 $O(T^2/c^2)$ 对。对 $g$，有 $g\mid t-t'$ 且 $(g,t)=1$。因差非零，固定 $g$ 后至多有 $O(T^2/g)$ 对，每对的 $mt\equiv z\bmod g$ 只容许 $O(M/g)$ 个 $m$，这里 $g\le T < M$。所以两类合计涉及 $O(MT^2 L^{-D_2})$ 个三元组。

给定三元组，所对应各项的总绝对权至多为

```math
L^{O_C(1)}
\big(\tau(t)\tau(t')\tau(|mt-z|)\tau(|mt'-z|)\big)^{O_C(1)}.
```

这里 $m=0$ 无解，其余两个差均非零。此界对三元组求平方和至多为 $MT^2 L^{O_C(1)}$。用柯西分开两侧后，按 $r=|m|t\ll z$ 合并，一侧只需对 $\tau(r)$ 和 $\tau(|r\pm z|)$ 用固定阶矩，零差不计。故删除成本至多 $MT^2 L^{O_C(1)-D_2/2}$，取足够大的 $D_2$。

在剩下的非对角上，补回等号也不新增解。写 $j_1=gu,j_2=gv$。零频先展开两份 (2)，固定其余指标，则 $u$ 端仍是完整的和

```math
\sum_{\substack{u\le U/(bd_0g)\\ (u,gvnt)=1}}\frac{\mu(u)}u.
```

上端至少 $U n^{-\kappa} L^{-D_2}$。因此第 17 轮的受限莫比乌斯估计仍给任意次对数节省，两份 (2) 的除数个数在 $t,t'$ 上按矩计入。到非零频才把 $u,v$ 分到各自的倍比段 $R_1,R_2\le U/(bg)$，并用几何和分离 $u\le U/(bd_0g)$。归一化后 $u$ 端模长至多一，短端总额外权仍至多 $\tau(t)$，积分花 $O(L)$。另一端 $v,t'$ 同在内层。

## 第二次平方的相等分数

沿用第 48 轮式 (3) 的相位、分色与放宽。写

```math
\begin{gathered}
x=q_1u,\quad w=q_2,\quad t=cf,\quad t'=cd,\quad d=f-ga,\quad a\ne0,\\ H_0=gQ^2R_1R_2/M,\quad H=H_0n^\eta,\quad Y_0=T^2 R_2/g,\quad
Y=Y_0/c^2,\quad P_0=Q^2R_1 .
\end{gathered}
```

对 $x,w$ 用柯西后，外权平方和是 $O(P_0 L^{O_C(1)})$，因为 $x$ 在原支集唯一确定 $q_1,u$。记放宽后的内和模平方合计为 $\mathcal B$，包括至多 $c$ 个单位类。原非零频块的界为

```math
L^{O_C(1)}\sqrt{P_0\mathcal B}/H_0 .
\qquad (3)
```

保留光滑振幅。对 $0 < |h|\le H$，其模长至多 $O((1+|h|/H_0)^{-2})$，截断以外仍按任意次分部积分处理。分数 $ha/(fvd)$ 相等时，在每个外点直接对这些项取绝对值。分母 $N_1=fvd$ 都在同一比值不超过八的区间。设 $D_0=(ha,N_1)$，与该项相碰的另一分母必为 $b' N_1/D_0$， $1\le b'\le 8D_0$。其分解数至多是该分母约数个数的平方，分解给出后 $a'=(f'-d')/g$ 和 $h'$ 已定。两份短权、染色权及分解数都可由

```math
L^{O_C(1)} \big(\tau(c)\tau(N_1)\tau(b')\big)^{O_C(1)}
```

控制。对 $b'$ 按矩求和，代价为 $D_0$ 乘固定次对数。由 $(a,fd)=1$，有 $D_0\le(h,N_1)(a,v)$。

对任意 $H_0>0$ 和正整数 $N_1$，

```math
\sum_{h\ge1}\frac{(h,N_1)}{(1+h/H_0)^2}\le H_0\tau(N_1).
\qquad (4)
```

事实上以 $\sum_{l'\mid(h,N_1)}l'$ 控制公因子，对每个 $l'\mid N_1$ 在正倍数上用递减函数的积分或望远镜求和即可。负频率同样处理。这一步将碰撞所付的频率总量从 $H$ 降到 $H_0$。

固定任意正整数 $J$，再按 $l'\mid(a,v)$ 展开得

```math
\sum_{v\le R_2}\tau(v)^J(a,v)
\ll_J R_2 L^{O_J(1)}\tau(|a|)^{J+1}.
```

固定 $a$ 后， $f,d=f-ga$ 各自无重复，均在 $[1,T/c]$ 内。柯西和约数矩给 $\sum_f\tau(f)^J\tau(d)^J\ll_J(T/c)L^{O_J(1)}$。最后对 $0 < |a|\le T/(gc)$ 用矩。计入外点和单位类，得到

```math
\mathcal B_{\rm equal}
\ll P_0 c H_0 Y\,L^{O_C(1)}\tau(c)^{O_C(1)}.
\qquad (5)
```

由 $P_0Y_0/H_0=MT^2/g^2$，代入 (3) 后，除以 $MT^2$，除固定次对数和 $\tau(c)$ 的幂外只剩 $g^{-2}\sqrt{H_0/(cY_0)}$。而

```math
\frac{H_0}{Y_0}=\frac{g^2 Q^2 R_1}{zT}
\le\frac{g Q_\star^2 U}{nT}\le g l^2 L^{-K}.
\qquad (6)
```

因 $g,c\le L^{D_2}$、 $l\le L^D$，最后选 $K$ 即可覆盖这些合计和所需的节省。

## 分数不等的谱项

只对分数不等的项作光滑傅里叶分离。第 48 轮式 (4) 的重数证明原样适用。原先用 $H\le Y$ 简化括号，这里由 (6) 有 $H/Y\le n^{\eta+o(1)}$，故 $Y^2+HY$ 至多多花 $n^{\eta+o(1)}$。这一损失只出现在谱项。

再次核对 [Lichtman 定理 1.8，式 (1.8) 至 (1.9)](https://arxiv.org/pdf/2309.08522#page=5)。模条件取一，光滑变量按原文顺序取 $w,x$，大参数取 $z$，负号用共轭， $r=cd_1d_2,\ s'=f_1v_1f_2v_2$ 互素。分离后的光滑导数和支集仍按[第 43 轮](043-modulus-average.md)处理。第一组和用第 48 轮式 (4) 的受限平方范数，仍有 $z^\theta(1+N^\theta/H)$ 的代价，其中 $N\asymp HY T/c$， $\theta=7/32$。

用第 48 轮末节的记号，取 $7/16\le\rho\le0.5005$， $i,j\le1/16$， $\xi\le0.064$。忽略 $O(\kappa+\eta)$ 及定理可调的指数损失，四个谱指数均至多 $-0.019$。这里没有要求 $h_\star < u_\star$，因为相等的分数已另行处理。先取 $\kappa$ 充分小，再取定理中的损失参数充分小，最后取 $\eta$ 充分小以同时满足导数条件。谱项仍有固定幂次节省。于是 (3) 连同零频、删项和还原给出 (1)。

## 严格核验范围

[LogWindow.lean](../lean/LogWindow.lean) 中 `B33.keep_short` 核验保留短变量的同余等价， `B33.multiple_tail` 和 `B33.gcd_tail` 核验 (4) 对任意有限上限的界， `B33.log_spectrum` 核验四个谱指数， `B33.log_join` 核验长段衔接。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/LogWindow.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计尚未形式化。下一步将 $Q_\star$ 略提高到平方根以上，检查 $U < t < V$ 的遗漏能否用补除数和[第 29 轮](029-narrow-band.md)的筛法处理。完整单边下界仍未证。
