# 双尾可以改写成两个自由整数的乘积

**第 68 轮，2026-12-14。** 先把[第 67 轮](067-double-tail.md)的短余因子放入不同的求和变量，再用[第 42 轮](042-free-cofactor.md)的卷积直接改写两侧的权。第二种方法允许扩大标记范围，并去掉两个大因子的素性要求。以下为纸面推导。

## 两组连续区间

沿用[第 65 轮](065-row-spectrum.md)的 $Z_{pq}$， $U=\lfloor n^{1/16}\rfloor$， $B=\lfloor n^{1/3}\rfloor$， $L=\log(2n)$。取表中任一行，令 $V=\lfloor n^\lambda\rfloor$， $T=\lfloor n^\tau\rfloor$。

| 标记上端 $\sigma$ | 除数下端 $\lambda$ | 短余因子上端 $\tau$ |
| --- | --- | --- |
| 0.5138 | 0.0556 | 0.010 |
| 0.5098 | 0.0585 | 0.006 |

记 $\mu_2(s)=\sum_{ab=s}\mu(a)\mu(b)$，定义

```math
f(d)=\mathbf1_{V < d\le U}\sum_{\substack{s\mid d\\s\le T}}\mu_2(s),
\qquad Q(u)=\sum_{d\mid u}f(d)
=\sum_{\substack{sxy=u\\s\le T,\ V < sx\le U}}\mu_2(s).
```

对素数 $n^{0.5039} < q < p\le n^\sigma$，可再交任意行、列截面均为区间的区域。对每个充分大的整数 $n$ 及任意固定 $A>0$，

```math
\sum_{p,q} Z_{pq}=
\sum_{p,q}(\log p)(\log q)
\sum_{\substack{pu+qv=n\\u,v>B}} Q(u)Q(v)
+O_A(n L^{-A}).
\qquad (1)
```

每一侧的 $x,y$ 均为自由正整数。更新后的权仍可为负，右端的逐点单边下界未证。

## 先按大素因子做一次对照

在第二行的范围内，第 67 轮式 (1) 中 $d=\ell a,\ j=rb$ 的和可再要求

```math
a,b\le n^{0.0059},\qquad ab\le n^{0.00944}.
\qquad (2)
```

令 $\xi,i,x_0,y_0$ 分别为 $d,j,a,b$ 的指数。从该轮的计数减密度出发，仍可任意换向。以 $\ell$ 独自作短因子， $a$ 乘入长变量，短因子指数为 $\xi-x_0>0.0387$。大素因子的范围、乘积截点以及附加的余因子比较都能按[第 60 轮](060-swap-means.md)在对数坐标上分离。给定长变量的分解数是约数级。

先取第 67 轮的移出长度指数 $l=0$，谱平方指数至多 $0.023575-4x_0$，碰撞指数至多 $0.0196-0.0387$。所以 $x_0>0.0059$ 的部分可忽略，反向同理。随后正向在第一次平方中将第一份 $j$ 的余因子 $b$ 移出。抽去与目标及两份除数共有的小因子后，大素数 $r$ 完整保留，移出的实际指数是 $y_0+O(\kappa)$。外侧的 $b$ 与内部的 $r$ 按大小自动互素，且 $b$ 连同素数模可唯一恢复。与短变量差的大公因子删项仍按[第 58 轮](058-split-modulus.md)只限制留在内部的因子。碰撞指数至多 $0.0196+0.0059-0.0387$。两次选择都满足第 67 轮的零频与小差值余量，因为 $0.0387 < \xi-x_0\le1/16$， $0.0585 < i\le1/16$， $0\le l\le0.0059$。

于是只须保留下列两条同时成立的部分，第一条来自正向，第二条来自反向，

```math
\begin{aligned}
4x_0+y_0&\le0.0236+6(i-1/16)+4(\xi-1/16),\\ 4y_0+x_0&\le0.0236+6(\xi-1/16)+4(i-1/16).
\end{aligned}
```

违反时谱指数至多 $-0.000025$。这里各段按是否违反一条不等式分开，再在相交的倍比块上分离权，尺度变化 $O(1/L)$ 不影响余量。两条相加即得 (2)。此结论仍须保留第 67 轮的密度减项。

## 允许右除数含有平方因子

为证 (1)，回到尚未筛大素因子的双尾。第 66 轮式 (1) 的低截点可用 $\lfloor n^{0.03}\rfloor$，因为此时 $a\le0.5138+0.03 < 0.54551$，素数模仍低于 $n^{0.52}$。故两侧都可先限于 $(n^{0.03},U]$，去掉商下截点并扣除共同密度，理由同第 67 轮。

考虑该轮的中心化估计，固定 $l=0$。令短变量指数为 $t$，右除数指数为 $i$， $\rho=\log_n Q_0$ 为素数模尺度 $Q_0$ 的指数。两侧都允许对数及约数幂控制的分离权，右除数权不随素数模变化。取

```math
0.0278\le t\le1/16,\qquad 0.03\le i\le1/16,\qquad
i\le\lambda\quad\text{或}\quad t\le1/16-\tau .
\qquad (3)
```

则有固定幂次节省。确实，记 $h=2\rho+2i+t-1,\ y=2t+2i,\ v=h+y+t$，按表中各行有

```math
\begin{aligned}
h-y&\le-0.0002,\quad 2h-\rho < -0.08,\quad 7v/32-h < -0.01,\\ 4\rho+6i+4t-2.640625&\le-0.0004 .
\end{aligned}
```

这正是第 67 轮的碰撞、零频、小差值与谱平方条件。说明在中心化后允许一般右除数的理由。

* 如[第 17 轮](017-right-cancellation.md)抽出 $s=(j,n)$， $z=n/s$， $j=sj'$。仍有 $(j',z)=1$。允许 $j'$ 和 $s$ 有公因子，把原权在 $sj'$ 处的值整个保留。分配 $s\mid m_0 t_0$ 时取 $s_1=(s,t_0)$， $s_2=s/s_1$，则 $(s_2,t_0/s_1)=1$ 和 $s_2\mid m_0$。大 $s$ 的删项沿用非零差的约数界。短变量自身的大平方部分按[第 48 轮](048-moving-short.md)去掉，小平方部分并入长变量。
* 两份右除数写成 $gu,gv$，必有 $(u,v)=1$，允许 $g$ 与 $uv$ 有公因子。两短同余相容仍等价于各自单位条件及短变量模 $g$ 相同，合并模数仍是 $guv$。先满足模 $g$ 的条件，再把长变量的自由步长取为 $g$，余下两条约束分别模 $q_1u,q_2v$。这解释了[第 56 轮](056-inner-divisors.md)非零频相位无需 $(g,uv)=1$。中心化后的四项零频逐组抵消，不用拆莫比乌斯权。
* 不移出因子时，两个右除数权均留在内和。第 56 轮的分色只要求分到两边的乘积互素，允许同一边有重复素因子。碰撞及重数中用的 $(u,t_1-t_2),(v,t_1-t_2)$ 小因子限制仍由实际解删项得到，其中 $t_1,t_2$ 表示两份短变量。故短差值证明不变。

先用 (3) 中 $i\le\lambda$ 的部分，正向删去 $j\le V$，反向删去 $d\le V$。余下两侧都是 $(V,U]$。

## 直接作卷积替换

记 $\star$ 为狄利克雷卷积， $\delta$ 为单位， $\mathbf1$ 为常数一， $w=\mu_{\le T}$。按第 42 轮有

```math
\mu=2w-w\star w\star\mathbf1+
(\delta-w\star\mathbf1)\star(\mu-w).
```

在 $V < d\le U$ 上， $2w=0$。中间项中前两因子的乘积不超过 $T$ 时恰给 $-f(d)$。其余部分与最后一项均是有限个形如 $d=re$ 的分离和，满足

```math
n^\tau < r\le n^{0.03135}.
```

确实，前两因子乘积至多 $T^2$。最后一项的两括号只支于大于 $T$ 的整数，至少一份不超过 $n^{0.03135}$，取首个合格者作 $r$。令

```math
t_0=
\begin{cases}
r,&r\ge n^{0.0278},\\ e,&r < n^{0.0278}.
\end{cases}
```

第二种情形用 $d>n^\lambda$ 和 $r>n^\tau$，得 $n^{0.0278}\le t_0\le n^{1/16-\tau}$，第一种也满足此界。令 $t_0$ 为短因子，其余因子和标记、自由商乘成长变量。先分离 $re$ 的区间，按 (3) 消去所有这些误差。左侧的 $\mu$ 因此可换成 $-f$。反向再作一次，右除数权现在是 $-f$，正好用到上节对非平方自由数的处理。负号相乘得正。

最后用第 42 轮式 (4) 去掉新权的完整密度。对 $k\le n^{0.001}$，那里的双曲线分拆只需把 $T^{1/2}/k$ 的下界改成 $n^{0.002}$ 的常数倍，仍有任意次对数节省。端点误差 $O(TL/V)$ 在两组参数中都省固定幂次。大 $k$ 部分原样适用。恢复商下截点得到 (1)。与 (2) 不同，新权覆盖完整的余因子初段，因而可以消去它自己的密度。

## 核验范围

[FreeSpectrum.lean](../lean/FreeSpectrum.lean) 的 `B33.two_way_shrink` 核验 (2) 的合并，`B33.free_budget`、`B33.select_free_factor`、`B33.two_small_factors` 核验 (3) 与互补选择，`B33.free_difference` 在实值算术函数上核验完整卷积差的分拆。按[第 1 轮环境](001-signed-overlap.md)及[第 42 轮](042-free-cofactor.md)的依赖顺序执行

```powershell
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -R lean -o lean/Complement.olean lean/Complement.lean
Set-Item -Path Env:LEAN_PATH -Value ((Resolve-Path lean).Path + [IO.Path]::PathSeparator + [Environment]::GetEnvironmentVariable('LEAN_PATH'))
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -R lean -o lean/FreeCofactor.olean lean/FreeCofactor.lean
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -R lean lean/FreeSpectrum.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。中心化估计和 (1) 尚未形式化，原题仍未证。
