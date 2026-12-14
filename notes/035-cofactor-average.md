# 用除数权逼近全圆上的长商素数和

**第 35 轮，2026-12-14。** [上轮](034-box-energy.md)允许左侧任意固定的除数权，例外集有任意次对数节省。现在保留左侧原有的截断莫比乌斯权，利用商中的自由变量得到幂次节省。右侧仍允许普通素数，也允许原题中的大标记。

## 结论与范围

设 $N\le n\le2N$， $L=\log(2N)$， $V=N^{1/16}$， $B_0=(2N)^{9/16}$。固定 $0<\delta\le7/16$，置 $Y=N^{1/16+\delta}$，取 $V/2\le u\le2V$。令 $I\subseteq[Y,B_0]$， $J\subseteq[1,B_0]$， $D,H,H'$ 均为正整数区间，全部区间可随 $n$ 变化。固定两组系数 $|\lambda_p|\le L^K$， $|\gamma_{b,j}|\le\tau(b)^K$。令

```math
\begin{aligned}
C_u(a)&=\sum_{d\mid a,\ d\le u}\mu(d),\qquad
v_b=\mathbf1_{b\in J}\sum_{j\mid b,\ j\in D}\gamma_{b,j},\\ P(m)&=\sum_{\substack{ap=m\\ a\in I,\ p\in H}}\lambda_p C_u(a),\qquad
Q(m)=\sum_{\substack{bq=m\\q\in H'}}v_b\log q .
\end{aligned}
```

$p,q$ 始终为素数，频率 $1\le m\le2N$。写 $\ast$ 为加性卷积。对任意固定 $A>0$，有常数 $C=C(A,K)$ 使

```math
\#\left\{n\in[N,2N]:
\sup_{I,J,D,H,H',u}|(P\ast Q)(n)|>NL^{-A}\right\}
\ll_{A,K,\delta} N^{1-2\delta} L^C.
\qquad (1)
```

系数在选取例外集前确定。两种特例说明了范围。

- 左商在 $[Y,\lfloor n^{1/3}\rfloor]$，右商可以为一。取原短商权和素数对数权便控制[第 31 轮](031-local-model.md)相应的边或内部。该轮式 (7) 已将这些区域的比较项估成任意次对数小。
- 对[第 11 轮式 (2)](011-inverse-fourth-moment.md)的全圆相关，左商大于 $\lfloor n^{1/3}\rfloor$ 时取 $\delta=1/3-1/16$，例外指数为 $11/24$。左商至少为 $\sqrt N$ 时取 $\delta=7/16$，例外指数降为 $1/8$。后者只针对这个子区间。这两个例子都要求右侧标记大于 $n^{7/16}$，以保证右商不超过 $B_0$。

## 把共振项留在一个算术函数里

先固定所有区间。左侧 $p\le2V$ 的项只涉及 $m\le2VB_0$，代入相关至多花费 $N^{5/8+o(1)}$，因为所有逐频率系数均为 $N^{o(1)}$。以下从 $P$ 删去这些项。定义

```math
G(m)=C_u(m)
\sum_{\substack{p\in H,\ p>2V\\m/p\in I}}\frac{\lambda_p}{p}.
\qquad (2)
```

这里 $m/p$ 是实数，不要求整除。记 $\widehat f(t)=\sum_{m\le2N}f(m)e(mt)$， $e(t)=\exp(2\pi i t)$。关键是

```math
\sup_{t\in\mathbb R}|\widehat P(t)-\widehat G(t)|
\ll_K N^{1-\delta} L^{K+3}.
\qquad (3)
```

取 $M=\lceil4NV/Y\rceil$，于是 $M\asymp N^{1-\delta}$， $B_0\ll M$。由 Dirichlet 逼近取 $t=c/r+\beta$， $(c,r)=1$， $r\le4M$， $|\beta|\le1/(4Mr)$。设 $I_p=pI\cap[1,2N]$。对 $P$ 展开 $a=dj$。此时 $s=pd\le M$，且 $s$ 唯一确定 $p,d$，因为 $p>2V\ge d$。每个内和为

```math
\sum_{sj\in I_p} e(sjt).
```

若 $r\nmid s$，几何和界为 $O(\Vert cs/r\Vert^{-1})$，因为 $|s\beta|\le 1/(4r)$。按剩余类合计至多 $O((M+r)L)$，这里暂时去掉了系数上界。若 $r\mid s$，则内和等于

```math
\frac1s\int_{I_p}e(x\beta)\,dx+O(1),
```

由[第 4 轮](004-arc-approximation.md)的几何和与积分比较， $|s\beta|\le1/4$。区间的开闭只影响常数。

对 $G$ 先固定 $p$，再展开 $m=dj$。同一论证把非共振与离散误差控制为 $O((u+r)L)$，随后乘 $|\lambda_p|/p$ 求和。两边的积分系数均为 $\lambda_p\mu(d)/(pd)$，后一边只保留 $r\mid d$，前一边保留 $r\mid pd$。条件不同只可能发生在 $p\mid r$。这些素数至多 $O(L)$ 个，且 $|I_p|\le p B_0$，每个素数的积分贡献绝对值合计 $\ll B_0L^{K+1}$。由此得 (3)。

## 所需的素数剩余类估计

写 $\vartheta(x;r,h)=\sum_{q\le x,\ q\equiv h\bmod r}\log q$。以下只需

```math
\sum_{r\le2V}\max_{(h,r)=1}
\left|\vartheta(x;r,h)-\frac x{\varphi(r)}\right|
\ll_E x L^{-E}\qquad (N^{0.32}\le x\le 2N).
\qquad (4)
```

这是 [Bombieri–Vinogradov 定理](https://kskedlaya.org/ant/chap-bombieri.html)的较短范围。为明确用到的强度，也可直接从前面几轮的输入导出。改用 $\Lambda$ 的总代价为 $O(V\sqrt x L^2)$。按乘法特征展开，主特征和导子不超过 $L^T$ 的非主特征用[第 13 轮](013-both-signs.md)的小模估计，诱导时删去整除模数的素数幂至多花费 $O(L^2)$。每模此类特征至多 $O(L^{2T})$ 个，乘 $1/\varphi(r)$ 后可取任意对数节省。

余下的非主特征，按[第 16 轮](016-split-marker.md)的 Vaughan 恒等式取 $Z=N^{0.06}$。支于 $[1,Z]$ 的项总代价 $O(VZL)$。两个短因子项的合并短变量至多 $Z^2$，系数至多 $O(L)$，自由变量权为一或对数。非主特征按周期求和再分部求和，每个短变量代价至多 $O(rL^2)$，合计 $O(V^2Z^2L^2)$。

最后一项是两个大于 $Z$ 的变量，系数为 $\mu_{>Z}$ 和 $\Lambda_{>Z}\star\mathbf1$，后者至多为对数。写 $r=fh$， $f$ 是导子。按[第 8 轮式 (5)](008-one-small-modulus.md)的乘法大筛证明，固定 $h$，对 $F< f\le2F$ 和两个倍比块 $U_1,U_2$，计入特征权 $1/\varphi(r)$ 后上界为

```math
\ll\frac{L^{C_0}}h
\left(\frac{x}F+\sqrt x(\sqrt{U_1}+\sqrt{U_2})+F\sqrt x\right).
```

这里 $C_0$ 绝对，互素限制分到两组系数，乘积截点按该轮的加性正交分开。两长度均 $\ll x/Z$，且 $F\le 2V$，所以后两项有幂次节省。对 $h$ 调和求和并合并倍比块，先取 $T>E+C_0+10$ 即得 (4)。上面直接估计的两处指数满足 $2/16+0.12<0.32$ 和 $1/16+0.32/2<0.32$。

## 比较函数与右侧逐点正交

现在证明对每个 $n$， $(G\ast Q)(n)\ll_{A,K}NL^{-A}$。固定 $p,b$，则 $q\in H'$ 且 $n-bq\in I_p$ 给出一个实区间，截在 $[0,2N/b]$ 内，长度记为 $W_{p,b}$。对 $C_u(n-bq)$ 中的每个 $d$，令 $g=(b,d)$， $r=d/g$。同余 $bq\equiv n\bmod d$ 要求 $g\mid n$，约去 $g$ 后得到模 $r$ 的一个剩余类。

单位类可用 (4)。非单位类只能有整除 $r$ 的素数，至多贡献 $O(L^2)$。用模 $d$ 的单位平均

```math
\rho_d(b,n)=\frac1{\varphi(d)}
\#\{z\bmod d:(z,d)=1,\ bz\equiv n\bmod d\}
```

表示密度。在 $g\mid n$ 且约化类为单位时它等于 $1/\varphi(r)$，其余为零，因单位投影等纤维。固定 $g\mid b$，每个 $r$ 只对应一个 $d$，区间端点与 $d$ 无关。低于 $N^{0.32}$ 的前缀即便对所有 $r$ 平凡求和也只有 $O(VN^{0.32}L)$，而 $N/b\gg N^{7/16}$。因此对两个端点用 (4)，得到

```math
\sum_{\substack{q\in H'\\n-bq\in I_p}}
(\log q) C_u(n-bq)
=W_{p,b}\sum_{d\le u}\mu(d)\rho_d(b,n)
+O_E\left(\tau(b)\frac Nb L^{-E}\right).
\qquad (5)
```

对数节省可吸收 $\sum_p|\lambda_p|/p$ 和 $\sum_b |v_b|\tau(b)/b$，两者都只有固定次对数增长。

按单位类上的加性正交，由[第 31 轮](031-local-model.md)的 $h_s(b)$，有

```math
\begin{aligned}
\rho_d(b,n)&=\frac1d\sum_{s\mid d}c_s(n)h_s(b),\\ \sum_{d\le u}\mu(d)\rho_d(b,n)
&=\sum_{s\le u}c_s(n)h_s(b)R_s,
\qquad R_s=\sum_{d\le u,\ s\mid d}\frac{\mu(d)}d .
\end{aligned}
```

对 $s\le N^{0.01}$，由[第 10 轮式 (5)](010-marker-complement.md)有 $R_s\ll_E L^{-E}/s$。其余用 $|R_s|\ll L/s$。因 $W_{p,b}\le 2N/b$，[上轮式 (3)](034-box-energy.md)的绝对值版本给出 (5) 主项合计的上界

```math
\ll N L^{C_1}\left(
L^{-E}\sum_{s\le u}\frac{|c_s(n)|\tau(s)^{C_1}}{s^2}
+L\sum_{s>N^{0.01}}\frac{|c_s(n)|\tau(s)^{C_1}}{s^2}\right).
```

第一和为 $L^{O_K(1)}$，第二和 $\ll_K\tau(n)N^{-0.0075}$，按第 31 轮最后两处约数展开，只须将固定次幂 $6$ 增至整数 $C_1=C_1(K)$。这证明了逐点估计。它对右侧任意满足 $|v_b|\le\tau(b)^{K+1}$ 的系数都成立。

## 平方平均与移动截点

先对固定参数用 (3) 和 Parseval，

```math
\sum_{N\le n\le2N}|((P-G)\ast Q)(n)|^2
\le\|\widehat P-\widehat G\|_\infty^2\sum_m |Q(m)|^2
\ll_K N^{3-2\delta} L^{C_2}.
```

最后一步用 $|Q(m)|\le L\tau(m)^{K+2}$。由 (5) 及其后的估计，固定参数已有 (1) 的例外指数。

为使每个 $n$ 可分别选择参数，用 $\epsilon=L^{-T_0}$ 的网格。每个坐标在其允许的整数范围中按顺序分块。 $k\le 2/\epsilon$ 时逐点分块，其余贪心地使每块的 $\sum 1/k\le\epsilon$ 并尽可能长。除末块外这些后续块的质量至少为 $\epsilon/2$，故至多 $O(L/\epsilon)$ 块。各端点取到块边界，保留单点块的精确归属，改变部分的调和质量至多为 $2\epsilon$。对 $u$ 可把最小允许前缀单独保留。

每次只动一个端点，记相应的频率系数改变量为 $W(m)$。有

```math
\sum_{m\le2N}|W(m)|\ll_K N\epsilon^{1/2} L^{C_3},
\qquad
|W(m)|\ll_K L^{K+1}\tau(m)^{K+2}.
```

第一式中，动商或素数时，去掉素数限制后，按该变量 $k$ 和另一变量求和，用 $\sum_{k\ {\rm changed}}\tau(k)^{K+1}/k\ll_K\epsilon^{1/2}L^{O_K(1)}$，这是带 $1/k$ 权的柯西。动除数时，写商为该除数乘自由整数，同一估计再多一个调和求和及固定次约数矩。第二式直接按 $m$ 的除数计数。

令 $Z$ 表示未改的一侧，其逐频率界同上。由柯西，

```math
\left|\sum_{0< m< n} W(m)Z(n-m)\right|^2
\le\left(\sum_m |W(m)|\right)
\left(\sum_{0< m< n}|W(m)|\,|Z(n-m)|^2\right)
\ll_K N^2\epsilon^{1/2}L^{C_4}.
```

后一因子用二次矩和四次矩。选 $T_0>4(A+C_4+2)$，全部移动误差合计小于 $NL^{-A}/2$。只剩固定次对数多个网格矩形，每个都可用固定参数估计，阈值减半即可。这就证明了 (1)。

## 严格核验范围

[CofactorAverage.lean](../lean/CofactorAverage.lean) 的 `B33.matching_multiples`、`B33.large_injective` 验证两种共振条件的匹配和 $pd$ 的唯一分解，`B33.average_class` 验证约化剩余类，`B33.average_projection` 交换密度投影的两重有限和，`B33.average_exponent`、`B33.small_moduli_budget` 核对长度指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/CofactorAverage.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。估计 (1)、(3)、(4)、(5) 为纸面证明。即使是 $1/8$ 的例外指数也不能排除某个给定偶数发生负偏差。
