# 平方根窄带的非负上界在四种符号下都达到同一指数

**第 271 轮，2026-12-16。** [上轮](270-reverse-scale.md)把可消去的整带扩大到 $\delta < \eta/(2-\eta)$。这次检验在[第 53 轮式 (6)](053-root-band.md)已经取绝对值并放宽移位条件后，能否通过进一步估计该式扩大范围。

## 要检验的量

仍取任意固定 $0 < \delta < 1$， $Z=\exp(3L^\delta)$， $V=UZ$， $\mathcal E$ 包含一和全部 $U < E\le V$ 的整数。令 $Q$ 走过与 $J$ 相交的倍比段 $(Q/2,Q]$ 的右端， $Q$ 为二的整数次幂。记 $x_Q=2n/Q$。对 $\epsilon,\nu\in\lbrace-1,1\rbrace$ 写 $C^\epsilon(a)=\max(\epsilon C_U(a),0)$，定义

```math
\mathcal B_{\epsilon,\nu}=
\sum_Q Q\sum_{E\in\mathcal E}\frac{C^\epsilon(E)}E
\sum_{g\mid(E,n)}g
\sum_{\substack{v\le x_Q\\g\mid v}} C^\nu(v).
```

这是第 53 轮式 (6) 去掉共同的 $(\log L)^6$ 后按符号拆成的四份。逐个充分大的整数有

```math
\boxed{\mathcal B_{\epsilon,\nu}=nL^{(2-\eta)\delta-\eta+o(1)}.}
\qquad (1)
```

上界已由上轮最后一节对非负量的估计给出。下界只用 $g=1$，并能要求 $(E,n)=1$、 $(v,nE)=1$。以下记 $\lambda=\log L$， $\beta=1/\log2$。

## 左侧的孤立跳点

先证两种符号都有

```math
\sum_{\substack{U < E\le V\\(E,n)=1}}\frac{C^\epsilon(E)}E
\ge L^{(1-\eta)\delta-o(1)}.
\qquad (2)
```

在[第 182 轮](182-isolated-cut.md)的孤立除数构造中，改取 $K=\lambda^4$、 $\log y=L^\delta/\lambda^3$，令 $k$ 为 $K2^k\le\log y$ 下最大的整数。于是 $k=\beta\delta\lambda+O(\log\lambda)$。照该轮式 (2) 取得平方自由乘积 $s$ 的集合 $\mathcal S$，每个 $s$ 有 $k$ 枚素因子，均在 $(e^K,y]$ 且不整除 $n$。有

```math
\log s\le k\log y=o(L^\delta),\qquad
\sum_{s\in\mathcal S}1/s\gg\frac{(k(\log2+O(1/K)))^k}{k!\,k}.
```

确实对每个对数格，[第 9 轮式 (7)](009-balanced-cutoff.md)仍给素数倒数和 $\log2+O(1/K)$。循环移位的合格概率 $\gg1/k$，排除重复和近邻的损失仍为 $O(k^2e^{-K}+k/K)=o(1/k)$。每个入选 $s$ 至少一半约数的对数与所有其他约数的对数相距超过二。斯特林公式给出

```math
2^k\sum_{s\in\mathcal S}1/s\ge L^{(2-\eta)\delta-o(1)}.
\qquad (3)
```

围绕每个这样的 $d>1$，对 $\log(E/U)$ 取 $\log d$ 左右各长 $1/2$ 的开区间。在两段上，严格截断的 $\sum_{h\mid s,\ h < E/U}\mu(h)$ 分别恒定，两值相差 $\mu(d)$。故每对至少有一段取非零整数。保留一段，各段互不相交，且都在 $(0,\log Z)$ 内。现在要使每段都能选到给定符号的 $E$。

## 用粗因子的奇偶性选择符号

取 $z=n^{1/\lambda^2}$。让 $b$ 遍历 $(Z,z]$ 中不整除 $n$ 的 $j$ 枚不同素数的乘积。记这些可选素数的倒数和为 $H$，则

```math
H=(1-\delta)\lambda+O(\log\lambda).
```

可以指定 $j$ 的奇偶性，并取 $j=H+O(1)$。两种情形都有

```math
\sum_b 1/b\ge (1-o(1))H^j/j!\ge L^{1-\delta-o(1)},\qquad
b\le n^{o(1)}.
```

第一步对有序抽取排除重复。按倒数权独立抽取时，碰撞概率至多 $j^2/(ZH)$。第二步仍由斯特林公式。

令 $E=sbP$， $P$ 为不整除 $n$ 的素数。对每个保留的区间及每个 $s,b$，要求 $\log(E/U)$ 落入该区间。这把 $\log P$ 限于长度 $1/2$ 的开区间，且 $P=n^{1/16+o(1)}>z$。由第 9 轮式 (7)，满足条件的 $P$ 的倒数和 $\gg1/L$，去掉 $n$ 的素因子不影响下界。全部 $E$ 平方自由，补除数给出

```math
C_U(E)=-(-1)^{k+j+1}\sum_{\substack{h\mid s\\ h < E/U}}\mu(h).
```

因为 $E/U\le Z$，其余因子均不能进入短和。对每段选 $j$ 的奇偶性使 $C^\epsilon(E)\ge1$。素数范围唯一确定 $s,b,P$，而 $E$ 又唯一确定所在段。因而可对 $\gg 2^k$ 个区间合计。由 (3) 乘上 $L^{1-\delta-o(1)}/L$ 即得 (2)。

## 右商的两种符号

对每个 $Q,E$，令 $x=x_Q=n^{1/2+o(1)}$。有

```math
\sum_{\substack{x/8 < v\le x/4\\(v,nE)=1}} C^\nu(v)
\ge x L^{-\eta-o(1)}.
\qquad (4)
```

这次直接用第 182 轮式 (1)，采用该轮原来的 $y=n^{1/\lambda^3}$。在所有素数选择中排除 $nE$ 的素因子。该结论仍然一致，因为 $\log(nE)=O(L)$，小素数格的倒数损失至多 $O(Le^{-K})$，大素数 $W>n^{0.057525}$ 的倒数损失至多 $O(Ln^{-0.057525})$，乘 $2^k$ 后仍可忽略。故对两种符号 $\sigma$ 都有

```math
\sum_s\frac1s
\sum_{\substack{n^{0.057525} < W\le U\\W\ {\rm prime},\ (W,nE)=1}}
\frac{\max(\sigma C_{U/W}(s),0)}{W}
\ge L^{1-\eta-o(1)}.
```

取 $v=sWP'$， $P'$ 是不整除 $nE$ 的素数，处于 $(x/(8sW),x/(4sW)]$。这里 $s=n^{o(1)}$，故 $P'>U$ 且可选数 $\gg x/(sWL)$。因 $1 < s < U$，有

```math
C_U(v)=C_U(s)-C_{U/W}(s)=-C_{U/W}(s).
```

各因子仍按范围唯一恢复。取 $\sigma=-\nu$ 并合计，即得 (4)。

将 (4) 代回 $g=1$，再用 (2)。每段 $Qx_Q=2n$，而段数为 $L^{\delta+o(1)}$。这就证明了 (1)。

## 结论的边界

当 $\delta>\eta/(2-\eta)$，即使只保留任意一种符号搭配，式 (1) 也超过线性尺度。故若要扩大整带，不能仅对这个非负和再作上界。临界点的低阶因子仍未确定。

构造中没有找使 $E\mid n-qv$ 的素数 $q$，也未要求 $(n-qv)/E$ 的素因子都大。这些点只说明筛后放宽的代价。下一步回到筛之前，检查固定 $E,v$ 的两条一次式能否保留带符号的列和，或用另一种分解减少进入该筛的点。原冻结命题的下界仍未证明。

## 严格核验范围

[BandObstruction.lean](../lean/BandObstruction.lean) 中 `B33.parity_choice`、`B33.jump_abs`、`B33.separated_window`、`B33.final_prime_injective`、`B33.cost_of_signs`、`B33.absolute_limit` 核验奇偶选符号、跳点非零、窗口分离、末端素数唯一性及两项指数计算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/BandObstruction.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。完整的解析论证和原命题尚未形式化。
