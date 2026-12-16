# 每个短分母上的全部既约分子

**第 443 轮，2026-12-17。** [上轮](442-ramanujan-family.md)对任意公共有界权处理了每个分母上等权相加的方向。现在取三条未经算术筛选的光滑边，证明其余分子方向的投影平方长度占原尺度至多 $B^{-11+o(1)}$。先在未乘小模数核的系数上做投影。

## 逐模的方差

取 $X_1=X_2=B^{40}$， $X_3=B^{32}$， $T=X_1X_2X_3$。设

```math
 c_t=\sum_{x_1x_2x_3=t}V(x_1/X_1,x_2/X_2,x_3/X_3),
```

其中 $V$ 光滑，支于 $[1,2]^3$，固定阶导数受固定对数幂控制。正整数 $x_i$ 上求和。任取 $d\le\sqrt T$，定义

```math
 A_d(a)=\sum_t c_t e_d(at),\qquad
 m_d=\frac1{\varphi(d)}\sum_a^* A_d(a).
```

有纸面上界

```math
 \boxed{\sum_a^*|A_d(a)-m_d|^2\ll B^{o(1)}dT .} \qquad (1)
```

在模 $d$ 的全部类上，让单位群按乘法作用。将 $A_d$ 减去其在各轨道上的平均。用全部类的平方和控制左侧。加性变换把单位乘法变成逆乘法，所以可先在 $t$ 的各轨道上减均值，再用加法 Parseval。轨道由 $g=(t,d)$ 给出，因单位群向模 $r=d/g$ 的单位群满射，每个轨道由 $t/g\bmod r$ 的单位类参数化。再用乘法 Parseval，得到上界

```math
 d\sum_{gr=d}\frac1{\varphi(r)}\sum_{\chi\bmod r,\ \chi\ne 1}
 \left|\sum_{(t,d)=g}c_t\chi(t/g)\right|^2. \qquad (2)
```

$r=1$ 时内和为空。

## 先分公因子再换导子

令 $d_1=d$，顺次取 $g_i=(x_i,d_i)$， $x_i=g_i y_i$， $d_{i+1}=d_i/g_i$。这样 $\prod g_i=g$， $d_4=r$，余下条件恰为 $(y_i,d_{i+1})=1$。给定 $g_i$ 和 $\chi$ 的导子 $f\mid r$， $f>1$，改用模 $f$ 的本原特征 $\xi$。用莫比乌斯反演落实三个互素条件，写 $y_i=h_i z_i$， $h_i\mid d_{i+1}$，与 $f$ 不互素的 $h_i$ 自动消失。提出模长为一的 $\xi(\prod h_i)$ 后，剩下

```math
 S(\xi)=\sum_{z_1,z_2,z_3}V(z_1/Y_1,z_2/Y_2,z_3/Y_3)
 \xi(z_1z_2z_3),\quad
 Y_i=X_i/(g_i h_i),\quad P=Y_1Y_2Y_3\le T.
```

所有选择只有约数级个，平方前可用柯西。对固定 $f$，每个 $\xi$ 在模 $r$ 中至多诱导一个特征。

## 三边同时变换

本原特征的加性变换在单位上是模长 $\sqrt f$ 的高斯和乘共轭特征，在非单位上为零。后者可按如下方式验证。若频率与 $f$ 共因子为 $u>1$，相位在乘以模 $f/u$ 同余于一的单位时不变。本原性保证其中一个单位的特征值不为一，否则特征会通过模 $f/u$ 分解。单位频率由换元和 Parseval 确定模长。

对三边泊松后，提出模长 $P/f^{3/2}$ 的因子，余下是以 $\overline{\xi}(k_1k_2k_3)$ 为权的三维变换和。模长之外的高斯相位对每个 $\xi$ 固定。任意小的固定 $\eta>0$ 下可限于

```math
 0 < |k_i|\le B^\eta f/Y_i,\qquad
 |k_1k_2k_3|\le B^{3\eta}Z,\qquad Z=f^3/P.
```

高频尾由任意阶分部积分处理，若截点小于一，主段直接为空。按乘积合并的系数由约数界控制，未取绝对值前不依赖特征。把本原平方和放宽至全部特征平方和，用正交，每类至多 $O(1+B^{3\eta}Z/f)$ 个整数，得

```math
 \sum_{\xi\bmod f}^{\rm prim}|S(\xi)|^2
 \ll B^{o(1)}\frac{P^2}{f^3} f(1+Z/f)Z
 =B^{o(1)} f(P+f^2).
```

这里吸收了任意小的指数损失， $o(1)$ 依任意固定正指数上界理解。无需假设 $Z < f$。因 $f^2\le d^2\le T$ 且 $f/\varphi(r)\le B^{o(1)}$，代回 (2) 得到 (1)。

## 投影后与两处核配对

令 $D_0=9B^{50.5}$。取上轮 $w,I$，对所有分母 $d\le D_0$ 和全部既约分子，向量

```math
 w(t/T)e_d(-at)
```

两两正交，平方长度都是 $TI$。这是[第 438 轮](438-window-projection.md)的带限性和既约分数间距。令 $P_{\rm all}$ 表示向这些向量的投影， $P$ 只取每个分母上向量之和的方向。对 $u=(P_{\rm all}-P)c$，在 (1) 中将 $V$ 乘上 $w(x_1x_2x_3/T)$ 对应的无量纲光滑因子，得到

```math
 \Vert u\Vert_2^2
 \ll B^{o(1)}\frac1T\sum_{d\le D_0} dT
 \ll D_0^2 B^{o(1)}. \qquad (3)
```

取 $Q=B^{85}$，任一允许的素数 $j\asymp B^{11}$。令 $b$ 固定， $q\sim Q$ 遍历允许的大素数， $K_e(t)=K_j^*(bt/e^3)$。取

```math
 S_q(u)=\sum_t u_t K_{q\bmod j}(t)K_q(bt/j^3).
```

则由[第 432 轮式 (1)](432-shared-projection.md)的迹公式，

```math
 \frac1{Q^2j}\sum_q|S_q(u)|
 \ll B^{o(1)}\frac{\Vert u\Vert_2}{\sqrt Q j}+O(B^{-100})
 \ll B^{-3+o(1)} . \qquad (4)
```

具体地，先截到 $|t|\le T'=TB^{0.01}$，尾部由 $w$ 快速衰减及投影展开的平凡多项式界处理。用 $T'$ 替代该轮矩阵尺度，取窗在截断支集上为一。因 $T'/Q\ll Q/j$，同一列相关计算仍给出 $\Vert Z\Vert_{\rm F}^2\ll j$。另一方面，按三次幂重数和素模二阶矩， $\sum_e^*|K_e(t)|^2\le 3j$，所以 $\Vert U\Vert_{\rm F}^2\ll j\Vert u\Vert_2^2/T'$。迹用两份平方和的柯西即可。

按 $j$ 平均 (4)，再按 $q$ 平均上轮末段的结论，得

```math
 \frac1{Q^2J^2}\sum_{q,j}|S_q(P_{\rm all}c)|\ll B^{-1}.
```

这里 $S_q$ 随 $j$ 变化，权和参数先固定。逐模选择光滑权时，可按[第 336 轮末段](336-fiber-sieve.md)展开，因投影固定且线性，统一导数界可吸收固定次频率损失。此结论只针对中心素数模数族。没有把算术筛选移入三维泊松。原问题可以先研究未筛选的全和，窗口部分另用[第 302 轮](302-divisor-window.md)。下一步检查剩余向量是否仍有迫使频率绝对和过大的有理点测试。

[NumeratorSpread.lean](../lean/NumeratorSpread.lean) 的 `B33.bnspz_phase`、`B33.bnspz_mean`、`B33.bnspz_dual`、`B33.bnspz_variance`、`B33.bnspz_trace` 核验分母约分、去均值、三边变换尺度、附加因子 (f/r)² 的预算和迹指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/NumeratorSpread.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
