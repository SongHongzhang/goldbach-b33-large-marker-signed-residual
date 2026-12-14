# 用自由整数替换两侧的大素因子

**第 42 轮，2026-12-14。** [上轮](041-one-large-factor.md)在一块矩形里将两侧短除数都缩到了一个大素数乘以一个小余因子。这次在取公因子之前作卷积变换，得到两个独立的商权。新权不要求大因子为素数，符号只来自很小的除数。新权的完整密度也可以消去。

## 逐行等价式

令 $L=\log(2n)$， $U=\lfloor n^{1/16}\rfloor$， $B=\lfloor n^{1/3}\rfloor$， $C(u)=\sum_{d\mid u,\ d\le U}\mu(d)$。仍取素数

```math
n^{0.4845} < p\le n^{0.485},\qquad
n^{0.483} < q\le n^{0.4835}.
```

用 $\star$ 表示狄利克雷卷积， $\mu_2=\mu\star\mu$。选整数 $T,V$ 满足

```math
n^{0.010}\le T\le n^{0.015},\qquad
n^{0.040}\le V\le n^{0.057}.
```

定义

```math
f_{T,V}(d)=\mathbf1_{V < d\le U}\sum_{s\mid d,\ s\le T}\mu_2(s),
\quad
Q_{T,V}(u)=\sum_{d\mid u}f_{T,V}(d)
=\sum_{\substack{sab=u\\s\le T,\ V < sa\le U}}\mu_2(s).
```

两侧的 $T,V$ 可以独立选择。对任意固定 $A>0$，有纸面结论

```math
\sum_{p,q}\left|
\sum_{\substack{pu+qv=n\\ u,v>B}}
\big(C(u)C(v)-Q_{T,V}(u)Q_{T',V'}(v)\big)\right|
\ll_A n L^{-A}.
\qquad (1)
```

更精确地，在一侧可单独将 $C$ 换成 $-Q_{T,V}$，另一侧用完整 $C$ 或另一组 $Q$。取两次替换才得到正号。这里 $a,b$ 都是自由正整数。若 $u$ 没有不超过 $T$ 的素因子，则 $Q_{T,V}(u)$ 等于 $u$ 在 $(V,U]$ 内的约数个数。一般情形仍带符号。

## 一次精确的卷积展开

令 $\mathbf1$ 为常数一， $\delta$ 为卷积单位， $w=\mu_{\le T}$。由 $\mathbf1\star\mu=\delta$ 得

```math
\mu=2w-w\star w\star\mathbf1+
(\delta-w\star\mathbf1)\star(\mu-w).
\qquad (2)
```

最后两个括号都只支于大于 $T$ 的整数。若其变量之积 $d\le U$，至少一个变量至多 $R=\lfloor n^{0.03135}\rfloor$，因为 $R^2>U$。先取第一变量不超过 $R$ 的部分，再取第一变量大于 $R$、第二变量不超过 $R$ 的部分，没有重计。

在 $V < d\le U$ 上， $2w(d)=0$。中间项按前两个变量的乘积 $s$ 分开。对 $s\le T$ 有 $(w\star w)(s)=\mu_2(s)$，这一部分恰好给出 $-f_{T,V}(d)$。其余的 $s$ 满足 $T < s\le T^2\le R$。所以在 $d\le U$ 上，

```math
\mu(d)+f_{T,V}(d)=\mathbf1_{d\le V}\mu(d)+
\mathbf1_{V < d\le U}
\sum_{i=1}^3\sum_{\substack{re=d\\ T < r\le R}}
\alpha_i(r)\beta_i(e).
\qquad (3)
```

三对权依次为

| $\alpha_i$ | $\beta_i$ |
| --- | --- |
| $\delta-w\star\mathbf1$ | $\mu-w$ |
| $\mu-w$ | $(\delta-w\star\mathbf1)_{>R}$ |
| $-w\star w$ | $\mathbf1$ |

所有权均由固定次约数幂控制。特别地， $r,e$ 不必互素。

## 对原除数先分解，再取公因子

先去掉 $u,v>B$，端点按[第 41 轮](041-one-large-factor.md)只有幂次误差。用模数 $pd,qj$ 展开两边。把 (3) 与对侧任意一个受固定次约数幂控制的短除数权配对，每个 $(d,j)$ 都减去

```math
\frac{n g}{pdqj}\mathbf1_{g\mid n},\qquad g=(d,j).
```

下面估计这些差的带权和，允许行上任意模长至多一的联合权。固定 $g\mid n$。若 $g>n^{0.0001}$，计数部分由 $g\mid m,n-m$ 和约数界，合计 $\ll n^{1-0.0001+o(1)}$。主项按 $d/g,j/g$ 求调和和，再用 $\sum_{g\mid n,\ g>n^{0.0001}}1/g\le n^{-0.0001}\tau(n)$ 即可。

其余 $g$，第一项 $d\le V$ 直接满足上轮的短段条件。对 (3) 中 $d=re$ 的三项，取

```math
h=(r,g),\quad t=g/h,\quad r=hr_1,\quad e=te_1,\quad j=gj_1 .
```

由于 $(r_1,t)=1$， $g\mid re$ 确实迫使 $t\mid e$。反向要求 $(r_1,t)=1$ 及 $(r_1e_1,j_1)=1$ 即可精确恢复 $h,g$。前者在外权上检查，后者分成内项的 $(e_1,j_1)=1$ 和 $(pr_1,qj_1)=1$。对调两侧时交换标记。区间 $V < gr_1e_1\le U$ 和上轮一样先分倍比段再分离两个前缀。新的外变量 $pr_1$ 仍唯一确定 $p,r_1$，且

```math
n^{0.0099} < r_1\le n^{0.03135}.
```

由上轮式 (3) 及其后的三个指数，前两项仍至多 $-0.00015,-0.296$，第三项使用 $0.0085-0.0099=-0.0014$。这些余量足够取 $\eta=10^{-6}$。对 $h\mid g$ 及 $g\mid n$ 合计只损失 $n^{o(1)}$。因此 (3) 对应的计数减密度有幂次节省。没有把原除数 $d$ 的因子误当作 $d/g$ 的因子。

## 新权的密度

对支于 $[1,U]$ 的权 $a$ 记 $\rho_a(k)=\sum_{k\mid d}a(d)/d$。写 $f=f_{T,V}$。对 $k\le n^{0.001}$ 及任意固定 $J>0$，证明

```math
|\rho_f(k)|\ll_J\frac{\tau(k)^2}{k}L^{-J}.
\qquad (4)
```

先固定 $s$，在最小公倍数 $[s,k]$ 的倍数上求调和和。每个 $s$ 的端点误差至多 $O(1/V)$。因此

```math
\rho_f(k)=\frac{\log(U/V)}k
\sum_{ab\le T}\frac{\mu(a)\mu(b)(ab,k)}{ab}
+O(TL/V).
```

用双曲线分拆，两倍的 $a\le\sqrt T,\ b\le T/a$ 部分减去 $a,b\le\sqrt T$ 的正方形。固定 $a$ 并写 $k'=k/(a,k)$，则 $(ab,k)=(a,k)(b,k')$。对两个上限 $x\ge\sqrt T$ 都有

```math
\sum_{b\le x}\frac{\mu(b)(b,k')}{b}
=\sum_{v\mid k'}\varphi(v)
\sum_{v\mid b,\ b\le x}\frac{\mu(b)}b .
```

这里内和 $\ll_E L^{-E}/v$，因为 $x/v\ge n^{0.004}$，可直接用[第 5 轮的互素卷积](005-kernel-decay.md)。内外两次约数求和各计一次。事实上 $\tau(k')\le\tau(k)$，再用 $\sum_{a\le\sqrt T}(a,k)/a\ll L\tau(k)$ 及 $TL/V\le n^{-0.025}L$ 即得 (4)。

对 $a$ 为 $f$ 或原来的截断莫比乌斯权，对侧 $b$ 为相同两类之一，密度的算术因子为

```math
\sum_{d,j\le U}a(d)b(j)\frac{(d,j)\mathbf1_{(d,j)\mid n}}{dj}
=\sum_{k\le U}c_k(n)\rho_a(k)\rho_b(k).
```

小 $k$ 用 (4) 和原权相同的上界，按[第 10 轮](010-marker-complement.md)的 $\sum |c_k(n)|\tau(k)^4/k^2\ll L^{16}$ 合计。大 $k$ 用 $\rho_a(k),\rho_b(k)\ll n^{o(1)}/k$ 及[第 9 轮式 (5)](009-balanced-cutoff.md)，得到幂次节省。故完整密度有任意次对数节省。乘回 $n/(pq)$ 并对行求和，得到所述单侧替换。两次应用即证 (1)。

这与上轮保留受限密度的做法一致。上轮对大素数单独截断，本轮由 (2) 得到另一组完整的短除数权，重新证明了这一组的密度衰减。

## 严格核验范围

[FreeCofactor.lean](../lean/FreeCofactor.lean) 的 `B33.mu_free_split`、`B33.cut_initial`、`B33.short_mu_pair` 和 `B33.no_two_long` 核验 (2)、初段一致性、两括号的消失及按长短精确分拆。按[第 1 轮环境](001-signed-overlap.md)运行

```powershell
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -R lean -o lean/Complement.olean lean/Complement.lean
Set-Item -Path Env:LEAN_PATH -Value ((Resolve-Path lean).Path + [IO.Path]::PathSeparator + [Environment]::GetEnvironmentVariable('LEAN_PATH'))
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -R lean lean/FreeCofactor.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。密度与偏差的估计属于纸面推导。即使允许两个独立的截点，右边自由整数的相关也还没有逐点的单边下界。该矩形之外的标记仍需处理。
