# 极小素因子迫使两个截点之一附近有除数

**第 255 轮，2026-12-16。** 用[第 249 轮](249-short-interpolation.md)的 $H_{-1},U,D,L$。先证明不含任何素因子个数限制的必要条件。若素数 $x\le U$ 整除 $m$ 且 $H_{-1}(m)\ne0$，则

```math
\boxed{\text{存在 }v\mid m,\qquad U/x < v\le U\quad\text{或}\quad D/x < v\le D.}
\qquad (1)
```

第一段还可要求 $v$ 平方自由。两段都能要求 $xv\mid m$。

## 精确到整数截点

对 $x\mid a$，用[第 124 轮](124-divisor-pair.md)的配对

```math
C_t(a)=\sum_{\substack{d\mid a,\ x\nmid d\\d\le t < xd}}\mu(d).
```

每个非零项有 $xd\mid a$，即使 $x^2\mid a$ 也成立。素数标记 $q>U$，故 $x\mid m/q$。若标记项非零，在 $a=m/q,t=U$ 处应用此式得到第一段。

交换反演权的两个求和，

```math
V(m)=\sum_{\substack{b\mid m\\ b\le D}}T(m,b) C_{D/b}(m/b).
```

若 $x\mid b$，低标记要求 $b$ 为超过 $U$ 的素数，必不成立。此时 $T(m,b)\ne0$ 必有 $C_U(b)\ne0$，也得到第一段。若 $x\nmid b$，则 $x\mid m/b$。对第二因子配对后，非零项必有 $d\le\lfloor D/b\rfloor < xd$，故 $v=bd$ 在第二段内，且 $xv\mid m$。这证明 (1)。

## 两个窗口用不同估计

设 $h\ge1$ 且 $h=o(\log L)$， $1/8\le\kappa < 1/7$，固定 $0 < \xi < \eta/2$，其中 $\eta=1-z+z\log z$， $z=1/\log 2$， $\eta/2=0.0430356\ldots$。记 $Y=\exp(L^\xi)$。仍用第 249 轮的 $0 < \delta < 0.0075$ 决定 $R_0$。

在 $X=X(m)\le n^\kappa,\ \omega(X)\le h$ 的范围内，以下两类点可一起从两侧删去，反射只改变 $o(n)$。这里 $\omega$ 计不同素因子， $X$ 是不超过 $U$ 的素因子部分，计重数。

* 有素因子不超过 $Y$。
* 有除数落在 $[R_0,n/D]$。

先说明对数指数的改进。[第 54 轮式 (5)](054-rough-support.md)的一阶矩把[第 252 轮](252-sparse-windows.md)和[第 254 轮](254-sparse-parts.md)中标记一侧的 $0.015$ 换为 $\eta/2$。确实对 $g\le n^{0.01}$ 的指定倍数，提出 $g$ 与辅助因子 $k\le n^{0.01}$ 后，长度仍至少 $n^{1/3-0.02}$，截点至少 $n^{0.04}$。较大 $k$ 仍用第 53 轮的幂次尾界。因此这两篇的区间数与调和质量参数均可放宽到严格小于 $\eta/2$。自反射与交叉项的其余指数仍严格为负。

先删除 $m\le n/L^K$，由固定阶约数矩取 $K$ 充分大。对第二段及近根区间，把除数写作 $ev$，其中 $e\mid X$， $v\mid m/X$。因 $X\le n^\kappa$，两个粗因子 $v,m/(Xv)$ 均大于一。每个 $e$ 只需覆盖

```math
(D/(Ye),D/e]\ \cup\ [R_0/e,n/(De)] .
```

倍比段数 $O(L^\xi+L^\delta+\log L)$，由第 252 轮控制。这里用的全族对除数封闭，满足该轮式 (1)。

第一段的除数 $d$ 完全落在 $X$ 内，无法直接当作粗因子。取 $\mathcal E$ 为全族中有平方自由除数 $U/Y < d\le U$ 的那些 $X$。有

```math
\sum_{X\in\mathcal E}\frac{\tau(X)^j}X\le L^{-1+\xi+o(1)}
\qquad (j\ge1\text{ 固定}).
```

确实 $d>n^{1/17}$，取其最大素因子 $p$，则 $p\ge n^{1/(17h)}$。写 $d=ap,\ X=apc$。固定 $a$，按倍比段及切比雪夫上界，

```math
\sum_{\substack{U/(Ya) < p\le U/a\\p\ge n^{1/(17h)}}}\frac1p
\ll h(1+\log Y)/L .
```

此处 $p$ 遍历素数。用 $\tau(X)\le2\tau(a)\tau(c)$，再对 $a,c$ 分别按全族求和，各费 $L^{o(1)}$，即得所需估计。这里无需再遍历 $x$。

选 $\max(\xi,\delta)<\gamma<\eta/2$。第 254 轮允许同时删除上述两种命中。严格说，若只删列出的两类点而保留其他命中点，只需在[第 253 轮](253-conductor-reassembly.md)的行权上取这两类的并集指示。极小素因子条件由行指标决定，近根命中仍只有约数次跳变。绝对反射的上界不变。故删后余权的自反射仍等于 $\Re F(n)+o(n)$。

尚有两个限制。全族的大小受三重筛取整误差约束，而素因子个数受调和矩约束。下一步直接对 (1) 的两个除数区间筛选，在筛中准许少数素数整除乘积，检验能否完全去掉 $X$ 的大小上限。

## 严格核验范围

[PairedEdges.lean](../lean/PairedEdges.lean) 中 `B33.edge_vanish`、`B33.cofactor_edge`、`B33.paired_edges`、`B33.prime_edge` 核验配对后截断和消失、商的整数截点、反演与标记单项消失。按[第 1 轮环境](001-signed-overlap.md)先编译[配对引理](../lean/DivisorPair.lean)，再核验本篇。

```powershell
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -R lean -o lean/DivisorPair.olean lean/DivisorPair.lean
Set-Item -Path Env:LEAN_PATH -Value ((Resolve-Path lean).Path + [IO.Path]::PathSeparator + [Environment]::GetEnvironmentVariable('LEAN_PATH'))
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -R lean lean/PairedEdges.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计与原命题尚未形式化。
