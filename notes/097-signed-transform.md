# 正负差值共用的贝塞尔首项

**第 97 轮，2026-12-16。** [差值同余估计](092-periodic-difference.md)先按差值绝对值分段，例外谱在短段付出额外代价。本轮在这部分先合并两种符号。另一个改进来自第一频率的光滑性。下文为纸面推导。

## 新的相对指数

沿用[第 93 轮](093-square-windows.md)的分组。两完整模数的指数为 $a\ge y$， $h=a+y-1$， $v=a-y$，两内组分别平方自由，总指数为 $u$。在该轮的设置下，允许

```math
0\le h\le3/16,\quad h+\delta\le u\le17/64,\quad 1/2\le y\le a\le5/8
```

其中 $\delta>0$ 固定。照旧允许调整固定小损失。设

```math
E=(1+h)/2+u+(u-1/4)_+/2-0.8203125,\qquad
C_0=\max\big((h-1)/2+1.5u,\ 2u-1/2-v/2\big)+(1/4-u)_+ .
```

若 $E\le-0.0000125$ 或 $C_0\le-\delta$，则[第 71 轮](071-paired-factors.md)两次完成后的非零频非碰撞项，在平方预算 $PW(AB)^2$ 中有固定幂次节省。这里要求实际泊松频率权，不能给频率再乘任意有界系数。碰撞与零频另由 $h-u\le-\delta$ 及 $2h-y\le-1/8$ 控制，右内组的指数至多 $1/16$ 时仍有余量。相比第 92 轮的 $C$，去掉了 $0.28(E+0.000025)_+$，并将第一项的 $1.61$ 降到 $1.5$。

## 可先分开的部分

沿用第 92 轮的 $P,A,W,B,z,H,r,s,L_0,D_i,D,F,M_\ast,N_\ast$。特别地

```math
\begin{aligned}
H&=PAWB/z,\qquad F=rs=L_0D_1D_2,\qquad D_i\asymp D=AB/L_0,\\ M_\ast&=Ws/P,\qquad N_\ast=HD,\qquad
\Delta=k_1D_2-k_2D_1,\qquad (D_1,D_2)=1.
\end{aligned}
```

$\ll_\circ$ 吸收 $n^{O(\eta)+\epsilon}$，两参数最后充分小。按 $|m|\asymp M$ 分第二次泊松的非零频。若另按 $|\Delta|\asymp N$ 分段，记 $\omega=MN/(M_\ast N_\ast)$。对固定的两个内组公因子，其乘积为 $L_0$，第 92 轮式 (2) 的相对上界是

```math
\ll_\circ n^E L_0^{-2}(1+H/D)\omega^{25/64}.
\qquad (1)
```

该计算只用第一、第二长度比的平方根、贝塞尔界与两端的四次矩，仍适用于上述长度。这里 $M/F\ll_\circ1,\ N/F\ll_\circ n^{h-u}$。旧界对分别留下的谱族也成立，因其证明在取绝对值后使用非负矩上界。

若 $E\le-0.0000125$，直接用 (1)。余下有

```math
E-h/2\le-3/64,\qquad E+h-u\le-1/32,\qquad E-25h/64\le-0.026.
```

在 $L_0\ge n^{u-h-0.01}$ 时，由 $L_0^{-1}(1+H/D)\ll_\circ n^{h-u+0.01}$ 得节省，余下 $L_0^{-1}$ 调和求和。以下只取另一边，故 $D\gg_\circ H n^{0.01}$。

**补零。** 取光滑截点 $H'=Hn^{2\eta}$，支至 $2H'$，保持 $k_1\ne0$，允许 $k_2=0$。由 $D_1>4H'$，不可能有 $\Delta=0$。只在 $m\ne0$ 的项补。补入项 $|\Delta|=|k_1|D_2\asymp N$ 至多有 $O(N/D)$ 个，各有至多常数个表示。其二范数至多 $\ll_\circ\sqrt H\sqrt{N/N_\ast}$。在 (1) 的证明中用这个逐组界替换 $H(1+H/D)\sqrt{N/N_\ast}$，给出 $\ll_\circ n^{E-h/2}L_0^{-2}\omega^{25/64}$，故可在最后扣回。

**实参数、全纯与连续谱。** 在这些谱上可以分段。 $N < D_1$ 时 $\omega\ll_\circ n^{-h}$，用 (1)。 $N\ge D_1$ 时直接用[第 91 轮](091-twist-energy.md)的周期权证明，在这些谱上无 $X^{-7/32}$ 损失。短对偶段的改进见下。例外谱要在分段前单独留下。

## 例外谱先不拆差值

若 $m < 0$，利用 $S(-m,l;c)=S(m,-l;c)$ 反转差值方向。下文取 $m>0$。令 $N_0=H'D$， $\lambda=M/M_\ast$， $V=|\Delta|/N_0$。先用

```math
k_2=(k_1D_2-\Delta)/D_1,\qquad \Delta\equiv k_1D_2\bmod D_1.
```

如第 71 轮，两份单位条件为 $(rx,sw)=1$，与 $k_i$ 无关。两次泊松振幅在 $k_1/H',\Delta/N_0,m/M,w/W$ 上光滑，各固定阶导数只花 $n^{O(\eta)}$。这是因为第一变换的参数为 $k_i z/(xwa_ib_i)$，第二变换的参数为 $mP/(sw)$，且 $D_i\asymp D$。先在 $k_1/H'$ 上补一个光滑平台并展开傅里叶级数。各项有实际周期 $D_1$ 的权

```math
g(t)=\sum_{\substack{k\ne0\\ kD_2\equiv t\bmod D_1}}
\psi(k/H')e^{2\pi\mathrm i \xi k/H'} .
```

$\psi$ 为固定光滑截点。其余权写作 $W_1(m/M,\Delta/N_0,w/W)$，对 $\xi$ 可得任意固定次衰减，允许固定次小损失。在零的两边是同一光滑函数。反转差值时用 $g(-t)$ 和反射后的权。

对每个非零差值先作 Kuznetsov 变换。两尖点取[第 61 轮](061-spectral-average.md)的恒等矩阵与 $W_r$。用 [Topaçoğulları 第 3.3 节式 (3.3)、(3.4) 及定理 3.2](https://arxiv.org/pdf/1909.11517#page=12)，取主特征。用该定理的一般式，直接由第 61 轮的矩阵计算得几何端，不需另加该文式 (3.6) 在另一缩放下的平移。第二端系数有带符号指标。旧向量经 $W_r$ 后仍有原来的奇偶性 $\varepsilon_f=\pm1$。

对谱参数 $\mathrm i\kappa$， $0 < \kappa\le7/64$，变量换成 $t=w/W$，测度为 $dt/t$，上下端反转。核的自变量为

```math
x=\beta\sqrt V,\qquad
\beta=\frac{4\pi\sqrt{mzN_0}}{sW\sqrt r\, t}\asymp \sqrt\lambda\, n^\eta .
```

此时 $t$ 在远离零的固定紧区间。用 [DLMF 10.27.4](https://dlmf.nist.gov/10.27#E4)，两核为

```math
K_+(x)=\frac{2\pi}{\sin\pi\kappa}(J_{-2\kappa}(x)-J_{2\kappa}(x)),\qquad
K_-(x)=8\cos(\pi\kappa)K_{2\kappa}(x)
=\frac{2\pi}{\sin\pi\kappa}(I_{-2\kappa}(x)-I_{2\kappa}(x)).
```

固定 $m/M,t$，省略这两变量。定义

```math
H_j(V)=\tfrac12\big(W_1(V)K_+(x)+(-1)^j W_1(-V)K_-(x)\big),\quad j=0,1 .
```

两核在原点的共同首项为

```math
\frac{2\pi}{\sin\pi\kappa}
\left(\frac{(x/2)^{-2\kappa}}{\Gamma(1-2\kappa)}
-\frac{(x/2)^{2\kappa}}{\Gamma(1+2\kappa)}\right).
```

令 $\theta=V\partial_V$。 $H_1$ 消去首项， $(\theta^2-\kappa^2)H_0$ 也消去乘以 $W_1(0)$ 的首项。二者连同任意固定阶 $\theta$ 和 $m/M$ 导数均满足

```math
\ll_\circ \lambda^{-\kappa} V^{1-\kappa}(1+|\log V|).
\qquad (2)
```

确实， $x\le1$ 时 $J_\nu,I_\nu$ 的幂级数减去首项后均从 $x^{2+\nu}$ 起。对阶数 $\nu\in[-7/32,7/32]$ 求一次导数至多多出 $O(1+|\log x|)$ 因子，逐项绝对收敛。把两个阶数之差除以 $\sin\pi\kappa$ 用均值定理处理，故无 $1/\kappa$ 损失。权的差 $W_1(\pm V)-W_1(0)$ 给一个 $V$。若 $x\ge1$，则 $V^{-1}\ll_\circ1$，直接用 [J 的积分](https://dlmf.nist.gov/10.9#E4)及 [K 的积分](https://dlmf.nist.gov/10.32#E9)。前者的阶数导数在积分端点仍可积，后者不再拆为两个增长的函数。所有固定阶导数只花 $x$ 的多项式。

## 伽马因子恰好配对

对第二端作第 91 轮式 (2) 的 Hecke 反演，固定 $b\mid z/e_0$，把 $g(b l)$ 展开成约化模 $q\mid D_1$ 的相位，记 $T=N_0/b$。旧向量 $f_{e'}$ 的系数自行保留 $e'\mid l$。令 $\mathrm e(t)=\exp(2\pi\mathrm i t)$。对每个加性频率 $a_1/q$，乘 $H_j$ 的级数为

```math
\sum_{l\ge1}c_{f_{e'}}(l)
\big(\mathrm e(a_1 l/q)+(-1)^j\varepsilon_f\mathrm e(-a_1 l/q)\big) l^{-s_0}.
```

这里 $s_0$ 为 Mellin 变量。负指标带来的 $\varepsilon_f$ 使 $j=0$ 总对应尖点形式本身， $j=1$ 总对应水平导数。若先把负指标换成正指标而漏掉这个符号，奇形式的两个变换就会颠倒。

从 $\Re s_0=2$ 开始。由 (2)， $\widehat H_1(s_0)$ 与 $(s_0^2-\kappa^2)\widehat H_0(s_0)$ 在 $-1/2\le\Re s_0\le2$ 全纯并沿竖线快速衰减，常数为 $O_\circ(\lambda^{-\kappa})$。后一式先在收敛域分部积分，再用 (2) 延拓。第 91 轮的尖点 Mellin 积分整性给出级数中的因子

```math
\prod_{\pm}\Gamma((s_0+j\pm\kappa)/2)^{-1}.
```

在 $j=0$ 时，该乘积恰等于

```math
\frac{s_0^2-\kappa^2}{4}
\prod_{\pm}\Gamma(1+(s_0\pm\kappa)/2)^{-1}.
```

故没有留数，包括两极趋于合并的情形。将乘积移到 $\Re s_0=-1/2$，按第 91 轮的函数方程展开对偶级数。水平边消失可先对每个固定形式用直线上的绝对收敛和竖带内的多项式增长。新线上 $1-\Re s_0=3/2$，有绝对收敛。再把对偶指标分成长度 $J$ 的倍比段，令 $Y=Fq/T$。 $J\le Y$ 时移回 $0.89 < 1-7/64$，未过分子极点。由 Stirling 公式及上面的竖线界，扣除 $\sqrt{T/J}$ 后的权为

```math
\ll_\circ \lambda^{-\kappa}
\begin{cases}
(J/Y)^{0.39},& J\le Y,\\ (J/Y)^{-1},& J>Y .
\end{cases}
```

在这两条线上先对 $m/M$ 展开傅里叶级数，系数仍有上述界乘任意固定次衰减。因而第 91 轮的合乘大筛始终用与形式无关的两组系数。含 $\kappa$ 的乘子按统一上界提出。长对偶段的 $J^{-1}$ 足以吸收合乘的 $J^{1/2}$。

## 短对偶段再用一次光滑性

记 $E_g=\sqrt{H'/D}$。 $g$ 的均方至多为 $O(E_g^2)$，因为 $D_2$ 是模 $D_1$ 的单位，短区间内各 $k$ 落在不同类。其归一化傅里叶系数的绝对值和为 $O(1)$。确实，暂放入 $k=0$，对频率 $a_2\bmod D_1$ 用泊松求和，得到上界

```math
\ll\frac{H'}{D_1}\sum_{j\in\mathbb Z}
(1+H'|a_2 D_2/D_1-\xi/H'-j|)^{-2}.
```

对 $a_2$ 合计时网格间隔为 $1/D_1$，扣除零项只加 $O(1)$。换为 $g(b l)$ 后傅里叶系数按频率合并，绝对和不增，均方最多增加 $(b,D_1)\le(F,z)\ll_\circ1$ 倍。

对每个 $q$ 合并分母相同的倒数相位，得到第 91 轮式 (4) 的 $U_q$。现在还有 $|U_q(l)|\ll1$。以 $\sqrt J E_g$ 归一化，长度 $J$ 上的二范数在 $J\ge q$ 时为 $O_\circ(1)$，在 $J < q$ 时为

```math
\ll_\circ\min(\sqrt{q/J},\sqrt{D/H}).
```

此处 $Y/q=F/T\gg_\circ D/H$。在 $J < q$ 时乘上 $(J/Y)^{0.39}$，按 $J=qH/D$ 分开，上界至多 $O_\circ((D/H)^{-0.28})$。同时 $MJ/F\le MY/F$。所以对偶段合计只需第 91 轮的 $1+\sqrt{MY/F}$，没有 $D^{0.11}$。实参数的 Maass 谱在 $N\ge D_1$ 时也适用此证明，把 $T$ 改为 $N/b$， $N\ll N_0$。高实参数处仍用第 91 轮的分部积分，第一频率的光滑截点在分离后保持不变。

## 回到平方预算

固定内变量，例外谱除去 $P\sqrt r$ 后，所得上界为

```math
\ll_\circ \sqrt{M N_0} E_g\max(1,\lambda^{-7/64})
\left(1+\frac{\sqrt n}F\right)^{1/2}
\left(1+\sqrt{\frac{MD}{N_0}}\right).
```

这里用了 $\sqrt T(1+\sqrt{MY/F})=\sqrt T+\sqrt{Mq}$， $b$ 再大也没有额外代价。 $\sqrt M$ 吸收 $\lambda^{-7/64}$，可把 $M$ 放大到 $M_\ast$。实参数等其余长段先以 $N$ 代 $N_0$，再放大到 $N_0$ 也成立。按第 92 轮合计内变量，固定公因子时的相对上界为

```math
\ll_\circ\frac{HAB}{\sqrt{PW}}L_0^{-5/2}
\left(1+\frac{L_0\sqrt n}{(AB)^2}\right)^{1/2}
\left(1+\sqrt{M_\ast/H}\right).
```

由 $M_\ast\ll_\circ n^{u-v}$，且 $L_0^{-2}$ 可求和，得到指数 $C_0$。这只消去了小差值和短对偶段的两项损失。 $u=1/4,\ v=0$ 时第二项仍为零，缺少严格余量。

## 核验范围

[SignedTransform.lean](../lean/SignedTransform.lean) 核验奇偶组合、首项相减、复伽马倒数的精确因子及整函数延拓、短对偶段、大公因子和合并指数。贝塞尔变换与谱公式的应用为纸面推导。

按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SignedTransform.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计尚未形式化，完整命题未证。
