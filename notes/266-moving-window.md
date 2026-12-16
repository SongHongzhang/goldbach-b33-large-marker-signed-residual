# 合并随光滑部分移动的窗口

**第 266 轮，2026-12-16。** [上轮](265-window-moment.md)先给定一族区间，再逐个枚举光滑约数。这一次对每个光滑部分，先把落在同一位置的要求合并。主项只需要并集的实际对数长度。

## 一个单侧条件

沿用[第 260 轮](260-smooth-cut.md)的 $R^\sharp=P-V^\sharp$。取 $z=n^{1/(\log L)^2}$，写 $m=AM$，其中 $A$ 是整个 $z$ 光滑部分。用[第 264 轮](264-divisor-maximum.md)的短区间最大值 $Q$，记 $\epsilon_0=\eta/2=0.0430356\ldots$。

设 $J$ 是某一整数集合的指示，满足[第 256 轮](256-short-rows.md)的行变差条件，且在该集合上

```math
\omega(A)\le 0.18\log L+O(1).
```

仅在估计中按上轮删去 $m/\mathrm{rad}(m)>L^T$ 或 $\omega(M)>k_0$ 的尾部， $T$ 充分大， $k_0=\lceil\log L/\sqrt{\log\log L}\rceil$。余下 $A\le n^{o(1)}$。设每个这样的 $A$ 预先配有至多 $n^{o(1)}$ 个区间，其并集 $\mathcal I_A$ 位于 $[n^{0.05-o(1)},n^{0.6+o(1)}]$，各界一致。允许空集或单点。若每个余下的入选点都满足某个 $v\mid M$ 落在 $\mathcal I_A$，且

```math
W(A)=\int_{\mathcal I_A}\frac{dx}{x},\qquad
\sum_A\frac{\tau((A,n))^4 Q(A)^3 W(A)}A
\le L^{\sigma+o(1)},\qquad \sigma < \epsilon_0 ,
\qquad (1)
```

则对逐个充分大的偶数，

```math
\Re F(n)=[(1-J)R^\sharp,(1-J)R^\sharp]+o(n).
\qquad (2)
```

只对实际需要覆盖的 $A$ 求和。窗口族只用于给出上界，行变差须对 $J$ 本身检验。

## 短段与单点

记 $E=JR^\sharp$。尾部对各项有任意次对数节省。余下的点由上轮式 (5) 有 $|E(m)|\ll L^{1+o(1)}Q(A)^3$。将并集分成互不相交的区间，再按倍比段分割，端点按实际归属分配。设其中一段的两端为 $Z\le s\le t\le 2Z$。记 $M=uv$，要求 $v$ 在段内， $u\le n/(AZ)$。允许多个 $v$ 重复覆盖同一整数。

在 $[|E|,|P|]$ 中写 $Auv+yq=n$， $q$ 为标记素数。按[第 261 轮式 (5)](261-rough-budget.md)，限制 $g=(n,y)\le n^{0.01}$，取 $h=(A,g)$。对每个 $g/h$ 的分配，未筛主项至多

```math
\frac{nh}{Ay}\frac{t-s}{Z}
\le\frac{2nh}{Ay}\log(t/s).
```

若 $s=t$，主项为零。该点在整数格上的实际贡献计入矩形误差。段数总共为 $n^{o(1)}$，故同上轮，即使每段都计一次误差，指数至多 $\max(1.5\cdot0.5382,0.95+0.01)+o(1)$。筛掉 $u,v,q$ 中不超过 $z$ 的素因子，略过整除 $2nAy$ 的素数，筛乘积至多 $L^{-3+o(1)}$。合计右侧的 $|C_U(y)|/y$、分配与 $h$，仍为 $\ll\tau((A,n))^4 L^{1-\epsilon_0+o(1)}$。故由 (1)，

```math
[|E|,|P|]\ll nL^{\sigma-\epsilon_0+o(1)}+O(nL^{-10}).
```

自反射只在左侧使用窗口。右侧取 $y=1$、 $q=n-m$，由[第 257 轮](257-tolerant-sieve.md)有 $|E(q)|\ll L^{1+o(1)}4^{\omega(q)}$，且 $\omega(q)\le0.18\log L+o(\log L)$。对 $\ell\le z$ 且 $\ell\nmid 2nA$，若 $\ell\mid uv$ 则给零，若 $\ell\mid q$ 则给 $1/5$，否则给一。前两种互斥。由同一偶数阶容斥，乘积为 $L^{-3+1/5+o(1)}$。真解的右侧只需再付 $20^{\omega(q)}$，所以

```math
[|E|,|E|]\ll n L^{-1+\sigma+1/5+0.18\log20+o(1)}+O(nL^{-10})=o(n).
```

这里 $\log20 < 4$。由行变差得 $[E,V^\sharp]=o(n)$，展开即得 (2)。自反射的证明同样适用于右侧换成任何满足相同种数和权界的点。

## 两段素因子

取 $\xi=0.015$， $\delta=0.0155$。记 $Y=\exp(L^\xi)$， $A=ab$，其中 $a$ 是整个 $Y$ 光滑部分。若 $m$ 有约数落在 $[R_0,n/D]$，且

```math
\omega(a)\le0.0035\log L+O(1),\qquad
\omega(b)\le0.0018\log L+O(1),
\qquad (3)
```

则这批点可同时删去。这里 $R_0,D$ 如[第 259 轮](259-edge-removal.md)。沿 $m=sp$ 的最大素因子行，在 $p\nmid s$ 时两段计数只在 $Y,z$ 处分界，约数为 $d,pd$， $d\mid s$，每个只需一次区间判断。另对 $p\mid s$ 逐点修正。故行变差合格。

将命中约数写成 $d_1d_2v$， $d_1\mid a,d_2\mid b,v\mid M$。固定 $d_2$，所有 $d_1$ 给出的 $v$ 都落在

```math
[R_0/(ad_2),\,n/(Dd_2)] .
```

因 $a\le Y^{\omega(a)}L^T$，故 $W(A)\le\tau(b)L^{\delta+o(1)}$。这里已消去 $\tau(a)$ 的代价。

为验 (1)，对任意常数 $0 < t_1,t_2 < 1$，取乘性权

```math
w(A)=\frac{\tau((A,n))^4\tau(b)t_1^{\omega(a)}t_2^{\omega(b)}}{A},
\quad \lambda=\max(t_1,2t_2),\quad
\mu_*=\xi t_1+2(1-\xi)t_2.
```

若 $26\lambda < 1$，则 $\sum_{P^+(A)\le z}w(A)Q(A)^3\ll L^{\mu_*+o(1)}$。确实 $p\nmid n$ 的一次项分别为 $t_1/p,2t_2/p$， $p\mid n$ 的全部正次幂合计 $O(1/p)$。无 $Q$ 时欧拉乘积给出该界。照上轮式 (4) 后的证明，第 $i$ 至 $j$ 层之间局部选择至多增到原来的 $27$ 倍，最大素因子支付 $O(2^{i-j})$，合计额外因子至多 $L^{o(1)}2^{(26\lambda-1)(j-i)}$，足够求和。

于是 (3) 的两个系数换成 $c_1,c_2$ 也适用，只需 $c_1+c_2\le0.18$ 且

```math
\delta+\mu_*+c_1\log(1/t_1)+c_2\log(1/t_2) < \epsilon_0 .
\qquad (4)
```

这是在 (1) 中用 $t_i$ 的负次幂还原种数限制所得。取 $t_1=0.035,t_2=0.001$，由 $\log(1/t_1)<3.5$ 和 $\log(1/t_2)<7$，左端小于 $0.042845$。

例如 (3) 允许的两个上限之和为 $0.0053\log L$，超过上轮的 $0.0037\log L$，第二段也超过[第 262 轮](262-two-prime-difference.md)的 $0.00165\log L$。各条件可取并集。与第 263、265 轮的交叉项用上面的右侧种数界。与第 262 轮不限制 $\omega(a)$ 的部分配对时，按第 261 轮末节把那部分放在左侧，右侧种数系数可取 $0.0053+o(1)$，其自反射指数仍严格为负。重叠只删一次。

下一步同时保留多个约数相对于一个基准约数的比值，研究 (4) 中局部权重能达到的边界。仍缺没有这类窗口或种数过多时的反射下界。

## 严格核验范围

[MovingWindow.lean](../lean/MovingWindow.lean) 中 `B33.union_cover`、`B33.dyadic_piece`、`B33.moving_log`、`B33.moving_budget` 核验对数坐标下的区间覆盖、短段长度与参数余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/MovingWindow.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。完整的解析论证和原命题尚未形式化。
