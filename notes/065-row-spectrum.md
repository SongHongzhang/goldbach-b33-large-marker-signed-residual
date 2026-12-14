# 在逐行估计中同时完成两个外变量

**第 65 轮，2026-12-14。** [第 55 轮](055-four-corners.md)允许右侧两个因子带任意联合权。在实际的 Vaughan 分解里，给每行单独选取的区间也可以用对数坐标分离。这样第二类和有两个光滑的外变量，能直接使用[第 61 轮的谱估计](061-spectral-average.md)。另一个变化是先固定两个频率来计数非零小差值。以下是纸面证明。

## 扩大的区域

沿用第 55 轮的 $Z_{pq}$，即对素数 $p>q>n^{7/16}$ 和 $B=\lfloor n^{1/3}\rfloor,\ U=\lfloor n^{1/16}\rfloor$ 取

```math
Z_{pq}=(\log p)(\log q)
\sum_{\substack{pu+qv=n\\u,v>B}}C_U(u)C_U(v),
\qquad C_U(u)=\sum_{d\mid u,\ d\le U}\mu(d).
```

令 $\alpha=\log_n p,\ \rho=\log_n q$。取下列两块的并集 $\mathcal D$，

```math
\begin{aligned}
&\rho\le0.5039,\qquad \alpha+\rho\le1.0374,\\ &0.5039 < \rho < \alpha\le0.50445 .
\end{aligned}
```

对每个充分大的整数 $n$ 和任意固定 $A>0$，有

```math
\sum_p\max_I
\left|\sum_{\substack{q\in I\\(p,q)\in\mathcal D}} Z_{pq}\right|
\ll_A n\log^{-A}(2n).
\qquad (1)
```

区间 $I$ 可随行变化。[第 63 轮](063-two-cutoffs.md)的乘积上端为 $n^{1.0148}$。本轮无需缩短右侧的除数截点。

## 两类和的分界

如[第 47 轮](047-row-intervals.md)给每行乘模长至多一的系数，并保留各自的 $q$ 区间。商的下截点在这里可去掉，因两标记的指数至多 $0.5999$。在第一块用第 63 轮的第一次替换，即以[第 62 轮](062-close-frequencies.md)的短变量估计将左除数 $d$ 限制到

```math
\log_n d\le\max(0,2\rho-1)+0.000001 .
```

具体截点按第 63 轮固定小段的上端选取。第二块保留 $d\le U$。令 $x=pd$， $j\le U$ 为右除数。照第 47 轮去掉 $(x,n)>n^\eta$，平滑 $xk/n$，把右素数对数权扩成 $\Lambda(q)$，在 $xk+qjl=n$ 的计数中减去比较项

```math
\mathbf1_{g\mid n}\frac{ng}{xqj}\int\psi,\qquad g=(x,qj).
\qquad (2)
```

这里 $\eta>0$ 足够小， $\psi$ 为截去两端后卷积出的光滑权。按倍比段记 $x,q,j$ 的尺度为 $P,Q,J$，其指数记为 $a,\rho,j_0$，允许 $\rho$ 与原指数相差 $O(1/\log n)$，两块均把 $Q$ 截在相应的全局上界处。仅取与支集相交的块。在第一块，扩大微小的倍比误差后，

```math
a\le0.59992,\quad a+\rho\le1.04522,\quad
2.5a+\rho\le1.93731 .
```

在第二块可截 $P$ 使 $a\le0.56695$，且 $\rho\le0.50445$。计数和 (2) 同时取[第 16 轮](016-split-marker.md)的 Vaughan 分解，截点为 $n^\delta$，其中

```math
\delta=\max(0.01,a+\rho-1+0.00004).
```

因 $4\delta < 7/16$，第一类只需处理 $q=fr$， $f\le n^\delta$， $r$ 为自由整数或带对数权。固定 $x,f,j$ 后仍在一个 $r$ 区间内。[第 26 轮](026-shift-divisor.md)的两项指数为 $1.5a+\delta+j_0-1\le-0.0001$ 和 $\rho+j_0-1 < -0.4$。

第二类是 $q=u_1u_2$，两因子指数 $l_1\ge l_2\ge\delta$， $l_1+l_2=\rho$，以下略去倍比误差。取

```math
(w_0,b_0)=
\begin{cases}
(u_1j,u_2),& l_1+j_0\le1-a-0.00002,\\ (u_1,u_2j),& l_1+j_0>1-a-0.00002 .
\end{cases}
```

令 $\omega,v$ 是两组的指数。因 $a+\rho-\delta\le1-0.00004$ 且 $a+\rho/2+2j_0 < 0.97$，两种情况均有

```math
\rho/2+j_0\le\omega\le1-a-0.00002,\qquad
v=\rho+j_0-\omega .
\qquad (3)
```

## 怎样保留第二个光滑变量

Vaughan 分解里，最后一项是 $\mu_{>n^\delta}$ 与 $\Lambda_{>n^\delta}\ast\mathbf1$ 的狄利克雷卷积，另有从第一类移来的 $n^\delta < f\le n^{2\delta}$ 的部分。它们原本都是分离权。用[第 60 轮](060-swap-means.md)的对数傅里叶分离处理 $u_1u_2\in I_p$ 及各段限制。所有行取同一周期，把端点放在相邻整数对数的中点，在宽 $n^{-O(1)}$ 的空隙里光滑。第 $m$ 个系数有与行无关的可求和上界

```math
O\left(\min(1,1/|m|,n^{O(1)}/m^2)\right)\quad(m\ne0),
```

总质量为 $O(\log(2n))$，常数项有界。把随行的系数除以上界留在 $x$ 侧， $x$ 唯一确定 $p,d$。右侧相位为两个单变量虚幂。交换因子次序时也可如此分离 $u_1\ge u_2$，等号只归一边。整个步骤在计数减 (2) 上进行。于是 $w_0,b_0$ 的系数各自独立，且各自只有约数级的表示数。

第二类去掉 $(b_0,n)>n^\eta$ 的项。指定 $s=w_0b_0$，实际计数上 $l < n/s$，对 $n-sl$ 用约数界。比较项用 $\sum_{x\le n}(x,s)/x\ll\tau(s)\log(2n)$。两者代价均为每个 $s$ 至多 $n^{1+o(1)}/s$，按 $(s,n)>n^\eta$ 合计有幂次节省。这里无需删去 $s$ 的重复素因子。

固定 $g\mid n$，令

```math
g_1=(g,w_0),\quad g_2=g/g_1,\quad
w=w_0/g_1,\quad b=b_0/g_2,\quad
x'=x/g,\quad z=n/g .
```

固定 $g_1$ 后， $g_1=(g,w_0)$ 及 $g_2\mid b_0$ 可各自保留，剩下的交叉条件恰为 $(x',wb)=1$。记 $x',w,b$ 的尺度为 $P',W,V$。令

```math
H=P'WV/z,\qquad T=Hn^{2\eta},\qquad h=a+\rho+j_0-1 .
```

由 $g\le n^\eta$，这些尺度的指数分别为 $a,\omega,v,h,h$，误差 $O(\eta+1/\log n)$。以下 $\ll_\circ$ 允许 $n^{O(\eta)+\epsilon}$，其中 $\epsilon>0$ 任意小。按[第 22 轮](022-factorable-count.md)在 $k$ 上泊松，去掉给出 (2) 的零频。保留 $0 < |h_i|\le T$，提出 $1/H$，把平滑卷积中的指示积分放到外面。对 $x',w$ 同时用柯西，第二因子可用非负光滑权把两者都放宽到整数。只需

```math
\sum_{x',w}\Phi(x'/P',w/W)
\left|\sum_{\substack{b\asymp V,\ 0 < |h_i|\le T\\(x',wb)=1}}
\beta_b f_{b,h_i}(x'/P',w/W)
e_{wb}(zh_i\overline{x'})\right|^2
\ll P'WV^2 n^{-\delta_1}
\qquad (4)
```

对某个固定 $\delta_1>0$ 成立。这里 $\beta_b\ll n^{o(1)}$， $\Phi$ 在固定正紧区间上光滑。 $f$ 除去有界尺度比与倒数权后，是核的傅里叶变换与积分点相位的乘积，自变量 $h_i z/(x'wb)\ll n^{2\eta}$，两变量的固定阶导数都在容许损失内。因 $P'WV/H=z$，(4) 给出所需节省。

## 固定频率再计数

展开 (4)，令

```math
c=(b_1,b_2),\quad b_i=cd_i,\quad
F=cd_1d_2,\qquad \Delta=h_1d_2-h_2d_1 .
```

相位为 $e_{Fw}(z\Delta\overline{x'})$，条件为 $(x',Fw)=1$。完全碰撞 $\Delta=0$ 时，按 $h_1 b_2=h_2 b_1$ 数约数，至多 $TVn^{o(1)}$ 组，故相对代价 $\ll_\circ H/V$。其余先对 $x'$ 泊松。由第 55 轮式 (3)，频率 $m=0$ 的相对代价 $\ll_\circ H^2/W$，用到了 $\sum_{w\asymp W}(z\Delta,w)/w\ll n^{o(1)}$。

现在固定 $c$，写 $D=V/c$， $d_i\asymp D$， $(d_1,d_2)=1$， $F\asymp V^2/c$。非零频按符号和 $|m|\sim M,\ |\Delta|\sim N$ 切段，尺度上界是

```math
M\ll_\circ M_\ast=\frac{WV^2}{cP'},\qquad
N\ll_\circ N_\ast=HD .
```

第一条由分部积分截频得到。取 $R_{d_1,d_2}(\nu)$ 为 $0 < |h_i|\le T$ 且 $|\Delta|=\nu$ 的对数。对固定 $d_1,d_2$ 和给定符号，解的差是向量 $(d_1,d_2)$ 的整数倍，故重数为 $O(1+T/D)$。要用的平方和是

```math
\sum_{d_1,d_2}\sum_{\nu\sim N} R_{d_1,d_2}(\nu)^2
\ll_\circ D^2 H^2\frac N{N_\ast}(1+H/D)^2 .
\qquad (5)
```

这里及下文只取互素的 $d_1,d_2$。先估计一次和。固定 $h_1,h_2$，令 $l=(h_1,h_2)$， $K=\max(|h_1|,|h_2|)$。由于差值非零且为 $l$ 的倍数，可能的带符号差值至多 $2N/l$ 个。每个值给出 $O(1+Dl/K)$ 对 $d_1,d_2$。合计得 $O(N(T^2+DT))$，因为每个 $K$ 只有 $O(K)$ 对频率。再乘最大重数即得 (5)。这个次序使最小的非零差值也带有完整因子 $N/N_\ast$。

## 在水平 F 上用谱估计

固定 $b_1,b_2$，完成后得到 $P'S(m,z\Delta;Fw)/(Fw)$ 乘光滑权，对 $w\asymp W$ 求和。因 $f$ 仍依赖两个频率，先在 $x'/P',w/W$ 上对 (4) 展开后的光滑权用傅里叶级数，补上固定光滑截点。对 $h_1,h_2$ 一致，系数以任意固定阶衰减，允许相应的 $n^{O(\eta)}$ 损失。因此可以在泊松前作此分离，令每个傅里叶项中依赖两个频率的有界系数先按 $\nu$ 合并。其绝对值由 $R_{d_1,d_2}(\nu)$ 乘约数级因子控制。求导和截取 $m$ 时所需的有限次傅里叶指标幂可由多作分部积分吸收。

按第 62 轮式 (4) 之后的变换分离，用第 61 轮式 (1)，取该轮的 $r=1,\ s=F$。此处

```math
\begin{aligned}
G&=(F,z)\le(b_1,n)(b_2,n)\le n^{2\eta},\\ X^2&=\frac{16\pi^2 MzN}{F^2W^2}\asymp\frac{MN}{M_\ast N_\ast},\\ \frac{M_\ast^2}F&\asymp\frac1c\left(\frac{WV}{P'}\right)^2,\qquad
\frac{N_\ast}F\asymp H/V .
\end{aligned}
```

由 (3) 知 $H/V$ 有幂次节省。取 $\theta=7/32$。对 $O(D^2)$ 对 $d_1,d_2$ 用柯西及 (5)，再用

```math
\sqrt{M/M_\ast}\sqrt{N/N_\ast}\max(1,X^{-\theta})\ll_\circ 1
```

吸收小差值和小频率的损失。于是固定 $c$ 的贡献除以 $P'WV^2$ 后至多

```math
\ll_\circ \frac{\sqrt{M_\ast}D^2 H}{WV^2}
(1+H/D)
\left(1+(WV/P')^2\right)^{1/4}
n^{7/128}\left(1+\frac{c\sqrt n}{V^2}\right)^{1/4}.
```

因 $1+H/D\le2c$，公因子贡献至多 $c^{-2-1/2+1+1/4}=c^{-5/4}$。合计得到

```math
\ll_\circ\frac{HV}{\sqrt{P'W}}
\left(1+(WV/P')^2\right)^{1/4}
n^{7/128}\left(1+\frac{\sqrt n}{V^2}\right)^{1/4}.
\qquad (6)
```

## 指数与比较项

碰撞的指数 $a+\omega-1$ 由 (3) 控制。完成后的零频指数 $2h-\omega\le2a+1.5\rho+j_0-2 < -0.01$。式 (6) 的指数为

```math
h+v-\frac{\omega+a}2+\frac7{128}
+\frac{\max(0,1/2-2v)}4+\frac{\max(0,\omega+v-a)}2 .
```

固定 $a,\rho,j_0$，此式随 $\omega$ 递减。代入 (3) 的下界得到

```math
\frac{\max(a,\rho+j_0)}2+\frac54\rho+\frac{j_0}2
-\frac{121}{128}+\frac{\max(0,1/2-\rho)}4 .
```

在两块区域分别代入上界，均至多 $-0.000024$。这一步允许 $M_\ast^2>F$。取 $\eta,\epsilon$ 充分小，吸收截频、分离和公因子尺度的误差后仍有固定幂次节省，得到 (4)。

最后对计数与 (2) 的差恢复素数权。完整比较项中 $q\mid x$ 时， $g\mid n$ 会迫使 $q\mid(x,n)$，与删项冲突。其余情况对全部 $j\le U$ 求和后，依赖除数的部分为

```math
\sum_{s\mid(x,n)}\mu(s)
\sum_{\substack{t\le U/s\\(t,x)=1}}\frac{\mu(t)}t .
```

由 $s\le n^\eta$ 以及第 47 轮使用的受限莫比乌斯和估计，有任意次对数节省。行区间始终与 $j$ 无关。各段相加即得 (1)。余下 $q>n^{0.5039},\ p>n^{0.50445}$ 的部分，以及 $q\le n^{0.5039},\ pq>n^{1.0374}$ 的部分，仍需合计建立单边下界。

## 核验范围

[RowSpectral.lean](../lean/RowSpectral.lean) 的 `B33.row_scale` 核验两段长度和归一化，`B33.row_difference` 核验 (5) 中的代数式，`B33.row_gcd_loss` 核验公因子指数，`B33.row_region`、`B33.row_first_type`、`B33.row_second_type` 核验两区域、截点与谱指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RowSpectral.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。计数和谱估计仍为纸面推导，完整冻结题未证。
