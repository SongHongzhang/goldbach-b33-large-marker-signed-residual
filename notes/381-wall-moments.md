# 长平移的谱定位和联合矩

**第 381 轮，2026-12-17。** 用[上轮的平方估计](380-shift-gram.md)，把[固定整数时的谱定位](373-wall-pair.md)推广到实际的长平移和实频率。更具体地，同端所有固定阶矩都有显式主项。不同素数集之间也能保留算子替换前已有的行和节省。

## 伸缩后的算子

令 $x_1=\log(y/\sqrt Y),x_2=\log(v/\sqrt Y)$，用 $g(x)=\overline{F(y,v)}/(yv)$ 表示输入。写 $Z(g,\phi)$ 为上轮 $Z_j(\alpha)$，它对 $g$ 线性。固定紧支集，以下各常数只需两输入的有限阶光滑范数，阶数可随所求矩改变。设

```math
\begin{gathered}
k_0=i\tau/3,\quad
p=(E_2+3k_0^2)/\tau,\quad
q=(E_3+k_0 E_2+k_0^3)/(i\tau),\\[2pt]
P_0=-i(\partial_1-\partial_2),\qquad Q_0=-\partial_1\partial_2 ,
\end{gathered}
```

$E_j$ 为谱参数的基本对称多项式。此处 $p$ 表示谱变量。平移指标用 $k$，令 $z=k/N$， $r=1+Rz$。测试函数伸缩后的归一化输入正好是 $g$ 的平移，因为分母 $yrv$ 吸收了 $r$。依第 373 轮的算子恒等式，乘以 $p,q$ 分别等于在每一项上把 $g$ 换为

```math
\begin{aligned}
P_z g&=P_0 g+\frac1\tau
 (V_1+V_2-\partial_1^2+\partial_1\partial_2-\partial_2^2)g,\\[2pt]
Q_z g&=Q_0 g+\frac1{i\tau}
 (V_1\partial_2-V_2\partial_1+
 \partial_1\partial_2(\partial_2-\partial_1))g,\\[2pt]
V_1&=4\pi^2Y e^{2x_1},\qquad
V_2=4\pi^2R^2Y(z+1/R)^2 e^{2x_2}.
\end{aligned}
```

$P_z,Q_z$ 中的变量下标表示使用实际势函数， $P_0,Q_0$ 专指上面的常系数部分。算子不微分 $z$。最大势函数除以 $\tau$ 至多为常数乘

```math
\epsilon=B^{-6.2},\qquad R^2Y=B^{20.8},\quad Y\le B^{17}.
```

对固定多项式 $D$，按单项式 $p^a q^b$ 固定复合次序。保留消去所有修正的项及其余项，得到

```math
D(P_z,Q_z)g=D(P_0,Q_0)g+\epsilon\sum_\ell z^\ell g_\ell(x).
\qquad (1)
```

确实，每个非主项至少用一次修正。微分落在某个势函数上只引入固定倍数， $1/R$ 有界。故 $g_\ell$ 的每个所需固定阶范数一致有界，项数固定。把 $z^\ell$ 并入平移窗，即得到谱向量的精确等式，右边各项分别为 $Z(D(P_0,Q_0)g,\phi)$ 和 $\epsilon Z(g_\ell,z^\ell\phi)$。这一点允许在合计以后估计误差。

## 同端矩

写

```math
W_j=\frac1N\sum_u|\alpha_u|^2\frac{u-1-(-1)^j}{2},
\qquad \mathcal B_\alpha=\frac QN\sum_u|\alpha_u|^2 .
```

用第 380 轮对同窗作复极化。对 (1) 余项用同端平方和柯西。取弧度制酉傅里叶变换，有

```math
\boxed{\begin{aligned}
\int D(p,q)|Z(g,\phi)|^2\,d\varpi
={}&W_j\|\phi\|_2^2
 \int D(\xi_1-\xi_2,\xi_1\xi_2)|\widehat g(\xi)|^2\,d\xi\\[2pt]
 &+O_D(\epsilon\mathcal B_\alpha).
\end{aligned}}
```

这里使用 $B^{-11.28}\le\epsilon$。幺正谱上 $p,q$ 均为实数，见[第 374 轮](374-wall-wave.md)。取任意高偶次矩，再按第 373 轮的根恢复，把 $\mu_j+k_0$ 依模从小到大记为 $a,b,c$。有 $|c|\ge\tau/3$， $|ab|\le3|q|$， $|a+b|\le3|p|+9|q|/\tau$。故对任意固定 $J$ 和 $T\ge1$，

```math
\int_{\max(|a|,|b|,|c-i\tau|)>T}|Z|^2\,d\varpi
 \ll_J T^{-J}\mathcal B_\alpha .
```

这次常数与整数无关。取 $T=B^\delta$，任意固定 $\delta>0$，可在第 378 轮的放大和频率积分后仍把两端谱配对限在这个区域，误差任意次幂小。精确对角作为单独的标量保留。

## 异端矩的误差要另估

令 $Z'$ 为不交素数集上的另一端，窗、输入与半和半差编号均可不同。两端系数模长至多一。记

```math
\mathcal E=\frac{H^2\log B}{MQL}.
```

由上轮的逐对估计，(1) 给出

```math
\boxed{\int D(p,q) Z(g,\phi)\overline{Z'}\,d\varpi
=\int Z(D(P_0,Q_0)g,\phi)\overline{Z'}\,d\varpi
+O_D(\epsilon\mathcal E).}
```

具体地，对每个修正直接把 $z^\ell\phi$ 和另一端的窗放进[第 377 轮](377-wide-shift.md)。上轮的分部逐字适用，两测试允许不同，支集在同一固定紧集即可。精确对角只有不同圆周中心，快速衰减。若用同端柯西估计这些项，就会失去 $\mathcal E$ 中的节省。

对照[第 378 轮式 (2)](378-null-band.md)常数投影的预算，两者之比为

```math
\frac{\epsilon\mathcal E}{(QH/N)B^{0.21}R/L}
=\epsilon\frac{nH\log B}{MQ^2 B^{0.21}}\ll B^{-1.1}.
```

因此这一误差足够小。公式本身不保证主项小，特别是 $D=1$ 时两边主项相同。固定阶矩也没有给出收缩谱区的质量。下一步检查判别式的波动估计能否在长平移下使用，并区分同端质量与异端抵消。

[WallMoments.lean](../lean/WallMoments.lean) 的 `B33.wm_shift`、`B33.wm_p`、`B33.wm_q`、`B33.wm_symbol`、`B33.wm_disc`、`B33.wm_order`、`B33.wm_transfer` 核验势函数伸缩、算子分拆、主符号、判别式主项、两因子展开和误差指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/WallMoments.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化，完整命题未证。
