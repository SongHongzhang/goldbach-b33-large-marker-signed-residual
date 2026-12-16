# 对实频率和乘法特征一起取平方平均

**第 453 轮，2026-12-17。** 在三维泊松后，同一个剩余类的两个不同乘积仍有不同的实相位。把乘积的立方根作为新坐标，能在实变量积分中利用这个间距。以下是对[第 452 轮](452-wide-arcs.md)分子差的改进。

## 变动窗与剩余频率

沿用[第 451 轮式 (1)、(2)](451-neighbourhood-arcs.md)的全部条件，仍限于指定的临界邻域。现在两式可取

```math
 \boxed{d\le B^{53.3},\quad Z_d\ge1,\quad
 dZ_d\le B^{58.69},\quad d^2Z_d\le B^{106.96},\quad
 d^4Z_d^3\le B^{218.95}.} \qquad (1)
```

三个上限在各自适用处取最小值。取最大允许宽度，令 $R=qj$， $D_0=\lceil B^{56.0002}\rceil$。对式 (2) 中仍有贡献的 $k/R$，可找到既约 $a/d$ 使

```math
 B^{50.95}< d\le D_0,
 \qquad 0<|dk-aR|\le R/D_0 . \qquad (2)
```

事实上用抽屉原理，取分母至多 $D_0$ 的逼近再约分。因 $q\nmid k$ 且 $q>D_0$，不可能精确相等。若 $d\le B^{50.95}$，则 $B^{56}/d$ 满足三个上限，所取最大宽度有 $Z_d\ge B^{56}/d$，而 $T/D_0\le B^{56}$。该点必在内窗，贡献为零。这里使用了实际乘积尺度 $T$ 的上限。式 (2) 只说明剩余点有这种表示，未规定唯一分数，也未估计其合计。

## 分子差的积分

仍先固定共同正盒，长度积为 $T_0$。记 $A_d(a,y)=C(a/d+y/T_0)$， $m_d(y)$ 是它在既约分子上的均值。对多项式范围内的 $Z\ge1$ 有

```math
 \int_{|y|\le 2Z}\sum_{a\bmod d}^*|A_d(a,y)-m_d(y)|^2\,dy
 \ll B^{o(1)} d Z(T_0+Z^2 d^2). \qquad (3)
```

与[第 448 轮](448-phase-variance.md)的逐点估计再积分相比，第二项省去一个 $Z$。本节证明 (3)。

按[第 443 轮式 (2)](443-numerator-spread.md)的轨道分解，依次提出公因子、容斥并改用导子 $f>1$ 的本原特征。原来乘积权未经筛选。每一组有长度 $Y_i$， $P=Y_1Y_2Y_3\le T_0$。非空组各 $Y_i\gg1$。相位在缩放后恰为 $\mathrm e(y x_1x_2x_3)$，其中 $x_i$ 是无量纲坐标。只须证明对这组的三重和

```math
 S_\chi(y)=\sum_{z\in\mathbb Z^3}
 V(z_1/Y_1,z_2/Y_2,z_3/Y_3)\chi(z_1z_2z_3)\mathrm e(yz_1z_2z_3/P)
```

有

```math
 \sum_{\chi\bmod f}^{\rm prim}\int_{|y|\le2Z}|S_\chi(y)|^2dy
 \ll B^{o(1)} fZ(P+Z^2 f^2). \qquad (4)
```

确实，轨道剩余模数 $l$ 满足 $f\mid l\mid d$， $f/\varphi(l)\ll B^{o(1)}$，所有分组和导子只有约数级个。

先估 $Y\le |y|\le2Y$， $Y\ge B^\eta$，正负分开， $\eta$ 可任意小。较小实参数直接用第 448 轮变换预算 $f(P+(1+|y|)^3 f^2)$，在整个 (4) 中至多多付 $B^{3\eta}$。三维泊松提出模长 $P/f^{3/2}$ 的高斯因子，它的相位可依特征。取 $\sigma=\mathrm{sgn}(y)$。与上轮相同，在正盒中逐维分部积分，可只保留对偶指标 $\sigma k_i$，其中 $k_i>0$ 且

```math
 \xi_i=k_iY_i/f\asymp Y .
```

取固定的上下常数覆盖整个倍比段。其余项有某维相位导数绝对值至少为常数乘 $Y+\max_i |k_iY_i/f|$。任意多次分部积分抵消各参数的多项式损失。此时 $k_i$ 的范围与 $y$ 无关。

## 乘积立方根的相位

写 $m=k_1k_2k_3$， $\lambda=(mP/f^3)^{1/3}\asymp Y$。在每个变换积分中置

```math
 x_1=\lambda r u/\xi_1,\qquad x_2=\lambda r v/\xi_2,\qquad
 x_3=\lambda r/(\xi_3uv).
```

于是 $r=(x_1x_2x_3)^{1/3}$，体积元为 $3r^2\thinspace dr\thinspace du\thinspace dv/(uv)$，可由三个对数坐标的行列式得到。所有变量留在固定正紧集。变换积分为

```math
 \int \mathrm e(yr^3-3\sigma\lambda r)b_k(r)\,dr,
 \quad b_k(r)=\iint W_k(r,u,v)
 \mathrm e(-\sigma\lambda r G(u,v))\,du\,dv,
 \quad G=u+v+1/(uv)-3 .
```

$W_k$ 是原权乘雅可比，固定阶导数至多为固定对数幂。对每个固定 $i$，

```math
 |b_k^{(i)}(r)|\ll_i B^{o(1)}Y^{-1}. \qquad (5)
```

具体地， $G$ 在 $(1,1)$ 取零，梯度为零。其 Hessian 在向量 $(a,b)$ 上的二次型为

```math
 \frac{(av+bu)^2+(av)^2+(bu)^2}{u^3v^3}.
```

在含支集及 $(1,1)$ 的固定正矩形上有一致正下界乘 $a^2+b^2$。故离该点距离为 $\rho$ 时 $|\nabla G|\gg\rho$， $G=O(\rho^2)$。在 $\rho\le Y^{-1/2}$ 用面积界，求 $i$ 次导数至多多出常数乘 $(1+Y\rho^2)^i$。外部光滑倍比环带缩放到单位尺度后， $G/\rho^2$ 梯度远离零，各阶导数有界。分部积分 $i+2$ 次，每环代价至多 $B^{o(1)}\rho^2(Y\rho^2)^{-2}$，合计即得 (5)。

## 同类乘积的间距

把同一 $m$ 的 $b_k$ 相加得到 $b_m$，由三重约数界仍满足 (5)。提出共同的特征符号后，剩余系数为 $\overline\chi(m)$。对截出的有限和，把 $y$ 积分放宽到实线，用 $r^3$ 作变量应用 Parseval。因 $r$ 远离零，只须估计

```math
 \int\left|\sum_{m\asymp Y^3 f^3/P}\overline\chi(m)
 b_m(r)\mathrm e(-3\sigma\lambda_m r)\right|^2 dr .
```

将本原特征放宽至全部特征，正交后只有 $m\equiv m'\pmod f$ 的项。对每对积分由 (5) 及两次分部积分至多花

```math
 B^{o(1)}Y^{-2}(1+|\lambda_m-\lambda_{m'}|)^{-2}.
```

若 $m\ne m'$，则 $|\lambda_m^3-\lambda_{m'}^3|\ge P/f^2$，从而同类间距 $\gg P/(Y^2f^2)$。对固定 $m$ 合计括号因子至多 $O(1+Y^2f^2/P)$。恢复泊松系数，该段的预算正是

```math
 \frac{P^2}{f^3}\,f\,\frac{Y^3f^3}P\,Y^{-2}
 \left(1+\frac{Y^2f^2}P\right)=fY(P+Y^2 f^2).
```

合计实参数段并令小幂损失任意小，得到 (4) 及 (3)。

## 回到连续窗

由 (1)，两个分母 $d,e$ 的支集分离，因为 $2(Z_d+Z_e)de\le4B^{58.69+53.3}< T_0$。用 (3) 后，分子差向量的平方长度至多

```math
 B^{o(1)}\sum_d (d Z_d+d^3 Z_d^3/T_0)
 \ll B^{o(1)}(B^{106.96}+B^{218.95}/T_0)
 \ll B^{106.96+o(1)} .
```

平均项用上轮式 (2)，现在 $d(1+2Z_d)^{3/2}/T_0\ll B^{-23.96}$，故高尾代价至多 $B^{58.69-47.99999-23.96+o(1)}\ll B^{-13}$。其余步骤包括逐模变动权、真实移位与窗口约数扣除都同第 451 轮。总窗测度仍小。下一步在 (2) 保留 $h=dk-aR$，检查可否对剩余点单独估计分子平均。

[HybridVariance.lean](../lean/HybridVariance.lean) 的 `B33.bhyvz_product`、`B33.bhyvz_hessian`、`B33.bhyvz_spacing`、`B33.bhyvz_cost`、`B33.bhyvz_window`、`B33.bhyvz_dirichlet` 核验换元的乘积与线性项、二次型、立方根间距、合计系数和两组指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/HybridVariance.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
