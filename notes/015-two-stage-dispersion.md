# 两次平方后保留一个短除数

**第 15 轮，2026-12-14。** 本轮得到一个逐点估计。它在[第 13 轮](013-both-signs.md)出现正负大项的区域也适用。关键限制是左侧取截断莫比乌斯和的上段。靠近一的短除数留待另行处理。

## 在原变量中的结果

记 $L=\log(2n)$， $B=\lfloor n^{1/3}\rfloor$， $U=\lfloor n^{1/16}\rfloor$， $X=n^{7/16}$， $C(b)=\sum_{j\mid b,\ j\le U}\mu(j)$。令 $p,q$ 为素数， $I\subseteq(X,n/(B+1)]$， $I'\subseteq(X,n^{0.438}]$ 为任意区间。对任意固定 $A>0$，纸面结论为

```math
\left|\sum_{p\in I,\ q\in I'}\log p\log q
\sum_{\substack{a,b>B\\pa+qb=n}} C(b)
\sum_{\substack{d\mid a\\ n^{0.005} < d\le U}}\mu(d)\right|
\ll_A nL^{-A}.
\qquad (1)
```

这是[第 11 轮式 (2)](011-inverse-fourth-moment.md)中的全圆相关。允许 $p$ 一直到原上限，也允许 $p=q$。例如取 $n^{0.563} < p\le n^{0.564}$，全盒都有 $pq>n$。此处不允许依赖于 $(p,q)$ 的任意联合权。

先说明为何改变平方顺序。沿用[第 12 轮式 (4)](012-two-short-divisors.md)的记号，若只在 $p$ 上平方，把两个 $q$ 留在里面，不同素数下的相位模数可达 $Q^2J^2$。即使 $g=1$，直接完成求和的非零频在归一化平方界里也会产生 $H^2QJ/P$，其中 $H=PQDJ/n$。在 $P=n^{9/16}, Q=n^{7/16}, D=J=n^{1/16}$ 时，这一项为 $n^{3/16}$。下面第一次平方先把 $p$ 和自由商 $a/d$ 一起放到外面，第二次再使用 $qj$ 的结构。

## 一个带短莫比乌斯因子的同余和

下文 $x\sim X_0$ 表示 $X_0/2 < x\le X_0$。引入整数 $z$ 及实参数

```math
n^{0.9999}\le z\le n,\quad M=z/T,\quad
n^{0.004}\le T\le n^{1/16},\quad
n^{7/16}\le Q\le n^{0.438},\quad 1\le J\le n^{1/16}.
```

允许将 $t\sim T$ 再限制到任意子区间，令 $\beta_t$ 为该区间内的 $\mu(t)\mathbf 1_{(t,b_0)=1}$，其中 $1\le b_0\le n^2$。取 $q\sim Q$ 为素数， $j\sim J$ 平方自由， $(qj,z)=1$。令 $|\gamma_{q,j}|\le L^C$， $\sum_{m\le2M}|\alpha_m|^2\le ML^C$， $C$ 固定。则

```math
\left|\sum_{1\le m\le 2M}\alpha_m
\sum_{q,j}\gamma_{q,j}
\sum_{\substack{t\sim T\\mt\equiv z\bmod qj}}\beta_t\right|
\ll_{A,C} zL^{-A}.
\qquad (2)
```

这里 $q,j$ 的权可联合选择。一个 $qj$ 只有一种这样的分解。特别是 (2) 允许把每个模数上的和取绝对值后相加。

取非负光滑函数 $\Psi$，紧支于 $[-1,3]$ 且在 $[0,2]$ 上为一。对 $m$ 用柯西，只需证明对任何固定 $D>0$ 都有

```math
\mathcal E=\sum_{m\in\mathbb Z}\Psi(m/M)
\left|\sum_{q,j}\gamma_{q,j}
\sum_{\substack{t\sim T\\mt\equiv z\bmod qj}}\beta_t\right|^2
\ll_D MT^2L^{-D}.
\qquad (3)
```

下文常数允许依赖 $C$。用 $n^{o(1)}$ 吸收定次约数与对数损失，只在有幂次节省时这样做。

## 相等的短变量与零频

展开 (3)，两侧短变量记为 $t,t'$。若 $t=t'$，则当 $mt\ne z$ 时两个模数都是 $|mt-z|$ 的约数。若 $mt=z$，这样的 $(m,t)$ 至多有 $\tau(z)$ 对。因此这一部分至多

```math
n^{o(1)}(MT+Q^2J^2)\ll MT^2 n^{-0.002},
```

因为 $2(0.438+1/16)-0.9999-0.004=-0.0029$。

当 $t\ne t'$ 时，两个素数必不同，否则约化到同一素数模得到 $t\equiv t'$，而两者都小于该素数。写

```math
j_1=gu,\quad j_2=gv,\quad g=(j_1,j_2),\quad
x=q_1u,\quad w=q_2,\quad y=wv .
```

则 $g,x,y$ 两两互素， $g\mid t-t'$， $(t,gx)=(t',gy)=1$，且这些条件足以使 $m$ 落在模 $gxy$ 的唯一剩余类 $m_0$ 内。固定 $g$，置

```math
R=J/g,\quad K=T/g,\quad
H_0=gQ^2R^2/M,\quad H=H_0 n^\eta,\qquad \eta=10^{-5}.
```

非空时 $R,K\ge1$。对 $m$ 用泊松求和，该类的权为

```math
\frac{M}{gxy}\sum_{h\in\mathbb Z}
\widehat\Psi(hM/(gxy))e(hm_0/(gxy)).
\qquad (4)
```

采用负号傅里叶变换。由任意次分部积分，只保留 $|h|\le H$，全部尾部合计可压到 $O(n^{-10})$。事实上每类尾部至多 $O_b(H_0^{b-1}\max(1,H)^{1-b})$，可任取充分大的固定 $b$。

零频权与 $t,t'$ 无关。固定 $g$，模数对至多 $O((QR)^2)$，单对权为 $O(M/(gQ^2R^2))$。若 $g>L^F$，短变量对至多 $O(T^2/g)$，合计 $O(MT^2L^{2C-F})$。取 $F>D+2C+5$。

若 $g\le L^F$，固定 $t'$，对 $t\equiv t'\bmod g$ 求和，有额外条件 $(t,b_0gx)=1$。此和对每个 $E>0$ 都是 $O_E(TL^{-E})$，去掉 $t=t'$ 再付一。为说明一致性，对任意 $b\le n^5$ 用

```math
\mu(t)\mathbf 1_{(t,b)=1}
=\sum_{\substack{a\mid t\\ \ell\mid a,\ \ell\ {\rm prime}\ \Rightarrow\ \ell\mid b}}\mu(t/a).
```

这是逐素数幂可查的卷积。将剩余类指示函数展开为加性相位的平均。对 $a\le\sqrt T$，由[Huang 式 (1.1) 所引 Davenport 估计](https://arxiv.org/pdf/1412.2237#page=1)逐相位求和，端点均至少 $T/(2a)$，损失至多调和和 $O(L)$。对更大 $a$，写成平方自由数乘平方，平方自由部分整除 $b$，故其倒数尾和至多 $O(T^{-1/8}\tau(b))$，见[第 5 轮](005-kernel-decay.md)。取 $E$ 足够大，零频满足 (3)。

## 把相位换到较小的模数

令 $k=(t-t')/g\ne0$， $|k|\le K$。选 $\ell$ 使 $t'\ell=1+gyb$，置 $Z=yb+k\ell$。则

```math
t\ell=1+gZ,\qquad t'Z=k+ytb .
```

因 $m_0=z\ell+gyc$，又有 $tm_0-z=gxa$，故 $xa=zZ+ytc$。于是

```math
e(hm_0/(gxy))=
e\left(\frac{hz}{gxyt}\right)
e_{yt}(hzZ\bar x),\qquad e_s(u)=e(u/s).
\qquad (5)
```

横线表示逆元。只需 $(x,yt)=1$，无需 $(t,t')=1$。这一步把含 $x$ 的大模数改成 $wvt$。而且 $Z$ 的选择与 $x$ 无关。

提出 $1/H_0$ 后，(4) 的振幅与 (5) 第一因子合为

```math
f(x)=\frac{Q^2R^2}{xy}\widehat\Psi(hM/(gxy))
e\left(\frac{hz}{gxyt}\right).
```

在 $QR/4 < x\le QR$ 上，模长 $O(1)$，总变差 $O(n^\eta)$。对 $\log x$ 求导即可，因为 $z=MT$，两处变动的自变量均为 $O(H/H_0)$。

## 第二次平方

固定 $g$，令 $x,w,t$ 在外层，内层只放 $v,k,h$，其中 $v\sim R$， $t'=t-gk$， $1\le |h|\le H$。用柯西后，把 $x$ 放宽到区间内的整数。具体地，第一组权 $\gamma_{q_1,gu}\beta_t$ 在外层， $x$ 确定 $q_1,u$。第二组的共轭权只依赖 $w,v,t,k$。在原来的外层支集上，两组之间的互素限制正由 $(x,yt)=1$ 处理，包括 $q_1\ne w$ 和 $(u,v)=1$。其余涉及 $g$ 的单位条件分别归入各自支集。放大内和的模平方时保留 $(x,yt)=1$，无需对新加入的 $x$ 指定任何分解。

设 $P_0=Q^2RT$， $P_1=RKH$，分别控制外层与内层项数。若 $H<1$ 则没有要估计的项。将内和模平方对放宽后的 $x,w,t$ 求和，记为 $\mathcal B$。下面证明

```math
\frac{\mathcal B}{P_0}\ll n^{\eta+o(1)}
\left(P_1+P_1^2\left(\sqrt{T/Q}+1/Q\right)\right).
\qquad (6)
```

展开一对内层三元组 $(v,k,h)$ 和 $(v',k',h')$，置 $t''=t-gk'$，后一组使用 $Z'$。两单位条件合起来是模 $V=wtvv'$ 的单位条件，两个相位之差写成 $e_V(A_0\bar x)$，其中

```math
A_0=z(hv'Z-h'vZ'),\qquad
A_0t't''\equiv z\Delta\bmod w,\qquad
\Delta=hkv't''-h'k'vt'.
\qquad (7)
```

若 $\Delta\ne0$，在 $x$ 上分部求和，用[第 12 轮式 (6)](012-two-short-divisors.md)由 [Weil 与 Ramanujan 界](https://arxiv.org/pdf/2304.11696#page=10)推出的区间估计，得到

```math
\ll n^{\eta+o(1)}\left(\sqrt V+QR\frac{(A_0,V)}V\right).
```

第一项除以 $QR$ 后至多常数倍的 $\sqrt{T/Q}$。第二项的公因子比至多 $(z\Delta,w)/w$，因为 $w\mid V$ 且有 (7)。固定 $t$ 和两组内变量， $\Delta$ 与 $w$ 无关，故对 $w\sim Q$ 求和该比值至多 $n^{o(1)}$，平均节省 $1/Q$。这给出 (6) 的第二部分。

若 $\Delta=0$，固定 $t$ 后要数相等的分数

```math
\frac{hk}{v(t-gk)}=\frac{h'k'}{v'(t-gk')}.
```

给定左边三元组，置 $D_0=(hk,vt')$。右边分母在 $RT/4$ 与 $RT$ 之间，是 $vt'/D_0$ 的倍数，只有 $O(D_0)$ 个选择。每个分母由约数界给出 $n^{o(1)}$ 种 $(v',t'')$，继而 $k'$ 和 $h'$ 都已确定。又

```math
D_0\le(h,vt')(k,v)(k,t).
```

这是因为 $(k,t-gk)=(k,t)$。按 $h,v,k$ 的顺序求和，每次使用 $\sum_{1\le i\le X_0}(i,b)\le X_0\tau(b)$。故总数 $\le P_1 n^{o(1)}$。这里可先在 $h$ 和中固定 $v,t'$，得到一致约数界后再处理后两个因子。对 $x$ 取平凡界就得到 (6) 的第一部分。

## 指数与公因子的求和

记 (3) 中固定 $g$ 的非零频贡献为 $\mathcal E_g^*$。由第二次柯西和 (6)，用 $P_0P_1/H_0=(MT^2/g^2)H$ 得

```math
|\mathcal E_g^*|\ll
\frac{MT^2}{g^2} n^{\eta/2+o(1)}
\left(\frac{H}{RK}+H^2\sqrt{T/Q}+\frac{H^2}{Q}\right)^{1/2}.
\qquad (8)
```

三项分别满足

```math
\begin{aligned}
H/(RK)&=n^\eta Q^2Jg/z\le g n^{\eta-0.0614},\\ H^2\sqrt{T/Q}
&=\frac{n^{2\eta}Q^{7/2}J^4T^{5/2}}{g^2z^2}
\le g^{-2}n^{2\eta-0.060},\\ H^2/Q&=\frac{n^{2\eta}Q^3J^4T^2}{g^2z^2}
\le g^{-2}n^{2\eta-0.3}.
\end{aligned}
```

第一项不保证单独对每个 $g$ 都有节省，乘上 (8) 外面的 $g^{-2}$ 后，最坏也只需求和 $g^{-3/2}$。这就证明了 (3) 与 (2)。

## 恢复原来的除数和截点

展开 (1)，写 $a=dk_0$。暂时去掉 $b>B$，只改变 $qb\le Bn^{0.438}$ 的频率，总代价 $O(n^{1/3+0.438+o(1)})$。由 $qb=n-pa$，展开 $C(b)$ 后右侧条件为 $qj\mid n-pdk_0$，仍要求 $pdk_0 < n$。

取 $s=(qj,n)$。若 $s>n^{0.0001}$，则 $s\mid pa$，按 $s\mid n$ 及频率的约数界，总代价 $O(n^{1-0.0001+o(1)})$。否则 $s\mid j$ 且 $s$ 平方自由。依次令

```math
s_1=(s,d),\quad s_2=s/s_1,\quad j=sj_0,\quad
d=s_1t,\quad k_0=s_2k_1,\quad z=n/s,\quad m=pk_1 .
```

确实 $p>s$，且 $(s_2,t)=1$，故 $s_2\mid k_0$。于是 $a=stk_1$，条件等价于

```math
(qj_0,z)=1,\qquad mt\equiv z\bmod qj_0,\qquad
mt < z,\qquad stk_1>B.
```

还需原来的各区间限制。非零权要求 $(j_0,s)=(t,s)=1$，此时 $\mu(j)\mu(d)=\mu(s)\mu(j_0)\mu(s_1)\mu(t)$。这些限制也足以恢复所指定的 $s,s_1$。因此 (2) 的 $b_0$ 可取 $s$，右侧模数权只依赖 $q,j_0$。有 $t>n^{0.0049}$，可按上端点分倍比段，使 $Q,J,T$ 均在 (2) 的范围内。这里 $J$ 对应 $j_0$。

为精确处理最后两个不等式，选大常数 $F_1$，令 $\delta=L^{-F_1}$。把每个 $t$ 段再分为 $O(\delta^{-1})$ 个比值不超过 $1+\delta$ 的区间，在 $mt < z$ 中用小段右端点代替 $t$，在 $stk_1>B$ 中用左端点，只作向内收缩。这样不会新增 $pa=n$ 的零差项。被删的正解必有 $pa$ 距 $n$ 至多 $2\delta n$，或 $a$ 距 $B$ 至多 $2\delta B$。

第一种边界包括 $O(\delta n)$ 个左频率。第二种边界的左频率数至多为 $O(\delta B\cdot n/B)=O(\delta n)$。每个频率 $r=pa$ 的绝对权由 $L^2\tau(r)^2\tau(n-r)^2$ 控制，因各分组都由原指标唯一确定。由两次柯西及[第 8 轮](008-one-small-modulus.md)的固定次约数矩界，全部边界的代价 $O(n\sqrt{\delta} L^{C_1})$， $C_1$ 为绝对常数。取 $F_1$ 足够大即可。

收缩后，把 $\log p$ 对符合条件的 $pk_1=m$ 求和成为 $\alpha_m$，有 $m\le2M$， $|\alpha_m|\le L\tau(m)$，满足 (2) 的平方和假设。所有截点现已分离。对各小段用 (2)，按

```math
\sum_{s\mid n}\sum_{s_1\mid s}\frac ns\le n\sum_{s\le n}\frac{\tau(s)}s\ll nL^2
```

合并，只损失固定次对数。将 (2) 中的对数节省取得足够大，得到 (1)。

## 严格核验的范围

[TwoStage.lean](../lean/TwoStage.lean) 中 `B33.crt_quotient`、`B33.split_fraction` 核验 (5) 的整数与实数恒等式，`B33.test_determinant` 核验 (7)，`B33.reduced_collision` 核验约分后的整除条件，`B33.two_stage_budget` 核验 $t=t'$ 与 (8) 中三项的幂指数。按[第 1 轮环境](001-signed-overlap.md)运行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/TwoStage.lean
```

公理均在 `propext`、`Classical.choice`、`Quot.sound` 内。泊松求和、指数和估计、计数及完整归约尚未形式化。余下 $d\le n^{0.005}$ 的贡献尚未在此证明。
