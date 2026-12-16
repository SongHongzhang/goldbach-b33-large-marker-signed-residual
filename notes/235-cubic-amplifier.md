# 乘上单位再作两次差分，消去大素数立方的例外

**第 235 轮，2026-12-16。** [上一轮](234-cubic-window.md)要在商区间里放下大素数 $p$ 的倍数。若区间短于 $p$，可以先把商乘上一个模数的单位，同时乘上该单位的共轭特征值。长度随之增加。两次差分后会有四个除数条件，按它们的最小公倍数求和就能控制完整周期的代价。

## 逐个偶数的结果

按[第 94 轮](094-odd-projection.md)定义原权 $P(m)$、对角量 $D$ 和奇特征能量 $\mathcal E$。固定 $0 < c < 6/7$，存在 $\sigma>0$，使得逐个充分大的整数有

```math
 \boxed{\mathcal E([1,n^c])\ll_c n^{1-\sigma}.}
 \qquad (1)
```

无须对 $n$ 或导子的素因子加条件。此纸面结论也适用于[第 95 轮](095-frequency-layers.md)的非主特征、前缀与共同网格，加入主特征后仍用该轮的任意次对数节省。

对原题每个充分大的偶数还须证明

```math
 \mathcal E((n^c,n])\le D+o(n).
```

其中 $D$ 的系数仍须为一。例如 $n=2p$ 时导子 $p$ 仍在待证范围内。

## 一个起点受限的短和估计

设 $\chi$ 为模 $Q$ 的特征，由模 $p^3 r$ 的本原特征诱导， $p$ 是素数， $(p,r)=1$， $Q\le4n$。固定 $t>0$，假设

```math
 p\ge n^t,\qquad K\le n,\qquad
 K\ge n^t\max\left(\sqrt p\,r,\ p^{7/8}r^{1/4}\right).
 \qquad (2)
```

则有 $\delta>0$，对任意区间 $I\subset[1,C K]$ 一致成立

```math
 \left|\sum_{k\in I}\chi(k)\right|\ll_{C,t} K n^{-\delta}.
 \qquad (3)
```

比如取 $Q=p^3,r=1,n=p^3$，这给出从 $K\ge p^{7/8+\epsilon}$ 开始的幂次节省， $\epsilon>0$ 固定且 $K\le p^3$。**估计以 $K$ 而非区间实际长度为尺度**。当区间远离零时，不能仅凭长度来应用它。

令

```math
 Z=\left\lceil n^{t/8}\max(1,p/K)\right\rceil,\qquad
 Y=ZK,\qquad H=\lfloor n^{t/16}\rfloor.
```

参数满足

```math
 \frac{pH}{Y}\le n^{-t/16},\qquad
 \frac{Z^3 r\sqrt p}{K}
 \ll n^{3t/8}\max\left(\frac{r\sqrt p}K,\frac{p^{7/2}r}{K^4}\right)
 \le n^{-5t/8}.
 \qquad (4)
```

## 用共轭特征保持原和

取 $\mathcal Z=\lbrace Z\le z < 2Z:(z,Q)=1\rbrace$。容斥给出 $|\mathcal Z|=Z\varphi(Q)/Q+O(\tau(Q))\gg Z n^{-o(1)}$。对正整数 $y$ 令

```math
 a_y=\chi(y)\sum_{\substack{z\in\mathcal Z,\ z\mid y\\ y/z\in I}}\overline{\chi(z)}.
```

在其余整数上补零。则

```math
 \sum_y a_y=|\mathcal Z|\sum_{k\in I}\chi(k),
 \qquad |a_y|\le\tau(y)\le n^{o(1)}
 \quad(1\le y\le 2CY).
 \qquad (5)
```

因为 $\chi(zk)\overline{\chi(z)}=\chi(k)$，即使 $k$ 不是单位也成立。所有放大后的项都在长度 $O_C(Y)$ 的同一段中，这里使用了 $k\le CK$。

用[第 231 轮](231-smooth-conductor.md)的差分不等式，步长均为 $p$，实际移位为 $s_i=p h_i,\ 1\le h_i\le H$。先用一致上界将序列归一化，再还原。由零延拓也可直接对全整数上的有限支集用柯西。得到

```math
 \left|\frac1Y\sum_y a_y\right|^4
 \ll n^{o(1)}\left(\frac1H+\frac{pH}Y+
 \max_{h_1,h_2}\frac1Y
 \left|\sum_y a_{y+s_1+s_2}\overline{a_{y+s_1}a_{y+s_2}}a_y\right|\right).
 \qquad (6)
```

零差项已包括在 $1/H$。正差允许 $h_1=h_2$。

## 四个除数只确定一条等差数列

展开 (6) 内和，固定四个 $z_\omega\in\mathcal Z$， $\omega\in\lbrace 0,1\rbrace^2$。写 $s_\omega=\omega_1s_1+\omega_2s_2$。需要

```math
 y+s_\omega\equiv0\bmod z_\omega,\qquad
 y+s_\omega\in z_\omega I .
```

区间的交仍是区间。若同余相容，则恰好限制在模 $d=[z_{00},z_{01},z_{10},z_{11}]$ 的一个剩余类上。无需四个除数两两互素。因它们都是单位， $(d,Q)=1$。附带的四个特征系数模为一。

模 $p^3$ 分量在 $p\mid y$ 时为零。其余点有

```math
 \frac{y(y+s_1+s_2)}{(y+s_1)(y+s_2)}
 \equiv 1-p^2 h_1 h_2/y^2\bmod p^3 .
```

由本原性，差分在这里给出 $\mathrm e_p(a/y^2)$，其中 $a\not\equiv0\bmod p$，因为 $H < p$。重复移位也不使系数变零。

模 $r$ 的分量按 $y\bmod r$ 拆开，至多 $r$ 路，每路上该分量是常数，模长至多一。额外的诱导条件在每个素数上剔除至多四个不同的剩余类，容斥展开为 $n^{o(1)}$ 项。每项公差是 $dr$ 的倍数，且与 $p$ 互素。因而每条等差数列上，变量作可逆仿射代换后，只须估计逆平方的加性和。

按[第 234 轮](234-cubic-window.md)的完成方法，对所有线性扭曲，唯一的二阶极点保留。由 [Mérai、Shparlinski 与 Winterhof 引理 3.1](https://www.ricam.oeaw.ac.at/files/reports/22/rep22-33.pdf#page=9)，完整周期的和为 $O(\sqrt p)$，余段为 $O(\sqrt p\log p)$。故固定四元组的总代价为

```math
 \ll n^{o(1)} r\left(\frac{Y}{dr\sqrt p}+\sqrt p\right)
 =n^{o(1)}\left(\frac{Y}{d\sqrt p}+r\sqrt p\right).
```

在第一项中，按 $r$ 分路的代价被每路的长度抵消。对第二项则保留整个 $r$。

## 合计与指数

相同最小公倍数 $d$ 的四元组至多 $\tau(d)^4$ 个，每个 $d\le(2Z)^4$。于是

```math
 \sum_{\mathbf z}\frac1{[z_{00},z_{01},z_{10},z_{11}]}
 \le\sum_{d\le(2Z)^4}\frac{\tau(d)^4}{d}\le n^{o(1)}.
```

对余段只用四元组数 $O(Z^4)$。所以 (6) 中归一化的内和至多

```math
 n^{o(1)}\left(p^{-1/2}+\frac{Z^4 r\sqrt p}{Y}\right).
```

由 (4) 得固定幂次节省，结合 (5)、(6) 得 (3)。

若一开始就用 $pr$ 作步长，可以消去模 $r$ 的相位，但在 $K\le pr$ 时放大条件变成 $K^4$ 须比 $p^{7/2}r^3$ 大一个固定幂次。在 $p=n^{13/48},\ p^3r=n^{6/7}$ 对应的指数上，余量仅 $1/672$。改成只移 $p$ 后， $p^{7/2}r=f\sqrt p\le n$，故 $K=n^{13/48}$ 时至少有 $1/12$ 的余量。

## 接回全部导子

[第 232 轮](232-shared-multiplier.md)可取 $\rho=1/100$。在 $f\le n^c$ 内，只剩 $f=p^3r$ 且 $p>n^{1/4}$。对此有

```math
 \sqrt p\, r=f/p^{5/2}\le n^{6/7-5/8} < n^{1/4},
 \qquad
 p^{7/8}r^{1/4}=(f\sqrt p)^{1/4}\le n^{1/4}.
```

因此对 $K\ge n^{0.27}$ 可取 $t=1/100$。由 (3) 分部求和，固定光滑权乘 $k^{iv}$ 的代价 $O(1+|v|)$，当 $|v|\le3n^{2\eta}$ 时把 $\eta$ 取足够小即可。诱导条件已经包含在 (3) 中。

按[第 228 轮](228-conductor-split.md)的归一化，长乘积盒中只需估计 $X|V_\chi|^2$。当 $K < n^{0.27}$，长度界给 $XK\ll n^{35/48+0.27}=n^{1-1/1200}$。其余由 (3) 给出 $X|V_\chi|^2\ll XK n^{-\delta'}$，其中 $\delta'>0$。第 228 轮的短中盒和长盒非对角项对任意导子都适用。将所有固定余量取小后，层数、导子数、频率分离、大公因子尾及平滑误差都能照原法吸收，得到 (1)。

这条证明无需[第 230 轮](230-cubic-lift.md)假设的额外重根节省。[第 233 轮](233-extreme-characters.md)的极大值清单及第 234 轮的精细截断也不再是证明 (1) 的前提。继续提高 $c$ 时，需重新检查短中盒及长盒非对角项。

## 核验范围

[CubicAmplifier.lean](../lean/CubicAmplifier.lean) 核验单位平均、最小公倍数与同余、两次差分的代数式、两种步长预算及长盒指数。短和、能量估计与完整命题未形式化。

按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/CubicAmplifier.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。
