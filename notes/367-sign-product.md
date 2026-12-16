# 四次项分开同号与异号，但两种权不能独立指定

**第 367 轮，2026-12-16。** 沿用[上轮](366-twisted-kernel.md)的归一化、固定测试函数 $F$ 与正参数紧集。记

```math
J_\times(\tau)=\frac14\sum_{s,t=\pm1}st J_{s,t}(\tau).
```

这个组合是同号之和减异号之和再除以四。令 $U=A_1^2,\ V=A_2^2$，定义

```math
H(U,V)=\int_0^\infty\int_0^\infty
 \overline{F(u,v)}F(V/v,U/u)\frac{du\,dv}{uv}.
```

写 $d=\sqrt{1+w^2}$，并记

```math
P_0=\int_{\mathbb R} d\,H(U/d,V/d)\,dw=UV C_0,\qquad
T=\int_{\mathbb R}d\left(1+\frac{w^2}{d^2}\right)H(U/d,V/d)\,dw.
```

以下为纸面推导，有

```math
\boxed{J_\times(\tau)=\frac{(2\pi)^4}{\tau^2}T+O_F(|\tau|^{-3}).}
\qquad (1)
```

当 $F$ 实非负时 $P_0\le T\le2P_0$。例如 $U=V=1$ 且 $F(1,1)>0$ 时此项确实为正。这里正性只指渐近系数。

## 四个正弦

回到上轮换元前的 [BBM 式 (2.5)](https://arxiv.org/pdf/1410.5106#page=4)。令

```math
p=\frac{y(xy-w)+x}{1+x^2+(xy-w)^2},\qquad
q=\frac{xw+y}{1+y^2+w^2}.
```

反射 $(x,w)\mapsto(-x,-w)$ 时， $p$ 变号， $q$ 不变。反射 $(y,w)\mapsto(-y,-w)$ 时相反。两次反射均保留其余测试函数自变量、比值相位和积分测度。故对这两个反射平均，原指数因子变成

```math
\cos(2\pi(su x+a p))\cos(2\pi(tv y+b q)),
\qquad a=U/u,\quad b=V/v.
```

再按 $st$ 取平均，精确得到

```math
\sin(2\pi u x)\sin(2\pi v y)\sin(2\pi a p)\sin(2\pi b q).
```

因此零点的四阶以下导数全部消失。反射同时改变 $w$，上式用在完整积分中。

## 第一个留下的导数

用上轮的二次相位坐标 $X,Y$。在原点， $x,y,p,q$ 的线性部分依次为

```math
dX+wY,\qquad Y,\qquad X/d,\qquad wX/d+Y .
```

相乘得到

```math
\frac wd(X^3Y+XY^3)+
 \left(1+\frac{w^2}{d^2}\right)X^2Y^2 .
```

正弦乘积的四次部分还要乘 $(2\pi)^4uvab=(2\pi)^4UV$，其中 $UV$ 与变换的外部因子抵消。其余振幅只用零点值。上轮的高斯乘子再展开一项，得到微分算子

```math
-\frac{1}{8\tau^2}(\partial_Y^2-\partial_X^2)^2 .
```

它在原点消去两项奇次幂，对 $X^2Y^2$ 给出 $1/\tau^2$。余项由傅里叶变换的六阶绝对矩控制。乘以零点雅可比 $d$ 并积分即得 (1)。

## 两种权的依赖

记 $\mathcal E=U\partial_U+V\partial_V$， $R=T-P_0$。固定 $U,V$ 时， $H(U/d,V/d)$ 在 $w$ 上紧支。在正参数的紧集内支集一致有界。积分一个全导数，得到

```math
0=\int_{\mathbb R}\frac{d}{dw}
 \left[w d\,H(U/d,V/d)\right]dw
=P_0+R-\mathcal E R .
```

因此

```math
\boxed{(\mathcal E-1)T=\mathcal E P_0.} \qquad (2)
```

沿每条射线写 $P_0(z)=P_0(zU,zV)$， $T(z)$ 同理。两者在足够小的 $z>0$ 上恒为零。积分 (2) 得

```math
T(z)=P_0(z)+z\int_0^z P_0(r)\frac{dr}{r^2}.
```

这也适用于由任意有限个固定 $F$ 产生的系数对的常系数线性组合。因此，若想同时消去全正象限上的共同首项并保留非零的符号乘积首项，单靠这样的组合办不到。只在一个局部区间消去 $P_0$ 时，先前区间的积分仍可留下沿射线的一次齐次项。改变频率尺度、令系数随参数变化或使用其他实群测试函数也不在此限制内。

(1) 计算的是四个变换的组合。迹公式里每个变换还分别乘有不同的有限和，不能直接抽出这个组合。下一步检验改变实频率平均的中心能否在保持精确命中项时分出不同的渐近阶数，并核算放大后误配、变换余项与谱侧的代价。

[SignProduct.lean](../lean/SignProduct.lean) 的 `B33.sp_reflect`、`B33.sp_product`、`B33.sp_linear`、`B33.sp_quartic`、`B33.sp_even`、`B33.sp_weight`、`B33.sp_deriv`、`B33.sp_transport` 核验反射代数、余弦组合、线性项、四次多项式、偶部、正权界与微分关系中的标量恒等式。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SignProduct.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析展开、导数及积分未形式化，完整命题未证。
