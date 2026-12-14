# 保留分子相位后可以去掉全部宽弧

**第 6 轮，2026-12-14。** 本文是逐个 $n$ 的纸面归约。有限周期与等比和引理已通过 Lean 核验。完整的[原命题](../README.md)仍未解决。

## 结论

记 $B=B_2$， $X=n^{7/16}$， $Y=n^{59/128}$， $C(a)=\sum_{d\mid a,\ d\le U}\mu(d)$， $e(x)=\exp(2\pi i x)$。令 $p,q$ 遍历素数。则原式满足

```math
F(n)=
\sum_{\substack{p,q>X\\\max(p,q)>Y}}\log p\log q
\sum_{\substack{a,b>B\\pa+qb=n}} C(a)C(b)+o(n).
\qquad (1)
```

上界 $B_3$ 自动满足。式 (1) 允许 $p=q$。由[第 3 轮](003-sparse-removal.md)，还可删去素数对角以及每个较小素数只有 $O(n^{1/3-\delta})$ 个配对的部分， $\delta>0$ 固定。

高次素数幂已经由第 3 轮处理。对素数，分母 $r\le n^{1/5}$ 的宽弧由[逐对逼近](004-arc-approximation.md)与[算术因子的衰减](005-kernel-decay.md)控制。下文证明其余宽弧合计有幂次节省。这个估计要求对各素数和既约分子先求和，不能由此推出逐对绝对值的界。

若 $I$ 是 $(X,n/(B+1)]$ 的任意子区间，置

```math
S_I(t)=\sum_{p\in I}\log p\sum_{B < a\le n/p}C(a)e(pat).
```

原门槛对应全部素数的平方减去 $(X,Y]$ 部分的平方。只需在较大分母的弧上估计 $S_I S_J e(-nt)$ 的积分。两因子可以来自不同区间。

## 截断、分块与特征展开

以下 $Z\lesssim W$ 表示 $|Z|\le n^{o(1)}W$，固定的幂次损失另写。取 $\varepsilon=1/1000$。将 $pa\le n$ 换成光滑权 $\psi(pa/n)$，在 $[0,1-n^{-\varepsilon}]$ 上为一， $[1,\infty)$ 上为零，值在 $[0,1]$ 内，第 $j$ 阶导数为 $O_j(n^{j\varepsilon})$。合并相同频率，每个系数为 $n^{o(1)}$，改动的频率至多 $O(n^{1-\varepsilon})$ 个。全圆正交和积分柯西给出乘积积分的误差 $\lesssim n^{1-\varepsilon/2}$，对任意积分子集均成立。

分成 $p\in(P,2P]$， $a\in(A,2A]$， $r\in(R,2R]$ 的块，各自再与原区间相交。只须考虑

```math
M=PA\le n,\quad A\gg n^{1/3},\quad P\gg n^{7/16},\quad
n^{1/5}\ll R\le B,\quad
T=1+\frac{MH}{Rn}\ll\frac HR,\quad T'=T n^{2\varepsilon}.
```

各弧 $t=c/r+\beta$ 互不相交， $(c,r)=1$， $|\beta|\le H/(rn)$。以下称对 $r$ 与既约 $c$ 求和、对这段 $\beta$ 积分所得的模平方总量为能量。

按 $g=(a,r)$ 分组，令 $s=r/g$， $a=gb$。此时 $cpb$ 是模 $s$ 单位。用乘法特征展开

```math
e(cpb/s)=\frac1{\varphi(s)}
 \sum_{\chi\bmod s}\tau_s(\bar\chi)\chi(c)\chi(p)\chi(b),\qquad
\tau_s(\bar\chi)=\sum_{v\bmod s}^{*}\bar\chi(v)e(v/s).
```

展开后可让 $b$ 遍历整段，非单位处特征为零。设 $\chi$ 由导子 $f$ 的原始特征 $\chi^*$ 诱导， $s=f l$，令 $h=gl=r/f$。每个 $r$ 只有 $n^{o(1)}$ 个三元组 $(g,l,f)$。每组在既约分子上只依赖 $c\bmod f$。

这里 $|\tau_s(\bar\chi)|\le\sqrt f$。事实上，展开 $1_{(v,l)=1}$ 后，约数 $w\mid l$ 若与 $f$ 不互素就无贡献。其余项代入 $v=wu$，按 $u\bmod f$ 求和，只有 $w=l$ 时提升的等比和非零。原始特征的 Gauss 和模长为 $\sqrt f$。可直接由有限傅里叶正交看出，单位频率给相同模长，非单位频率的和为零，因为有一个保持该频率不变而特征值不为一的单位，否则特征将通过真因子诱导。导子一的情形直接取模长一。

固定 $g,l,f$，在模 $r$ 的单位群上对 $c$ 用正交，不同原始特征互异。每个模平方的因子至多为

```math
\frac{\varphi(r)|\tau_s(\bar\chi)|^2}{\varphi(s)^2}
\lesssim\frac{g}{l}.
```

这里及下文用 $m/\varphi(m)\le 2^{\omega(m)}\le\tau(m)$，其中 $\omega$ 是不同素因子的个数。

## 把短弧积分换成乘法频率积分

省略区间限制，定义

```math
P_\chi(u)=\sum_p\log p\,\chi^*(p)p^{iu},\qquad
A_{g,\chi}(u)=\sum_b C(gb)\chi(b)b^{iu}.
```

因 $p>B$，素数端与诱导模数的额外因子互素。固定 $g,l$，令 $F_0=R/(gl)$，对 $F_0 < f\le 2F_0$ 求和。只计符合原分母限制的组。它们的能量之和至多为下式加 $O(n^{-50})$。

```math
\lesssim \frac{g}{Ml}
\sum_{f}\sum_{\chi^*\bmod f}^{*}
\int_{-T'}^{T'} |P_\chi(u)A_{g,\chi}(u)|^2du .
\qquad (2)
```

特征和上的星号指原始特征。为证 (2)，取光滑函数 $\omega_0$ 支于 $[1/2,5]$，在 $[1,4]$ 上为一，置 $w(x)=\omega_0(x)\psi(Mx/n)$。令 $\eta=M\beta$。分离 $x=pa/M$ 所用的梅林核为

```math
K(\eta,u)=\int_0^\infty w(x)e(\eta x)x^{-iu}\frac{dx}{x}.
```

由对数坐标下的傅里叶反演，每个特征对应的双和等于

```math
\frac1{2\pi}\int_{\mathbb R}K(\eta,u)(g/M)^{iu}P_\chi(u)A_{g,\chi}(u)\,du .
```

当 $|\eta|\le T$， $|u|>T'$ 时，按 $\log x$ 分部积分 $j$ 次，核至多 $O_j(((T+n^\varepsilon)/|u|)^j)$。取充分大的固定 $j$，尾部在所有有限求和后仍可忽略。截断后把 $\eta$ 的模平方积分放大至全实线。先对 $\eta$ 用 Plancherel，得到关于 $x$ 的权 $|w(x)|^2dx/x^2\ll dx/x$。再对 $\log x$ 用 Plancherel，连同 $d\beta=d\eta/M$ 和上节正交因子，即得 (2)。

## 两个输入估计

**素数端。** 对任意 $F_0\ge 1/2$ 与 $V\ge1$（均在本文的多项式范围内），有

```math
\sum_{F_0 < f\le2F_0}\sum_{\chi^*\bmod f}^{*}
\int_{-V}^{V}|P_\chi(u)|^2du\lesssim (P+F_0^2V)P.
\qquad (3)
```

把位于 $\log p$ 的加权点质量与 $[-1/V,1/V]$ 的指示函数卷积。其乘子 $2\sin(u/V)/u$ 在 $|u|\le V$ 上至少为常数倍的 $1/V$。故由 Plancherel，代价为 $O(V^2)$ 乘以对中心 $v$ 的短和平方积分，短和只含 $|\log p-v|\le1/V$ 的素数。

固定 $v$，这些整数位于长 $O(P/V)$ 的区间内。由原始 Gauss 和展开与特征正交，对一个模数的特征平方和至多为相应加性和 $D(c/f)$ 在既约分子上的平方和，因子为 $\varphi(f)/f\le1$。所有这些既约点在圆周上间距至少 $1/(4F_0^2)$，分母一取一个代表。每点取不交的等长小区间，以区间平均值加上 $\int 2|D'||D|$ 估计中心的模平方。先平移最低频率到零，故正交性给出 $\Vert D'\Vert_2\ll(P/V)\Vert D\Vert_2$。合计至多 $O(F_0^2+P/V)$ 乘以短和系数的平方和。最后每个素数参与的中心长度为 $2/V$，即得 (3)。

**余因子端。** 对 $f>1$ 和 $|u|\le T'$，有

```math
|A_{g,\chi}(u)|\lesssim U\sqrt{f T'}.
\qquad (4)
```

展开 $C(gb)$ 及 $1_{(b,l)=1}$。对 $d\le U$ 与 $w\mid l$， $b$ 必为 $\mathrm{lcm}(d/(d,g),w)$ 的倍数。代入后只需估计至多 $U\tau(l)$ 个形如 $\sum_{k\in I_0}\chi^*(k)k^{iu}$ 的和， $I_0\subset(K_0,2K_0]$。当 $K_0\le2$ 用平凡界。否则选整数点上精确的光滑截断，端点各在宽度小于一的间隙内过渡，导数各固定正阶的积分范数有界。

按剩余类作泊松求和，频率 $m$ 处的系数模长至多 $f^{-1/2}$，零频消失。置 $V=1+|u|$，积分相位为 $u\log x-2\pi mx/f$。当 $0 < |m|\le C fV/K_0$ 时，每个积分 $\ll K_0/\sqrt V$。这是因为若 $|u|>1$，二阶导数的模长与 $V/K_0^2$ 同阶，把一阶导数模长不超过 $\sqrt V/K_0$ 的区间用长度估计，余下按单调一阶导数分部积分即可。小 $u$ 用长度界。对更大 $|m|$，常数 $C$ 取得足够大，一阶导数给出 $O(f/|m|)$。求和到 $|m|\le n^{10}$ 只损失对数，之后对光滑振幅乘 $x^{iu}$ 分部积分两次给 $O(f^2(1+V^2)/m^2)$。合计每个短和 $\lesssim\sqrt{fV}$，得到 (4)。

## 以 $h=r/f$ 分组

置 $Z=n^{3/16}$。同一分母只有 $n^{o(1)}$ 组，故任意一类的能量可由各组能量之和乘上 $n^{o(1)}$ 控制。

**第一类 $h\le Z$。** 因 $r>n^{1/5}$，必有 $f>1$。把 (3)、(4) 代入 (2)，固定 $g,l$ 后得到

```math
\lesssim\frac{g}{Ml}\,U^2 F_0 T' (P+F_0^2T')P
\lesssim n^{4\varepsilon}\frac{M U^2 H}{A^2 l^2}
\left(1+\frac{RH}{P g^2 l^2}\right)
```

对 $gl\le Z$ 求和，能量至多

```math
\lesssim n^{4\varepsilon}\frac{M U^2 H}{A^2}
\left(Z+\frac{RH}{P}\right)
\lesssim n^{4\varepsilon}(n^{47/48}+n^{19/24}).
```

第一项用 $M\le n$ 和 $A\gg n^{1/3}$。第二项化为 $U^2RH^2/A$。两者均有幂次节省。

**第二类 $h>Z$。** 此时 $F_0^2T'\ll RHn^{2\varepsilon}/Z^2\ll P$，因为 $2/3-3/8+2\varepsilon < 7/16$。用 $|A_{g,\chi}|\lesssim A/g$ 以及 (2)、(3)，包含导子一在内，每个固定 $g,l$ 的能量之和至多

```math
\lesssim \frac{g}{Ml}\left(\frac Ag\right)^2P^2=\frac M{gl}.
```

这里有非空组就有 $g\le 2A$。合计 $\lesssim M$。把 $(n,h)>n^{1/48}$ 的组另行取出，其能量至多 $M n^{-1/48+o(1)}$。事实上，将 $gl$ 合并成 $h$，再按 $n$ 的大约数 $v$ 覆盖，

```math
\sum_{\substack{gl\le B\\(n,gl)>n^{1/48}}}\frac1{gl}
\le\sum_{\substack{v\mid n\\v>n^{1/48}}}\sum_{j\le B/v}\frac{\tau(vj)}{vj}
\lesssim n^{-1/48}.
```

因此凡涉及第一类或这些例外组的乘积，都能用积分柯西取得幂次节省。

## 同余类提升中的抵消

只剩两边都满足 $h_i>Z$ 且 $(n,h_i)\le n^{1/48}$ 的组。固定 $r,\beta$ 和一对组，乘积在既约分子上只依赖模 $d=\mathrm{lcm}(f_1,f_2)$ 的剩余类。令 $k=r/d=(h_1,h_2)$，由于 $\mathrm{lcm}(h_1,h_2)\mid r$，

```math
k\ge\frac{h_1h_2}{r}\ge\frac{Z^2}{B}\ge n^{1/24},
\qquad (n,k)\le n^{1/48}.
```

固定模 $d$ 的单位 $c_0$。其模 $r$ 的既约提升共 $\varphi(r)/\varphi(d)\ge k n^{-o(1)}$ 个，因为约化映射满射。对这些提升求相位之和，展开互素指示函数，得到

```math
\sum_{\substack{c\bmod r\\c\equiv c_0\bmod d\\(c,r)=1}} e(-nc/r)
=\sum_{\substack{w\mid k\\(w,d)=1}}\mu(w)
\sum_{\substack{c\bmod r\\c\equiv c_0\bmod d\\w\mid c}} e(-nc/r).
```

与 $d$ 有公共素因子的 $w$ 不可能命中。内层是步长 $dw$、长度 $k/w$ 的等比和。只有 $k/w\mid n$ 时非零，此时模长为 $k/w$。故左边模长至多 $\tau(k)(n,k)$，相对于提升数节省了 $n^{1/48-o(1)}$。

把每一类上的常值乘积提出，再对剩下的绝对值使用柯西。具体地，若这两组为 $V_i(c)$，则

```math
\left|\sum_{c\bmod r}^{*} V_1(c)V_2(c)e(-nc/r)\right|
\lesssim n^{-1/48}
\sum_{c\bmod r}^{*}|V_1(c)V_2(c)|.
```

对组、分母和 $\beta$ 合并，借助第二类总能量 $\lesssim M\le n^{1+o(1)}$，得到所需的幂次节省。倍比块数只损失对数。加回平滑误差、较小分母和高次幂，再对全圆用正交性，证明 (1)。

## 严格核验的范围

[LiftPhase.lean](../lean/LiftPhase.lean) 的 `B33.period_gap` 核验周期和最大公因子的关系，`B33.lift_progression` 核验给定公比与整除条件的单段估计，`B33.lift_sum` 证明约数分段合并后的上界。按[第 1 轮环境](001-signed-overlap.md)运行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/LiftPhase.lean
```

公理均在 `propext`、`Classical.choice`、`Quot.sound` 内。将既约类分解为这些等比和、特征展开、分析估计和 (1) 的组合仍为纸面证明。下一步须控制 (1) 右侧格点和的负偏差。
