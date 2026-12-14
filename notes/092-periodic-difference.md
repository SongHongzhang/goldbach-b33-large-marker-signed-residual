# 用差值同余消去两段缺口

**第 92 轮，2026-12-15。** [第 90 轮](090-shift-absorption.md)在移位有适当约数时消去了两段缺口。把差值的第二个频率用同余条件和一个光滑函数表示，就能应用[周期权谱估计](091-twist-energy.md)，去掉这项约数条件。对原来的四素因子分支也有新的裁剪。下文为纸面推导。

## 结果

沿用[第 86 轮](086-asymmetric-markers.md)的记号， $\Omega$ 由固定有限个有理幂乘积比较的布尔组合给出。把该轮式 (1) 的范围扩大到

```math
1/2 < \rho < \alpha,\qquad \alpha+\rho\le1.05,\qquad
\alpha=\log_n p,\quad \rho=\log_n q .
```

在右侧用四个有序素数表示 $p=r_1r_2,\ q=r_3r_4$。两除数为 $d,j\le U$。定义

```math
\begin{aligned}
\xi&=\log_n d,\quad i=\log_n j,\quad u=\min_{1\le k\le4}\log_n r_k,\\ a&=\max(\alpha+\xi,\rho+i),\quad y=\min(\alpha+\xi,\rho+i),\\ h&=a+y-1,\quad v=a-y,\quad x_+=\max(0,x),\\ S&=(1+h)/2+u+(u-1/4)_+/2,\qquad E=S-0.8203125,\\ T&=(1+h)/2+1.5u+y-0.5+(1/4-u)_+,\\ C&=\max\big((h-1)/2+1.61u,\ 2u-0.5-v/2\big)\\ &\qquad{}+(1/4-u)_++0.28(E+0.000025)_+ .
\end{aligned}
```

对每个充分大的整数 $n$ 和任意固定 $J>0$ 有

```math
\begin{aligned}
\sum_{\substack{(p,q)\in\Omega\\p,q\ {\rm prime}}}Z_{pq}
&=\frac14\sum_{\substack{r_1,r_2,r_3,r_4\ {\rm prime}\\(r_1r_2,r_3r_4)\in\Omega}}
(\log p)(\log q)\\ &\quad{}\times
\sum_{\substack{d,j\le U\\S>0.82030,\ T>0.99999\\C>-0.00001}}
\mu(d)\mu(j)\sum_{\substack{k,l\ge1\\pdk+qjl=n}}1
+O_J(n\log^{-J}(2n)).
\end{aligned}
\qquad (1)
```

所有保留项满足 $u>0.2462$。还可利用不对称性。例如在长度上取 $\alpha=0.54,\ \rho=0.51,\ \xi=0.06,\ i=0.05,\ u=0.25$，有 $a=0.60,\ y=0.56$。原来的 $S,T$ 均过界，但 $C\le-0.00001$。保持 $h=0.16,\ u=0.25$，改为 $a=y=0.58$ 则 $C>-0.00001$。后一种情形可取 $\alpha=0.522,\ \rho=0.518,\ \xi=0.058,\ i=0.062$。因此单独估计最小素因子长度会漏掉部分可删范围。

## 哪些内组有平方自由的水平

先对计数减密度操作。对 $\alpha+\rho\le1.0468$ 用第 86 轮，以上部分用[第 87 轮](087-rough-markers.md)的五种粗合数权。这里取该轮的原始素因子，**在换成自由整数之前**检验差值同余。

- 两侧若有 $X$ 或 $Y$，取固定次序中首个这样的位置。 $X$ 连同 $d,j$ 一起放入内组， $Y$ 连同任一除数放入内组。各因子留在所属一侧。暂用 $u$ 表示两内组的总指数。由第 90 轮的长度计算， $h+0.00005 < u < 0.23755$。
- 对四素因子，取首个最小素因子单独作内组，此处 $u$ 就是 (1) 中的指数。由已有截点与 $2u\le\rho$，有 $0.23275 < u\le0.2625$。两种选择都满足 $h\le0.175$， $2h-y\le-0.2125$。

莫比乌斯权要求 $d,j$ 分别平方自由，所选素因子又大于 $U$，故每侧内组平方自由。从每侧约去与移位共用的约数后仍如此。按[第 71 轮](071-paired-factors.md)安排内外组、删去大公因子尾项、分色并对两个外变量用柯西。固定两份左、右内变量 $a_1,a_2$ 和 $b_1,b_2$，令

```math
\begin{aligned}
c&=(a_1,a_2),\quad d_0=(b_1,b_2),\quad L_0=cd_0,\\ r&=[a_1,a_2],\qquad s=[b_1,b_2],\qquad
D_i=(a_i/c)(b_i/d_0),\\ F&=rs=L_0D_1D_2,\qquad \Delta=k_1D_2-k_2D_1 .
\end{aligned}
```

两边的最小公倍数各自平方自由，分色后 $(r,s)=1$，故 $F$ 平方自由， $(D_1,D_2)=1$。这一点并不要求两个外组平方自由。

## 先用旧估计处理短段

按 $a\ge y$ 排序，取左外、左内、右外、右内尺度 $P,A,W,B$， $H=PAWB/z$， $z$ 为约去公共因子后的移位。 $\ll_\circ$ 允许 $n^{O(\eta)+\epsilon}$，小参数最后选取。碰撞及完成后的零频沿用第 86 轮，均省固定幂次。对非零 $m,\Delta$ 做光滑倍比分段，记 $|m|\asymp M,\ |\Delta|\asymp N$，置

```math
D=AB/L_0,\quad M_\ast=Ws/P,\quad N_\ast=HD,\qquad
\omega=MN/(M_\ast N_\ast).
```

其中 $D_1,D_2\asymp D$， $M\ll_\circ M_\ast,\ N\ll_\circ N_\ast$，贝塞尔自变量尺度满足 $X^2\asymp\omega$。这里的 $X$ 仅表示变换尺度。相对代价以第 71 轮平方和预算 $PW(AB)^2$ 为分母。

先固定 $c,d_0$。按第 71 轮非零差值的平方和及[第 61 轮](061-spectral-average.md)式 (1)，保留频率长度比，原相对代价至多为

```math
\ll_\circ n^E L_0^{-2}(1+H/D) \omega^{1/2-7/64}.
\qquad (2)
```

确实，两个四次根从 $L_0^{-5/2}$ 中各取走最多 $L_0^{1/4}$。小 $M$ 贡献 $(M/M_\ast)^{1/2}$，小差值的平方和贡献 $(N/N_\ast)^{1/2}$，变换损失至多为 $\omega^{-7/64}$ 乘小损失。 $u>1/4$ 的部分保留 $S$ 中的正部。 $E\le-0.0000125$ 时由 $H/D\ll_\circ L_0$ 即可。

余下 $E>-0.0000125$。定义 $w=2.56(E+0.000025)$。用 $h\le0.175,\ u\le0.2625$ 得

```math
\begin{aligned}
u&>0.23275,\quad E\le0.0359375,\quad
h-w\ge0.0829,\quad u-h-0.04>0.01775,\\ E&-(1/2-7/64)w=-0.000025,\qquad E+7w/64-h/2\le-0.0414 .
\end{aligned}
\qquad (3)
```

- 若 $L_0\ge n^{0.04}$，有 $L_0^{-1}(1+H/D)\ll_\circ n^{-0.04}+n^{h-u}$，余下 $L_0^{-1}$ 调和求和。由 (3) 有节省。
- 若 $\omega\le n^{-w}$，直接由 (2)、(3) 省固定幂次。

这些长度判断可在相交的倍比块上进行，允许 $O(\eta+1/\log n)$ 的指数误差。所有插入原算术和中的 $S,T,C$ 条件都按[第 60 轮](060-swap-means.md)在内外分组前分离。它们仅涉及固定个数的有理幂乘积比较。

## 将差值权写成光滑函数乘周期权

现在 $L_0 < n^{0.04},\ \omega>n^{-w}$。由 (3)， $D_1$ 大于 $H$ 一个固定幂次，且

```math
\frac{N}{D_1}\gg_\circ n^{h-w},\qquad
\frac NF\ll_\circ n^{h-u},\qquad
\frac MF\ll_\circ\frac{c}{AB}.
```

故 $D_1\le N\le F,\ M\le F$。固定差值符号 $\varepsilon=\pm1$，写 $\Delta=\varepsilon\nu$。第二个频率由第一个频率和差值决定，

```math
k_2=\frac{k_1D_2-\varepsilon\nu}{D_1},\qquad
\nu\equiv\varepsilon k_1D_2\bmod D_1.
\qquad (4)
```

先让 $k_2$ 可以为零。截频可取光滑权，等于一至 $Hn^{2\eta}$，支至 $2Hn^{2\eta}$，由第一次泊松的快速衰减，改动的尾部任意次幂小。仍保留 $k_1\ne0$。对补入的 $k_2=0$，每个 $k_1$ 决定唯一差值，且不同 $k_1$ 的差值不同。固定四个内变量后该权的二范数至多 $\ll_\circ\sqrt H$。在 (2) 的推导中可直接以 $\sqrt H$ 代替 $H\sqrt{N/N_\ast}(1+H/D)$，不再使用小差值计数。合计后相对指数至多 $E+7w/64-h/2$，由 (3) 可省。这一补回只在两次零频与碰撞均已另行处理的非零段上进行。

说明 (4) 的光滑性。第一次泊松后的频率权是 $k_i z/(xw_0a_i b_i)$ 的光滑函数，其中 $x\asymp P,\ w_0\asymp W$ 为两个外变量。保留第一频率 $k_1$ 和尺度，再代入 (4)。对 $\nu/N$ 求一次导数， $k_2/H$ 的变化量为 $O(N/(D_1H))\ll_\circ1$。按[第 65 轮](065-row-spectrum.md)先分离两个外变量，第二次泊松后按[第 62 轮](062-close-frequencies.md)分离 $m/M,\nu/N$ 与贝塞尔自变量。也可直接在后一步把 $k_1/(Hn^{2\eta})$ 作为另一个光滑变量。因 $D_2/D_1\asymp1$，每一固定阶的混合导数只花 $n^{O(\eta)}$。外变量的互素条件已进入克洛斯特曼和，不依赖 $k_2$。振幅中的频率没有额外的任意算术权。

具体地，在各固定紧区间补光滑截点，用傅里叶展开把 $k_1$ 权和 $\nu/N$ 权分开。对每个固定阶的半范数，多作固定次分部积分即可使傅里叶系数加权绝对可和，代价 $n^{O(\eta)}$。这样每项在差值端有第 91 轮的形式 $V(\nu/N)g(\nu)$，其中

```math
g(t)=\sum_{\substack{0 < |k_1|\le2Hn^{2\eta}\\ \varepsilon k_1D_2\equiv t\bmod D_1}}\gamma_{k_1},\qquad
\frac1{D_1}\sum_{t\bmod D_1}|g(t)|^2\ll_\circ H/D.
```

把可求和的系数提出后， $|\gamma_{k_1}|\le1$。最后的不等式用 $(D_1,D_2)=1$ 以及 $4Hn^{2\eta} < D_1$，每个剩余类至多出现一次。这里保留了实际周期 $D_1$，没有将其用尺度 $D$ 取代。

## 代回周期权谱估计

由第 91 轮式 (1)，固定内变量时，除去完成因子 $P\sqrt r$ 和 $n^{O(\eta)+\epsilon}$，有上界

```math
\sqrt{MN}\sqrt{H/D} \omega^{-7/64}
\left(1+\frac{\sqrt n}F\right)^{1/2}
\left(D^{0.11}+\sqrt{\frac{MD}N}\right).
```

其中 $(F,z)\le n^{4\eta}$，且 $X,Z$ 的上界只含小损失。因为 $\sqrt{MN}\sqrt{H/D}=\sqrt{M_\ast}H\sqrt\omega$，有

```math
\sqrt\omega\left(D^{0.11}+\sqrt{MD/N}\right)
\ll_\circ D^{0.11}+\sqrt{M_\ast/H}.
```

第二项中 $N$ 恰好消掉。固定 $c,d_0$ 有至多 $O_\circ(D^2)$ 组内变量。像第 71 轮一样合计后，除以 $PW(AB)^2$，得到

```math
\ll_\circ \frac{HAB}{\sqrt{PW}} L_0^{-5/2}
n^{7w/64}\left(1+\frac{L_0\sqrt n}{(AB)^2}\right)^{1/2}
\left(D^{0.11}+\sqrt{M_\ast/H}\right).
```

因 $M_\ast\asymp (WB/(PA))AB/d_0$，最后一括号至多 $\ll_\circ n^{0.11u}+n^{(u-h-v)/2}$。单指标平方根只花 $L_0^{1/2}$，剩下 $L_0^{-2}$ 可求和。总相对指数为

```math
(h-1)/2+1.5u+(1/4-u)_+
+\max(0.11u,(u-h-v)/2)+7w/64=C .
```

因此 $C\le-0.00001$ 时可以消去。直接分段计算， $h\le0.175,\ u\le0.2462,\ v\ge0$ 时总有 $C\le-0.00004$。两个缺口的 $u < 0.23755$，所以全部删去。四素因子配对只保留 (1) 的三条条件。

## 合并与密度

对四素因子， $S>0.82030$ 已推出 $\xi+i>0.05310$，故较大除数的指数大于 $0.02655$。新的 $C$ 含 $|\alpha+\xi-\rho-i|$，不必假设它对较大除数单调。固定四素因子和较小除数后，所有条件仅为有界个分段线性不等式，较大除数属于有界多个区间，可以给每段都加上同一下端。沿用[第 77 轮](077-four-primes.md)的区间莫比乌斯和和大模数尾界。小模数至多 $n^{0.001}$，除去后所需端点仍有正幂下界。原权与保留项的密度可分别去掉，不需给每个中间分段单独去密度。商下端和平滑代价同第 87 轮。

由于 $u>0.2462$，第 86 和 87 轮原有的素因子下端都自动满足。这样得到 (1)。在[整带删去后](076-full-threshold.md)的实际剩余和上，若先前已删去[平方根窄带](053-root-band.md)，可先把该带与当前区域相交的部分补回。固定左标记后交集只有有界多个区间，逐行界仍适用。此处 $\rho>1/2$， $pq>n$， $\alpha < 0.55$，原有低乘积和标记上端不再增加非幂次限制。补回窄带用于原题合计下界时只需 $o(n)$，不将它算入式 (1) 的任意次对数节省。

## 核验范围

[PeriodicDifference.lean](../lean/PeriodicDifference.lean) 核验水平平方自由、差值同余的单射条件、短段与补零预算、相对指数合并、统一下端和不对称的长度例。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/PeriodicDifference.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。谱估计、权的分离与式 (1) 未形式化。四素因子集中在较窄的区间，但计数还带两个莫比乌斯符号，三块逐偶数的合计下界仍未证明。
