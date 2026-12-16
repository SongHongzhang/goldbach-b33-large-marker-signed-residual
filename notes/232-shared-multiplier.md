# 让差分和平移共用同一个乘子

**第 232 轮，2026-12-16。** 把[上一轮](231-smooth-conductor.md)的多次差分与[第 229 轮](229-conductor-layers.md)的完全矩放在同一次估计中。关键是先让所有差分步长含有同一乘子，差分完成后才对这个乘子取平均。以下结论为纸面推导。

## 只限制重数至少三的素数

固定 $0 < c < 6/7,\ \rho>0$， $\lambda=13/48$。对[第 94 轮](094-odd-projection.md)的原权奇能量，可将下列导子以固定幂次节省删去。

```math
 \boxed{\displaystyle f\le n^c,\qquad
 p^3\mid f\ \Longrightarrow\ p\le n^{\lambda-\rho}
 \quad\text{对每个素数 }p.}
 \qquad (1)
```

此集合对取约数封闭，故可用于[第 95 轮](095-frequency-layers.md)的共同网格。可以先把 $\rho$ 减小至多为 $1/100$。在 $f\le n^c$ 内只剩

```math
 f=p^3 r,\quad n^{\lambda-\rho} < p\le n^{c/3},
 \qquad (p,r)=1,\quad r\le n^{c-13/16+3\rho}.
 \qquad (2)
```

事实上 $p>n^{1/4}$，第四次幂已超出导子上限，亦不可能有两个这样的大素数立方。可把 $\rho$ 取得任意小。更大的导子特别是 $f$ 与 $n$ 同阶的情形仍须另作估计。

## 两种步长

由上一轮，可假设有一个素因子大于 $n^{\lambda-\rho}$。在 (1) 下其重数至多二。改用分解

```math
 P=\prod_{\substack{p^v\parallel f\\p>n^{1/100},\ v\le2}}p^v,\quad
 R=f/P,\qquad \alpha=\log_n P\in(1/4,6/7].
```

故 $P$ 无立方因子且与 $R$ 互素。对模 $f$ 本原特征 $\chi$ 记其模 $P$ 的分量为 $\psi$。设 $I\subset[1,C L]$ 是任意子区间， $n^{0.27}\le L\ll n^{2/7}$。取

```math
 \mu=0.30-\alpha/3,\quad
 A=\lfloor n^{\alpha/3-0.04}\rfloor,\quad
 H=\lfloor n^{0.005}\rfloor,\quad B=\lfloor n^{0.001}\rfloor.
```

每个 $p\mid R$ 或者 $p\le n^{0.01}$，或者 $p^3\le R$。两种情形都有 $p\le n^\mu$，且 $\mu\ge1/70$。按上一轮的连续分组法写 $R=\prod_{i=1}^J M_i$， $M_i\le n^\mu$， $J$ 一致有界。若 $R=1$，允许 $J=0$。参数有以下余量。

```math
 \max_i M_i A H\le n^{0.265},\qquad
 A n^{0.002}\le n^{0.248},\qquad
 AL/\sqrt P\gg n^{0.23-\alpha/6}\ge n^{0.087}.
 \qquad (3)
```

第一条仅在有组时使用。固定 $a\le A$， $a\ge1$， $(a,f)=1$。按上一轮在步长 $a M_i$ 上做差分，实际移位 $aM_i h_i$， $1\le h_i\le H$。用 (3) 统一处理端点。左侧 $|L^{-1}\sum_I\chi|^{2^J}$ 与 $a$ 无关，故可对右侧的差分和绝对值再取 $a$ 的平均。容斥给出合格乘子数 $A n^{-o(1)}$。

设 $C_\omega=\sum_i\omega_i M_i h_i$， $\omega\in\lbrace 0,1\rbrace^J$。由上一轮的多项式整除关系，模 $R$ 的各分量只留下单位条件。对每个 $p\mid R$，禁点是 $m\equiv-a C_\omega\bmod p$，它们的重合关系与 $a$ 无关。展开互异禁点的补集，至多 $n^{o(1)}$ 项。每项为

```math
 m\equiv a u\bmod d,\qquad d\mid\mathrm{rad}(R),
```

其中 $u$ 可依赖于 $\mathbf h$ 和所选禁点，与 $a$ 无关。若 $d>n^{0.001}$，按 $O(L/d+1)$ 平凡估计即可。

## 先剔除移位碰撞

对每个 $d\le n^{0.001}$，要求各对 $(\omega,b)$， $1\le b\le B$，对应的

```math
 C_\omega+d b
```

在模**每一个** $p\mid P$ 下都互异。相同顶点时由 $p>B$ 且 $p\nmid d$ 自动成立。不同顶点若有碰撞，固定顶点对、 $b$ 的差以及一个素数 $p\mid P$，就对某个 $h_i$ 有唯一的模 $p$ 解。因 $p>H$，最多有一个实际解。素数个数有界，差值只有 $O(B)$ 种。因此不合格的 $\mathbf h$ 比例 $\ll_J B/H$。直接按长度计这些差分和，**在取高次矩前**剔除它们。对 $d$ 和禁点选择的求和只损失 $n^{o(1)}$，即使某些选择随 $\mathbf h$ 消失也无妨。

## 同一乘子消去所有顶点上的尺度

记

```math
 Z(x)=\prod_\omega \psi(x+C_\omega)^{[\omega]},
```

上标表示 $J-|\omega|$ 为奇数时取共轭，为偶数时原样保留，零值照旧。由乘性，模 $P$ 的差分积等于 $Z(m\bar a)$ 乘上与 $m$ 无关的单位复数。这里 $\bar a$ 是模 $P$ 的逆元。对 $m$ 再取平移 $m+a d b$，它保留模 $d$ 的限制。区间移动的误差为 $O(A d B)$，由 (3) 足够小。于是每个合格的 $\mathbf h$、每项禁点展开，只需控制

```math
 \frac{n^{o(1)}}{ALB}
 \sum_{x\bmod P}\nu(x)\left|\sum_{b=1}^B Z(x+db)\right|.
 \qquad (4)
```

这里先对 $b$ 求和，再对 $m$ 取绝对值。权 $\nu$ 统计满足上述条件的 $(m,a)$，且 $m\bar a\equiv x\bmod P$。若差分步长没有乘 $a$，各顶点中会出现 $C_\omega\bar a$，此处就无法得到同一个 $Z$。

置 $U=AL$。放宽计数条件有

```math
 \sum_x\nu(x)\ll U,\qquad
 \sum_x\nu(x)^2\le n^{o(1)}U(1+U/P).
```

因为碰撞等价于 $m_1 a_2\equiv m_2 a_1\bmod P$，两个正乘积均 $\ll U$，每个乘积的表示数为约数级。这里允许 $U>P$。

## 完全矩与合并

取固定 $l=1000$。有

```math
 \sum_{x\bmod P}\left|\sum_{b=1}^B Z(x+db)\right|^{2l}
 \ll n^{o(1)}\left(PB^l+\sqrt P B^{2l}\right).
```

展开后至多 $l$ 个不同 $b$ 的元组平凡估计。其余必有一个只出现一次的 $b$。由先前的无碰撞条件，它的每一个顶点在每个 $p\mid P$ 上都是单独的线性因子，指数为正一或负一。对一次素因子用[上一轮引用的 Weil 界](231-smooth-conductor.md)，单零点或单极点排除完全幂。对二次素因子用[第 229 轮](229-conductor-layers.md)的最后一层，单独因子保证对数导数有非零留数，分子根数有界。局部界分别为 $O_{l,J}(\sqrt p)$ 和 $O_{l,J}(p)$。按中国剩余定理相乘即得。

由 Hölder，(4) 的 $2l$ 次方至多

```math
 n^{o(1)}(1/U+1/P)\left(P/B^l+\sqrt P\right)
 \ll n^{-0.087+o(1)} .
```

这里用 $B^l\gg n$ 及 (3)。若 $J=0$，只有一个空顶点，照样成立。恢复各步差分、坏移位和容斥项后， $\sum_I\chi\ll L n^{-\delta}$，其中 $\delta>0$ 一致，可能很小。由于 $0.27 < 13/48$，按上一轮最后一节恢复光滑商及其诱导条件即可得到 (1)。

此法也解释了 (2) 的限制。若大素数本身以三次幂出现，将它放入 $R$ 时单步可能长于商，放入 $P$ 时又缺少对应的完全矩。尚不能据此推断原权在这些特征上会取大值。

## 核验范围

[SharedMultiplier.lean](../lean/SharedMultiplier.lean) 核验分组和移位预算、碰撞唯一性、等差数列的同余与换元、矩的归一化和剩余导子范围。解析估计与完整命题未形式化。

按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SharedMultiplier.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。
