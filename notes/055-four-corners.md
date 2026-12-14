# 四角相关让逐行抵消越过十九分之四十

**第 55 轮，2026-12-14。** 对[第 49 轮](049-product-wedge.md)的素数行和，可把较小标记推至 $q\le n^{0.48}$，同时允许 $pq\le n^{1.0025}$。关键是把完成求和得到的频率保留下来，在这个频率上平均四个克洛斯特曼和的乘积。以下是纸面证明。

## 区域

令 $X=n^{7/16}$， $L=\log(2n)$， $U=\lfloor n^{1/16}\rfloor$， $B=\lfloor n^{1/3}\rfloor$， $C(m)=\sum_{d\mid m,\ d\le U}\mu(d)$。对素数 $p>q>X$ 写

```math
Z_{pq}=(\log p)(\log q)\sum_{\substack{pu+qv=n\\u,v>B}} C(u)C(v),
\qquad \alpha=\log_n p,\quad \rho=\log_n q,\quad
a_\star=\alpha+\max(0,2\rho-15/16).
```

固定 $\varepsilon>0$，令 $\mathcal R$ 为如下区域，

```math
\rho\le 1/2-\varepsilon,\qquad
5a_\star/2+\rho\le31/16-\varepsilon,\qquad
3a_\star+10\rho\le103/16-\varepsilon,\qquad
160a_\star+312\rho\le237-\varepsilon .
```

则对任意固定 $A>0$，逐个充分大的整数有

```math
\sum_p\max_I\left|\sum_{\substack{q\in I\\(p,q)\in\mathcal R}}Z_{pq}\right|
\ll_{A,\varepsilon}nL^{-A}.
\qquad (1)
```

区间 $I$ 允许随 $p$ 变化。开头的例子满足这组条件，只须取足够小的固定 $\varepsilon$。在 $\rho\ge15/32$ 时置 $\tau=\alpha+\rho-1$，后两条斜线化为 $3\tau+13\rho\le25/4-\varepsilon$ 与 $160\tau+472\rho\le227-\varepsilon$。故对每个固定的 $15/32\le\rho < 25/52$，乘积都可以越过 $n$ 一个固定幂次。

## 准备第二类和

将每行的区间与区域相交，给该行乘任意模长至多一的权。照第 49 轮取很小的 $0 < e < \min(10^{-3},\varepsilon/2000)$，把 $\rho$ 分段，段长至多 $e$，上端 $\sigma$。将左商写成 $u=dk$，用[第 48 轮式 (1)](048-moving-short.md)消去 $d\ge n^{\max(0,2\sigma-15/16)+e}$ 的部分。余下令 $x=pd$。在 $x,q$ 和右除数 $j$ 的倍比块上记尺度 $P,Q,J$，指数为 $a,\rho_0,j_0$。可令 $7/16\le\rho_0\le1/2$， $j_0\le1/16$，并有

```math
5a/2+\rho_0\le31/16-2e,\quad
3a+10\rho_0\le103/16-4e,\quad
160a+312\rho_0\le237-128e .
\qquad (2)
```

取 $0 < \eta$ 充分小于 $e$。照[第 47 轮](047-row-intervals.md)去掉商的下截点、删去 $(x,n)>n^\eta$、平滑 $xk/n$、把右素数对数权扩成 $\Lambda(q)$。对 $xk+qjl=n$ 的正整数解计数，减去比较项

```math
\mathbf1_{g\mid n}\frac{ng}{xqj}\int\psi,\qquad g=(x,qj).
```

两者同时按 Vaughan 截点 $n^{b_\star}$ 分解， $b_\star=\max(0.01,a+\rho_0-1+e)$。由 (2) 有 $a\le0.6$， $4b_\star < 7/16$，第一类的紧项 $1.5a+b_\star+j_0-1\le-e$。这里逐行保留 $q$ 区间。第二类才按第 47 轮用几何和分离区间，损失 $O(L)$。

对第二类，先从两项同时去掉 $s=qj$ 满足 $(s,n)>n^\eta$ 或 $R(s)=\prod_{\ell^\nu\parallel s,\ \nu\ge2}\ell^\nu>n^\eta$ 的项， $\ell$ 为素数。固定 $s$，原和中 $l < n/s$，每个 $n-sl$ 的分解数至多 $n^{o(1)}$。比较项用 $\sum_{x\le n}(x,s)/x\ll L\tau(s)$，此处 $\tau(s)$ 表示约数个数。故两项总成本均为每个 $s$ 至多 $n^{1+o(1)}/s$。前一种按 $n$ 的约数求和，后一种有 $r^2\mid s$ 且 $r>n^{\eta/3}$，都省固定幂次。估完偏差就恢复完整的比较项。

将 $q$ 分成两因子，尺度指数为 $u_0\ge v_0\ge b_\star$， $u_0+v_0=\rho_0$，以下忽略倍比尺度的 $O(1/L)$ 误差。若 $u_0+j_0\le1-a-e$，外因子取较长者乘 $j$，否则取较长者。其指数记为 $\omega$。用[第 26 轮](026-shift-divisor.md)的公因子分配，固定 $g\mid n$，将外、内两因子分别除去 $g_1,g_2$， $g_1g_2=g$，得到 $w\asymp W,\ b\asymp V$。记

```math
x'=x/g,\quad P'=P/g,\quad z=n/g,\quad
H=PQJ/(gn),\quad h=a+\rho_0+j_0-1 .
```

此时 $x'k+wbl=z$， $(x',wb)=1$， $P'WV/H\asymp n/g$， $g\le n^\eta$。在 $k$ 上泊松，提出平滑卷积中的指示积分，再在 $x',w$ 上用柯西，详见[第 22 轮](022-factorable-count.md)。非零泊松频率取 $0 < |h_i|\le T=Hn^{2\eta}$，若 $T < 1$ 则无项。提出 $1/H$ 后，对固定积分点，内权是右侧联合权乘一个关于 $y=x'/P'$ 的光滑函数 $f_{w,b,h_i}(y)$。在固定正紧区间上其第 $k$ 阶导数为 $O_k(n^{2k\eta})$，因为傅里叶自变量为 $h_i z/(P'ywb)$，绝对值 $\ll n^{2\eta}$。所有左权与原来的 $x'$ 区间都在柯西第一因子里。

## 完成外层整数和

用非负光滑函数 $\phi(y)$ 覆盖第二因子中 $x'$ 的倍比段，固定紧支集远离零。展开平方，写

```math
c=(b_1,b_2),\quad b_i=cd_i,\quad
M=wc d_1d_2,\quad \Delta=h_1d_2-h_2d_1 .
```

两条单位条件合为 $(x',M)=1$。记 $e_M(t)=\exp(2\pi i t/M)$， $S(u,v;M)=\sum_{x\bmod M}^{*}e_M(ux+v\bar x)$。对 $x'$ 的和为

```math
\frac{P'}M\sum_{\lambda\in\mathbb Z}
\widehat{\phi f_1\overline{f_2}}(\lambda P'/M)
S(\lambda,z\Delta;M).
\qquad (3)
```

只在 $\lambda=0$ 分离 $\Delta=0$。此时 $h_1/b_1=h_2/b_2$，对分数约分或按 $h_1b_2=h_2b_1$ 数约数，至多 $VT n^{o(1)}$ 对。其余用 Ramanujan 界 $(z\Delta,M)/M\le(z\Delta,w)/w$，对 $w$ 求和至多 $n^{o(1)}$。这给出旧平方界的前两项。

非零频率保留全部 $\Delta$。先用导数界分部积分，统一截到 $0 < |\lambda|\le Y=(M/P')n^{4\eta}$，尾部有任意次幂节省。再把有限和内的傅里叶积分展开。固定 $y$，两个 $f_i$ 分别只涉及 $h_i$，而 $e(-\lambda P'y/M)$ 与它们均无关。这一步避免在每一对 $h_1,h_2$ 上选择不同的频率区间。

## 把共同模数上的四个和放在一起

固定 $w,b_1,b_2$。分 $M=A_0D_1D_2E_0$ 为两两互素的因子。取 $A_0$ 为 $w$ 中满足 $\ell\parallel w$ 且 $\ell\nmid2zb_1b_2$ 的素数之积， $D_i$ 是 $d_i$ 中与 $wc$ 互素的最大因子。于是

```math
w/A_0\ll n^{O(\eta)},\qquad E_0\ll c n^{O(\eta)}.
```

确实， $w$ 的重复素因子以及与 $b_i$ 共有的素因子都计入 $R(wb_i)$，与 $z$ 共有的单次因子由 $(s,n)$ 控制。 $d_i$ 中与 $wc$ 有公共素因子的整块素数幂也计入 $R(wb_i)$。

对 $S/\sqrt M$ 用中国剩余定理。固定

```math
r=(\lambda,A_0),\quad s_i=(\lambda,D_i),\quad t=rs_1s_2,\quad
R=A_0/r,\quad \lambda=tm,\quad N=Y/t .
```

只须考虑 $N\ge1$。因 $A_0$ 平方自由， $(t,R)=1$，剩下 $(m,R)=1$。模 $E_0r$ 的部分直接展开逆元和，系数绝对值之和至多 $\sqrt{E_0r}$，各项分成 $m,h_1,h_2$ 的单变量相位。模 $D_i$ 的部分只依赖 $m,h_i$，由[第 12 轮采用的 Weil 界](012-two-short-divisors.md)至多 $n^{o(1)}\sqrt{s_i}$。将 $s_i$ 的确切公因子条件留在相应权里。

模 $R$ 的部分是实矩阵 $K_m(h_1,h_2)$，在 $(m,R)>1$ 时定义为零。其在 $\ell\mid R$ 上的局部因子是

```math
\mathrm{Kl}_2(\gamma_\ell m(h_1d_2-h_2d_1);\ell),
\quad \gamma_\ell=tz\overline{(M/\ell)}^{\,2}\pmod\ell,\qquad
\mathrm{Kl}_2(a;\ell)=S(1,a;\ell)/\sqrt\ell .
```

这里 $\gamma_\ell$ 是单位。对任意模长至多一的两组权 $a_m(i),b_m(j)$，有

```math
\frac1{NT^2}\sum_{0 < |m|\le N}
\left|\sum_{i,j}a_m(i)b_m(j)K_m(i,j)\right|
\ll n^{o(1)}\left(\frac1T+\frac1{\sqrt R}+\frac{\sqrt R}N\right)^{1/4},
\qquad (4)
```

其中 $i,j$ 各自在 $0 < |i|,|j|\le T$ 内。实部、虚部分开即可。对固定 $m$，先对 $i$ 用柯西，再对 $(j,j')$ 用柯西，左侧内和的四次方至多为常数乘

```math
T^4\sum_{i,i',j,j'}K_m(i,j)K_m(i,j')K_m(i',j)K_m(i',j').
```

对 $m$ 先平均四次方。若 $i=i'$ 或 $j=j'$，取逐项界，比例 $O(1/T)$。对其余四元组，模 $R$ 上带任意加性扭转的完全和满足

```math
\ll n^{o(1)}\sqrt R\, (R,(i-i')(j-j'))^{1/2}.
```

逐素数看，若任一斜率为零，单位 $m$ 上该因子等于 $-1/\sqrt\ell$，已足够。否则用 [Fouvry、Kowalski、Michel 推论 3.3](https://people.math.ethz.ch/~kowalski/sums-of-products.pdf#page=18)，取秩二及四个缩放，去掉 $m=0$ 只改动有界项。除非四个斜率都出现偶数次，否则任意扭转都有平方根节省。四者除去共同单位后是 $A-C,A-D,B-C,B-D$，其中 $A=id_2,B=i'd_2,C=jd_1,D=j'd_1$。三种配对中，两种直接给出相同行或相同列，交叉配对给出 $2(A-B)=0$。故奇素数上的例外必整除 $(i-i')(j-j')$，此时用平凡界。

按区间补全 $m$，除以 $N$ 后多出因子 $1/R+1/N$ 及对数损失。对非零差， $d\mid i-i'$ 的对数至多 $O(T^2/d)$，因为 $d\le2T$。用 $(R,xy)^{1/2}\le(R,x)^{1/2}(R,y)^{1/2}$ 分别求和，平均损失至多 $\tau(R)^2$。取四次根得到 (4)， $R=1$ 时平凡成立。

## 合计与指数

用 (4) 估计 (3) 的非零部分，按 $h_1,h_2$ 合计后，除以 $T^2\sqrt M$ 的界为

```math
\ll n^{O(\eta)+o(1)}\sqrt{E_0}\,
t^{-1/2}\left(\frac1T+\frac1{\sqrt R}+\frac{t\sqrt R}Y\right)^{1/4}
```

再对 $r,s_1,s_2$ 求和。这里 $t^{-1/2}$ 来自长度缩短 $1/t$ 及局部界 $\sqrt t$。因 $r\le t$，换回 $A_0$ 只需在括号内付至多 $t$ 倍，约数选择共 $n^{o(1)}$ 种。 $\sqrt{E_0M}\ll n^{O(\eta)}\sqrt W V$，而 $Y\asymp WV^2 n^{4\eta}/(cP')$。括号取根后至多损失 $c^{1/4}$，用 $\sum_{b_1,b_2\asymp V}(b_1,b_2)^{1/4}\ll V^2$ 即可。

所以第 26 轮第二类偏差除以 $n$ 后的模平方至多为

```math
n^{O(\eta)+o(1)}\left[
\frac HV+\frac{H^2}W+
\frac{H^2\sqrt W V}{P'}
\left(\frac1H+\frac1{\sqrt W}+\frac{P'}{\sqrt W V^2}\right)^{1/4}
\right].
\qquad (5)
```

具体地，外层柯西给 $P'W$，第二因子的三项依次为 $WP'VT$、 $P'V^2T^2$ 及 $WV^2T^2\sqrt W V$ 乘括号的四次根。再除以 $H^2n^2$，利用 $P'WV/H\asymp n/g$ 并略去 $g^{-2}$ 即得。所有 $g_i$ 在尺度中的影响至多 $n^{O(\eta)}$。

由分组有 $\rho_0/2+j_0\le\omega\le1-a-e$。前两项的指数为 $a+\omega-1\le-e$ 和 $2h-\omega\le-1/40$。设 $E=2h+\rho_0+j_0-\omega/2-a$。末项的三个指数依次为

```math
E-h/4,\qquad E-\omega/8,\qquad
E-(\omega/2+2(\rho_0+j_0-\omega)-a)/4 .
```

第二个小于第一个。另两个在 $\omega$ 上递减，取下端且 $j_0=1/16$ 后，上界恰为 $(3a+10\rho_0-103/16)/4$ 和 $(160a+312\rho_0-237)/128$。由 (2) 都至多为 $-e$。这解释了新区域的两条斜线。取 $\eta$ 足够小即可。最后按第 47 轮恢复 $\Lambda$ 与全部右除数，比较项的受限莫比乌斯和不受逐行区间影响，得到 (1)。

## 核验范围

[FourCorners.lean](../lean/FourCorners.lean) 的 `B33.corner_pairs` 检查奇特征下的配对， `B33.corner_cauchy` 与 `B33.corner_expand` 检查实矩阵的四角不等式和展开， `B33.corner_budget` 与 `B33.corner_wedge` 检查 (2) 之后的预算及开头的例子。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/FourCorners.lean
```

只用 `propext`、`Classical.choice`、`Quot.sound` 三条公理。泊松求和、完全和相关与渐近估计未形式化。更高乘积区域的带符号下界仍未证。
