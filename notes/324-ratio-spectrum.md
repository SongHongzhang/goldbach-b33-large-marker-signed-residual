# 从比值平均回到短加性频率的平方和

**第 324 轮，2026-12-16。** [上轮](323-ratio-lattice.md)的支集与核系数共用比值 $r$。以下先计算全部扭转的预算，再给出只用一列频率的充分条件。为能合计全部比值，回到[第 321 轮](321-gram-rows.md)的 $Z_q$，不作任何长变量对的删除。解析部分为纸面推导。

## 保留两侧短和

固定 $j\ne k,\ g=(j,k) < B^{1/8}$，置 $L=[j,k],D=qL,H=D/M$。对 $z\bmod D$，用[第 314 轮](314-conductor-split.md)的本原行写

```math
F(x,a)=F_{j,b}(z)\overline{F_{k,b}(z)},\quad
z\equiv x\bmod q,\quad z\equiv a\bmod L,\qquad
A_h(x)=\mathbb E_{a\bmod L}F(x,a)e_L(\bar qha).
```

这里和下文的无星号均值包括零点， $F$ 在非单位上为零。设

```math
C_{hu}(r,t)=\mathbb E_{x\bmod q}
 A_h(x)\overline{A_u(rx)}e_q(-tx),\qquad
E=\mathbb E_{x,a}|F(x,a)|^2 .
```

则有

```math
\boxed{\mathbb E_{r\bmod q}^{*}\sum_{h,u\bmod L}\sum_{t\bmod q}|C_{hu}(r,t)|^2
=\frac q{q-1}E^2\ll n^{o(1)}N^4.} \qquad (1)
```

先对 $t$ 用 Parseval。给定非零 $x$， $rx$ 均匀取遍单位， $x=0$ 的项已经为零。对 $h,u$ 分别用小模数的 Parseval 即得等式。最后用[第 319 轮](319-four-kernels.md)的单位平均上界， $b$ 的乘法作用是置换。

## 实际扭转的系数

对平方的第二列取相反频率 $h'=-u$。依上轮公式，实际需要 $t=(ru-h)/L\bmod q$。短盒中同一个小坐标频率约重复 $q/M$ 次。若只用 (1)，在 $|h|,|u|\le H$ 内先对 $r$ 和两整数用柯西，绝对和的比值平均至多为

```math
n^{o(1)} H(q/M)N^2 .
```

中心指数比 $N^2$ 多 $32$。即使在不同扭转上取样，这个总平方上界也没有计入实际系数的分布。

令

```math
a_h=\mathbb E_{x\bmod q} A_h(x)e_q(hx/L)
=\frac1D\sum_{z\bmod D}F_{j,b}(z)\overline{F_{k,b}(z)}e_D(hz).
```

在 $e_q$ 中除以 $L$ 用模逆。由 $y=rx$ 有精确式

```math
\frac1q\sum_{r\bmod q}^* C_{hu}(r,(ru-h)/L)=a_h\overline{a_u}.
```

这一步相当于只取乘法主特征。这里的分母是 $q$，与 (1) 的概率平均不同。若限制 $r$ 则等式不再由置换给出。[第 323 轮](323-ratio-lattice.md)的唯一性只用于保留的比值，泊松等式本身对所有单位比值都成立。

## 一个正项充分条件

写 $w_h=|\widehat W(h/H)|$，其中 $W$ 是原实外窗。只须在一个可缩小的中心邻域内对某个 $\delta>0$ 证明

```math
\boxed{\frac1Q\sum_{q\sim Q}\frac1{J^2}
\sum_{j\ne k,\ g < B^{1/8}}
 \frac H{N^2}\sum_{h\ne0} w_h |a_h|^2
\ll B^{-\delta}.} \qquad (2)
```

事实上 $a_0=0$，因为有单侧素数。按上面的比值求和或直接使用一维泊松，

```math
|G_{jk}|^2=M^2\left|\sum_h\widehat W(h/H)a_h\right|^2
\ll M^2H\sum_{h\ne0} w_h|a_h|^2.
```

权的绝对和为 $O(H)$。第 321 轮的 $Z_q$ 是 $|G_{jk}|^2/D_q^2$ 按 $J^2$ 归一的和。 $MN/D_q\le B^{7\eta}$，取 $14\eta < \delta$。对角与大公因子用该轮单行估计，合计至多 $B^{14\eta+o(1)}(1/J+B^{-1/8})$，故 (2) 足够。这个条件没有反向证明。

沿用[第 306 轮](306-mixed-cuts.md)的完整相关，在单侧素数改用去均值核，零频消失，非零频仍有平方根界。共享素数对零频用平凡界。因此在 $0 < |h| < q$ 有 $|a_h|\ll n^{o(1)}N^2\sqrt{(g,h)/D}$。其余尾部可忽略。用 $\sum_{h\ne0} w_h(g,h)\ll n^{o(1)}H$，得到单对预算 $n^{o(1)}H^2N^2/D$，中心互素时仍多 $B^{11}$。

另一方面， $a_h$ 在完整周期的平方和就是 $E$。短频若按长度占比取得平方质量，(2) 的单对尺度为 $H^2/D$，中心互素时为 $B^{-53}$。下一步检验把 $b$ 换遍单位时的平均，并把偏大的移位换回同一个目标整数。

[RatioSpectrum.lean](../lean/RatioSpectrum.lean) 的 `B33.spectrum_ratio`、`B33.spectrum_energy`、`B33.spectrum_weight`、`B33.spectrum_cost` 核验比值换元、平方和分离、加权柯西和中心指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RatioSpectrum.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
