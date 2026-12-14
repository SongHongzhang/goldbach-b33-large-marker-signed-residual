# 把短段之间的缺口集中到一个较大的素因子

**第 58 轮，2026-12-14。** [第 56 轮](056-inner-divisors.md)把两个右除数都留在内和，[第 48 轮](048-moving-short.md)把其中一个全放到外面。这两种办法在 $q\le n^{0.498}$ 时留下了一段空隙。现在只把一个选定的因子移到外面。这样做后，在空隙中尚须估计的右除数都有一个比左短变量大至少 $n^{0.0038}$ 倍的素因子。

## 剩下的和

记 $L=\log(2n)$， $U=\lfloor n^{1/16}\rfloor$， $B=\lfloor n^{1/3}\rfloor$。取 $I\subseteq(n^{7/16},n^{0.498}]$， $q\in I$ 只取素数。沿用第 56 轮中 $\alpha_m,\beta_t,\gamma_q$ 的上界，特别是 $\gamma_q$ 不依赖右除数。写

```math
P_I(y)=\sum_{\substack{qv=y,\ v>B\\q\in I,\ q\ {\rm prime}}}
\gamma_q\sum_{\substack{j\mid v\\j\le U}}\mu(j).
```

考虑 $n^\ell\le t\le U$，其中 $\ell>0$ 固定。 $t\le n^{0.047}$ 可由第 56 轮式 (2) 消去， $t\ge n^{0.05855}$ 可由第 48 轮式 (1) 消去，均有任意次对数节省。在中间取倍比段 $T/2 < t\le T$，可用 $\beta_t$ 再截短。令

```math
T=n^\xi,\qquad 0.047\le\xi\le0.05855,\qquad Z=Tn^{0.0038}.
```

对任意固定 $A>0$，逐个充分大的整数有纸面归约

```math
\begin{aligned}
\sum_{\substack{mt < n\\ t\sim T}}\alpha_m\beta_t P_I(n-mt)
={}&-\sum_{\substack{mt < n\\ t\sim T}}\alpha_m\beta_t
\sum_{\substack{r>Z,\ r\ {\rm prime}\\ rk\le U,\ rk\mid n-mt}}
\mu(k)\sum_{\substack{q\in I\\q\ {\rm prime}}}\gamma_q
\left(\mathbf1_{q\mid n-mt}-\frac1q\right)
+O(nL^{-A}) .
\end{aligned}
\qquad (1)
```

对每个右除数 $j=rk$，其中的 $r$ 唯一， $k < n^{0.0117}$。确实 $Z\ge n^{0.0508}$， $Z^2>U$，故右除数若含大于 $Z$ 的素因子 $r$，就恰好含一次， $\mu(rk)=-\mu(k)$。式 (1) 仍留着一个带符号的中心化和，尚不能推出第 57 轮的逐行估计可扩至 $0.498$。

## 先减去素数模的平均值

去掉 $v>B$ 的条件，只影响 $n-mt\le n^{0.498}B$，每个非零频率的约数权为 $n^{o(1)}$。把 $q\mid n-mt$ 的指示减去 $1/q$，先在全部 $j\le U$ 上估计被减的平均。按[第 19 轮式 (4)](019-fixed-divisor.md)及[第 17 轮末节](017-right-cancellation.md)，取出短除数与 $n$ 的公因子，再在长变量上用柯西。合并后的短同余模数至多 $U^2$，远小于长变量尺度。零频在小公因子上使用完整的受限莫比乌斯和，大公因子按平方倒数尾和控制。此处 $T\ge n^{0.047}$，对角有固定幂次节省， $q$ 只贡献 $\sum_q\gamma_q/q$，因此平均合计仍是 $O(nL^{-A})$。须在限制 $j$ 的素因子之前取这一步。

剩余的中心化和中只需证明 $P^+(j)\le Z$ 的部分可忽略， $P^+$ 表示最大素因子， $P^+(1)=1$。 $q\mid n$ 的部分可先去掉，实际同余迫使 $q\mid m$，减项有 $1/q$。两者均省固定幂次。取很小的 $\kappa>0$，去掉 $s_0=(j,n)>n^\kappa$，因为 $s_0\mid mt$，两个中心化部分取绝对值后仍有非零整数的约数界及素数调和和。余下如第 17、48 轮取 $z=n/s_0$，将 $s_0$ 分配给 $m,t$，把短变量的平方部分并入长变量，保留 $mt\ne z$。对大平方部分用原计数删项。因 $q\nmid n$，中心化相位中的整除条件变成 $q\mid mt-z$，减项仍为 $1/q$。 $s_0\le n^\kappa < Z$，新的右除数仍只须限制 $P^+(j)\le Z$，另有 $(j,s_0z)=1$。新短变量平方自由，记其尺度为 $T'$， $\log_n T'=\xi+O(\kappa)$， $M=z/T'$。

## 第一次平方的删项与中心化

在 $m$ 上用柯西并按第 56 轮取光滑上界。要证中心化内和的平方合计比 $M(T')^2$ 小一个固定幂次。取 $q_1,q_2\sim Q$， $t,t'\sim T'$，写

```math
j_1=gu,\quad j_2=gv,\quad (u,v)=1,\quad
c=(t,t'),\quad t=cf,\quad t'=cd,\quad a=(f-d)/g .
```

删去 $t=t'$ 以及第 56 轮式 (4) 之前的五种大因子。式 (4) 的删项采用下节末尾的版本。给定 $m,t$ 且 $mt\ne z$，即使是减项， $j\mid mt-z$ 仍成立，合计 $q$ 只多调和和，故全部删项证明照用。剩余的 $g,c$ 至多 $n^\kappa$，且 $g\mid t-t'$， $(c,g)=1$。

在非对角补回 $mt=z$ 或 $mt'=z$，如[第 49 轮式 (3)](049-product-wedge.md)，额外成本至多 $QUT'n^{o(1)}$，因为另一边仍有非零整数的约数界。两条短同余相容时，合并为模 $guv$ 的一类。若素数不同，四项零频在固定的 $q_i,j_i,t,t'$ 上精确抵消。只保留至多一条素数同余时，模数至多 $QU^2$，非零频可任意次节省。若两个素数相同，两条素数同余不能同时成立，剩余三项合计用 $M/(guv q_1^2)$ 的界即可。于是仅剩不同素数和两条素数同余都保留时的非零频。

## 确定移出的因子

将 $u=b u'$。由于 $u$ 平方自由，按以下互斥规则选择 $b$。

1. 若 $u\le Z$，取 $b=u$。
2. 若 $u>Z$ 且 $P^+(u)>\sqrt Z$，取 $b=P^+(u)$。
3. 若 $u>Z$ 且 $P^+(u)\le\sqrt Z$，把素因子由小到大排列，取乘积首次超过 $\sqrt Z$ 的前缀作为 $b$。

第三种的前一个乘积至多 $\sqrt Z$，新乘入的素数也至多 $\sqrt Z$。因此总有 $b\le Z$，并且 $u'=1$ 或 $b>\sqrt Z$。第二种的交叉限制为 $P^+(u') < b$，第三种为 $P^+(b) < P^-(u')$，其中 $P^-$ 表示最小素因子。第三种的前缀条件还要 $b/P^+(b)\le\sqrt Z$。这些条件可精确恢复分拆，特别是 $(b,u')=1$。乘积上下限及素因子大小比较按第 47 轮用区间几何和分离，固定次对数损失。 $g$ 已固定，故 $\mu(gu)=\mu(g)\mu(b)\mu(u')$， $b$ 只须另保留 $(b,g)=1$ 及原右除数的外部互素限制。

这里有一个删项顺序的细节。第 56 轮式 (4) 中第一项改为删去 $(u',t-t')>n^\kappa$，在实际解上用上述唯一分拆确定 $u'$。因为 $u'\mid u$，代价不增加，且这个限制可留在内和。第二项 $(v,t-t')$ 原样保留。中心化零频对每一组变量抵消，故这项改变不影响零频。

## 第二次平方

令 $b\sim B_0,u'\sim R_1,v\sim R_2$， $x=q_1b,w=q_2$，取

```math
H_0=gQ^2B_0R_1R_2/M,\quad H=H_0n^\eta,\quad
P_0=Q^2 B_0,\qquad Y_0=(T')^2 R_1R_2/g .
```

仍有 $P_0Y_0/H_0=M(T')^2/g^2$。代入第 56 轮的相位公式，只需把该轮的 $x$ 换成这里的 $x$， $u$ 换成 $u'$。即

```math
e_c(-hz\overline{gwvfu'x})\, e_{wvf}(hza\overline{cdu'x}).
```

用 $du'$ 与 $fv$ 分色，对 $x,w$ 用柯西。原支集上 $x$ 唯一确定 $q_1,b$，所以 $\mu(b)$、素数权及分离后的 $b$ 权可以置于外面。外点保留 $(xw,c)=1$，第二因子用所有 $\overline{xw}\bmod c$ 的单位类平方之和放宽。内项按 $(cdu'x,wvf)=1$ 定义。特别地 $(b,fv)=1$ 由此保留， $(b,c)=1$ 已在原外层。 $b$ 与 $d$ 可以有公共因子。光滑放宽外点时与内项无关的条件均可撤去。

两份内项相乘后，令 $D_i=d_i u_i'$， $F_i=f_i v_i$，

```math
r_0=cD_1D_2,\qquad s=F_1F_2,\qquad
\Delta=h_1a_1F_2D_2-h_2a_2F_1D_1 .
```

相位差为 $e_{ws}(z\Delta\overline{r_0x})$，条件为 $(r_0x,sw)=1$。与第 56 轮相比，光滑振幅的分离变量现在是 $Q^2B_0/(xw)$。剩余的 $u',v$ 满足该轮所用的全部公因子界。于是以 $Y=Y_0/c^2$，碰撞对数仍为 $O(HY n^{O(\kappa)+o(1)})$，且非零差的受限范数为

```math
\sum_{\nu,r_0,s}|b'_{m_0\nu,r_0,s}|^2
\ll n^{O(\kappa)+o(1)} H^2(Y^2+HY)(1/m_0+1/H)
\qquad(m_0\mid z^\infty).
```

具体地，重数计算中固定 $|a_1|F_2,|a_2|F_1$ 后，对 $u_2'$ 求和用 $\sum_{u_2'\le R_1}(D_1,d_2u_2')\le d_2R_1\tau(D_1)$。 $R_1=1$ 时这个估计也成立。选择 $b$ 的条件已经分离，内端新增的有界权不影响计数。

## 为什么取这个界限

取 $\rho,l,i,j$ 为 $Q,B_0,R_1,R_2$ 的尺度指数。忽略 $O(\kappa+\eta)$ 及倍比误差，约束为

```math
7/16\le\rho\le0.498,\quad i+l\le1/16,\quad j\le1/16,
\quad 0\le l\le\xi+0.0038,\quad
i=0\ \text{或}\ 2l\ge\xi+0.0038 .
```

按第 48、56 轮用 [Lichtman 定理 1.8](https://arxiv.org/pdf/2309.08522#page=5)，光滑变量 $w,x$ 的尺度为 $Q,QB_0$，模条件为一。取 $\theta=7/32$，置

```math
\begin{aligned}
p_\star&=\rho+l,\quad w_\star=2\rho+l,\quad h_\star=w_\star+i+j+\xi-1,\quad y_\star=i+j+2\xi,\\ r_\star&=2\xi+2i,\quad s_\star=2\xi+2j,\quad
v_\star=h_\star+y_\star+\xi,\quad m_\star=\max(v_\star,r_\star+s_\star),\\ E&=2(h_\star+y_\star)-2(w_\star+2y_\star),\quad
F=E+\theta+\max(0,\theta v_\star-h_\star).
\end{aligned}
```

碰撞比 $H/Y_0$ 的指数为 $h_\star-y_\star=2\rho+l-1-\xi\le-0.0002$。其余四项的平方指数如第 48 轮，依次为

```math
\begin{aligned}
&F+w_\star+s_\star+m_\star+r_\star ,\\ &F+1+v_\star+r_\star+s_\star ,\\ &E+\rho+s_\star+2\theta(w_\star+r_\star/2)
 +(1-\theta)m_\star+(1-2\theta)(p_\star+r_\star),\\ &E+2p_\star+v_\star+r_\star .
\end{aligned}
```

它们均至多 $-0.0002$。说明其中最紧的一项。第一项为

```math
2\rho+l+4(i+j)+6\xi-2+\theta+
\max(0,2\rho+l-1)+\max(0,\theta v_\star-h_\star).
```

当 $i=0$ 时已回到第 48 轮的分组。若 $2l\ge\xi+0.0038$，用 $i\le1/16-l$。在前一个最大值取第二支、后一个最大值取零时，得到上界 $4\rho-2l+6\xi-5/2+\theta\le 5\xi-0.29305\le-0.0003$。其余分支与另外三项都是线性比较，下附核验。先取充分小的 $\kappa$，再取定理损失参数和 $\eta$，便有固定幂次节省。还原所有公因子、短变量和区间即得 (1)。

## 核验范围

[SplitModulus.lean](../lean/SplitModulus.lean) 中 `B33.prefix_crossing`、`B33.small_prefix` 核验小因子前缀的存在及大小， `B33.split_budget`、`B33.split_join`、`B33.split_remainder` 核验指数预算、短段衔接和余因子大小。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SplitModulus.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析归约没有形式化。式 (1) 右侧的大素因子部分以及原题的高乘积下界仍待处理。
