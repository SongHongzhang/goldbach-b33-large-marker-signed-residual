# 左商按值分层后的公因子密度

**第 277 轮，2026-12-16。** [上轮](276-right-moduli.md)在减项里留下了 $j\mid n-pa$。利用长于 $U^4$ 的商区间，可以把它换成显式密度，保留一般的左行权。

## 结论

沿用上轮的 $L,B,U,\mathcal A_r,p,q$ 及权。设 $d=(n,j),\ m=j/d$，写

```math
\delta_j(a)=\frac{\mathbf1_{(a,j)=d}}{\varphi(m)} .
```

定义

```math
E_{j,r}(J)=
\sum_p\sum_{\substack{a\in\mathcal A_r\\pa < n}}
\lambda_{p,r}\log p
\sum_{q\in I_{p,r}\cap J}\gamma_q\log q
\left(\mathbf1_{qj\mid n-pa,\ n-pa>qB}-\frac{\delta_j(a)}q\right).
```

任取固定 $A,K>0$，对每个充分大的整数有纸面估计

```math
\boxed{\sum_{r\ne0}(1+|r|)^K
\sum_{j\le U}\max_J |E_{j,r}(J)|\ll_{A,K} nL^{-A}.}
\qquad (1)
```

这给出了右商含指定约数的同时估计。若 $d=1$，只在 $(a,j)=1$ 上有主项。若 $j\mid n$，原同余本身就是 $j\mid a$，没有更换密度的误差。

## 单看平均项时的强度

设 $|u(a)|\le1$，支于 $B < a\le n$。假设对每个 $l\le n$，在不整除 $l$ 的素数 $t$ 上， $u(lt)$ 可按至多 $L^C\tau(l)^C$ 个区间分成常数，其中 $C$ 固定。取任意固定 $G$。有

```math
\sum_{j\le U}\sum_p\max_H
\left|\sum_{\substack{a\in H\\pa < n}} u(a)
\left(\mathbf1_{j\mid n-pa}-\delta_j(a)\right)\right|
\ll_{C,G} nL^{-G}.
\qquad (2)
```

这里 $H$ 为区间，可以随 $p,j$ 改变。取 $u=\mathbf1_{\mathcal A_r}$ 即满足假设，因为对于素数 $t\nmid l$，

```math
C_U(lt)=C_U(l)-C_{U/t}(l)
```

只在 $t$ 跨过 $U/e,\ e\mid l$ 时改变，另外检验 $lt>B$ 和最小素因子只增加常数个端点。这个论证也允许指定普通约数在固定有限组窗口中的命中次数，每个 $e\mid l$ 在每个窗口只增两个端点。

切 $P < p\le2P$，记 $M=n/P$。因 $p>U$，原同余强迫 $d\mid a$。写 $a=db,\ z=n/d$，则 $(z,m)=1$，条件变为 $pb\equiv z\bmod m$。特征展开的主特征恰给 $\delta_j(a)$，即使 $m,d$ 不互素也成立。对非主特征按[第 253 轮](253-conductor-reassembly.md)分出本原导子 $f>1$，写 $m=fh$。本原特征在 $b$ 上还须附加 $(b,h)=1$，这个条件与 $f$ 无关。

## 大导子只在商上用一次平方平均

设 $f>L^D$，固定 $d,h$，并取 $F < f\le2F$，首段从 $L^D$ 起。按[第 47 轮](047-row-intervals.md)从 $b$ 上分离 $db\in H,\ pdb < n$，端点可依赖 $p,j$，提出统一的几何和包络后只花 $O(L)$。每个频率下记 $X=M/d$，

```math
A_\chi=\sum_{b\le X} u(db)\mathbf1_{(b,h)=1}\xi_b\chi(b),
\qquad |\xi_b|\le1 .
```

相位 $\xi_b$ 不依赖模数或 $p$。先固定 $f$，只取导子恰好为 $f$ 的特征。把 $p$ 放宽为区间内所有整数，用柯西和模 $f$ 的完整周期正交性，得

```math
\sum_p\left|\sum_{\chi\bmod f}^{*}
\chi(p)\overline{\chi(z)} A_\chi\right|
\ll P\left(\sum_{\chi\bmod f}^{*}|A_\chi|^2\right)^{1/2}.
```

确实每个剩余类最多有 $1+P/f$ 个整数，完整周期的平方和为 $\varphi(f)\sum^*|A_\chi|^2$。区间分离后依赖 $p,j$ 的有界乘子在特征和外。

对全部导子至多 $U$ 的本原特征有

```math
\sum_{f\le U}\sum_{\chi\bmod f}^{*}|A_\chi|^2
\ll (X+U^4)X\ll X^2 .
\qquad (3)
```

直接看这些特征在 $1\le b\le X$ 上的 Gram 矩阵。不同本原特征在两模数的最小公倍数上诱导不同特征，乘积取一侧共轭后的完整周期和为零。故每个非对角元模长至多 $U^2$，行内至多 $U^2$ 项，对角至多 $X$。以绝对行和界二次型再用对偶即得。这里 $X\ge n^{1/3-1/16}=n^{1/4+1/48}$。

按 $1/\varphi(fh)\ll L/(Fh)$ 及柯西合计 $f$，计入分离代价，得到

```math
\ll \frac{P L^2}{h\sqrt F}X
=\frac{nL^2}{dh\sqrt F}.
```

按 $d\mid n,\ h\le U$ 的调和和以及全部倍比段合计后，取 $D$ 足够大即可。外面逐 $p$ 的绝对值只损失了半个导子指数。

## 小导子从商中提出最大素因子

取 $1 < f\le L^D$，保留原区间。令 $\lambda=\log L,\ y=n^{c\log\lambda/\lambda}$，其中 $c>0$ 充分小。对每个 $d$， $B/d < b\le X$ 中全部素因子至多 $y$ 的数至多 $O_E(XL^{-E})$。这是[第 275 轮](275-sign-fibres.md)的大光滑部分估计，用 $B/d\gg n^{13/48}$ 作门槛。这里 $E$ 可在 $D,G$ 之后指定。

余下唯一写 $b=kt$， $t=P^+(b)>y$。固定 $p,k,d,h$ 与本原特征。先舍 $t\mid dkh$，每个 $k\le X/y$ 仅有 $O(L)$ 个例外。若 $(k,h)>1$ 则整组无贡献。其余 $t$ 满足 $t\ge P^+(k)$、原区间和 $t\le X/k$，约定 $P^+(1)=1$。权 $u(dkt)$ 至多分成 $L^C\tau(dk)^C$ 段。补成整段素数求和时，被舍的素数至多再付上述代价。

按[第 13 轮式 (2) 的非主特征估计](013-both-signs.md)，每段的素数特征和至多 $O_{D,E}((X/k)L^{-E})$。该处展开冯·曼戈尔特函数所得的对数节省以实际端点为底。这里端点至少 $y$，且 $\log y\ge L^{1/2}$，可先加倍所需次数再分部求和。合计 $k$ 只需

```math
\sum_{k\le X/y}\frac{\tau(dk)^C}k
\ll \tau(d)^C L^{O_C(1)} .
```

每个 $d,h$ 至多 $L^{2D}$ 个小导子特征，分母仍给 $O(L/h)$，而 $\sum_{d\mid n}\tau(d)^C/d$ 仅花固定次对数。故取足够大的 $E$ 得 (2)。

## 恢复右标记

由 $q>U$，上轮实际计数的两条整除条件等价于 $qj\mid n-pa$。平均项的右标记调和和逐 $p,j,r$ 有界于 $O(L^2)$。先限 $|r|\le L^T$，逐值使用 (2) 即可。尾部用 $\tau(a)\ge |r|$，同余项合计只花 $\tau(n-pa)$，密度项有

```math
\sum_{j\le U}\delta_j(a)\le \tau(a)\sum_{m\le U}1/\varphi(m)
\ll \tau(a)L^2 .
```

按 $pa$ 合并后用固定阶约数矩，先取 $T$ 足够大，再选 (2) 的 $G$。与上轮式 (1) 合并得 (1)。

(2) 本身允许零值层。(1) 的中心化部分仍要求左商含小素因子且截断和非零。下一步将分段谱估计用于更长的短因子，检查在 $q>n^{0.507}$ 时能覆盖哪些左商。原题下界未证。

## 严格核验范围

[FibreDensity.lean](../lean/FibreDensity.lean) 中 `B33.density_units`、`B33.density_congr`、`B33.gram_row`、`B33.gram_room`、`B33.conductor_gain` 核验公因子化简、同余缩放、对称非负矩阵的行和界、长度余量与导子求和。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/FibreDensity.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计与原命题尚未形式化。
