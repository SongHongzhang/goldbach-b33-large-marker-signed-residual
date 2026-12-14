# 按分母合并倒数相位的谱估计

**第 91 轮，2026-12-15。** 在[第 71 轮](071-paired-factors.md)中，差值 $\Delta=k_1D_2-k_2D_1$ 满足 $\Delta\equiv k_1D_2\bmod D_1$。若保留这个条件，第二端可写成光滑权乘周期权。下面先给出独立的纸面估计。它只要求周期整除水平，无须移位有指定大小的约数。

## 周期权的估计

用[第 61 轮](061-spectral-average.md)式 (1) 的双线性和 $\mathcal K$、两种符号和参数，特别是 $F=rs,\ G=(F,z)$ 且 $|\alpha_m|\le1$。设 $F$ 平方自由，正整数 $D\mid F$， $1\le M\le F,\ D\le N\le F$。第二端的系数为

```math
\beta_\nu=V(\nu/N)g(\nu\bmod D),\qquad
E^2=\frac1D\sum_{v\bmod D}|g(v)|^2.
```

取 $E\ge0$。设 $V$ 是支在正倍比区间的光滑函数，以完整支集求和。原来的 $\phi(X\cdot)$ 与 $V$ 在固定紧区间上有各阶导数界 $O_j(Z^j)$， $Z\ge1$。对绝对常数 $C$ 和任意 $\epsilon>0$ 有

```math
|\mathcal K|\ll_\epsilon
P^\epsilon (Z(1+X))^C \max(1,X^{-7/32})G^2
\sqrt{MN}  E
\left(1+\frac{\sqrt z}F\right)^{1/2}
\left(D^{0.11}+\sqrt{\frac{MD}N}\right).
\qquad (1)
```

下面 $\ll_\ast$ 可吸收 $P^\epsilon$ 及 $Z$ 的固定次幂。若直接把两端合乘，[第 84 轮](084-split-spectrum.md)的第二个长度代价来自 $MN/F$。现在主要的长度代价来自 $MD/N$。当 $N^2>FD$ 时后一项较小，还须检查 $D^{0.11}$。

## 先提出大移位

按第 61 轮的 Kuznetsov 公式，先处理 Maass 尖点谱。固定新水平 $L\mid F$、两端的缩放 $d,e\mid F/L$，按水平 $F$ 归一化。写 $e_0=(e,z),\ e'=e/e_0$。反演后固定 $b\mid z/e_0,\ (b,L)=1$， $a=z/(e_0b)$。略去模长至多一的因子，需在谱参数绝对值不超过 $K\ge1$ 的新形式上合计

```math
\begin{aligned}
&w_f|A_f\lambda_f(a)B_f|,\qquad w_f=|c_f(1)|^2,\\ &A_f=\sqrt d\sum_i\alpha_{di}\lambda_f(i),\qquad
B_f=\sqrt e\sum_j \beta_{e'bj}\lambda_f(j).
\end{aligned}
```

用旧向量 $f_{e'}$ 的系数，有

```math
c_f(1)B_f=\sqrt{e_0}\sum_{t\ge1} c_{f_{e'}}(t)V(t/T)g(bt),
\qquad T=N/b.
\qquad (2)
```

因为该系数自行要求 $e'\mid t$，所以没有删去任何整除条件。非空时 $T\gg1$。这里 $e_0\le G$，下文将其平方根直接计入损失。

## 加性扭转和尖点

把 $g(bt)$ 按模 $D$ 展开，分数约至既约后写成

```math
g(bt)=\sum_{q\mid D}\sum_{x\bmod q}^{*} w_{q,x}\exp(2\pi\mathrm i xt/q),
\qquad
\sum_{q\mid D}\sum_x^*|w_{q,x}|^2
=\frac1D\sum_{v\bmod D}|g(bv)|^2\le G E^2 .
\qquad (3)
```

最后一步因每个像的原像至多有 $(b,D)\le G$ 个。分母一包括常数项。

固定 $q$，写 $R=F/q$。由于 $(q,R)=1$，每个单位 $x$ 可选整数 $d_1,b_1$ 使 $xRd_1-b_1q=1$。矩阵

```math
W=\frac1{\sqrt R}\begin{pmatrix}xR&b_1\\qR&d_1R\end{pmatrix}
```

代表同一个 Atkin–Lehner 算子 $W_R$。它把 $-d_1/q+\mathrm i/(Fqy)$ 送到 $x/q+\mathrm i y$。主特征下，在第 61 轮的旧形式分解中， $f_{e'}|W_R$ 是另一个缩放 $f_{d'}$ 乘模长一的常数。这里 $d'$ 由 $F,L,e',R$ 决定，常数可依赖 $f,q$，二者都与 $x$ 无关。事实上不同的代表矩阵左商属于 $\Gamma_0(F)$，而对角缩放的变换由该轮的矩阵恒等式给出。

对 (2) 用加性扭转的函数方程。为说明旧向量也可用，列出推导所需的部分。参照 [Kowalski、Michel、VanderKam 附录 A.4](https://www.epfl.ch/labs/tan/wp-content/uploads/2018/10/RSfinal.pdf#page=46)，分别对尖点形式在 $x/q+\mathrm i y$ 的值和 $y$ 倍水平偏导作 Mellin 变换。代入上面的矩阵关系，变量变成 $1/(Fqy)$，后一项另有负号。两端都是尖点，故完整 Mellin 积分是整函数。傅里叶展开中正负指标由奇偶性配对，两个积分分别给出和、差两种扭转。去掉共同的归一化常数后，正指标 Dirichlet 级数在 $s$ 处成为对偶级数在 $1-s$ 处的线性组合。对应的相位和变换因子为

```math
\exp\left(\frac{\pm 2\pi\mathrm i \overline{xR} l}{q}\right),
\qquad
\left(\frac{\sqrt{Fq}}{\pi}\right)^{1-2s}
\prod_{\pm}\frac{\Gamma((1-s+j\pm\mathrm i\kappa_f)/2)}
{\Gamma((s+j\pm\mathrm i\kappa_f)/2)},\quad j=0,1 .
```

横线表示模 $q$ 逆元， $q=1$ 时相位恒为一。这里 $l$ 是对偶正指标， $\kappa_f$ 是谱参数。其余系数有界且与 $x$ 无关。上述论证只用了变换与奇偶性，不要求 $f_{e'}$ 在水平 $F$ 是新形式。

## 先合相位，再作大筛

对每个符号令

```math
U_q(l)=\sum_x^*w_{q,x}
\exp\left(\frac{\pm 2\pi\mathrm i \overline{xR} l}{q}\right).
```

取逆再乘单位元是单位群上的置换。因此由 (3) 和有限傅里叶正交，

```math
\sum_{l\bmod q}|U_q(l)|^2=q\sum_x^*|w_{q,x}|^2,\qquad
\sum_{l\asymp J}|U_q(l)|^2\ll (J+q)G E^2.
\qquad (4)
```

第二个不等式用完整周期覆盖。即使 $J < q$，也保留右边的 $q$。若先对 $x$ 逐项取绝对值，这里就会损失一个分母因子。

在 (2) 中对 $V$ 作 Mellin 反演。移到 $\Re s=-2$，展开绝对收敛的对偶级数，再将 $l$ 作倍比分段。移线时可由上述整性、两侧绝对收敛直线上的级数界和竖带内的 Phragmén–Lindelöf 原理得到多项式增长。所需的有限阶增长由尖点积分和伽马因子给出。设

```math
Y=Fq/T\ge q,\qquad
W(J)=\begin{cases}(J/Y)^{0.39}&J\le Y,\\ (J/Y)^{-5/2}&J>Y.\end{cases}
```

当 $J\le Y$，在这段有限和上移回到 $\Re s=0.89$。由 $|\Im\kappa_f|\le7/64 < 0.11$，未过分子极点。其余段留在 $-2$。在直线 $\Re s=\sigma$，提出的尺度为

```math
T^\sigma(Fq)^{1/2-\sigma}J^{\sigma-1}
=\sqrt{T/J} (J/Y)^{\sigma-1/2}.
```

剩下的权 $(l/J)^{s-1}$ 与 $f$ 无关。由 Stirling 界，伽马比至多花 $O((1+K+|\Im s|)^5)$。对 $\widehat V$ 分部积分可吸收虚部的多项式，剩 $O_\ast(K^5)$。因此在每个积分点，可以先按 (4) 用共同的系数序列，再把依赖 $f$ 的乘子按统一上界提出。

具体地，若系数 $\gamma_l$ 支在 $l\asymp J$，则[合乘估计](084-split-spectrum.md)给出

```math
\begin{aligned}
&\sum_f w_f\left|A_f\lambda_f(a)\sqrt{d'}\sum_j \gamma_{d'j}\lambda_f(j)\right|\\ &\qquad\ll_\ast (KJ)^\epsilon K^2\sqrt M\Vert\gamma\Vert_2
\left(1+\frac{\sqrt{Gz}}F\right)^{1/2}
\left(1+\frac{MJ}F\right)^{1/2}.
\end{aligned}
```

这是第 84 轮的乘积平方和用缩放 $d'$ 回插，另对 $a\mid z$ 用未缩放单指标估计。合乘中 $d'i j\le MJ/d$ 乘常数，不曾把 $a$ 也放进乘积长度。这里的 $J^\epsilon$ 用于可能超过 $P$ 固定次幂的尾段，取 $\epsilon$ 充分小即可。

代入 $\gamma_l=U_q(l)(l/J)^{s-1}$ 及区间限制，并恢复 (2) 的 $\sqrt{e_0}$。在 $K$ 的固定次幂、 $\sqrt{MT} GE$ 与单指标因子之外，所余为

```math
W(J)\sqrt{(1+q/J)(1+MJ/F)}
\ll W(J)\left(1+\sqrt{q/J}+\sqrt{MJ/F}+\sqrt{Mq/F}\right).
```

这里 $W(J)\sqrt{q/J}\le q^{0.11}$，因为 $Y\ge q,\ J\ge1$。另两项在 $J\le Y$ 时均至多为 $\sqrt{MY/F}$，在 $J>Y$ 时随倍比段几何衰减。故求和后只需

```math
\sqrt T\left(q^{0.11}+\sqrt{MY/F}\right)
=\sqrt{N/b} q^{0.11}+\sqrt{Mq}
\le\sqrt N\left(D^{0.11}+\sqrt{MD/N}\right).
```

特别地，反演时 $b$ 可能很大，但它使原段缩短的同时使对偶段变长，两者在第二项恰好抵消。吸收单指标项中的 $G^{1/4}$ 后，总共至多用 $G^{5/4}$，放宽到 (1) 的 $G^2$。所有缩放、分母、新水平和反演因子的选择合计只有约数级。

## 谱参数求和

全纯谱和连续谱用第 61 轮的两端二次矩。由 $N\ge D$ 有 $\Vert\beta\Vert_2\ll\sqrt N E$，又 $M,N\le F$，这两种谱只需 $O_\ast(K^{2+\epsilon}\sqrt{GMN} E)$。这里没有对 Eisenstein 级数作加性扭转的移线。

对小特征值沿用第 61 轮的 $X^{-7/32}$ 损失。实谱和全纯权上，前面的 $K$ 次幂可由光滑性处理。具体地，在 $K\ge2$ 的高段，把贝塞尔方程中的算子 $(x d/dx)^2\pm x^2$ 对 $dx/x$ 分部积分六次，按普通或修正贝塞尔函数选择符号。每次得到谱参数平方的倒数，代价为 $Z(1+X)$ 的固定次幂。再用[变换界 D](https://arxiv.org/pdf/2404.04239#page=15)，已足以合计 $K^{7+\epsilon}$。小段的对数损失可并入 $P^\epsilon$。这样得到 (1)。

## 核验范围

[TwistEnergy.lean](../lean/TwistEnergy.lean) 核验有限加性正交、不同相位合并后的平方和、单位群上的单射、尺度、短段指数与尖点矩阵的代数关系。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/TwistEnergy.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。谱理论、函数方程和 (1) 尚未形式化。将 (1) 用到原题前，还需核验差值权分离、非零频率限制和各长度范围。三块逐偶数的合计下界仍未证。
