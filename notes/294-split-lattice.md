# 用两个剩余类覆盖全部短因子

**第 294 轮，2026-12-16。** [上轮](293-affine-bands.md)要求短因子没有小素因子。这一限制可以去掉，短因子的长度还可从 $n^{0.010}$ 增至 $n^{0.080}$。关键是先对每条直线单独约分，把两条斜率的公因子分配到两个互素的模数中。固定的斜率只改变谱估计的水平，不增加需要计数的变量。以下为纸面推导。

## 逐整数估计

令 $L=\log(2n),\ U=n^{1/16},\ M=n/T$。沿用上轮的中心化列

```math
B_t(y)=\sum_{n^{7/16}< q\le Q}\gamma_t(q)
\sum_{j\le U}c_t(j)
\left(\mathbf1_{qj\mid y}-q^{-1}\mathbf1_{j\mid y}\right)
```

其中 $q$ 为素数。给定 $A,K>0$，存在 $D=D(A,K)$，使得在

```math
L^{2D}\le T\le n^{0.080},\qquad Q\le \sqrt M L^{-D}
```

时，对每个充分大的整数 $n$ 都有

```math
\boxed{
\sum_{T < t\le 2T}
\left|\sum_{\substack{m\in I_t\\1\le m < n/t}}
\alpha_m B_t(n-tm)\right|\ll_{A,K} nL^{-A}.
} \qquad (1)
```

只需 $\sum_{m\le M}|\alpha_m|^2\le ML^K$，两组右权分别以 $L^K$ 为界，且它们及区间 $I_t$ 可逐行选择。特别地，所有满足长度下限的原题短除数段均可取作左端的 $t$。当 $T=n^{1/16}$ 时，右标记上界为 $n^{15/32}L^{-D}$。

## 逐行约分和两个投影

考察 $t\ne u$ 两列在两个允许区间交集上的内积。写

```math
C=(t,n),\quad E=(u,n),\quad X=n/C,\quad Y=n/E,\quad
t/C=hf,\quad u/E=hd,\quad (d,f)=1.
```

对第一列，标记 $p$ 大于 $C$。把短除数 $i_0$ 换成 $i=i_0/(i_0,C)$，则原中心核在 $n-tm$ 上的值恰为新核在 $x=X-hfm$ 上的值。每个 $i$ 至多有 $\tau(C)$ 个原像。可限 $(i,hf)=1$，因 $(X,hf)=1$。第二列同理得 $j,y=Y-hdm$，且 $(j,hd)=1$。暂将合并后的权归一为模长至多一。

设

```math
v=dx,\qquad v+z=fy,\qquad z=fY-dX=\frac{(t-u)n}{CEh}\ne0,\qquad
J=hdf,\qquad N=MJ.
```

有 $(z,df)=1$， $dX=NT/t,\ fY=NT/u$，故两端都在 $(0,N]$， $|z|\le N$。写 $h=ce$，把 $h$ 中素因子整除 $f$ 的全部素数幂放入 $e$。于是 $(c,e)=(c,f)=(e,d)=1$。在 $d\mid v,\ f\mid v+z$ 之外加上

```math
x\equiv X\pmod c,\qquad y\equiv Y\pmod e. \qquad (2)
```

这恰好复原原来的格点。事实上 $f(Y-y)=d(X-x)$ 给出 $X-x=fk,\ Y-y=dk$，而 (2) 等价于 $ce\mid k$。令 $k=hm$ 即得唯一的整数 $m$。例如 $t=12,u=18$ 且 $(n,6)=1$ 时， $h=6,f=2,d=3$，应取 $c=3,e=2$。只在第一端要求 $x\equiv X\bmod 6$ 会漏掉对 $k$ 的奇偶约束。

## 在原变量上先消去密度

固定 $i,j$，两条短同余若相容，联合密度为 $(i,j)/(ij)$。不同标记在此类上独立均匀，中心化积的整周期均值为零。相同标记 $p$ 的两条标记同余同时成立须 $p\mid z$，所以密度绝对值至多

```math
\frac{(i,j)}{ij}\left(\frac{\mathbf1_{p\mid z}}p+\frac1{p^2}\right).
```

合计再乘长度至多 $ML^{O(1)}n^{-7/16}$，因为 $z$ 非零且为多项式大小。展开中心核后，含标记倒数的计数减密度只花 $O(QU^2 L^2)$。下面只估两条实际同余的计数减密度。

取充分小的 $\eta>0$，删去 $(pi,z)>n^\eta$ 或 $(qj,z)>n^\eta$ 的项。例如第一端出现某个 $l\mid z,\ l>n^\eta$ 且 $l\mid x$，只能有 $(l,hf)=1$，固定 $l$ 只剩一类 $m$。每个 $m$ 按 $x,y$ 的约数界计重。密度用 $(pi,qj)/(pi qj)$ 作上界，固定 $pi$ 先合计另一端，得 $O(L\tau(pi)/(pi))$，再按 $l\mid pi$ 求和。两者均为 $O(Mn^{-\eta+o(1)})$。平滑时在 $m$ 的区间两端各留 $Mn^{-\eta}$ 的过渡带，实际计数和密度仍有同样的界。归一到 $v/N$ 后总变差有界，第 $k$ 阶导数为 $O_k(n^{k\eta})$。

## 相位的分裂

余下 $p,q\nmid z$，故只计 $p\ne q$。设 $g=(i,j)$，则 $(di,fj)=g$，相容时 $g\mid z$。写 $i=ga,\ j=gb$，令

```math
R_0=cd,\quad S_0=ef,\quad
v=gpda\,l,\quad v+z=gqfb\,l'.
```

有 $(R_0pa,S_0qb)=1$。记 $\lambda_1=X\overline{gpa}\bmod c,\ \lambda_2=Y\overline{gqb}\bmod e$。这里横线表示相应模数的逆元，模一的相位恒为一。由 (2) 有

```math
l\equiv\lambda_1\pmod c,\qquad
pda\,l\equiv -z/g+qfb\,\lambda_2\pmod{qfb e}.
```

两式给出 $l$ 模 $c qfb e$ 的一类，对应 $v$ 的步长为 $Jgpqab$。以 $P,W,A_0,B_0,G$ 表示 $p,q,a,b,g$ 的倍比尺度。泊松的零频即密度，非零频率 $k$ 的尺度和相位为

```math
\begin{aligned}
H&=GPWA_0B_0/M,\qquad \lambda=\overline{pq}\bmod h,\\ &e_{S_0qb}(-(z/g)k\overline{R_0pa})\,
 e_e(kY\lambda\overline{gbR_0a})\,
 e_c(kX\lambda\overline{gaS_0b}).
\end{aligned} \qquad (3)
```

用 $e_l(x)=\exp(2\pi\mathrm i x/l)$，统一取共轭也可。后两项来自两个余类，第一项完整保留两端的 $R_0,S_0$。变换自变量为 $kM/(gpqab)$，振幅中提出 $1/H$，截到 $0 < |k|\le Hn^{2\eta}$，高阶分部积分后尾部可任意省幂。

先只处理 $h\le L^B$，其中 $B$ 为稍后选的常数。照[第 292 轮](292-pool-gcd.md)对所有 $g$ 共用一次分色，仅给 $a,b$ 的素因子分色，补偿至多 $\tau(a)\tau(b)$。柯西的外端只放两枚标记，内层保留所有短因子限制。按[第 48 轮式 (3)](048-moving-short.md)和[第 56 轮](056-inner-divisors.md)，在每个外点用所有单位 $\lambda\bmod h$ 对应的非负平方和放宽，固定 $\lambda$ 后再把外点平滑放宽到整数，仍要求 $(R_0pa,S_0qb)=1$。这样 (3) 最后两项已是纯内权。对比的平方尺度为 $PW(GA_0B_0)^2$，因为 $PWGA_0B_0/H=M$。

## 完全碰撞

展开两份内和，令

```math
a_{\ast}=(a_1,a_2),\quad b_{\ast}=(b_1,b_2),\quad
R=R_0[a_1,a_2],\quad S=S_0[b_1,b_2],\quad \ell=[g_1,g_2].
```

方括号表示最小公倍数。分色保证 $(R,S)=1$。两条单位条件合成 $(Rp,Sq)=1$。第一相位的差在模 $Sq$ 下为 $-(z/\ell)\Delta\overline{Rp}$，其中

```math
D_i=\frac{a_i b_i}{a_{\ast} b_{\ast}},\qquad
\Delta=(\ell/g_1)k_1D_2-(\ell/g_2)k_2D_1 .
```

完全碰撞仍为 $k_1g_2a_2b_2=k_2g_1a_1b_1$。由[第 44 轮](044-mixed-diagonal.md)的六因子矩和两份变换的衰减，含分色权的组数至多 $O(HGA_0B_0 L^{35})$。合计至多 $h$ 份平方，乘回外因子再开方，每段代价

```math
\frac{PW}{H}\sqrt{hHGA_0B_0}\,L^{35/2}
=\sqrt{hMPW}\,L^{35/2}.
```

这里已在格点步长中消去 $J$，无须在等积计数中再省一次 $df$。

## 非碰撞的水平和长度

在 $\Delta\ne0$ 的部分才固定 $g_1,g_2$。用[第 71 轮](071-paired-factors.md)的两内组估计及[第 141 轮](141-period-reflection.md)的小移位计算，保留 $R_0,S_0$。令

```math
H'=H\ell/G,\qquad D_0=A_0B_0/(a_{\ast}b_{\ast}),\qquad
M_{\ast}=WS/P,\qquad V_{\ast}=H'D_0.
```

改后的频率 $(\ell/g_i)k_i$ 放宽至 $O(H'n^{2\eta})$ 整段，只用于计重。短差二次矩仍按 $D_1,D_2$ 计算，两个固定因子均不在其中。现在

```math
\begin{aligned}
H'/(A_0B_0)&=\ell PW/M\ll n^{2\eta},\\ M_{\ast}V_{\ast} |z|/\ell&\asymp (WS)^2 R\,|z|/(MJ),\\ M_{\ast}^2/(RS)&\asymp (WB_0/(PA_0))^2 (a_{\ast}/b_{\ast}) S_0/R_0,\\ V_{\ast} /(RS)&\asymp \ell PW/(MJ),\qquad (RS,z/\ell)\le h n^{4\eta}.
\end{aligned}
```

末项用 $(df,z)=1$ 和四个内因子的删项条件。第二次泊松的零频用 $(z\Delta/\ell,Sq)/(Sq)\le (z\Delta/\ell,q)/q$，相对代价至多 $H^2/W$ 乘 $n^{O(\eta)+o(1)}$。对其余项，[第 61 轮式 (1)](061-spectral-average.md)的贝塞尔损失在吸收两段缩短后为 $(MJ/|z|)^{7/64}$。完成时提出的 $\sqrt{R M_{\ast}}/W$ 比第 71 轮多 $\sqrt J$。在两个公因子上仍可用 $1+H'/D_0\ll a_{\ast}b_{\ast} n^{2\eta}$，两个四次根各至多另付 $(a_{\ast}b_{\ast})^{1/4}$，合计幂次仍为 $-1$。故除去 $n^{O(\eta)+\epsilon}$ 后，谱项相对平方尺度的上界为

```math
\frac{H A_0 B_0\sqrt J}{\sqrt{PW}}
\left(1+\left(\frac{WB_0}{PA_0}\right)^2\frac{S_0}{R_0}\right)^{1/4}
|z|^{7/128}\left(1+\frac{\sqrt{|z|}}{J(A_0B_0)^2}\right)^{1/4}
\left(\frac{MJ}{|z|}\right)^{7/64}.
```

用 $m_0,r,s,x_0,y_0,u_0,v_0,\beta$ 分别记 $M,R_0,S_0,PA_0,WB_0,A_0B_0,B_0,|z|$ 的以 $n$ 为底的指数。略去端点的 $O(1/L)$，有

```math
m_0\ge 0.92,\quad r,s\le1-m_0,\quad x_0,y_0\le m_0/2+1/16,\quad
u_0\le1/8,\quad v_0\le1/16,\quad 0\le\beta\le m_0+r+s .
```

这是因为 $R_0\le u/E,\ S_0\le t/C$。上面零频及谱项的相对指数分别为至多

```math
\begin{aligned}
2(x_0+y_0-m_0)-y_0+v_0&\le-0.21,\\ \frac{\max(x_0,y_0)+y_0}{2}+\frac{3u_0}2-m_0+\frac{r+s}2
+\frac{(s-r)_+}4+\frac{7\beta}{128}
+\frac{(\beta/2-2u_0-r-s)_+}4
+\frac{7(m_0+r+s-\beta)}{64}&\le-0.011875 .
\end{aligned}
```

取 $\eta,\epsilon$ 充分小。恢复归一化前的权，连同前面的删项、平滑和碰撞，得到两列的内积绝对值至多

```math
\ll M n^{-\delta} + Q\sqrt{h M}\,L^{O_K(1)}\tau(tu)^{O(1)}
```

其中 $\delta>0$ 固定，第一项已吸收对数和约数损失。

## 合计各行

按上轮对 $m$ 用柯西。对角有 $O(T)$ 对， $h>L^B$ 时因 $h\mid(t,u)$ 只有 $O(T^2L^{-B})$ 对。上轮的四次矩对全部 $t$ 成立，故两者在平方和中合计至多

```math
MT^2 L^{O_K(1)}(T^{-1/2}+L^{-B/2}).
```

其余对用上面的内积界。取 $B$ 足够大，再取 $D$ 足够大，用 $\sqrt h\le L^{B/2}$、 $\tau(tu)\le\tau(t)\tau(u)$ 和约数矩，得到 (1)。

[SplitLattice.lean](../lean/SplitLattice.lean) 的 `B33.split_shift`、`B33.split_lattice`、`B33.split_crt`、`B33.split_scale`、`B33.split_budget` 核验了约分后的移位恒等式、双投影等价、拼类公式的两条同余、长度恒等式及指数预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SplitLattice.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化。中心化及 $Q^2 T\le nL^{-2D}$ 的限制仍在。下一步检查左商按截断莫比乌斯和取值分层时，如何利用全部短因子，并逐项核对仍未覆盖的标记范围。
