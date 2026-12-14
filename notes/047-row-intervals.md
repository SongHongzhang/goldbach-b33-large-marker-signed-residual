# 固定较大标记，在短区间内配对正负贡献

**第 47 轮，2026-12-14。** [第 45 轮](045-high-rows.md)的示例矩形中，每对素数至多给出一组解，两种符号各自都超过线性量级。现在把较大的素数固定，把较小的素数放在一个区间内，先作带符号的和，再对较大素数取绝对值求和。利用[上轮](046-second-spectrum.md)的双线性估计，可以证明这时有任意次对数节省。区间可随较大素数变化。

## 区间的选择

令 $X=n^{7/16}$， $L=\log(2n)$， $U=\lfloor n^{1/16}\rfloor$， $B=\lfloor n^{1/3}\rfloor$， $C(u)=\sum_{d\mid u,\ d\le U}\mu(d)$。对素数 $p>q>X$ 记

```math
Z_{pq}=(\log p)(\log q)
\sum_{\substack{pu+qv=n\\u,v>B}}C(u)C(v).
```

将 $\alpha=\log_n p,\ \rho=\log_n q$ 落在以下范围的对记为 $\mathcal D$，

```math
\rho\le0.468,\qquad
2.5\alpha+\rho\le1.9355,\qquad
\alpha+2.75\rho\le1.84275 .
```

对每个固定 $A>0$，逐个充分大的整数有纸面估计

```math
\sum_p \max_{I}
\left|\sum_{\substack{q\in I\\(p,q)\in\mathcal D}} Z_{pq}\right|
\ll_A nL^{-A}.
\qquad (1)
```

内层取任意实区间。对固定的 $p$，区域本身也给出一个区间限制。只需对每个 $p$ 任取一个合格区间 $I_p$，乘任意 $|\lambda_p|\le1$ 并求和。最后取达到最大值的区间及相位即可。区间可以先与连续变量中各不等式给出的范围相交。

## 两类左除数

展开 $C(u)$。在 $d\ge n^{0.0005}$ 时用第 46 轮式 (1)，其中 $u=dk,\ t=d,\ m=pk$。说明两个可变截点怎样处理。

* 第 46 轮的右素数权可将 $\log q$ 换成任意 $|\gamma_q|\le L$。在短段的式 (3) 已如此保留，在长段的第 27 轮平方估计中只要求它不随右除数改变，加回的平均也只使用调和和上界。
* 对 $q\in I_p$，以 $e(y)=\exp(2\pi i y)$ 作分离，将 $e(q\xi)$ 放在右边，左边取 $\sum_{r\in I_p\cap\mathbb N}e(-r\xi)$，在 $0\le\xi\le1$ 上积分。后者用 $\min(n+1,1/(2\Vert\xi\Vert))$ 归一化，积分损失 $O(L)$。对 $dk>B$ 如法分离，在 $k$ 端保留相位。每个 $m$ 的 $pk$ 表示至多 $\tau(m)$ 个。

所以大除数部分符合 (1)。余下 $d < n^{0.0005}$，记 $x=pd$。这里 $x$ 唯一确定 $p,d$，因为两个不同的大素数不可能分别整除对方的小余因子。左商截点只影响 $pu\le pB$。由 $\alpha < 0.6$，去掉它只花幂次误差，右商截点同理。

## 逐块选择 Vaughan 截点

沿用[第 26 轮](026-shift-divisor.md)对 $xk+qjl=n$ 的计数和比较项， $j$ 是右除数。取平滑参数 $\eta=10^{-6}$，删去 $(x,n)>n^\eta$，把素数和扩成 $\Lambda(q)$，端点、大公因子及高次幂均为幂次误差。保留每个 $x$ 各自的 $q$ 区间。零频为

```math
\mathbf1_{g\mid n}\frac{ng}{xqj}\int\psi,\qquad g=(x,qj).
```

将 $x,q,j$ 分到尺度为 $P,Q,J$ 的倍比块，指数记为 $a,\rho_0,j_0$。只计与原连续支集相交的块。上端若超过 $n^{0.468}$ 则先截到该点。由 $x/p < n^{0.0005}$，给倍比误差留出固定余量后有

```math
7/16\le\rho_0\le0.468,\quad j_0\le1/16,\quad
2.5a+\rho_0\le1.9369,\quad a+2.75\rho_0\le1.8434.
\qquad (2)
```

特别地 $a\le0.6$。对这一块选

```math
b=\max(0.01,a+\rho_0-1+0.0002),\qquad Z=n^b.
```

在计数和零频中同时使用[第 16 轮的 Vaughan 恒等式](016-split-marker.md)。由 $b\le0.069$ 和 $4b < 7/16$， $q=f r,\ f\le Z^2$ 的项中，若 $f>Z$，则两因子均大于 $Z$。因此只须区分两类。

**第一类。** $f\le Z$， $r$ 是带常数权或对数权的自由整数。固定 $x,f,j$ 及公因子分配后， $fr\in I_p$ 仍是一个区间。直接保留区间，在这里不作几何和分离。第 26 轮第一类的两项归一化指数至多

```math
1.5a+b+j_0-1\le-0.0004,\qquad
\rho_0+j_0-1\le-0.4695 .
```

前者由 (2) 按 $b$ 的两个取值直接计算。

**第二类。** $q=uv$， $u\ge v>Z$。先对计数减零频的整个差分离 $q\in I_p$。右侧 $e(uv\xi)$ 可并入 $u,v$ 联合权。这里的求和上界只需该权受约数幂控制，完成求和的是左侧变量，不对这个相位求导。分离后仍保留当前的倍比块。

记 $u,v$ 的长度指数为 $u_0,v_0$，忽略 $O(1/L)$。若 $u_0+j_0\le1-a-0.0002$，取外因子 $uj$ 和内因子 $v$，否则取 $u$ 和 $vj$。外因子指数 $w$ 满足

```math
\rho_0/2+j_0\le w\le1-a-0.0002 .
```

第一种取法直接成立。第二种取法的上界来自 $u_0\le\rho_0-b$，下界来自 $u_0>1-a-0.0002-j_0$ 及 $a\le0.6$。取 $h=a+\rho_0+j_0-1$，第 26 轮第二类的三个归一化平方指数满足

```math
\begin{aligned}
a+w-1&\le-0.0002,\\ 2h-w&\le2a+1.5\rho_0+j_0-2\le-0.0355,\\ 2h+\rho_0+j_0-w/2-a
&\le a+2.75\rho_0+2.5j_0-2\le-0.00035 .
\end{aligned}
```

如该轮所示，各项中的公因子乘数都不超过一。这些余量足够吸收 $6\eta$。两类均估计实际计数减比较项的偏差。

重新合并 $\Lambda$ 并删去比较项的高次幂后，若 $q\mid x$，则 $g\mid n$ 将迫使 $(x,n)\ge q$，已被排除。因此对每个 $x,q$ 仍可用完整的

```math
\sum_{s\mid(x,n)}\mu(s)
\sum_{\substack{v\le U/s\\(v,x)=1}}\frac{\mu(v)}v .
```

在合并全部右除数段后再用这个等式。 $I_p$ 不随右除数改变， $s\le n^\eta$，故受限莫比乌斯和给出任意次对数节省。按 $x,q$ 调和求和并利用约数矩即证 (1)。

## 正负贡献可在多短的区间内相遇

取 $n^{0.54}\le p\le n^{0.55}$ 和 $n^{0.462}\le q\le n^{0.468}$。整个矩形在 $\mathcal D$ 内且 $pq>n$。给定任意固定 $D>0$，将 $q$ 区间按比值 $1+L^{-D}$ 分为 $O_D(L^{D+1})$ 段 $J$，记

```math
M^\pm_{p,J}=\sum_{q\in J}\max(0,\pm Z_{pq}).
```

由 (1)，对任意固定 $A>0$，

```math
\sum_{p,J}|M^+_{p,J}-M^-_{p,J}|\ll_{A,D}nL^{-A}.
```

而由第 45 轮，两侧分别合计都 $\gg n L^{0.012}$。所以

```math
\sum_{p,J}\min(M^+_{p,J},M^-_{p,J})\gg nL^{0.012}.
\qquad (3)
```

这表示在相同的 $p$ 和比例相差至多 $1+L^{-D}$ 的 $q$ 内，两种符号可以配对的权重总量。它不要求每个小区间都有正负两种解，也不要求同一对素数出现两次。

## 对原题还剩哪些对

由[第 44 轮式 (2)](044-mixed-diagonal.md)，先保留 $pq>n/L^{51}$，再用 (1) 去掉 $\mathcal D$。当 $q\le n^{0.468}$ 时，未删的对满足

```math
\alpha>\min\big((1.9355-\rho)/2.5,\ 1.84275-2.75\rho\big).
```

因而 $\alpha>0.55575$ 且 $\alpha+\rho>1.02375$。对固定 $p$，这些限制在 $q$ 上仍是一个区间。用上轮式 (2) 及同一几何和分离，可把这一部分的左商换为 $n^{0.093}$ 粗数，至多含四个素因子，因为 $1-0.55575 < 5(0.093)$。右商仍保留 $C(v)$。当 $q>n^{0.468}$ 时，两侧仍都带符号。两块合计的逐点单边下界尚未解决。

## 严格核验范围

[RowIntervals.lean](../lean/RowIntervals.lean) 的 `B33.choose_vaughan` 和 `B33.row_grouping` 核验截点和分组的指数，`B33.above_product_example` 核验示例矩形的位置，`B33.matched_mass` 核验 (3) 所用的配对不等式。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RowIntervals.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计仍属纸面推导。
