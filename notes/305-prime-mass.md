# 没有窗口约数的三素数项仍有多大

**第 305 轮，2026-12-16。** [上轮](304-moving-windows.md)同时排去了所有可用的约数窗口。下面检验余项是否已少到可以逐项取绝对值。结论是即使固定实际移位 $n$，仅三条频率边全为素数的部分也会超出预算一个正幂。证明用到乘法大筛，但这次估计的是乘积的分布。以下为纸面推导。

## 绝对值放在哪里

取[第 303 轮](303-rational-residue.md)的 $B=n^{1/176}$， $L=\log(2n)$。在上轮的 (R′) 中把

```math
\left|\sum_{\mathcal M} K_r(\pm n\overline w y)\prod_i V_i(t_i/H_i)\right|
\quad\text{换成}\quad
\sum_{\mathcal M}\left|K_r(\pm n\overline w y)\prod_i V_i(t_i/H_i)\right| .
```

这里 $\mathcal M$ 表示未命中项。其余互素、长度和分母条件不变。对允许一组下述固定光滑权的导数界，改变后左端至少为

```math
\boxed{\gg B^{16}L^{-5}=n^{1/11}L^{-5}.} \qquad (1)
```

只取 $w=1$ 和正号。记 $Q=B^{85}$， $J=B^{11}$， $R=QJ$。取素数 $q\in(Q/2,Q]$、 $j_0\in(J/2,J]$，并要求 $(n,r)=1$，其中 $r=qj_0$。令

```math
H_1=H_2=B^{40},\qquad H_3=B^{32},\qquad Y=H_1H_2H_3=B^{112}.
```

这些参数在任意固定的允许 $\varepsilon>0$ 下最终都在窗口内。尤其第 303 轮式 (1) 成立，因为 $r^3/n\ge B^{112}/64$。取每个 $V_i$ 为支于 $[1,2]$、在 $[5/4,3/2]$ 上等于一的固定非负光滑函数。

只看各 $t_i$ 均是 $(5H_i/4,3H_i/2]$ 中素数的项。它们介于 $j_0$ 和 $q$ 之间，故乘积 $y$ 为模 $r$ 单位。每个非平凡约数都超过 $B^{32}$，全部避开移动窗口。由[第 9 轮式 (7)](009-balanced-cutoff.md)，三元组数 $P\asymp Y/L^3$，模数个数 $\asymp R/L^2$。其中去掉整除 $n$ 的素数每一段只损失有界个候选。每个 $y$ 的表示数至多六。

## 对几乎所有这些模数，乘积在单位群上均匀分布

令 $A(y)$ 为上述三元组的乘积表示数， $\chi$ 取模 $r$ 的乘法特征，定义

```math
E_r=\sum_{\chi\ne\chi_0}\left|\sum_y A(y)\chi(y)\right|^2.
```

对 $N_r(x)=\sum_{y\equiv x\bmod r} A(y)$，正交性给出

```math
\sum_{x\bmod r}^{*}\left|N_r(x)-\frac P{\varphi(r)}\right|^2
=\frac{E_r}{\varphi(r)} . \qquad (2)
```

估计 $\sum_r E_r$，使用[第 300 轮](300-conductor-mean.md)所引的[本原特征大筛](https://kskedlaya.org/ant/chap-largesieve2.html)。权 $d/\varphi(d)\ge1$，本轮可以直接舍去。各坐标素数与所有这些模数互素，诱导时无须额外删项。

- 导子 $qj_0$。不同素数对给出不同模数。由 $\sum_y A(y)^2\le6P$，这部分合计 $\ll(R^2+Y)P$。
- 导子 $q$。每个本原特征至多重复 $J$ 次，合计 $\ll J(Q^2+Y)P$。
- 导子 $j_0$。不对全长 $Y$ 用大筛。前两条边直接取绝对值，只将第三条边送入大筛。重复至多 $Q$ 次，合计

```math
\ll Q(H_1H_2)^2(J^2+H_3)H_3\ll QY^2 .
```

这三项相对于 $RY^2$ 分别至多为常数乘 $B^{-16},B^{-27},B^{-11}$。故 $E_r>P^2 B^{-5}$ 的模数至多有 $O(RB^{-6}L^6)$ 个，远少于所选模数总数。这里的均匀性指 (2) 给出的整体二次误差，没有断言每个剩余类的相对偏差都小。

## 实部的两侧都很大

以下期望取均匀单位。对奇素数 $p$，由[第 299 轮](299-merged-weights.md)的乘法傅里叶变换及高斯和公式，

```math
\mathbb E K_p=-\frac1{p(p-1)},\qquad
\mathbb E K_p^2=\frac{p^{-2}-p}{(p-1)^2}.
```

第二式没有复共轭。反演后配对 $\chi$ 和 $\overline\chi$。主特征给 $p^{-2}$，非主特征由 $\tau(\chi)\tau(\overline\chi)=\chi(-1)p$ 各给 $\chi(-1)p$，合计为 $-p$。这是因为单位群上 $-1\ne1$。

中国剩余定理把模 $r$ 的核分为两个独立的单位缩放素模核。由上式及第 299 轮二、四次矩，写 $Z=\Re K_r$，则

```math
\mathbb E Z=o(1),\qquad
2\mathbb E Z^2=\mathbb E|K_r|^2+\Re\mathbb E K_r^2=1+o(1),\qquad
\mathbb E Z^4\ll1 .
```

故由 Hölder 不等式 $\mathbb E|Z|\gg1$。对 $Z_+=\max(Z,0), Z_-=\max(-Z,0)$，由 $2Z_\pm=|Z|\pm Z$ 知二者的平均都至少为某个绝对正常数。

对 $E_r\le P^2B^{-5}$ 的任一模数和任一单位 $b$，令 $G(x)$ 为 $\Re K_r(bx)$ 的正部或负部。乘以 $b$ 只置换单位。对 (2) 用柯西，

```math
\left|\sum_x^*N_r(x)G(x)-P\mathbb E G\right|
\le\left(\frac{E_r}{\varphi(r)}\sum_x^*G(x)^2\right)^{1/2}
\ll P B^{-5/2}.
```

于是两侧各有 $\gg P$ 的总量，尤其可取 $b=n\bmod r$。对这些模数按 $1/r^2$ 合计，每侧都至少为常数乘

```math
\frac{R}{L^2}\frac{Y}{L^3 R^2}
=B^{16}L^{-5}.
```

这就证明 (1)。即使只想从下方控制核和的实部，逐项加起负部也会超出同样的预算。对原带符号的三重和没有得到这种下界。正、负两侧可以互相抵消，也可与其他因子类型抵消。此处不能据以否定 (R′)，更不能据以否定冻结命题。

## 核验与下一步

[PrimeMass.lean](../lean/PrimeMass.lean) 的 `B33.mass_transfer`、`B33.mass_variance`、`B33.mass_small`、`B33.mass_nonhit`、`B33.mass_cost`、`B33.mass_real`、`B33.mass_sides` 核验有限和的误差转移、方差预算、三组导子指数、窗口和合计尺度、实部平方及正负部恒等式。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/PrimeMass.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析证明与完整命题未形式化。下一步保留核的相位，检查第 301 轮对整条最短边的混合相关中，零频以外还须从哪些频率获得抵消。
