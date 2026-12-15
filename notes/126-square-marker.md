# 非负标记权仍留下线性规模的负贡献

**第 126 轮，2026-12-16。** [第 125 轮](125-mixed-marker.md)允许两侧各减去一个短系数卷积。现在使两侧的差权都非正，再同时反号。这样两个标记都非负，但合计中仍有两个截断莫比乌斯和。本轮给出平方筛权的最小平均值，并证明在整个宽区间内，即使先按加数分拆合并，单独估负部仍不足以得到下界。

## 一对非负标记

取 $R=\lfloor n^{0.062475}\rfloor$，两侧各选一组实系数 $\lambda_d$， $d\le R$，满足 $\lambda_1=1$ 和第 125 轮的约数级上界。令

```math
A_\lambda(m)=\log m\left(\sum_{d\mid m,\ d\le R}\lambda_d\right)^2,\qquad
H_\lambda(m)=A_\lambda(m)-P(m).
```

平方展开，按 $[d,e]$ 即最小公倍数合并，短系数为 $\sum_{[d,e]=r}\lambda_d\lambda_e$，支在 $r\le R^2\le n^{0.12495}$ 且为约数级。所有标记都超过 $R$，故 $H_\lambda$ 在素数上为零，在合数上非负。用第 125 轮的推论，

```math
\langle P,P\rangle
=\langle H_\lambda,H_{\lambda'}\rangle+O_J(n\log^{-J}(2n)).
```

## 这个平方的平均值能压到多低

记 $G=\sum_{t\le R}\mu(t)^2/\varphi(t)$， $y_t=\sum_{d\le R,\ t\mid d}\lambda_d/d$。由最大公因子展开和莫比乌斯反演，

```math
\sum_{d,e\le R}\frac{\lambda_d\lambda_e}{[d,e]}
=\sum_{t\le R}\varphi(t)y_t^2,\qquad
\sum_{t\le R}\mu(t)y_t=1 .
```

柯西给最小值 $1/G$。取 $y_t=\mu(t)/(\varphi(t)G)$ 达到它，因为反演给出

```math
\lambda_d=d\sum_{k\le R/d}\mu(k)y_{dk}
=\frac{d\mu(d)}{\varphi(d)G}
\sum_{\substack{k\le R/d\\(k,d)=1}}\frac{\mu(k)^2}{\varphi(k)} .
```

于是 $|\lambda_d|\le d/\varphi(d)$。又 $G=\log R+O(1)$。事实上 $\mu^2/\varphi$ 是 $m\mapsto1/m$ 与乘法函数 $b$ 的卷积，其中 $b(p)=-b(p^2)=1/(p(p-1))$，更高次幂为零。欧拉乘积给 $\sum b(m)=1$ 和 $\sum |b(m)|\log(2m)<\infty$，按调和和展开即可。

取 $X=n^\alpha$， $0.507 < \alpha < 0.5785$ 固定。平方求和时数倍数的总误差为 $O(R^2 n^{o(1)})$。对上述最优系数，由[第 9 轮式 (7)](009-balanced-cutoff.md)和分部求和，

```math
\frac1X\sum_{X < m\le2X}H_\lambda(m)
=\frac{\alpha}{0.062475}-1+o(1)>7 .
```

具体地，平方和为 $X/G+O(R^2 n^{o(1)})$，用 $\log X$ 代替 $\log m$ 只花 $O(X/G)+o(X)$。素数权总和为 $X+o(X)$。这是该类平方的最小一阶主项，不是两个加数的相关估计。

## 固定一个分拆后没有别的标记能抵消

以下 $\Omega$ 是整个 $0.507 < \rho < \alpha,\ \alpha+\rho\le1.0855$。写 $C(u)=\sum_{d\mid u,\ d\le n^{1/16}}\mu(d)$，令

```math
B_n(x)=\sum_{\substack{p\mid x,\ q\mid n-x\\(p,q)\in\Omega}}
H_\lambda(p)H_{\lambda'}(q) C(x/p)C((n-x)/q).
```

于是 $\sum_{0 < x < n}B_n(x)=\langle H_\lambda,H_{\lambda'}\rangle$。任取 $A>0$，除去 $[M,2M]$ 中 $O_A(M/\log^A M)$ 个偶数外，其余偶数同时满足

```math
\boxed{\displaystyle
\sum_{0 < x < n}\max(0,\pm B_n(x))\gg n.}
```

例外集和下界常数都可独立于两组筛系数。甚至可以把 $H_\lambda,H_{\lambda'}$ 换成任意在下述两素数乘积上等于标记对数的权。

取 $N < x,y\le2N$， $n=x+y$。以 $N$ 为底，取下列开区间内的素数指数，

| 标记或因子 | 第一枚 | 第二枚 |
| --- | --- | --- |
| $p$ 的两枚素因子 | $(0.263,0.264)$ | $(0.2755,0.276)$ |
| $q$ 的两枚素因子 | $(0.261,0.262)$ | $(0.269,0.270)$ |
| 额外的 $r,s$ | $(0.045,0.046)$ | $(0.051,0.052)$ |

取 $t,b$ 为素数，正例 $x=pt$，负例 $x=prst$，两例都取 $y=qb$。由于 $\log_n N$ 一致趋于一，充分大时 $\log_n p\in(0.5383,0.5402)$， $\log_n q\in(0.5298,0.5322)$。这对标记在 $\Omega$ 内，且 $H_\lambda(p)=\log p$， $H_{\lambda'}(q)=\log q$。

每个可用标记指数都在 $(0.507,0.5785)$。正例左侧及两例右侧的余素数指数在 $(0.459,0.471)$，它单独太小，加任一标记素因子又太大。负例中 $t$ 指数大于 $0.361$，与任一标记素因子合并也太大。不带标记素因子时整份余积指数小于 $0.462$。不取 $t$ 时，单枚标记素因子加 $r,s$ 仍太小，而两枚标记素因子再加最小的 $r$ 已超过 $0.5785$。故每个分拆都只有这对标记。负例中 $r < s\le n^{1/16} < rs,t$，所以 $C(rst)=-1$，其余单素数余项的 $C$ 都是一。由此 $B_n(x)=\pm\log p\log q$。

## 从样本到几乎所有偶数

用[第 13 轮](013-both-signs.md)的三组素数和，把其中的三个外层集合改为上述 $p,prs,q$。各乘积按素因子指数区间唯一分解，各集合的倒数和都与一同阶。外层素因子均超过 $N^{0.045}$，故与对数幂以内的每个主弧分母互素。主弧只在末枚素数 $t$ 或 $b$ 上求和，它们都大于 $N^{0.35}$。故第 13 轮式 (2) 的主项及任意次对数节省不变。

在其余频率上，外层乘积及末枚素数的尺度都大于 $N^{0.35}$，每个加数有界重数，式 (3) 的平方平均仍适用。取分母截点 $(\log N)^D$， $D>2A+20$，用该轮延长误差的一次矩，得到 $5N/2\le n\le7N/2$ 内两种计数的加权主项均为奇异级数乘三角形权 $(N-|n-3N|)_+$ 和两个外层倒数和的乘积。除 $O_A(N/\log^A N)$ 个偶数外，两种计数都至少是主项的一半。权 $\log t\log b$ 与 $\log p\log q$ 相差有界正倍数，且各例内同一分拆只计一次。用常数个这样的区间覆盖 $[M,2M]$ 即可。

这个结果排除了仅靠选择平方筛系数把负部压到 $o(n)$。正负两部的差仍可能满足所需下界。

## 核验范围

[SquareMarker.lean](../lean/SquareMarker.lean) 核验有限平方不等式、最小公倍数上界、各长度分隔与平均值常数。可见除数的精确负号见 [BothSigns.lean](../lean/BothSigns.lean) 的 `B33.negative_truncation`。筛权反演、分拆分类及例外集估计仍为纸面推导。

按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SquareMarker.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化，完整下界尚未证明。
