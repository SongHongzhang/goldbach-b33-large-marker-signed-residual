# 六条边共用一个整数移位

**第 349 轮，2026-12-16。** [上轮](348-simple-hexagons.md)中同一个矩形里的差商在模 $t$ 下固定。通过放大模数，可以让每条边的参数都是整数。直接放大有时会把整块变成零。下面证明，在任意略长于 $\sqrt t$ 的区间内平均一个共同移位，足以保留原来的六次迹。以下为纸面推导。

## 放大模数

沿用 $m=w|d|=v^2s,\ t=vs$，有 $t^2=ms$。对矩形 $\omega=(d,\alpha,\beta)$，记 $c=up,\ k=(p-u)/j,\ Z=-ask^3$，对整数 $\lambda$ 置

```math
A^{(\lambda)}_{up}=\mathcal K_{tc}(Z+\lambda c).
```

因 $(t,c)=1$，由中国剩余定理，将模 $tc$ 的求和变量分别除以 $c$ 和 $t$，得到

```math
A^{(\lambda)}_{up}
=\mathcal K_t\left(\frac{Z}{c^2}+\frac{\lambda}{c}\right)
 \mathcal K_c\left(\frac{Z}{t^2}\right)
=b_\omega(\lambda)A_{up}. \qquad (1)
```

模 $t$ 下 $c\equiv\alpha\beta$， $k\equiv(\beta-\alpha)/j$，后一个商先用整数代表相减再除。因此第一因子在整个矩形上是同一实数。第二因子正是原矩阵元素。此处不需要 $(u,p)=1$，也不要求 $(Z,t)=1$。

例如 $t$ 为素数且 $s=t$ 时，取 $\lambda=0$ 给出 $-1/\sqrt t$。若 $t$ 被某个素数平方整除，且该素数整除 $Z$，这个选择甚至可能使因子为零。在对应的素数幂上，按最高位平移得到非平凡加性特征的全和。

## 局部二次矩的完整变换

定义

```math
C_t(h)=\sum_{z\bmod t}\mathcal K_t(z)^2 e_t(hz).
```

有 $C_t(0)=\varphi(t)$，并且

```math
|C_t(h)|\ll B^{o(1)}\sqrt{t(h,t)}. \qquad (2)
```

展开平方，正交条件为 $1/x+1/y=-h$，即 $y=-x/(1+hx)$，所以

```math
C_t(h)=\sum_{\substack{x\bmod t\\(x(1+hx),t)=1}}
 e_t\left(\frac{hx^2}{1+hx}\right).
```

以下局部计算用 $a$ 临时表示素因子指数。对每个 $\ell^a\Vert t$ 分开求和。若 $\ell^a\mid h$，用平凡界。否则写 $h=\ell^b h_0,\ b < a,\ n_0=a-b$，局部和为 $\ell^b$ 乘模 $\ell^{n_0}$ 的和，相位函数为

```math
f(x)=\frac{A x^2}{1+hx},\qquad \ell\nmid A .
```

这里 $A$ 含 $h_0$ 及互素余因子的逆元。只须将该和界为 $O(\ell^{n_0/2})$。

当 $n_0=1$，若 $\ell\mid h$，得到去零的二次高斯和。若 $\ell\nmid h$，令 $y=1+hx$，相位为 $A(y+y^{-1}-2)/h^2$， $y$ 遍历非零且不为一的类。补回一项后用[二阶和的 Weil 界 (3.1)](https://arxiv.org/pdf/1609.06097#page=6)。高斯和界在奇素数时由模平方后换成和与差得到，模二直接计数。

当 $n_0\ge2$，置 $r=\lfloor n_0/2\rfloor$。在单位条件下有

```math
f(x+z)\equiv f(x)+z\frac{Ax(2+hx)}{(1+hx)^2}
 +z^2\frac{A}{(1+hx)^3}\pmod{\ell^{n_0}}
\quad\text{若 }\ell^r\mid z .
```

这是因为 $3r\ge n_0$。先沿 $\ell^{n_0-r}$ 的倍数求和，只有 $2+hx\equiv0\bmod\ell^r$ 的类可能留下。奇素数时至多一个单位解。模二的幂时至多两个，因为 $h$ 为奇数时无单位解，恰含一个二因子时可约掉二，含更多二因子时只可能 $r=1$。

若 $n_0=2r$，每个留下的模 $\ell^r$ 类有 $\ell^r$ 项。若 $n_0=2r+1$，在留下的类中写 $x=x_0+\ell^r u$，除去常数相位后得到模 $\ell$ 的二次高斯和重复 $\ell^r$ 次，二次项系数为单位。模二允许额外常数。乘回 $\ell^b$ 得 $O(\ell^{(a+b)/2})$。合并局部界即得 (2)。

## 只在短区间上平均

对任意 $1\le R\le t$ 个连续整数构成的区间 $I$，由 (2) 完成求和得

```math
\sum_{\lambda\in I} b_\omega(\lambda)^2
=R\frac{\varphi(t)}t+O(B^{o(1)}\sqrt t).
```

确实自变量的仿射斜率是模 $t$ 单位，变换频率的公因子不变。除去零频后，利用等比和，所需的额外因子至多为

```math
\sum_{1\le h\le t/2}\frac{\sqrt{(h,t)}}h
\le (1+\log t)\sum_{g\mid t}g^{-1/2}=B^{o(1)}.
```

令 $R=\lceil\sqrt t B^{0.01}\rceil$，则二次均值至少为 $\varphi(t)/(2t)$。由凸性，六次均值至少为 $(\varphi(t)/(2t))^3=B^{-o(1)}$。因此无需逐个寻找可除的局部因子。

用上轮记号， $T_6^{(\lambda)},S_6^{(\lambda)}$ 分别为新矩阵的完整迹和六个顶点互异的环和。由 (1) 它们分别等于原量乘 $b_\omega(\lambda)^6$。给每个矩形任选上述长度的区间 $I_\omega$。以下单侧估计足够

```math
\boxed{\sum_\omega\frac{\mu_\omega}{R X^6}
\sum_{\lambda\in I_\omega} S_6^{(\lambda)}
\ll B^{-30.65}.} \qquad (3)
```

先用上轮 (1) 将左端的环改为完整迹，上界增加至多常数倍及 $B^{-31.96+o(1)}$，因为新矩阵元素仍为 $B^{o(1)}$。再用完整迹的非负性与六次均值下界，得到原矩阵的归一化平均迹为 $O(B^{-30.65+o(1)})$，足以按上轮末节合计。这里没有直接对有符号的 $S_6$ 乘一个随矩形变化的上界。

(3) 仍待证。共同移位只能解决局部因子过小的问题。下一步沿矩形的两个方向考察 $Z+\lambda up$，检验能否把混合三次项改写成两个端点各自的多项式，同时保留同一局部因子。

[LiftedHexagons.lean](../lean/LiftedHexagons.lean) 的 `B33.lh_scale`、`B33.lh_crt`、`B33.lh_grid`、`B33.lh_pair`、`B33.lh_unit`、`B33.lh_shift`、`B33.lh_moment` 核验参数约分的域运算、贝祖分解、剩余类固定、变换换元、平移分子与矩下界。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/LiftedHexagons.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。局部和与解析归约未形式化，完整命题未证。
