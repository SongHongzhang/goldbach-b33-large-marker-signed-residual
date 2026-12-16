# 沿两条零线分开估计，把实频率尺度降至 27

**第 378 轮，2026-12-17。** [第 376 轮](376-finite-band.md)使用 $B^{187}$ 附近的非负平均。现在改用[上轮](377-wide-shift.md)更长的正平移和有符号的平均，频率只需在 $[B^{27},2B^{27}]$。下面核算代价。此处给出的是原谱目标的另一条充分条件。

## 新的平均

沿用 $R=B^{10.4}/\sqrt Y$， $N=nR$。两端取同一个固定非负 $\phi=\psi\in C_c^\infty(1,2)$，积分为一。记

```math
L=B^{27},\qquad R_1=\int (1+Rz)\phi(z)\,dz\asymp R,
\qquad D_\chi(\tau)=\sum_{u,p}\alpha_u\beta_p
 \frac14\sum_{a,b=\pm1}\chi(b,a)D^{a,b}_{up}(\tau).
```

上轮已经扣除精确对角。取足够大的固定整数 $J$，选择 $g_m\in C_c^\infty(1,2)$ 使

```math
\int g_m(z)z^{-j}\,dz=1_{j=m}\quad(0\le j < J).
```

仍用[第 368 轮](368-ratio-probe.md)的算子 $(zb)'$，把插值节点扩大为 $0,\ldots,J-1$ 即可。对应 $\chi=1,s,t,st$ 取 $m=0,1,1,2$。存在固定有限阶 $d$，使

```math
\boxed{
\left(\frac{L}{R_1}\right)^m
\int g_m(z)\frac{Lz}{2\pi}D_\chi(Lz)\,dz
=\mathfrak P_\chi(F)+O\left(\|f_0\|_{C^d}^2 B^{-50}\frac{QH}{X}\right).}
\qquad (1)
```

## 两个不等的微分尺度

按上轮，精确层 $D_1=Mhu,\ D_2=Mhp$ 外可略。记 $d_1=\sqrt P,\ d_2=\sqrt{Q_0}$。在整个支集上

```math
d_1\asymp d_2\asymp D=\frac n{MhQY},\qquad
D\sqrt Y\ll B^{16.3104}.
```

用[第 376 轮的二次相位坐标](376-finite-band.md) $\xi,\eta$。把当时的完成平方变量改记为 $\lambda=\mathrm{sgn}(\xi)\sqrt{e^{\xi^2}-1}$， $y$ 是 $\eta$ 的相同函数。这里和下文的符号函数在零点按连续值使用。

先把两端连续平均放进振幅，得到上轮的 $\widehat\phi(tRv_0 y)$ 和 $\widehat\phi(R a_0 p_1)$。由 $p_1=\lambda d_2/d_1^2$， $a_0\asymp\sqrt Y D$，两个自变量模长分别与 $B^{10.4}|y|,\ B^{10.4}|\lambda|$ 可比。因此可插入光滑截断到 $|\xi|,|\eta|\le 2B^{-10.3}$，在半宽处恒为一。其余区域已有任意次幂衰减。这样无需在远处估计增大的伸缩相位。

取 $\sigma=1$ 若 $w\ge0$，否则取 $-1$。定义

```math
A=\xi+\sigma\eta,\qquad C=\xi-\sigma\eta,
\qquad \eta^2-\xi^2=-AC .
```

振幅中只剩未伸缩的相位 $e(-s u_0 x-t v_0 y-b_0p_2-a_0 p_1)$ 与上述两个傅里叶因子。两个可能很大的项有共同的小因子。具体地，

```math
\begin{aligned}
(1+y^2)x&=d_2(\lambda+\sigma y)-\sigma y(d_2-|w|),\\[2pt]
(1+y^2)p_2&=(w/d_2)(\lambda+\sigma y)+y(d_2-|w|)/d_2 .
\end{aligned}
```

由于 $\lambda$ 是 $\xi$ 的光滑奇函数， $\lambda+\sigma y$ 为 $A$ 乘一个各阶导数有界的函数。又 $d_2-|w|=(1+y^2)/(d_2+|w|)$，其各阶横向导数均为 $O_j(D^{-1})$。所以仅作 $C$ 微分时， $u_0x$ 和 $b_0p_2$ 各阶导数均为

```math
O_j(D\sqrt Y\,|A|+\sqrt Y/D)\ll_j B^{10.4}.
```

一旦有 $A$ 微分，改用 $O_j(B^{16.311})$。其余两项 $v_0 y,a_0 p_1$ 各阶导数为 $O_j(\sqrt Y)$，两处傅里叶因子的自变量则为 $O_j(B^{10.4})$。测试输入和雅可比的对数尺度按第 376 轮控制，截断每次至多花 $B^{10.3}$。若 $G$ 为横向振幅，任意固定 $i,j$ 有

```math
|\partial_A^i\partial_C^j G|
\ll_{i,j} B^{C_0}(B^{16.311})^i(B^{10.4})^j.
```

这里把所需测试范数定为一，固定幂 $C_0$ 不随阶数改变。对指数函数求导时，每个含 $A$ 微分的相位因子至少分到一次 $A$ 微分，故有上式。

## 余项只支付两尺度之积

横向振荡为 $\exp(-i\tau AC/2)$。与[第 366 轮](366-twisted-kernel.md)相同，乘 $\tau/(2\pi)$ 并计入雅可比 $1/2$ 后，傅里叶乘子是 $\exp(2i\zeta_A\zeta_C/\tau)$，这里使用弧度制。展开至 $J-1$ 阶，余项受 $J$ 次混合绝对矩乘 $O_J(\tau^{-J})$ 控制。分别在两坐标分部至多 $J+2$ 次，即可用上面的导数界估计此矩。于是余项合计至多为

```math
O_J\left(B^{C_1}\left(\frac{B^{16.311+10.4}}{L}\right)^J\right).
```

所有求和、积分范围、额外的 $(L/R_1)^m$ 与归一化均并入 $C_1$，它与 $J$ 无关。因 $16.311+10.4=26.711 < 27$，先取充分大的固定 $J$，再选有限阶 $d$ 即够。此处不要求导数常数对 $J$ 一致。

## 选出的系数

矩条件只留下第 $m$ 项。计算原点导数时可以把两端傅里叶因子再写为 $r=1+Rz_1,\ r'=1+Rz_2$ 的伸缩平均，因参数范围紧且已固定 $n$。按第 369 轮重排符号，有限和部分不变。设 $d_0=\sqrt{1+w^2}$，线性相位的两个导数为

```math
L_\xi=su_0d_0+(b_0w+r'a_0)/d_0,\qquad
L_\eta=su_0w+t r v_0+b_0 .
```

平方差中的一次符号项分别为 $-2s r'U_\circ$ 和 $2t r V_\circ$。符号乘积的二次项仍关于 $w$ 为奇。[第 367 轮](367-sign-product.md)四正弦的四次项则整体乘 $rr'$。所以四个投影抽出的系数分别是原系数乘 $1,r',r,rr'$。连续平均后乘数正是 $R_1^m$。这证明 (1)，其中与原定义的差还包括第 369 轮的任意次幂小误差。

## 剩余精度

记 $\mathcal D_\chi=\int g_m(z)z D_\chi(Lz) dz$。因 $N=nR,\ X=B^{175.93}$，只需对每个指定投影证明

```math
\boxed{|\mathcal D_\chi|\ll\|f_0\|_{C^d}^2
 \frac{QH}{N} B^{0.21}\left(\frac R L\right)^{m+1}.}
\qquad (2)
```

这里 $QH/N$ 是两端平移系数范数乘积的上界尺度。固定频率时，系数上的指标幂是公共的单位模对角乘子，素数幂相位可并入权。展开平方，同一个圆周中心给 $O(1/N)$，不同中心相距至少 $1/(4Q^2)$，由泊松和 $\phi$ 的光滑性可得任意次幂衰减。半和与半差也服从此上界。这只是系数估计，未将依赖指标的谱测试函数当成同一个函数。

在 $B^{1.9}\le R\le B^{10.41}$ 内，(2) 相对该尺度要求省下的指数介于 $16.38$ 与 $75.09$。换回 (1) 正好是[第 371 轮式 (1)](371-polar-slice.md)的预算。降低实频率并未越过原临界限制。下一步要查两端指标伸缩与谱相位能否在各端先求和时产生额外抵消。

[NullBand.lean](../lean/NullBand.lean) 的 `B33.nb_null`、`B33.nb_split`、`B33.nb_gap`、`B33.nb_signs`、`B33.nb_product`、`B33.nb_norm`、`B33.nb_cost` 核验两方向分解、两处共同因子、平方差、四次乘数、归一化与指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/NullBand.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
