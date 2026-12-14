# 把两份短变量都放到第二次平方里面

**第 48 轮，2026-12-14。** [第 46 轮](046-second-spectrum.md)中，第二次用柯西时把一个短变量固定在外面。现在两个都放进内和，允许两边的短除数长度不同。由此得到一个可随右标记上端变化的区间。关键在第一次平方后立即按实际解数去掉少量项，以及在谱估计里单独数差值为某整数倍的频率对。

## 双线性估计

沿用第 46 轮的 $X=n^{7/16}$， $U=\lfloor n^{1/16}\rfloor$， $B=\lfloor n^{1/3}\rfloor$， $L=\log(2n)$。给定固定实数 $\sigma,\ell,b$ 满足

```math
\begin{gathered}
7/16 < \sigma\le0.503,\qquad 0 < \ell\le b\le0.09,\\ 2\sigma+1/16 < 1+\ell,\qquad
4\sigma+6b < 77/32,\qquad 2\sigma+6b < 47/32 .
\end{gathered}
```

取 $I\subseteq(X,n^\sigma]$， $|\gamma_q|\le L^C$，令

```math
P_I(y)=\sum_{\substack{qv=y,\ v>B\\q\in I,\ q\ {\rm prime}}}
\gamma_q\sum_{\substack{j\mid v\\j\le U}}\mu(j).
```

对于 $|\alpha_m|\le L^C\tau(m)^C$， $|\beta_t|\le L^C\tau(t)^C$ 和任意固定 $A,C>0$，逐整数有纸面估计

```math
\left|\sum_{\substack{mt < n\\n^\ell\le t\le n^b}}
\alpha_m\beta_t P_I(n-mt)\right|\ll nL^{-A}.
\qquad (1)
```

常数可依赖上述固定参数。特别地，取 $b=1/16$ 时，任意 $7/16 < \sigma < 1/2$ 均可取 $\max(0,2\sigma-15/16) < \ell\le 1/16$。例如 $\sigma=0.470$ 时， $\ell=0.003$ 已够。越靠近平方根，能处理的短变量区间越窄。

## 第一次平方中可以直接删掉的项

固定很小的 $\kappa>0$，远小于 $\ell$ 及上述严格不等式的间隔。照[第 17 轮末节](017-right-cancellation.md)先删去右商不超过 $B$ 的截点，再展开右除数，取出 $(qj_{\rm old},n)\le n^\kappa$，大公因子如该轮按频率计数。照第 46 轮把短变量的平方部分 $a^2$ 并入长变量，只留 $a\le n^\kappa$，使用该轮的外权平方和及调和求和。故短变量可以假定平方自由。分离 $mt < z$ 时始终保留 $mt\ne z$。

具体地，令 $z\in[n^{1-\kappa},n]$ 为取出公因子后的整数， $M=z/T$， $t\sim T$ 表示 $T/2 < t\le T$，其中 $n^{\ell-3\kappa}\le T\le n^b$。右素数 $q\sim Q$， $X\le Q\le n^\sigma$， $q\nmid z$。在 $m$ 上用柯西，只需对任意固定 $D>0$ 证明

```math
\sum_{m\in\mathbb Z}\Psi(m/M)
\left|\sum_q\gamma_q\sum_{\substack{j\le V\\(j,b_0z)=1}}\mu(j)
\sum_{\substack{t\sim T\\mt\equiv z\bmod qj\\mt\ne z}}\beta_t\right|^2
\ll_D MT^2L^{-D}.
\qquad (2)
```

这里 $\Psi$ 是[第 15 轮](015-two-stage-dispersion.md)的非负光滑上界， $n^{0.06}\le V\le U$， $1\le b_0\le n^2$。短权已按上述两轮归一化，仍满足固定次约数和对数界。

展开后，记短变量为 $t,t'$，模数为 $q_1j_1,q_2j_2$。给定 $m,t,t'$，每侧模数都是一个非零整数的约数，所以总权的绝对值之和至多 $n^{o(1)}$。先去掉 $t=t'$，代价 $MTn^{o(1)}$。记

```math
g=(j_1,j_2),\qquad c=(t,t'),\qquad
D_z(a)=\prod_{p\mid z,\ p\ {\rm prime}}p^{v_p(|a|)}\quad(a\ne0).
```

可以再去掉下列五个数中任何一个超过 $n^\kappa$ 的项，总成本 $\ll MT^2 n^{-\kappa+o(1)}$，

```math
g,\quad c,\quad D_z(t),\quad D_z(t'),\quad D_z(t-t').
```

* 因 $g\mid mt-z$ 且 $(g,z)=1$，必有 $g\mid t-t'$。先固定 $m,t$，只有 $n^{o(1)}$ 个可能的 $g$，每个至多对应 $O(T/g)$ 个不同于 $t$ 的 $t'$。对 $c$ 用 $c\mid t$ 做同样的计数。
* 按[第 43 轮的乘积估计](043-modulus-average.md)，不超过 $T$ 且所有素因子均整除 $z$ 的数仅有 $n^{o(1)}$ 个。对其中每个 $d>n^\kappa$，要求它整除 $t,t'$ 或非零差之一，只剩 $O(T^2/d)$ 对。

这些限制不妨碍零频抵消。确实，非对角必有 $q_1\ne q_2$，且恢复 $mt=z$ 或 $mt'=z$ 也不会新增解。写 $j_1=gu,j_2=gv$，在泊松零频中固定 $g,v,t,t',q_1,q_2$，依赖于 $u$ 的部分完整保留为

```math
\sum_{\substack{u\le V/g\\(u,gvb_0zt)=1}}\frac{\mu(u)}u.
```

上端至少 $n^{0.06-\kappa}$，故第 17 轮的受限莫比乌斯和给出任意次对数节省。这里没有把初段单独切碎。只有从下一步的非零频开始，才将 $u,v$ 分到各自的倍比段。

## 第二次平方与两个短变量

固定 $g,c$，取 $u\sim R_1,v\sim R_2$， $1\le R_i\le U$。令

```math
x=q_1u,\quad w=q_2,\quad t=cf,\quad t'=cd,\quad
k=(t-t')/g=ca,\quad d=f-ga .
```

这里 $(g,c)=1$， $a\ne0$， $(a,fd)=1$，因为 $(f,d)=1$。两份短变量均平方自由，故 $(c,fd)=1$。记

```math
K=T/g,\quad H_0=gQ^2R_1R_2/M,\quad H=H_0 n^\eta,
\quad Y_0=TR_2K,\quad P_0=Q^2R_1.
```

按第 15 轮式 (4) 至 (5)，只需 $0 < |h|\le H$，无此频率则跳过。提出 $1/H_0$，相位中光滑的部分与傅里叶变换合成

```math
\frac{Q^2R_1R_2}{xwv}\widehat\Psi\left(\frac{hM}{gxwv}\right)
 e\left(\frac{hz}{gxwvt}\right).
```

余下部分按第 46 轮式 (6) 为

```math
e_c(-hz\overline{gwvfx})\, e_{wvf}(hza\overline{cdx}).
\qquad (3)
```

用第 43 轮的分色平均把 $d$ 和整个乘积 $fv$ 分开，因为 $(d,fv)=1$。计不同素因子时 $f,v$ 的共同素因子只计一次。固定染色后做柯西，外层只有 $x,w$，内层是 $t,v,k,h$。原支集上 $x$ 唯一确定 $q_1,u$，故 $\mu(gu)\gamma_{q_1}\overline{\gamma_w}$ 可放在外面。记内和模平方对外变量的和为 $\mathcal B$。则非零频界为 $n^{o(1)}\sqrt{P_0\mathcal B}/H_0$。因

```math
P_0Y_0/H_0=MT^2/g^2,
```

只需 $\mathcal B\ll P_0Y_0^2 n^{-\delta}$，其中 $\delta>0$ 只依赖原参数，取 $\kappa$ 足够小，即可覆盖合计 $g,c$ 的损失。

原支集上 $(xw,c)=1$。在每个外点，取 $\lambda=\overline{xw}\bmod c$，则 (3) 的第一因子为 $e_c(-hz\lambda\overline{gvf})$。用所有单位 $\lambda$ 对应的非负平方之和上界这个平方，模一时只有一项。对每个固定的 $\lambda$，第一因子已与外变量无关。用非负光滑上界把 $x,w$ 放宽到整数，内项保留 $(cdx,wvf)=1$。这在原支集上恰保留所需的 $(x,wvt)=1$ 和 $(d,w)=1$ 等条件，因为 $(x,c)=1$ 在原外层自动满足， $(d,fv)=(c,fv)=1$ 在内层满足。其余不涉及外变量的限制全部保留。此法只用到模一的谱定理。

展开两份内项，分色使 $(d_1d_2,f_1v_1f_2v_2)=1$。设

```math
r=cd_1d_2,\quad s=f_1v_1f_2v_2,\quad
\Delta=h_1a_1f_2v_2d_2-h_2a_2f_1v_1d_1 .
```

两单位条件合成 $(rx,sw)=1$，第二因子的相位差恰为 $e_{ws}(z\Delta\overline{rx})$。各 $f_i,d_i$ 均在 $(T/(2c),T/c]$ 内且 $f_i\ne d_i$，故都至少为二。

## 碰撞和受限平方范数

令 $Y=Y_0/c^2$。 $\Delta=0$ 等价于分数 $ha/(fvd)$ 相同。给定第一组，另一分母在同阶区间里且是约分母的倍数，只有 $O((ha,fvd))$ 种选择。每个分母的分解数至多 $n^{o(1)}$，之后 $a=(f-d)/g$ 及 $h$ 确定。用

```math
(ha,fvd)\le(h,fvd)(a,v)
```

先求和于 $h$，再求和于 $v$，两次使用 $\sum_{b\le B'}(b,l)\le B'\tau(l)$。最后按 $f\ll T/c$ 和 $0 < |a|\le K/c$ 求和，碰撞对数 $\ll H Y n^{o(1)}$。乘外点数及至多 $c$ 种 $\lambda$，只需 $H/Y_0$ 有固定幂次节省。

对 $\Delta\ne0$，如第 43 轮，对振幅乘积按 $Q^2R_1/(xw)$ 作光滑傅里叶分离。第 $l$ 阶导数为 $O_l(n^{l\eta})$，截到 $n^{3\eta}$，余项可取任意次幂小。固定一项、染色、 $\lambda$ 和差值符号，按 $(|\Delta|,r,s)$ 合并系数为 $b'_{\nu,r,s}$。取

```math
N\asymp H Y T/c
```

足够大以覆盖 $|\Delta|$。对所有 $m_0\mid z^\infty$，包括 $m_0=1$，有

```math
\sum_{\nu,r,s}|b'_{m_0\nu,r,s}|^2
\ll n^{3\kappa+o(1)} H^2(Y^2+HY)
\left(\frac1{m_0}+\frac1H\right).
\qquad (4)
```

这里 $m_0\mid z^\infty$ 表示每个素因子都整除 $z$。先固定 $r,s$，只有 $n^{o(1)}$ 种分解，且同时确定 $a_i$，可在这些分解上先用柯西。对一种分解记

```math
A_1=|a_1|f_2v_2,\qquad A_2=|a_2|f_1v_1.
```

* 因 $a_1$ 整除第一份短变量对的差， $f_2,d_2$ 分别整除第二份短变量对的两个数，而 $(v_2,z)=1$，前面的删项保证 $(A_1d_2,m_0)\le n^{3\kappa}$。固定 $h_2$ 后， $m_0\mid\Delta$ 把 $h_1$ 限制到模 $m_0/(A_1d_2,m_0)$ 的一个类，或没有解。因此可用的频率对数 $\ll H+H^2 n^{3\kappa}/m_0$。
* 分色与 $(a_i,d_i)=1$ 给出 $(A_1,d_1)=(A_2,d_2)=1$。照第 46 轮式 (8)， $(A_1d_2,A_2d_1)$ 整除 $(A_1,A_2)(d_1,d_2)$。因两份 $d_i$ 同阶，每个固定差值的重数 $\ll 1+H(A_1,A_2)/\max(A_1,A_2)$。

把这两个界相乘，再合计 $A_1,A_2\ll Y$。反过来每对 $A_1,A_2$ 只有 $n^{o(1)}$ 种分解，因为分出 $a_i,f_i,v_i$ 并选定符号后 $d_i=f_i-ga_i$ 已定。用 $\sum_{A_2\le A_1}(A_1,A_2)/A_1\le\tau(A_1)$ 及对称一半即得 (4)。

## 代入谱估计

使用 [Lichtman 定理 1.8，式 (1.8) 至 (1.9)](https://arxiv.org/pdf/2309.08522#page=5)。光滑变量依次为 $w,x$，模条件取一，大参数为 $z$，负号用共轭处理。其余指标为 $\nu,r,s$，按第 43 轮分光滑片、补支集截断并检查导数。尤其 $r,s$ 均可取下界至少为一的开左端倍比段。令 $\theta=7/32$。第一组和中 $m_0\le2N$ 的可能值只有 $n^{o(1)}$ 个。由 (4) 和

```math
m_0^\theta(1/m_0+1/H)\ll 1+N^\theta/H,
```

该组只需付 $z^\theta(1+N^\theta/H)$，另有 $n^{3\kappa+o(1)}$ 的损失。

令 $\rho,i,j,\xi$ 为 $Q,R_1,R_2,T$ 的以 $n$ 为底的对数。以下先忽略 $O(\kappa+\eta)$ 的指数变化，即 $g,c$ 按指数零、 $z$ 按指数一计算。记

```math
\begin{aligned}
p_\star&=\rho+i,\quad w_\star=2\rho+i,\quad h_\star=w_\star+j+\xi-1,\quad u_\star=j+2\xi,\\ r_\star&=2\xi,\quad s_\star=2\xi+2j,\quad
v_\star=h_\star+u_\star+\xi,\quad m_\star=\max(v_\star,r_\star+s_\star).
\end{aligned}
```

依次是 $x,P_0,H,Y_0,r,s,N,N+rs$ 的尺度指数。因为 $h_\star-u_\star=2\rho+i-1-\xi < 0$ 有固定余量，碰撞合格且 (4) 中 $H\le Y$。把谱估计的平方与 $(P_0Y_0^2)^2$ 比较，设

```math
E=2(h_\star+u_\star)-2(w_\star+2u_\star),\qquad
F=E+\theta+\max(0,\theta v_\star-h_\star).
```

四个待核的指数为

```math
\begin{aligned}
&F+w_\star+s_\star+m_\star+r_\star ,\\ &F+1+v_\star+r_\star+s_\star ,\\ &E+\rho+s_\star+2\theta(w_\star+r_\star/2)
 +(1-\theta)m_\star+(1-2\theta)(p_\star+r_\star),\\ &E+2p_\star+v_\star+r_\star .
\end{aligned}
```

各项均严格负。具体地 $1+v_\star=w_\star+r_\star+s_\star$，所以第二项不超过第一项。第一项等于

```math
2\rho+i+4j+6\xi-2+\theta+
\max(0,2\rho+i-1)+\max(0,\theta v_\star-h_\star).
```

对两个最大值展开的四个线性式都随 $\rho,i,j,\xi$ 不减。若最后一个最大值取零，代入 $i,j\le1/16$ 后由开头两条含 $b$ 的不等式控制。另一个分支和最后两项由同样的线性比较得到，见下方核验。第三项中 $\theta$ 的系数 $2\rho-r_\star-m_\star$ 为正，故可取上述上界。

在 $\xi\in[\ell,b]$ 和其余参数的闭区间上有统一余量。先取充分小的 $\kappa$，即可吸收 $\xi$ 下端的微小变化、删项以外各处的 $O(\kappa)$ 损失及合计 $g,c,\lambda$ 的代价。再按第 43 轮先取定理的损失参数充分小，最后取充分小的 $\eta$。各段合计仍有幂次节省。连同零频及还原即得 (2) 和 (1)。

## 严格核验范围

[MovingShort.lean](../lean/MovingShort.lean) 的 `B33.shared_spacing` 和 `B33.fiber_spacing` 核验两处剩余类限制， `B33.moving_budget` 核验四个谱指数、对角及例外项的系数， `B33.short_window` 核验 $\sigma=0.470$ 的短段。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/MovingShort.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计仍属纸面推导。下一步把 (1) 用在[第 47 轮](047-row-intervals.md)的小除数切分，并检查能否再扩大长端。
