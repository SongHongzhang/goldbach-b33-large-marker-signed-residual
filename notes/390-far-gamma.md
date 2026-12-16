# 去掉远根的 Gamma 修正并恢复整数指标

**第 390 轮，2026-12-17。** [上轮](389-angle-slice.md)已取出角变量。现在把远根的 Gamma 因子化成显式幂，并把判别式幂移回输入。这使谱和中出现两个立方分母。尚未获得异端节省。

## 只剩近根的 Gamma 因子

用[第 388 轮](388-radial-match.md)的定义，令 $y=\Im x$，置

```math
C_*^2(T,x)=\pi^2\cosh(\pi y)\Gamma(-x)^2(T/2)^{-2-2x}.
```

第 389 轮式 (1) 在 $\mathcal R$ 中以 $C_*^2(T,x)$ 替换 $C_T(x)^2$ 后仍然成立，误差级别不变。这是包含逆幂矩窗和符号投影的平均公式。特别注意，当 $x$ 为实数时，双曲余弦等于一。

由 [DLMF 5.4.4](https://dlmf.nist.gov/5.4#E4)，

```math
\pi^3/D_\mu^2
=\cosh(\pi y)\cosh(\pi(T-y)/2)\cosh(\pi(T+y)/2).
```

后两个因子乘积为 $e^{\pi T}/4$ 乘 $1+O(e^{-\pi T/2})$。令 $a=-x/2$，两个远根 Gamma 因子为 $\Gamma(a+iT/2)$ 与 $\Gamma(a-iT/2)$。在 $|x|\ll B^\delta$ 上， $0 < \delta < 1$，有

```math
\frac{C_T(x)^2}{C_*^2(T,x)}
=\exp\left(\frac{P_2(x)}{T^2}+\frac{P_4(x)}{T^4}
+O\left(\frac{(1+|x|)^7}{T^6}\right)\right),
```

其中用 Bernoulli 多项式表示，

```math
P_2=\frac83 B_3(a)=-\frac{x(x+1)(x+2)}3,\qquad
P_4=-\frac{16}5 B_5(a).
```

说明一致性。[DLMF 5.11.8](https://dlmf.nist.gov/5.11#E8) 中的移位是固定的。此处先对 $Z+a$ 直接用[扇区内的 Stirling 公式](https://dlmf.nist.gov/5.11#E1)，其中 $Z=\pm iT/2$，辐角与负实轴有固定间隔。把 $\log(1+a/Z)$ 展至六次，乘线性项后的余项为 $O((1+|a|)^7/T^6)$。把负次幂同样展到 $Z^{-5}$，误差也在此界内。各阶系数均为多项式，按固定 $a$ 的公式识别为 $(-1)^{j+1}B_{j+1}(a)/(j(j+1))$。两个方向的奇次幂相消，主项乘积为 $2\pi e^{-\pi T/2}(T/2)^{-1-x}$。平方后结合上面的双曲余弦即得所示常数和系数。这里用不含极点的扇区上的对数分支，最后取指数。

## 先在频率积分内替换

不能先把两个平移和按绝对值放大，再估计相对误差。回到上轮移动窗后、反演前的表达，在每个匹配项上乘

```math
\frac{C_*^2}{C_T(x)^2}
=1-\frac{P_2}{T^2}
+\frac{P_2^2/2-P_4}{T^4}
+O\left(T^{-6}(1+|x|)^9\right).
```

此比值在所需区域有界，且只依赖谱参数。故上轮改换谱区、补全实线的两处尾部证明仍适用。在 $\mathcal S_\tau$ 内，把 $T^{-j}$ 写成 $\tau^{-j}(1+u_0)^{-j}$， $u_0=(T-\tau)/\tau$。连同上轮的移窗和判别式因子，保留总逆幂次数至四。每个非常数项是

```math
\tau^{-b}\,z^\ell W^{(\ell)}(z)\,
 (T-\tau)^h P(x),\qquad 1\le b\le4,\quad 0\le\ell\le4,
```

乘常数， $P$ 为固定多项式。即使 $\deg P>b$，也只需在输入端再作固定次微分。因此上轮的消去规则逐项适用。

新的余项是 $O(\tau^{-5})$ 乘 $1+|x|+|T-\tau|$ 的某个固定次幂。这里使用 $|u_0|\ll B^{\delta-27}$，以及展开时 $P_2/T^2,P_4/T^4$ 一致趋零。由[第 386 轮](386-root-modes.md)带任意固定根矩的同端范数界，放大前误差至多为常数乘 $B^{-135}QH/N$。故放大后仍足够。再按上轮改换谱区和反演，即得到所说替换。

## 算术形式

令 $J_*$ 为用 $(-1)^k\partial_e^{2k}g_j$ 作两端输入得到的归一化卷积，即上轮 $J$ 沿径向微分 $4k$ 次。记

```math
\mathcal M_J(x,d)=\int_{\mathbb R}
 J_*(t+d/2,t-d/2)e^{2xt}\,dt .
```

分部给 $\mathcal M_J=(-4x^2)^{2k}K_J$，故显式判别式权已经吸收。用正整数指标 $U=n+l,V=n+l'$，定义

```math
\begin{aligned}
B_{u,j}(U)&=\frac{\phi((U-n)/N)}{2N}
 \left[u1_{U\equiv n\bmod u}+(-1)^j u1_{U\equiv -n\bmod u}
 -1-(-1)^j\right],\\[2pt]
D_{up}&=3\log(u/p),\qquad
Z_{UV}=\frac{2\pi^2Y\sqrt{UV}}{nT}.
\end{aligned}
```

这是对[第 377 轮](377-wide-shift.md)非零分数的求和，不能丢掉偶投影里的常数项。用 $i_{\rm c}=\sqrt{-1}$ 与投影编号 $i$ 区分。定义

```math
\begin{aligned}
\mathcal A={}&\int_\Omega \frac{W(T/L)}{T^2}
 \sum_x\cosh(\pi\Im x)\Gamma(-x)^2\\[2pt]
&\times \sum_{u,p,U,V}
 \alpha_u\beta_p B_{u,j}(U) B_{p,i}(V)
 \widetilde A_\varpi(1,U)\overline{\widetilde A_\varpi(1,V)}\\[2pt]
&\times\left(\frac{U/u^3}{V/p^3}\right)^{i_{\rm c}T/3}
 Z_{UV}^{2x}\mathcal M_J(x,D_{up})\,d\varpi .
\end{aligned}
```

确实，两个伸缩幂提供 $(UV/n^2)^x(U/V)^{i_{\rm c}T/3}$。素数相位合入后得到立方分母。另一方面 $(T/2)^{-2x}(\pi\sqrt Y)^{4x}(UV/n^2)^x$ 正是 $Z_{UV}^{2x}$。因此第 389 轮式 (1) 成为

```math
\boxed{12\pi^2(L/R_1)^m\mathcal A=
 \mathfrak P_\chi(F_{k,1},F_{k,2})+O(B^{-50}QH/X).}\qquad (1)
```

所有参数与上轮相同，未要求指标与水平互素，也未将谱限制为新型。只须证明

```math
|\mathcal A|\ll B^{0.14}(R_1/L)^m QH/X .\qquad (2)
```

这里 $U,V\asymp nR$， $u,p\asymp Q$。虽然 $T$ 很大，它也是傅里叶系数所属谱向量的参数。不能在积分中把那些系数当成常数来删去立方比值不等于一的部分。下一步对两个同余窗分别作乘法特征展开，保留平凡特征和模数整除项，检查加性扭曲的对偶变换能否抵消立方分母。

[FarGamma.lean](../lean/FarGamma.lean) 的 `B33.fg_pair`、`B33.fg_second`、`B33.fg_fourth`、`B33.fg_inverse`、`B33.fg_scale`、`B33.fg_move`、`B33.fg_phase`、`B33.fg_limit` 核验奇次抵消、二次及四次系数、截断倒数、尺度、幂次移回、两端相位和误差指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/FarGamma.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
