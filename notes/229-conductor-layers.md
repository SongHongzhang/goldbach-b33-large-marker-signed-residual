# 在完整导子上平移，保留每个素数幂的最后一层

**第 229 轮，2026-12-16。** [上一轮](228-conductor-split.md)先把商按模 $g(f)$ 分组，再用无立方因子模数上的短和估计。把分组推迟到完全矩展开之后，可以保留更多的平移。以下仍是对每个整数的纸面推导。

## 扩大的导子集合

定义

```math
 s=\prod_{p\parallel f}p,\qquad t=\prod_{p^2\mid f}p,\qquad
 q=st^2,\qquad G(f)=f/q=\prod_{p^\nu\parallel f}p^{(\nu-2)_+}.
```

乘积中的 $p$ 均为素数。固定 $0 < c < 6/7$， $\rho>0$。在[第 94 轮](094-odd-projection.md)的原权奇特征能量中，可将下列集合以固定幂次节省删去，

```math
 \boxed{\displaystyle
 f\le n^c,\qquad f G(f)\le n^{13/12-\rho}.}
 \qquad (1)
```

例如，所有 $G(f)\le n^{19/84}$ 的导子，只要 $f\le n^c$ 就满足 (1)，可取 $\rho=6/7-c$。这里的 $G(f)$ **只计超过二次的部分**。它不超过上一轮的 $g(f)$。若只知道 $g(f)\le n^b$，也已能用 $c+b < 13/12$ 代替上一轮的 $c+3b < 13/12$。

旧的全导子 $c_0 < 13/16$ 结论继续保留。集合 (1) 仍对取约数封闭，所以[第 95 轮](095-frequency-layers.md)的前缀及共同网格投影照样成立。逐个偶数还需控制剩下的奇特征能量，特别是导子与 $n$ 同阶时的贡献。

## 一个完全矩

设 $\chi$ 是模 $f$ 的本原特征， $l\ge4$ 是固定整数， $B$ 是正整数。以 $\lesssim$ 允许任意小幂次损失，参数不超过 $n$ 的固定幂。证明

```math
 \sum_{x\bmod f}\left|\sum_{1\le v\le B}\chi(x+v)\right|^{2l}
 \lesssim f\left(B^l+\frac{B^{2l}}{\sqrt q}\right).
 \qquad (2)
```

展开得 $2l$ 个平移 $v_i$，前 $l$ 项取特征，后 $l$ 项取共轭。至多有 $l$ 个不同值的元组合计 $\ll_l f B^l$。其余至少有一个单独出现的位置。记

```math
 A_j=\prod_{i\ne j}(v_i-v_j).
```

在模 $s$ 上，由 [Burgess 完全和引理，见 Hasanalizade 等引理 2.1](https://arxiv.org/pdf/2511.17778#page=3)，可取某个 $A_j\ne0$，使局部和的乘积至多为 $n^{o(1)}\sqrt{s}(s,A_j)$。这里 $s$ 平方自由，原特征在相应因子上的分量仍本原。若 $s=1$，任选一个单独位置。以下对重素因子用**同一个** $j$。

对 $p^\nu\parallel f$， $\nu\ge2$，其本原分量在 $1+p^{\nu-1}u$ 上是模 $p$ 的非平凡加性特征。确实乘法在这一层等于参数相加，若特征平凡就能降模。写

```math
 F_1(X)=\prod_{i\le l}(X+v_i),\qquad F_2(X)=\prod_{i>l}(X+v_i).
```

从模 $p^{\nu-1}$ 提升至模 $p^\nu$ 时，若有非单位因子，整项为零。否则把 $x$ 换成 $x+p^{\nu-1}u$，相位在最后一层的加性系数为

```math
 F'_1(x)/F_1(x)-F'_2(x)/F_2(x)\pmod p .
```

故只有 $F'_1F_2-F'_2F_1$ 模 $p$ 的根有贡献。若 $p\nmid A_j$，该多项式在 $-v_j$ 处为 $\pm A_j$，所以至多有 $2l-1$ 个根。每根在模 $p^{\nu-1}$ 下有 $p^{\nu-2}$ 个原像，每个最后一层的和至多为 $p$。这里没有假定根是单根。若 $p\mid A_j$，直接用 $p^\nu$。合计局部因子，中国剩余定理给出整个完全和上界

```math
 \lesssim \frac{f}{\sqrt s\,t}(st,A_j).
```

最后在所有 $A_j\ne0$ 的元组上对公因子求和。固定 $j$，用 $\sum_{d\mid st,\ d\mid A_j}d$ 放大。把平方自由的 $d$ 的每个素因子分给一个被其整除的差 $v_i-v_j$，得到 $\prod_{i\ne j}d_i=d$。分配数至多为约数级。固定 $v_j$，每个非零差有 $O(B/d_i)$ 种选择，故总数 $\lesssim B^{2l}/d$。求和并允许所有 $j$，得到 (2)。

## 平移时先不拆导子

只需考虑 $f>n^{4/5}$，其余由[第 100 轮](100-conductor-moments.md)处理。取 $0 < d_0\le\min(\rho/2,1/100)$。由 (1) 有 $f/\sqrt q\le n^{13/24-d_0}$。在

```math
 n^{13/48-d_0/8}\ll L\ll n^{2/7}
```

内，对支在固定正紧区间的光滑权 $w$，假定 $\sup |w|\ll1$， $\sup |w'|\ll n^{2\eta}$。证明 $\sum_m w(m/L)\chi(m)$ 比 $L$ 小一个固定幂次。这里允许先按 $d_0$ 取充分小的固定 $\eta$。

取充分大的固定 $l$ 使 $1/(2l)\le d_0/8$。令 $\tau=d_0/8$，

```math
 B=\lfloor q^{1/(2l)}\rfloor,\qquad H=\lfloor L n^{-\tau}/B\rfloor .
```

于是 $H$ 大于 $n$ 的某个固定正幂， $HB\le L n^{-\tau}$。取 $1\le a\le H$， $(a,f)=1$，这类 $a$ 由容斥至少有 $H n^{-o(1)}$ 个。对 $1\le v\le B$，将 $\chi(m)$ 换成 $\chi(m+av)$。把平移移到权上，误差为 $O(L n^{2\eta-\tau})$。以下对 $a,v$ 平均。使用 $\chi(m+av)=\chi(a)\chi(m\bar a+v)$，其中逆元在模 $f$ 上取。

记 $\nu(x)$ 为 $m\asymp L$、上述 $a$ 满足 $m\bar a\equiv x\bmod f$ 的对数。则

```math
 \sum_x \nu(x)\ll LH,\qquad \sum_x\nu(x)^2\lesssim LH.
```

事实上，碰撞给 $m_1a_2\equiv m_2a_1\bmod f$。两乘积至多 $O(LH)\ll n^{4/7}$，因此相等。每个乘积的表示数为约数级。此处用到了从零起算的商尺度，未平移到任意高起点。

先保留 $v$ 和的相位，再对 $m,a$ 取模。用 Hölder 和 (2)，不计前述平移误差时，所得上界为

```math
 \begin{aligned}
 &\lesssim \frac{(\sum\nu)^{1-1/l}(\sum\nu^2)^{1/(2l)}}{HB}
 (f B^l)^{1/(2l)}\\[2pt]
 &\ll L\left(\frac{f B n^\tau}{\sqrt q\, L^2}\right)^{1/(2l)}
 \ll L n^{-d_0/(4l)} .
 \end{aligned}
```

最后一步用 $B\le n^{d_0/8}$， $L^2\gg n^{13/24-d_0/4}$。取 $2\eta < \tau/2$，平移误差也合格。这一过程完全在模 $f$ 上作平均， $q$ 只用于选择 $B$ 和控制完全矩。

## 用回原来的长乘积盒

沿用上一轮式 (3)。短、中乘积盒 $X\le n^{5/7}$ 和长盒的非对角项只要求 $f\le n^c$， $c < 6/7$。长盒 $X>n^{5/7}$ 有 $K\ll n^{2/7}$。只需证明对每个这样的特征， $X|V_\chi|^2$ 比 $n$ 小一个固定幂次。这里 $V_\chi$ 已除以 $\sqrt K$。

若 $K < n^{13/48-d_0/16}$，平凡长度界与 $X\ll n^{35/48}$ 已够。否则，像上一轮一样对诱导到模 $Q$ 时附加的单位条件作容斥。换元 $k=dm$ 后，大约数 $d>n^{d_0/16}$ 按 $K/d$ 计数，非空时 $K/d$ 至少是固定正常数。小约数给 $L=K/d\ge n^{13/48-d_0/8}$。商权中虚幂的频率至多 $3n^{2\eta}$，归一化后满足上一节的导数条件，常数相位可以提出。故对某个固定 $\sigma>0$，有

```math
 |V_\chi|\ll K^{1/2}n^{-\sigma},\qquad
 X|V_\chi|^2\ll XK n^{-2\sigma}\ll n^{1-2\sigma}.
```

在上一轮恢复层、导子和截点时，让所有小损失小于可用余量，得到 (1) 所述结论。端点平滑及大公因子尾在恢复后单独计入，仍有固定幂次节省。

若 $f=p^3$，则 $fG(f)=p^4$，由这个判据仍只到导子指数 $13/16$。当 $p$ 很大时，最后一层估计没有利用驻点处二次项的相消。下一步应检验有多少组平移会产生重根，以及非重根处还能节省多少。

## 核验范围

[ConductorLayers.lean](../lean/ConductorLayers.lean) 核验截去高重数的因子恒等式、最后一层的乘法同余、非零项、碰撞还原、平移预算与端点。完全矩、特征估计及其在原题中的应用为纸面推导，未形式化。

按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ConductorLayers.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。
