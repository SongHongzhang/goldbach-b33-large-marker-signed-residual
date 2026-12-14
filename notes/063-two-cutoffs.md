# 先后缩短两侧的莫比乌斯截点

**第 63 轮，2026-12-14。** [第 62 轮](062-close-frequencies.md)得到短变量估计后，若只在一侧使用，另一侧仍需承担整个 $1/16$ 的除数长度。这里在第一次缩短后交换两侧。第二次估计只遇到很短的模数因子，因此允许较大的标记超过平方根。以下是纸面证明。

## 逐行范围

沿用[第 55 轮](055-four-corners.md)的 $Z_{pq}$。对素数 $p>q>n^{7/16}$，任意固定 $A>0$ 及每个充分大的整数 $n$，有

```math
\sum_p\max_I
\left|\sum_{\substack{q\in I,\ q\le n^{0.5039}\\pq\le n^{1.0148}}} Z_{pq}\right|
\ll_A n\log^{-A}(2n).
\qquad (1)
```

每个 $p$ 都能独立选择 $I$。例如 $n^{0.501} < q\le n^{0.503}$， $n^{0.506} < p\le n^{0.511}$ 的整个矩形都在 (1) 的范围内。两个标记均大于 $\sqrt n$。

写 $L=\log(2n)$， $B=\lfloor n^{1/3}\rfloor$， $U=\lfloor n^{1/16}\rfloor$， $C_V(u)=\sum_{d\mid u,\ d\le V}\mu(d)$。给每行乘任意 $|\lambda_p|\le1$，将行区间与 (1) 的范围相交。足以在这个带权和上证明结论。商下截点 $u,v>B$ 可先去掉，受影响的整数频率至多 $O(n^{0.5773+1/3})$ 个，因为 $p\le n^{1.0148-7/16}$，每个频率上权的绝对值之和至多 $n^{o(1)}$。

## 反向所需的短变量估计

把第 62 轮式 (1) 的 $P_I$ 中 $j\le U$ 改为 $j\le n^\lambda$，其中 $0 < \lambda\le0.008$ 固定。素数模上端允许为 $n^\sigma$，且

```math
1/2\le\sigma < 17/32,\qquad
2\sigma-1 < \ell\le 1/16,\qquad b=1/16.
\qquad (2)
```

这时该轮式 (1) 仍成立。可去掉 $P_I$ 的商下截点。逐项说明范围变化的影响。

1. 被减平均直接按[第 19 轮式 (4)](019-fixed-divisor.md)估计。取小公因子参数 $\kappa$ 充分小于 $\ell,\lambda$ 及碰撞余量。抽出与目标的公因子后，完整右截点仍至少为 $n^{\lambda-\kappa}$。零频中再按两份右除数的公因子是否超过 $n^\kappa$ 分开，小公因子下受限莫比乌斯和的截点至少为 $n^{\lambda-2\kappa}$。大公因子用平方倒数尾和。正指数虽小，但固定不变。
2. 长变量至少在尺度 $n^{1-1/16-O(\kappa)}$，只有一条素数同余时合并模数至多 $n^{17/32+0.016}$。补回一次零差仍只花 $n^{17/32+0.008+1/16+o(1)}$。素数模远大于短变量。第 62 轮的删项、分色及小差值重数没有用到 $j$ 的正幂下界。
3. 用该轮的指数记号，在 $\rho\le17/32,\ i\le0.008,\ \xi\le1/16$ 上， $2h-\rho$ 和最后的谱总指数均小于 $-0.2$。碰撞项为 $2\rho-1-\xi$，由 (2) 有固定余量。任取足够小的损失参数即可。

## 按每个标记段选截点

设 $\alpha=\log_n p,\ \rho=\log_n q$。把两个指数各切为长度至多 $10^{-7}$ 的固定区间，记上端为 $\alpha_+,\rho_+$。切段不超出各自的全局上界。取

```math
\begin{aligned}
\lambda &=\max(0,2\rho_+-1)+0.0000005,\\ \mu_0 &=\min(1/16,\max(0,2\alpha_+-1)+0.0000005),\\ D&=\lfloor n^\lambda\rfloor,\qquad J=\lfloor n^{\mu_0}\rfloor .
\end{aligned}
```

在 $pu+qv=n$ 的两个商权中，依次作

```math
C_U(u)C_U(v)
\quad\longrightarrow\quad C_D(u)C_U(v)
\quad\longrightarrow\quad C_D(u)C_J(v).
```

每次替换的总误差均有任意次对数节省。

* 第一次展开 $D < d\le U$，令 $u=dt_0$，短变量取 $d$，长变量取 $pt_0$。用第 62 轮式 (1)，其中 $\sigma=\max(1/2,\rho_+)$， $\ell=\lambda$， $b=1/16$。紧角为 $4(0.5039)+6/16=2.3906 < 153/64$。
* 若 $J=U$，第二步无事可做。否则 $\alpha_+ < 17/32$。展开 $J < j\le U$，令 $v=jt_1$，取短变量 $j$ 和长变量 $qt_1$。另一侧的素数模是 $p$，除数截点 $D$ 满足 $\lambda < 0.008$。恰可用 (2)，此时 $\sigma=\max(1/2,\alpha_+),\ \ell=\mu_0$。

两处只对替换误差按[第 47 轮](047-row-intervals.md)分离 $q\in I_p$。在第二处， $q$ 的相位并入长变量的权， $p$ 的归一化区间几何和与 $\lambda_p\log p$ 并入素数模的权。该权不随 $d$ 改变。长变量每一项的分解数至多为其约数个数。替换完毕后原来的 $q$ 区间保持不变，素数 $q$ 上仍只有对数权。

## 最后一次只需较短的右除数

令 $x=pd$，其中 $d\le D$。先以 $a=\log_n x,\ j_0=\log_n j$ 表示实际指数。由截点选择，

```math
\begin{aligned}
a&\le\alpha+\max(0,2\rho-1)+0.000001,\\ j_0&\le\min(1/16,\max(0,2\alpha-1)+0.000001).
\end{aligned}
```

结合 $\alpha+\rho\le1.0148$， $7/16\le\rho\le0.5039$，得到

```math
\begin{aligned}
a&\le0.57731,\qquad a+\rho\le1.02261,\\ 8a+29\rho+26j_0&\le20-0.001,\\ 28a+61\rho+58j_0&\le48-0.001.
\qquad (3)
\end{aligned}
```

例如在 $\rho\le1/2,\ \alpha\ge1/2$ 时，末行只须比较 $j_0\le1/16$ 和 $j_0\le2\alpha-1+0.000001$ 给出的两条上界。在交点附近 $\alpha$ 约为 $17/32$， $\rho$ 至多约为 $0.48355$。其余情形同样是线性比较，下附精确核验。

按第 55 轮及[第 57 轮](057-six-cycle.md)处理计数减比较项。 $x$ 唯一确定 $p,d$。以下用 $a,\rho,j_0$ 表示倍比块指数，块只取与支集相交者。可令 $a\ge\rho$，例如对 $x,q$ 使用同一张倍比网格。取 $n$ 充分大，允许 (3) 的前两项上界各增加 $0.00001$，后两条余量缩到 $0.0009$。右除数块截于 $J$，总有 $j_0\le1/16$。为明确超过平方根时的适用性，核对分组与全部紧项。

对计数及比较项中的 $\Lambda(q)$ 统一取 Vaughan 截点 $n^{0.024}$，有 $4(0.024) < 7/16$。第一类按[第 26 轮](026-shift-divisor.md)在区间内直接求和。两条指数 $1.5a+0.024+j_0-1$ 和 $\rho+j_0-1$ 均小于 $-0.04$。

第二类的两个因子长度指数为 $u_0\ge v_0\ge0.024$，和为 $\rho$，允许倍比误差。在分离行区间后，若 $u_0+j_0\le1-a-0.0005$ 就把 $j$ 乘到较长因子上，否则乘到较短因子上。外因子指数 $\omega$ 满足

```math
\rho/2+j_0\le\omega\le1-a-0.0005 .
```

后一种分法的上界用 $a+\rho-0.024 < 0.999$，下界用 $a+\rho/2+2j_0 < 0.96$。记 $h=a+\rho+j_0-1$， $E=2h+\rho+j_0-\omega/2-a$。平方界前两项的指数分别为 $a+\omega-1$ 和 $2h-\omega$。后者至多 $2a+1.5\rho+j_0-2 < -0.02$。最后的六次矩给出

```math
E-h/3,\qquad E-\omega/12,\qquad
E-(\omega/2+2(\rho+j_0-\omega)-a)/6.
```

第二个不超过第三个，因 $a\ge\rho$ 且 $\omega\ge\rho/2+j_0$。代入 $\omega$ 的下界，第一个和第三个分别至多为

```math
\frac{8a+29\rho+26j_0-20}{12},\qquad
\frac{28a+61\rho+58j_0-48}{24}.
```

因此三个指数均至多 $-0.00003$。第 55 轮中先按 $qj$ 的公因子或重复素因子删项的成本仍按 $n^{1+o(1)}/(qj)$ 计算，完成求和与第 57 轮的配对估计均只用各块长度，不另要求 $\rho < 1/2$。

## 恢复比较项

每个固定标记段都先恢复 $q$ 的素数权和全部 $j\le J$。按第 47 轮，在 $(x,n)\le n^\eta$ 上，若 $q\mid x$ 且 $(x,qj)\mid n$ 则 $q\mid n$，矛盾。其余项的密度含有

```math
\sum_{s\mid(x,n)}\mu(s)
\sum_{\substack{v\le J/s\\(v,x)=1}}\frac{\mu(v)}v.
```

取 $\eta$ 充分小于 $0.0000005$ 及上述固定余量。因为 $\mu_0\ge0.0000005$，每个 $J/s$ 仍至少是 $n$ 的某一固定正幂。故受限莫比乌斯和有任意次对数节省。行区间不依赖 $j$，各固定标记段合计即得 (1)。

由[第 44 轮的归约](044-mixed-diagonal.md)和 (1)，对于原题剩余的 $p>q$ 部分，可以再要求 $q>n^{0.5039}$ 或 $pq>n^{1.0148}$。这两个条件的并集内仍须证明整体的单边下界。

## 核验范围

[TwoCutoffs.lean](../lean/TwoCutoffs.lean) 中 `B33.small_cap_reverse` 核验 (2) 的反向谱指数，`B33.two_caps` 核验 (3)，`B33.short_vaughan` 和 `B33.six_caps` 核验分组与六次矩的余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/TwoCutoffs.lean
```

公理仅有 `propext`、`Classical.choice`、`Quot.sound`。两次替换及解析估计尚未形式化。
