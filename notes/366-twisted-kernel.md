# 长元比值扭曲的二次相位与第一项符号差

**第 366 轮，2026-12-16。** [上轮](365-weyl-sign.md)要求在长元变换中产生比值相位。给同一个测试函数乘上模长一的幂后，该相位可以完全提出，剩下的积分沿两个实变量具有精确的二次相位。下面给出固定紧集上的纸面展开。它解释了为什么仅取首项不能选出目标符号。

## 变换

取 [Blomer、Buttcane 与 Maga 式 (2.5)](https://arxiv.org/pdf/1410.5106#page=4) 的 $\mathcal J_{\epsilon;F}$，记 $\epsilon=(s,t),\ s,t=\pm1$。以下 $A_1,A_2$ 在正半轴的固定紧集内， $F$ 为固定光滑紧支函数。写

```math
F_\tau(u,v)=(u/v)^{-i\tau/3}F(u,v),
\qquad
J_{s,t}(\tau)=
\frac{|\tau|}{2\pi}(A_1/A_2)^{-2i\tau/3}
\mathcal J_{\epsilon;F_\tau}(A_1,A_2).
```

令 $d=\sqrt{1+w^2}$， $a=A_1^2/u,\ b=A_2^2/v$，定义

```math
C_0=(A_1A_2)^{-2}
\int_{\mathbb R}\int_0^\infty\int_0^\infty
 d\,\overline{F(u,v)}F(b/d,a/d)
 \frac{du\,dv}{uv}\,dw .
```

则存在与符号无关的 $C_1$，使得当 $|\tau|\to\infty$ 时

```math
\boxed{
J_{s,t}(\tau)=C_0+\frac{C_1}{\tau}
+\frac{4\pi^2 i}{\tau}(sA_1^2-tA_2^2)C_0
+O_F(|\tau|^{-2}).} \qquad (1)
```

误差常数还依赖所取紧集。若 $A_1=A_2=1$ 且 $F$ 实非负，在 $(1,1)$ 为正，则 $C_0>0$，符号差确实出现。

## 完成平方

把式 (2.5) 的三个实变量写成 $x,y,w$，将其余两变量改为 $u=A_1y_1,\ v=A_2y_2$。设

```math
P=1+x^2+(xy-w)^2,\qquad Q=1+y^2+w^2 .
```

第一处测试函数取共轭，第二处自变量是 $(b\sqrt P/Q,a\sqrt Q/P)$。因此扭曲给出的因子为

```math
(A_1/A_2)^{2i\tau/3}\exp\left(\frac{i\tau}2\log(Q/P)\right).
```

两测试函数同时非零时，后两自变量乘积为 $ab/\sqrt{PQ}$，故 $PQ$ 有界，所有变量都在固定紧集。利用

```math
(1+y^2)P=Q+((1+y^2)x-yw)^2 ,
```

置 $r=((1+y^2)x-yw)/\sqrt Q$，再令

```math
X=\mathrm{sgn}(r)\sqrt{\log(1+r^2)},\qquad
Y=\mathrm{sgn}(y)\sqrt{\log(1+y^2)} .
```

两个单变量变换都在零点光滑，导数为一，且为全局微分同胚。于是 $\log(Q/P)=Y^2-X^2$ **精确成立**。原点处逆变换雅可比为 $d$，一阶部分为 $x=dX+wY,\ y=Y$。

## 二阶导数中保留的符号

把逆变换的雅可比、两个未扭曲测试函数及原指数相位放入振幅 $G(X,Y)$。保留外部的 $(A_1A_2)^{-2}du dv dw/(uv)$。若 $\mathscr D=\partial_Y^2-\partial_X^2$，则

```math
\frac{|\tau|}{2\pi}\iint e^{i\tau(Y^2-X^2)/2}G(X,Y)\,dX\,dY
=G(0,0)+\frac i{2\tau}\mathscr D G(0,0)+O_F(|\tau|^{-2}).
```

例如用弧度制傅里叶反演，在两变量中先加趋于零的高斯阻尼。两个高斯积分的常相位相消，所得乘子趋于 $\exp(i(\xi^2-\eta^2)/(2\tau))$，模长一致有界。展开到一次，误差由振幅傅里叶变换的四阶绝对矩控制，紧支与光滑性保证一致可积。

原指数相位为 $\exp(-2\pi i L)$，其中

```math
L=su x+tv y+b(xw+y)/Q+a(y(xy-w)+x)/P .
```

在 $(X,Y)$ 同时取反时， $L$ 为奇，其余振幅为偶。故二阶导数的符号依赖仅来自线性项的平方。原点处

```math
L_X=su d+(bw+a)/d,\qquad L_Y=su w+tv+b .
```

直接相减得

```math
L_Y^2-L_X^2=v^2-u^2+\frac{b^2-a^2-2ab w}{d^2}
 -2sA_1^2+2tA_2^2+2stuv w.
```

最后一项在 $w$ 上为奇，零点处的其余权为偶。乘上 $-4\pi^2$ 和 $i/(2\tau)$，对外部变量积分，就得到 (1)。这一步不能先在 $w$ 上取绝对值。

## 对选取符号的意义

在上述归一化下， $J_{+,-}-J_{-,+}$ 的首个差为 $8\pi^2 i(A_1^2+A_2^2)C_0/\tau$，而

```math
J_{+,+}+J_{-,-}-J_{+,-}-J_{-,+}=O_F(|\tau|^{-2}).
```

因此要把两种异号之和与同号之和区分开，至少要继续计算一阶以后的项，或更换测试方式。以上结果只针对固定紧集。实际模数会使 $A_1,A_2$ 变动，而且提出的 $|\tau|$ 也需在谱侧支付。尚未获得目标实权或所需的谱估计。下一步先计算四阶导数中 $st$ 的系数，检查其对 $w$ 的积分是否仍消失。

[TwistedKernel.lean](../lean/TwistedKernel.lean) 的 `B33.tk_square`、`B33.tk_subst`、`B33.tk_twist`、`B33.tk_linear`、`B33.tk_diff`、`B33.tk_odd`、`B33.tk_contrast` 核验完成平方、相位比值、扭曲因子、线性项、平方差、奇偶与符号组合。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/TwistedKernel.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。微分、积分与渐近展开未形式化，完整命题未证。
