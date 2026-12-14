# 高乘积区域中，两种符号都不能丢

**第 13 轮，2026-12-14。** 在[第 12 轮式 (2)](012-two-short-divisors.md)里，若 $pq>n$，每行至多有一组解。这里证明，在这一区域的任一固定开指数盒内，对几乎所有偶数，正行和负行各自的绝对贡献都至少是常数倍的 $n$。因此必须研究两者之差。

## 结论和量词

用 $B=\lfloor n^{1/3}\rfloor$， $U=\lfloor n^{1/16}\rfloor$， $C(a)=\sum_{d\mid a,\ d\le U}\mu(d)$。对素数 $p,q$ 置

```math
Z_{pq}(n)=\log p\log q\sum_{\substack{a,b>B\\pa+qb=n}}C(a)C(b).
```

取任意非空开矩形 $I\times J$ 包含在

```math
7/16<\beta<\alpha<2/3,\qquad\alpha+\beta>1
```

所给的区域内，坐标按 $(\alpha,\beta)=(\log_n p,\log_n q)$ 排列。存在只依赖于矩形的 $c>0$，对任意固定 $A>0$，除去 $[M,2M]$ 内至多 $O_A(M/\log^A M)$ 个偶数外，其余偶数同时满足

```math
\sum_{(\log_n p,\log_n q)\in I\times J}\max(0,\ \pm Z_{pq}(n))\ge c n .
\qquad (1)
```

因此不存在允许任意联合 $0,1$ 权的统一 $-o(n)$ 下界。只保留负行就能违反它。即使先逐行减去[第 12 轮式 (1)](012-two-short-divisors.md)中的主项再乘对数权，全部改动的绝对值之和也是 $o(n)$，见[第 5 轮](005-kernel-decay.md)。此处只讨论全圆行。对原题按素数对给积分加任意权时，[第 6 轮](006-large-denominators.md)的宽弧归约未必仍可使用。

## 两个没有重数损失的构造

取 $I,J$ 内部各一个正长度闭子区间。用 $N$ 作底，选取这两段内的素数 $p,q$，再选素数

```math
N^{0.037} < r\le N^{0.041},\qquad N^{0.045} < s\le N^{0.05}.
```

取 $b$ 为素数，负行用 $a=rst$，正行用 $a=t$，其中 $t$ 为素数。两侧都要求 $N < pa,qb\le 2N$。所得 $n=pa+qb$ 为偶数， $\log_n N=1+O(1/\log N)$，故充分大时仍在原矩形内。特别是 $p>q$， $pq>n$， $p>n^{1/2}$，原题两道门槛均已满足。

因上端点严格小于 $2/3$， $a,b>B$。还有 $t>N^{1-2/3-0.091}>N^{0.24}$，且 $r < s\le U < rs$， $U < t,b$。所以负行中 $a$ 的可见除数只有 $1,r,s$，给出 $C(a)=-1$。正行中 $C(a)=1$，两种情形都有 $C(b)=1$。固定 $n,p,q$ 后，由 $a < q$ 及其模 $q$ 的剩余类唯一确定 $a$，继而确定 $b$。三个因子的大小又确定了负行中的 $r,s,t$。这也排除了两种构造重叠。

[第 9 轮式 (7)](009-balanced-cutoff.md)给出每个固定正宽指数段内的素数倒数和 $\asymp1$，并给出 $(y,2y]$ 内至少常数倍的 $y/\log y$ 个素数。前者用两端的对数比较，后者用该段的加权和趋向 $\log 2$。固定 $p,q,r,s$ 后取 $y=N/(prs),N/q$，再对四个变量求和，负行至少有 $\gg N^2/\log^2 N$ 组。正行同理。乘对数权后总量已是 $\gg N^2$。为在同一批偶数上得到两种下界，还要控制这些构造在不同 $n$ 之间的分布。

## 三个素数和

记 $L=\log N$， $e(x)=\exp(2\pi i x)$，令 $\mathcal K$ 分别为上面的 $p,prs,q$ 的取值集，依次记为 $+,-,0$ 三组。每个 $prs$ 的分解唯一。定义

```math
S_{\mathcal K}(\theta)=
\sum_{k\in\mathcal K}\sum_{\substack{N < kt\le2N\\t\ {\rm prime}}}
(\log t)e(kt\theta),\qquad
\kappa_{\mathcal K}=\sum_{k\in\mathcal K}1/k\asymp1 .
```

在 $S_0$ 中 $t$ 表示右侧的 $b$。换成 $\log t\log b$ 与原权相差有界正倍数。对每个频率，来自 $t$ 的选择数有界，因为 $t>N^{0.24}$。故 $\int_0^1 |S_{\mathcal K}|^2\ll NL^2$。

取 $R=L^D$， $D$ 由 $A$ 决定。以下主弧只用于两个构造的计数。它们是圆周上 $\theta=c/d+u$， $(c,d)=1$， $d\le R$， $|u|\le R/N$ 的互不相交小区间。

对任何固定 $H>0$，主弧上一致有

```math
S_{\mathcal K}(c/d+u)=
\kappa_{\mathcal K}\frac{\mu(d)}{\varphi(d)}V(u)+O_{H,D}(NL^{-H}),
\qquad V(u)=\int_N^{2N}e(ux)\,dx .
\qquad (2)
```

具体地，对 $x\ge N^{0.24}$ 且 $x\le2N$，按模 $d$ 的乘法特征展开单位类上的 $e(ckt/d)$。所有 $k$ 的素因子都大于 $R$，主系数是 $\mu(d)/\varphi(d)$，其余系数模长至多一。主特征的素数对数和为 $x+O_J(xL^{-J})$，由第 9 轮式 (7) 分部求和，并去掉整除 $d$ 的素数即可。分部求和时可先将 $\sqrt x$ 以下平凡估计。

对非主特征 $\chi$，用[Huang 式 (1.1) 所引 Davenport 估计](https://arxiv.org/pdf/1412.2237#page=1)的线性情形。将 $\chi$ 作周期傅里叶展开，得 $\sum_{m\le y}\mu(m)\chi(m)\ll_J dy(\log y)^{-J}$。在素数幂和中展开狄利克雷卷积 $\Lambda=\mu\star\log$，在 $mt\le x$ 的和中， $m\le\sqrt x$ 时对 $\chi(t)\log t$ 用周期零和，代价 $O(d\sqrt x L)$。其余固定 $t\le\sqrt x$ 作两次莫比乌斯和，代价 $O_J(dxL^{2-J})$。去掉高次幂再花 $O(\sqrt x L^2)$。最后对 $e(ukt)$ 分部求和仅损失 $O(1+R)$，特征数至多 $R$。主积分换元 $x=kt$，求和 $1/k$，取充分大的 $J$ 即得 (2)。

## 其余频率的平方平均

主弧以外由 Dirichlet 逼近取 $(c,d)=1$， $R < d\le N/R$， $|\theta-c/d|\le1/d^2$。这里可用阶数 $\lfloor N/R\rfloor$ 的逼近，误差至多 $1/(d(\lfloor N/R\rfloor+1))$。按 $K < k\le2K$ 分块，记 $T=N/K$。两长度均大于 $N^{0.23}$。在 $k$ 上用柯西并把外层放宽到整数，展开内层模平方时 $t_1,t_2$ 限制 $k$ 在一个区间内。按差 $h=t_1-t_2$ 对这个区间用几何和，得到

```math
|S_{\mathcal K,K}|^2\ll
KL^2 T\left(K+\sum_{1\le h\le 2T}\min(K,\Vert h\theta\Vert^{-1})\right)
\ll N^2 L^3(1/T+1/K+1/d+d/N).
```

这里 $\Vert\cdot\Vert$ 表示到整数的距离。把 $h$ 分成长度不超过 $d/2$ 的段，同段内两点圆周距离至少 $1/(2d)$。每段代价 $O(K+d\log d)$，从而第二个界成立。合并各块，弧外上确界为 $O(N L^{5/2}/\sqrt R)$。由 Bessel 不等式和上文平方积分界， $S_\pm S_0$ 在弧外的傅里叶系数 $E_\pm(n)$ 满足

```math
\sum_n |E_\pm(n)|^2\ll N^3 L^7/R.
\qquad (3)
```

在主弧对 (2) 的乘积积分，选 $H>5D+10$，总弧长 $O(R^3/N)$。主项为

```math
\kappa_\pm\kappa_0
\sum_{d\le R}\frac{\mu(d)^2 c_d(n)}{\varphi(d)^2}
\int_{-R/N}^{R/N}V(u)^2 e(-nu)\,du .
```

由 $|V(u)|\ll N/(1+N|u|)$，积分延到全实线的代价为 $O(N/R)$，延长后由傅里叶反演等于两个区间的卷积 $W(n)=(N-|n-3N|)_+$。对级数亦可去掉截断。事实上，由 Ramanujan 和的约数展开，

```math
\sum_{1\le n\le4N}|c_d(n)|
\le\sum_{j\mid d}j\lfloor 4N/j\rfloor\le4N\tau(d),\qquad
\sum_{d>R}\frac{\tau(d)}{\varphi(d)^2}\ll R^{-1/2}.
```

后式只需标准约数界和 $d/\varphi(d)\le\tau(d)$。所以两种延长连同 (2) 的误差，绝对值在 $1\le n\le4N$ 上求和为 $O(N^2/\sqrt R)$。

最终主项为 $\kappa_\pm\kappa_0\mathfrak S(n)W(n)$。按[第 9 轮](009-balanced-cutoff.md)的欧拉乘积，偶数上的奇异级数一致大于一个正常数。在 $5N/2\le n\le7N/2$ 内两主项都 $\gg N$。取 $D>2A+20$，用 (3) 和延长误差的一次矩，任一计数低于主项一半的偶数至多 $O_A(NL^{-A})$ 个。最后以常数个这样的区间覆盖 $[M,2M]$，得到 (1)。

## 严格核验的范围

[BothSigns.lean](../lean/BothSigns.lean) 中 `B33.three_visible`、`B33.negative_truncation` 核验截断后的除数集和负号，`B33.exceptional_union` 核验合用二次矩和一次矩的有限不等式。唯一解与素数正号另见[第 2 轮](002-sparse-rows.md)。按[第 1 轮环境](001-signed-overlap.md)运行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/BothSigns.lean
```

公理仅为 `propext`、`Classical.choice`、`Quot.sound`。计数的解析推导尚未形式化。原题保留了全部行的确定权，这一结果没有给出其和的下界。
