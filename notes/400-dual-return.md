# 同向首项恢复原半径和四种投影比例

**第 400 轮，2026-12-17。** [上轮](399-periodic-poles.md)只检验了去掉谱系数的共同整数。现在对其中 $h=k=0$ 的两项作进一步辨认。取 $0<|x|$ 且 $|\Re x| < 1/2$。以下比较的是算术检验里的系数，尚未证明这些项等于谱反演中的单位元贡献。

## 周期变换将半径送回何处

继续用 $q=up$， $m=i+j$，用 $\mathrm i$ 表示虚数单位。对 $\sigma=\pm1$ 置

```math
a=j+\sigma x,\quad b=i+\sigma x,\quad
z=1+a+b,\quad
L_j^\sigma(x,T)=(2\pi)^{-1/2-a} c_{j,0}^\sigma(x,T).
```

用上轮的周期函数方程，并纳入[第 397 轮](397-dual-length.md)两端的常数相位、[第 390 轮](390-far-gamma.md)的径向幂和 $N^{2x}$。对每个变换频率 $d\ge1$， $(d,q)=1$，记

```math
U=\frac{nu}{Mdp^2},\quad V=\frac{np}{Mdu^2},\quad
r=\sqrt{UV}=\frac n{Md\sqrt q}.
```

因 $q/(d D_u)=RV/T$， $q/(d D_p)=RU/T$，这一项写成

```math
\begin{aligned}
&\frac{C_{u,j}(np/(Md)) C_{p,i}(nu/(Md))}{d}\\[2pt]
&\quad\times\mathrm i^m
 \left(e^{\mathrm i\pi z/2}+(-1)^m e^{-\mathrm i\pi z/2}\right)
 \Gamma(z)L_j^\sigma(x,T)\overline{L_i^\sigma(\bar x,T)}\\[2pt]
&\quad\times(R/T)^m V^j U^i
 \left[\frac{2\pi^2 R Y}{T}\left(\frac{Rr}{T}\right)^\sigma\right]^{2x}.
\end{aligned}\qquad (1)
```

省略共同的 $1/(upMT)$、谱外权和径向变换本身。式 (1) 随 $d$ 求和按上轮的整函数延拓理解，不能在不绝对收敛处逐项截尾。这里 $C$ 是[第 398 轮](398-periodic-diagonal.md)的中心化和。两个 $2\pi$ 幂因 $z=1+a+b$ 抵消。特征相位 $\mathrm i^{-3j}\overline{\mathrm i^{-3i}}$ 再乘有限变换的 $(-1)^i$ 给出 $\mathrm i^m$。若只展开两个 $C$ 的非修正部分，所得正是[第 369 轮](369-sign-window.md)的 $\sum_{s,t}s^i t^j S^*_{s,t}/(4Md)$。完整式仍含偶投影每处的 $-1/(u-1)$ 或 $-1/(p-1)$。

于是负支括号为 $2\pi^2Y/r$，正支为 $2\pi^2Y R^2r/T^2$。负支的半径与[第 371 轮](371-polar-slice.md)相同，且角变量也是 $\log(U/V)=3\log(u/p)$。正支没有这一消去。

## 负支的四个系数

在 $w=j-x$，由 $\Gamma_{\mathbb R}$ 在零处留数二，取移线的负留数得

```math
L_j^-=
2\widehat f(1+j)\left(\frac{T}{2\pi}\right)^{1/2+j-x}
\frac{\Gamma_{\mathbb R}(2x)\Gamma_{\mathbb R}(x+\mathrm iT)}
{\Gamma_{\mathbb R}(1+2j)\Gamma_{\mathbb R}(1+2j-2x)
 \Gamma_{\mathbb R}(1+2j-x-\mathrm iT)} .
```

[原平移窗](378-null-band.md)给出 $\widehat f(1)=1$ 和 $\widehat f(2)=R_1/R$。由 $\Gamma_{\mathbb R}(w+2)=w\Gamma_{\mathbb R}(w)/(2\pi)$ 得

```math
\frac{L_1^-}{L_0^-}=
 \frac{4\pi^2 T R_1/R}{(1-2x)(1-x-\mathrm iT)}.
```

又 (1) 中指数和乘 $\mathrm i^m$ 等于 $2(-1)^m\sin(\pi x)$。把两个有限和留在式外，按 $(i,j)=(0,0),(1,0),(0,1),(1,1)$ 排列，算出的标量相对于第一项依次为

```math
1,\qquad
\frac{-4\pi^2 R_1 U}{1-x+\mathrm iT},\qquad
\frac{-4\pi^2 R_1 V}{1-x-\mathrm iT},\qquad
\frac{(2\pi)^4R_1^2 UV}{(1-x)^2+T^2}\frac{2-2x}{1-2x}.
```

各乘 $(T/R_1)^m$ 后，后三项的主阶分别为 $4\pi^2\mathrm i U$， $-4\pi^2\mathrm i V$， $(2\pi)^4 r^2(2-2x)/(1-2x)$，相对误差 $O((1+|x|)/T)$。这只是系数比较，并没有对放大后的谱平均丢掉该误差。

最后核对混合投影。将[第 370 轮](370-abel-angle.md)的射线输入取为 $H(y)=y^{2+s}$，先设 $\Re s>0$。两积分之比为

```math
\frac{T_{\rm ray}(r)}{r^2 C_0(r)}
=2-\frac{\int_0^{\pi/2}\sin^{s+1}t\,dt}
{\int_0^{\pi/2}\sin^{s-1}t\,dt}
=2-\frac{s}{s+1}=\frac{2+s}{1+s}.
```

由分部或 Beta 积分即得。按亚纯延拓令 $s=-2x$，正好是上面的有理因子。[第 383 轮](383-ray-moments.md)用 $H/y^2$ 作对数输入，故这一方向与径向反演相符。这说明只凭主段长和零均值还不能推断新的节省。仍需核对完整球谱中的公共密度、截断和其余 Weyl 项，不能据此断定整个负支一定存活。

[DualReturn.lean](../lean/DualReturn.lean) 的 `B33.dr_first`、`B33.dr_radius`、`B33.dr_sign`、`B33.dr_one`、`B33.dr_both`、`B33.dr_abel`、`B33.dr_limit` 核验对偶尺度、两种半径、符号展开、单符号分母、混合分母和射线系数代数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/DualReturn.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
