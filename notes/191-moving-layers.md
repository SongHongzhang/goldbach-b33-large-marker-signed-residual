# 在完整移动带内按光滑部分分层

**第 191 轮，2026-12-16。** [上一轮](190-band-transfer.md)式 (2) 可以直接用 $\mathcal B(e)$，无需给 $e$ 留缓冲。关键是先平均所有标记。每个移动面都经过至少一个标记坐标，所以平均后的截面随 $e$ 连续。只需做三次差分，余下的小素因子可以用绝对值估计。

## 结论

固定一个右行和 $R=P,C$。用 $M_R(z),N_R(z)$ 表示上一轮移动带内的上段短支和长支。记 $l=\log n$， $L=\log(2n)$， $\lambda=\log L$， $\sigma_n=n/\varphi(n)$， $y=n^{1/\lambda^3}$， $E=n^{1/\lambda}$， $A=n^{0.004975}$， $A_0=y^{24\log\lambda}$。保留[第 185 轮](185-upper-layers.md)的 $a,s,k=\omega(s)$。令 $H_R^0$ 为上一轮静态带的外和。逐个充分大的偶数有

```math
\begin{aligned}
 \sup_{|z(a,s)|\le1}|M_R(z\,\mathbf1_{k\ge3})|&\ll n\sigma_n/\lambda^2,\\   \sup_{|z(s)|\le1}|M_R(z\,\mathbf1_{1\le k\le2})|&\ll n\sigma_n/\lambda^3,\\   M_R(\mathbf1_{s=1})&=\frac{16\mathfrak S(n)}l H_R^0+O(n\sigma_n/\lambda^3).
\end{aligned}
\qquad (1)
```

第一行允许任意格权，第二行只按 $s$ 选权。后两行改为只取 $a\le A_0$ 也成立。每个右行按上一轮末节的比例，在 $s=1,a\le A_0$ 处换列，别处取 $z=1$，便有

```math
 \boxed{S_1=\sum_{\rm rows}\big(N_C(z)-N_P(1-z)\big)+o(n).}
 \qquad (2)
```

还可在 $k=1,2$ 逐个 $s$ 选列，在 $k\ge3$ 逐格选列。这里始终保留真实的 $W$ 整除条件和 $\mu(a)$。下面给出纸面证明。

## 先把折点放到外层求和

写 $B=1/16$， $D=0.0574$， $b=B-D$。给定 $0\le e\le b$，定义 $H_R(e)$ 如 $H_R^0$，仅把静态带换成 $\mathcal B(e)$。即对 $p,V,t,q$ 求和，保留 $pVt < n$ 和原限制，权为 $(\log p)(\log q)c_qR(p)/q$。将证明存在一致有界的函数 $P_R$ 满足

```math
 H_R(e)=nl(P_R(e)+O(l^{-6})),\qquad
 P_R\ {\rm Lipschitz},\quad {\rm Var}(P_R')\ll1 .
 \qquad (3)
```

导数取几乎处处的一个有界变差代表。允许函数依赖 $n$，所有界一致。

先算 $t$ 的个数。置 $\xi=1-[p]-[V]$， $\beta=0.0355$，有 $10\beta+0.003<\xi < 11\beta-0.01$。用[第 164 轮](164-signed-endpoint.md)的粗数商密度 $D_{\ast}(v)$。在 $[\xi-0.002,\xi]$ 上始终恰有十个可能的正阶数。对第 $j$ 项作代换 $u_i=\beta+(v-j\beta)t_i$， $\sum t_i=1$， $t_i\ge0$，积分域固定，分母远离零，故所有固定阶导数一致有界。按该轮逐位置调和积分，低于 $\xi-0.002$ 的部分有幂次节省。对剩余的 $\int n^v D_{\ast}(v) dv$ 分部积分六次，得到

```math
 \#\{t < n^\xi:P^-(t)>n^\beta\}
 =\frac{n^\xi}{l}\left(\sum_{j=0}^5\frac{(-1)^jD_{\ast}^{(j)}(\xi)}{l^j}
 +O(l^{-6})\right).
```

对标记素数和 $V$ 再用[第 9 轮式 (7)](009-balanced-cutoff.md)。各位置固定其余参数后只有有界个区间，重复素数按平方倒数尾处理。于是 $P_R$ 是按各指数的调和测度积分，权为 $\alpha\rho c_qR(p)$ 乘括号内的有限和。保留 $V\le U/T$ 的真实上端。各构型上的被积密度和一阶导数一致有界。

在已通过静态检验的区域中，对每个须落入 $X'$ 或 $Y'$ 的子积，设指数为 $r$。沿用上一轮 $G,d,J,\eta$。它还要求 $e$ 严格小于下表的两个量。

| 位置 | 第一上端 | 第二上端 |
| --- | --- | --- |
| $X'$ | $r-0.1381-d-J/3-\eta$ | $0.14805-G-r$ |
| $Y'$ | $r-0.2006-J/3-\eta$ | $0.21055-G-d-r$ |

固定分类后取所有上端的最小者，按首个实现最小值的式子分区。每个上端都是非恒定仿射函数。第一列在所选位置的斜率为 $4/3$，第二列在未选位置的斜率为一，存在未选位置是因为 $r\le0.21055$。 $G',Z'$ 和原标记比较不随 $e$ 改变。

在每区用该上端值 $v$ 替换一个非零斜率坐标。固定其它坐标， $v$ 只取有界个区间，变换后的密度乘区间指示的上界和总变差一致有界。对其它坐标积分得到同样有界的截面 $Q(v)$，因为每个分割上的变差和可先移入积分。最后只积 $v>e$，故这一项的导数为 $-Q(e)$，得到 (3)。无移动面的部分为常数。

## 粗因子上的局部质量

写 $h_p=[p]$，定义

```math
 K(x)=\int_x^b\frac{P_R(e)}{B-e}\,de,\qquad
 F_s(x)=\sum_{g\mid s}\mu(g)K(x+[g]),\qquad
 f(a)=\frac{\mu(a)}{\varphi(a)}
 \mathbf1_{P^-(a)>y,\ (a,n)=1}.
```

$K'$ 一致 Lipschitz， $K''$ 有一致有界的上界和总变差。只需 $0\le x\le[A]$， $s\le E$，故所有自变量都在 $[0,b]$。先固定 $W$ 用[第 184 轮式 (4)](184-smooth-projection.md)，再将其倒数和换为积分，得到

```math
 M_R(z)=nl\sum_{a\le A}f(a)
 \sum_{\substack{s\le E\\P^+(s)\le y}}D_n(s)z(a,s) F_s([a])+O(nl^{-3}).
 \qquad (4)
```

确实，固定 $W$ 后模平均只增加区间限制，反演模数 $aj$ 的分解仍唯一。合计 $W$ 的倒数和有界。代入 (3) 后由 $[ag]\le e$ 得到积分下端，整数上 $agW\le U$ 与此等价。误差用第 185 轮的 $\sum|f(a)|\ll\lambda^3$ 和

```math
 \sum_s D_n(s)2^{\omega(s)}\ll C_y(\log y)^2\ll \sigma_n\log y,\qquad
 C_y=D_n(1)\asymp\sigma_n/\log y .
```

上式由各素数正幂的局部和 $1/(p-2)$ 得到， $p\mid n$ 时为零。因 $n$ 偶，无素数二的分母问题。

对任何指数区间 $I$，还有

```math
 \sum_{\substack{1 < a\le A\\{}[a]\in I}}|f(a)|
 \ll\lambda^3(|I|+1/l).
 \qquad (5)
```

在 $X < a\le2X$ 上，若非空则 $2X>y$。用平方自由性写 $\log a=\sum_{p\mid a}\log p$，拆出 $a=pm$。固定 $m$ 后 $\sum_{X/m < p\le2X/m}(\log p)/(p-1)\ll1$。余下的 $\sum_{m\le2X}|f(m)|\ll\log(2X)/\log y$ 由欧拉积得。除以 $\log X$，每段只花 $O(1/\log y)$。覆盖 $I$ 即得 (5)。必须把一单列。

## 取最小三枚做差分

设 $k\ge3$，用 $h_1 < h_2 < h_3$ 表示最小三枚不同素因子的指数。对其它 $k-3$ 枚展开后，每项在某个平移 $x+t$ 上作三重差分。前两重写成 $K''$ 在边长 $h_1,h_2$ 的矩形上的积分，第三重是相距 $h_3$ 的两值之差。对 $a=1$ 只用 $O(h_1h_2)$。对 $a>1$，将差的绝对值放大成相应区间内的变差测度。固定矩形中的一点及变差测度的一点，允许的 $[a]$ 在长 $h_3$ 的区间内。由 (5) 及 $h_3\ge(\log 2)/l$ 得

```math
 \sum_{a\le A}|f(a) F_s([a])|
 \ll 2^{k} (h_1h_2+\lambda^3 h_1h_2h_3).
 \qquad (6)
```

这里用的是第三次差分的**平均**，无需逐点三阶导数。

令 $Y=[y]=\lambda^{-3}$。对 $j=2,3$，合计第 $j$ 枚之后的因子，代价至多 $\prod_{p_j < p\le y,\ p>2}(1+2/(p-2))\ll(Y/h_j)^2$。在第 $j$ 枚之前的每枚带一个步长，用 $\sum_{2 < p < q}h_p/(p-2)\ll h_q$。因此

```math
 \frac1{C_y}\sum_{k\ge3}\ \sum_{\omega(s)=k}
 D_n(s)2^k h_1\cdots h_j
 \ll Y^2\sum_{2 < q\le y}\frac{h_q^{j-2}}{q-2}
 \ll\begin{cases}Y^2\lambda,&j=2,\\ Y^3,&j=3.\end{cases}
```

这里 $q$ 遍历素数， $s$ 始终光滑。乘回 $nl C_y\ll n\sigma_n\lambda^3$，由 (6) 得 (1) 第一行。

## 低阶仍用粗因子的符号

设 $S(x)=\sum_{a\le n^x} f(a)$。由[第 186 轮](186-rough-derivative.md)的卷积 $f=h\star(\mu/m)$、 $\sum|h(d)|\ll\log y$ 及 $\int_0^\infty |M(\exp u)| du<\infty$，有

```math
 \int_0^{[A]}|S(x)|\,dx\ll Y,\qquad
 |S([A])|+|S([A_0])|\ll\lambda^{-12}.
```

第二个估计用该轮式 (5) 后的端点证明。对 $k=1,2$，先差分最小一枚，由 $K'$ 的 Lipschitz 界， $|F_s|+|F_s'|\ll h_1$。分部求和后每个 $s$ 至多花 $O(Yh_1)$。一枚时 $\sum_s D_n(s)h_1\ll C_yY$，两枚时先求较小的一枚也有同一上界。由 (4) 得 (1) 第二行。

最后 $s=1$ 时 $F_1=K$。第 186 轮式 (4) 的证明只用 $K'$ 的 Lipschitz 界，得到 $-K'(0)=16P_R(0)$ 对应的主项。把 $A$ 换成 $A_0$ 时，差由上述端点估计在整个 $[A_0,A]$ 上的一致版本控制，分部求和只花 $O(\lambda^{-12})$。用 (3) 在零点换回 $H_R^0$，即得最后一行。

由 $\sigma_n\ll\lambda$，所有误差都是 $o(n)$。这证明了 (2)，没有估计实际长支的符号。下一步检查两枚处的逐格下界是否仍成立。这里的二阶差分同时含有截面变化和素数调和密度变化，静态带中的符号不能直接沿用。

## 核验范围

[MovingLayers.lean](../lean/MovingLayers.lean) 核验粗数商长度、移动面端点、差分换序、区间平移、有限加权比较与误差尺度。按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/MovingLayers.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化，完整冻结命题未证。
