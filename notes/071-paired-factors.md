# 把两个除数同时放进内和

**第 71 轮，2026-12-14。** 在[第 65 轮](065-row-spectrum.md)中，碰撞由右侧内因子的长度控制。把左侧的一个因子也放入内和后，控制碰撞的是两个内因子的乘积。谱估计需要同时保留两个公因子，完成求和时还会多出一个平方根。以下给出纸面推导。

## 扩大的替换范围

沿用[第 70 轮](070-prime-crossing.md)式 (1) 的中心化和、权及截面约定。取

```math
\sigma=0.5234,\qquad b=0.055,\qquad t=0.23436 .
```

则该式仍成立，且允许 $\Omega$ 位于整个正整数方形 $n^{7/16} < p,q\le n^\sigma$ 内。具体说，用 $P_0(q)$ 表示素数对数权， $S_t(q)$ 表示两个均大于 $n^t$ 的素数的有序分解数乘 $(\log q)/2$。有

```math
\sum_{(p,q)\in\Omega}\sum_{d,j\le U} C(p)A_0(d)B_0(j)
\big(P_0(q)+S_t(q)\big) E(pd,qj)
\ll n^{1-\delta}.
\qquad (1)
```

这里 $\delta>0$， $E$ 仍是[第 69 轮](069-twin-marker.md)式 (2)，扣除含 $(pd,qj)$ 的完整密度。三种单变量权受各自约数函数及对数的固定次幂控制。也可对调两侧。

因此在 $n^{0.5039} < q < p\le n^{0.5138}$ 可将第 70 轮式 (2) 推至[第 68 轮](068-free-spectrum.md)表的第一行，采用 $\lambda=0.0556,\ \tau=0.010$ 的商权。只需在第 68 轮替换后对两侧用 (1)，完整密度的删去同第 69 轮。再往上到 $0.5234$，(1) 仍可直接用于原来的截断莫比乌斯权。后一种情形若保留中心化和，就不需要估计换标记后的密度。

## 两边都分成内外两组

先证明一个分组估计。对 $E$ 的两个参数分别作分解，设它们的指数为 $a,y$，并设两侧内组指数分别为 $u-v,v$。要求四组权各自独立且为约数级，允许先用[第 60 轮](060-swap-means.md)的办法分离有限个乘积区间。若

```math
\begin{aligned}
a,y&\le0.5859,\quad 0\le v\le u,\quad h=a+y-1,\\ h+0.00003&\le u\le0.23436 ,
\end{aligned}
\qquad (2)
```

则该组总贡献省固定幂次。按相交的倍比段计算，忽略 $O(1/L)$ 的端点变化。以下 $\ll_\circ$ 允许 $n^{O(\eta)+\epsilon}$，其中 $\eta,\epsilon>0$ 充分小。

如第 69 轮，先从两边分别删去与 $n$ 的公因子超过 $n^\eta$ 的参数。固定两参数的公因子 $g\mid n$，写 $z=n/g$。把左侧原外、内因子记为 $x_0,a_0$，取 $g_1=(x_0,g),\ g_2=g/g_1$，则 $g_2\mid a_0$。令 $x=x_0/g_1,\ A_1'=a_0/g_2$。固定 $g_1$ 后只须分别检查原外因子的公因子条件和原内因子的整除条件。右侧独立分配同一个 $g$，得到 $w,B_1'$。把两个内变量暂写作 $a',b'$，尺度依次为

```math
x\asymp P,\quad a'\asymp A,\quad w\asymp W,\quad b'\asymp B,\qquad
H=PAWB/z,\quad T=Hn^{2\eta}.
```

剩余的交叉条件是 $(xa',wb')=1$。尺度 $PA,WB,AB,H$ 的指数为 $a,y,u,h$，误差 $O(\eta+1/L)$。在内变量 $a',b'$ 上保留各自与 $n$ 的小公因子限制。外变量相关的删项可以在柯西后放宽。

对商作泊松，零频消去密度。按[第 43 轮](043-modulus-average.md)将 $a',b'$ 的不同素因子分为两色，以 $2^{\omega(a')+\omega(b')}$ 补偿， $\omega$ 计不同素因子数。固定染色，使任何左内变量与任何右内变量互素。按第 65 轮式 (4) 对 $x,w$ 用柯西并平滑放宽。提出 $1/H$ 后只需将下式估到比 $PW(AB)^2$ 小一个固定幂次，

```math
\sum_{x,w}\Phi(x/P,w/W)
\left|\sum_{\substack{a',b',\ 0 < |k|\le T\\(xa',wb')=1}}
\gamma_{a',b'} f_{a',b',k}(x/P,w/W)
e_{wb'}(zk\overline{xa'})\right|^2.
```

因 $PAWB/H=z$，这给出所需节省。 $T < 1$ 时无剩余频率。平滑权和导数与第 65 轮相同，变换自变量为 $kz/(xa'wb')$。

## 两个公因子与差值

两份内变量记为 $a_i,b_i$。置

```math
\begin{aligned}
c&=(a_1,a_2),\quad d=(b_1,b_2),\quad r=[a_1,a_2],\quad s=[b_1,b_2],\\ D_i&=(a_i/c)(b_i/d),\qquad D=AB/(cd),\qquad
\Delta=k_1D_2-k_2D_1 .
\end{aligned}
```

方括号表示最小公倍数。分色保证 $(r,s)=1$ 且 $(D_1,D_2)=1$。两份单位条件合并为 $(rx,sw)=1$，相位差为 $e_{sw}(z\Delta\overline{rx})$，因为 $(r/a_1)(s/b_1)=D_2$，第二份同理。

完全碰撞满足 $k_1a_2b_2=k_2a_1b_1$，按约数界共有至多 $TABn^{o(1)}$ 组，相对代价 $\ll_\circ H/(AB)$。其余先对 $x$ 泊松。零频相对代价 $\ll_\circ H^2/W$，用 $(z\Delta,sw)/(sw)\le(z\Delta,w)/w$ 后对 $w$ 合计。

固定 $c,d$，给定 $D_1,D_2$ 后恢复内变量只有约数级代价。因此第 65 轮式 (5) 仍可用。若 $R_{\mathbf a,\mathbf b}(\nu)$ 计 $|\Delta|=\nu$ 的频率对， $N_\ast=HD$，则

```math
\sum_{\mathbf a,\mathbf b}\sum_{\nu\sim N}
R_{\mathbf a,\mathbf b}(\nu)^2
\ll_\circ D^2 H^2\frac N{N_\ast}(1+H/D)^2 .
```

这里仅计非零差，固定两频率后按线性方程计 $D_1,D_2$，对频率求和得一次和 $\ll N(T^2+DT)$，再乘 $O(1+T/D)$ 即可。

## 完成求和产生的平方根

非零频得到 $P S(m,z\Delta\bar r;sw)/(sw)$ 乘光滑权，对 $w$ 保留 $(r,w)=1$。用[第 61 轮](061-spectral-average.md)式 (1) 时须提出 $P\sqrt r$。固定内变量令 $F=rs,\ G=(F,z)$，由删项 $G\le n^{4\eta}$。按第 65 轮在泊松前分离两个光滑变量，按 $|\Delta|$ 合并频率权，其绝对值由上节的 $R_{\mathbf a,\mathbf b}$ 控制。再分离变换，取 $|m|\sim M,\ |\Delta|\sim N$，有

```math
\begin{aligned}
M&\ll_\circ M_\ast=Ws/P,\quad N\ll_\circ N_\ast,\quad
X^2\asymp\frac{MN}{M_\ast N_\ast},\\ \frac{M_\ast^2}F&\asymp\left(\frac{WB}{PA}\right)^2\frac cd,\qquad
\frac{N_\ast}F\asymp\frac H{AB}.
\end{aligned}
```

第三式由 $M_\ast N_\ast z\asymp (Ws)^2r$ 得到。 $X^{-7/32}$ 可由两个长度比的平方根吸收。对 $O(D^2 n^{o(1)})$ 种内变量组合用柯西和上节的平方和，除以 $PW(AB)^2$ 后，固定 $c,d$ 的贡献至多

```math
\ll_\circ
\frac{\sqrt{r M_\ast}\, D^2 H}{W(AB)^2}(1+H/D)
\left(1+\left(\frac{WB}{PA}\right)^2\frac cd\right)^{1/4}
n^{7/128}\left(1+\frac{cd\sqrt n}{(AB)^2}\right)^{1/4}.
```

尺度上 $\sqrt{rM_\ast}/W\asymp AB/\sqrt{PWcd}$。由 (2)， $H/(AB)$ 有幂次节省， $1+H/D\le 2cd$。两处四次根各最多再损失 $(cd)^{1/4}$。合计 $c,d$ 的幂次为 $-1/2-2+1+1/4+1/4=-1$，只需两次调和求和。总界为

```math
\ll_\circ
\frac{HAB}{\sqrt{PW}}
\left(1+\left(\frac{WB}{PA}\right)^2\right)^{1/4}
n^{7/128}\left(1+\frac{\sqrt n}{(AB)^2}\right)^{1/4}.
```

碰撞与零频指数分别为 $h-u\le-0.00003$ 和 $2h-y+v\le-0.0079$。因 $u < 1/4$，最后一式的指数为

```math
h+u-\frac{a+y-u}2+\frac7{128}+\frac{0.5-2u}4
+\max(0,(y-a)/2)
=\frac{\max(a,y)+y}2+u-0.8203125\le-0.00005.
```

取损失参数充分小，遂得 (2) 下的分组估计。

## 怎样覆盖中间的长度

回到 (1)。设 $p,q,d,j$ 的指数依次为 $\alpha,\rho,\xi,i$，则 $a=\alpha+\xi,\ y=\rho+i$。按[第 18 轮](018-marker-power.md)展开 $q$ 的冯·曼戈尔特权，短截点 $n^{0.066}$，因 $8(0.066)>\sigma$ 足够。高次幂的误差沿用第 69 轮。

若有标记子积 $m\mid q$ 的指数 $l$ 位于 $[b,t]$，固定顺序选首个，按下表放入内和。外组总取各自一侧的互补因子。

| $l$ 的范围 | 左内组 | 右内组 | $u$ |
| --- | --- | --- | --- |
| $[0.055,0.10933]$ | $d$ | $mj$ | $l+\xi+i$ |
| $(0.10933,0.17183]$ | $1$ | $mj$ | $l+i$ |
| $(0.17183,0.23436]$ | $1$ | $m$ | $l$ |

三行均有 $h+0.00003\le u\le0.23436$。尤其在第一行，只需 $l$ 超过 $\alpha+\rho-1$，两个除数的长度在碰撞条件中恰好消掉。截面和首个子积的限制按第 69 轮分离，第一行中 $p$ 单独留在外组，故 (2) 适用。

其余项所有因子指数小于 $b$ 或大于 $t$，小因子总指数小于 $b$，因为 $2b < t$。大因子至少一个且至多两个，都是自由整数。若只有一个，固定其余因子后它的区间由 $q$ 的截面确定，所有含该大因子的子积都已大于 $t$。用[第 26 轮](026-shift-divisor.md)第一类，指数至多 $1.5a+b+i-1\le-0.00365$ 和 $y-1$。若有两个，则其余乘积指数小于 $\sigma-2t=0.05468 < b$，不再有附加条件。按第 69 轮合并系数，再用第 70 轮的首次过界分解。因 $t-b>b$，该轮需要消去的子积均在 $[b,t]$，由本轮表格覆盖。过界素数若超过 $n^t$，其后缀为空，因 $3t>\sigma$。短卷积完全抵消，得到 (1)。

## 核验范围

[PairedFactors.lean](../lean/PairedFactors.lean) 的 `B33.paired_scales` 核验尺度等式，`B33.paired_difference` 核验差值的通分，`B33.paired_gcd` 核验公因子损失，`B33.paired_choice`、`B33.paired_budget`、`B33.paired_single` 核验三种分组、谱指数与单大因子预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/PairedFactors.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。分组估计与 (1) 仍是纸面推导，双素数标记下的相关尚无完整下界。
