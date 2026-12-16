# 按左商第一次命中去重

**第 279 轮，2026-12-16。** [上轮](278-parallel-windows.md)给出两个因子窗口。现在从一个普通约数取出合适的短因子，精确处理不同约数同时命中的情形。可先指定左商截断和的值，包含零值和粗数。

## 逐行删除定理

用 $B=\lfloor n^{1/3}\rfloor,\ U=\lfloor n^{1/16}\rfloor,\ L=\log(2n)$， $C(a)=\sum_{d\mid a,\ d\le U}\mu(d)$。取素数 $n^{7/16}< p\le n/(B+1)$， $n^{7/16}< q\le n^\sigma$。在上轮 (2) 的任一可用指数段 $[\ell,b]$ 内，选普通约数窗口

```math
W_i\subseteq[n^{\ell+\epsilon},n^b],
\qquad N_i(a)=\#\{d\mid a:d\in W_i\}
```

其中 $\epsilon>0$ 固定。可用不同的段，窗口共固定有限个，每个是任意区间，允许相交。定义

```math
R(a)=\left(C(a),\mathbf1_{P^-(a)>U},N_1(a),\ldots,N_k(a)\right).
```

用 $r$ 表示这个向量的取值， $r_0$ 为第一坐标。以下只取至少一个 $N_i>0$ 的向量，记作 $r\in\mathcal H$。固定 $A,K>0$，任意 $|\gamma_q|\le1$。逐个充分大的整数有纸面估计

```math
\boxed{\sum_p\sum_{r\in\mathcal H}(1+|r_0|)^K\max_I
\left|\sum_{q\in I}\gamma_q(\log p)(\log q)
\sum_{\substack{pa+qv=n\\ a,v>B,\ R(a)=r}} C(v)\right|
\ll_{A,K} nL^{-A}.}
\qquad (1)
```

例如 $\sigma=0.510$ 时可用指数窗 $[0.0202,0.06058]$ 和 $[0.0827,0.12308]$。把各个值乘回 $r_0$ 后，命中任一窗的全部左商都能删去。不要求左商含有小于等于 $U$ 的素因子。

## 同时保留右除数

记 $\delta_j(a)=\mathbf1_{(a,j)=(n,j)}/\varphi(j/(n,j))$。取 $|\lambda_{p,r}|\le1$ 与区间 $I_{p,r}$，定义

```math
E_{j,r}(J)=\sum_p\sum_{\substack{a>B,\ pa < n\\ R(a)=r}}
\lambda_{p,r}(\log p)
\sum_{q\in I_{p,r}\cap J}\gamma_q(\log q)
\left(\mathbf1_{qj\mid n-pa,\ n-pa>qB}-\frac{\delta_j(a)}q\right).
```

也有

```math
\sum_{r\in\mathcal H}(1+|r_0|)^K
\sum_{j\le U}\max_J|E_{j,r}(J)|\ll_{A,K} nL^{-A}.
\qquad (2)
```

若只取命中过第二段即较长窗口的向量，允许 $\lambda_{p,r},I_{p,r}$ 另依赖 $j$。这里即使第一段也命中，仍将较长窗口排在前面。

## 在选因子前处理平均

先将 (2) 中的 $\delta_j(a)$ 换回 $\mathbf1_{j\mid n-pa}$。[第 277 轮式 (2)](277-fibre-density.md)可直接用于 $u(a)=\mathbf1_{a>B,\ R(a)=r}$，因为固定 $l$ 时，加入一个不整除 $l$ 的素数 $t$，每个 $e\mid l$ 在每窗最多引起两次变化。其余两个坐标见该轮。该估计允许逐 $p,j$ 取绝对值，因而适用于两种选择。

具体地，先把各坐标的绝对值截到 $L^D$，向量总数仅是固定对数幂。向量越界强迫 $\tau(a)>L^D$，用该轮末节的约数矩处理。以下还可直接排除 $\tau(a)>L^D$ 的点。对于 (1)，先任取行相位和区间，实际项去掉 $v>B$，令 $h=n-pa$，右权改写为

```math
C(h)\sum_{q\in I}\gamma_q\log q
\left(\mathbf1_{q\mid h}-\frac1q\right)
+C(h)\sum_{q\in I}\frac{\gamma_q\log q}{q}.
```

取整截点误差至多 $n^{\sigma+1/3+o(1)}$，(2) 中实际项也一样。后一项按[第 275 轮式 (3)](275-sign-fibres.md)逐向量估计，适用于任意有界的商权，故在右商用完整莫比乌斯权时才可直接去掉。现在两式均只需估计中心化部分。

## 每个左商仅保留一个分解

令 $\lambda=\log L,\ y=n^{c\log\lambda/\lambda}$， $c>0$ 充分小。按第 275 轮删去 $a$ 中有大于 $y$ 的素数平方或其整个 $y$ 光滑部分 $s$ 超过 $n^\epsilon$ 的点。把该轮的光滑门槛改成 $\epsilon$ 后，幂次估计中的衰减为 $\exp(-\epsilon\lambda/(2c))$。先给定所需对数次数，再选 $c$。所有 $j$ 的实际和减项绝对权由 $\tau(h)$ 乘固定次对数及约数权控制，删项仍可任意省。

其余唯一写成

```math
a=s r_1\cdots r_m,\qquad r_1>\cdots>r_m>y
```

其中 $r_i$ 是素数，以下以 $r_i$ 表示素因子，与向量的首坐标 $r_0$ 区分。给定位集 $V\subseteq\lbrace 1,\ldots,m\rbrace$，记 $D_V=\prod_{i\in V}r_i$。所有普通约数唯一写成 $fD_V,\ f\mid s$。因此

```math
N_i(a)=\sum_V H_{i,V},\quad
H_{i,V}=\#\{f\mid s:fD_V\in W_i\},
\qquad
C(a)=\sum_V(-1)^{|V|} C_{U/D_V}(s).
\qquad (3)
```

按预先规定的窗口及位集顺序取首个 $H_{i,S}>0$ 的对，置 $t=D_S,\ k'=a/t$。由某个 $f\le n^\epsilon$ 满足 $fD_S\in W_i$，得 $n^\ell\le t\le n^b$。没有把 $f$ 当成另一个待选参数。即使同一个 $D_S$ 有许多命中的光滑倍数，仍只用一次。

## 如何把首次命中分给两个变量

固定 $m,i,S$。短端 $t$ 与长端 $k'$ 都要求大于 $y$ 的素数不重复，按各自的降序表填回 $S$ 与其补集。对来自不同端的相邻位置检验严格下降，至多 $m$ 次比较，保证合并次序和互素。长端保留 $s\le n^\epsilon$ 及 $\tau(a)=2^{|S|}\tau(k')\le L^D$。粗数条件可分到两端， $tk'>B$ 是一次比较。

对每个 $V$ 分出 $D_V=D_{V\cap S}D_{V\setminus S}$。第一因子只依赖 $t$，第二因子及 $s$ 只依赖 $k'$。固定长端，在短端变量 $x=D_{V\cap S}$ 上， $H_{i,V}$ 为至多 $\tau(s)$ 个区间指示的和，端点来自

```math
x\in\frac{W_i}{fD_{V\setminus S}},\qquad f\mid s.
```

指定该计数的值只需至多 $2\tau(s)+1$ 段。式 (3) 中的截断和同理，至多 $\tau(s)+1$ 段。枚举这些整数坐标，在坐标表上检查各总和、首个命中和其余限制。总坐标数 $O_k(2^m)$，每个只有 $O(L^D)$ 种值。所有区间按[第 47 轮](047-row-intervals.md)用几何和分离，单坐标总质量 $O(L^{D+1})$。因

```math
m\le\log n/\log y,\qquad
2^m=L^{o(1)},\qquad
\exp\left(O_{D,k}((2^m+m)\log L)\right)=n^{o(1)},
```

所有枚举和频率都能由上轮的固定幂次节省支付。无需将不同坐标当成独立约数。

最后分离 $q$ 的区间，合并长变量 $pk'$，同一整数的表示数至多其约数个数。对 (2) 取逐模相位，在较短窗口上按第 276 轮分开 $p,q$ 和 $j,q$ 两种比较。在较长窗口上连 $I_{p,j,r}$ 与 $J$ 的交集也可一次分离，长端允许同时依赖 $p,j$，故用上轮第二式。对 (1) 则用右除数系数 $\mu(j)$。恢复各个向量并取最大值得证。

两式只处理合格窗口内至少有一个约数的点。下一步检验窗口端点能否依赖两枚标记，以及两窗均未命中的左商保留哪些符号。原题逐偶数下界未证。

## 严格核验范围

[FirstDivisorHit.lean](../lean/FirstDivisorHit.lean) 中 `B33.first_pattern`、`B33.pattern_split`、`B33.pattern_window`、`B33.hit_total`、`B33.hit_bounds` 核验唯一首项、位集乘积分拆、剥去光滑部分的指数范围、计数合并及区间缩放。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/FirstDivisorHit.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计与原命题尚未形式化。
