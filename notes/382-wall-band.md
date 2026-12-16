# 两根相距对数倒数时的谱质量

**第 382 轮，2026-12-17。** [第 374 轮](374-wall-wave.md)得到固定整数下的对数上界。现在用[长平移联合矩](381-wall-moments.md)和一个光滑时间平均，给出实际参数下的上界及相同量级的下界。下界来自温谱。

## 结论与范围

沿用上轮 $Z(g,\phi),p,q,\mathcal B_\alpha$，写 $Z(g)=Z(g,\phi)$，固定非零实窗 $\phi$ 和固定复光滑紧支函数 $g$。记

```math
\Delta=p^2+4q+(4p^3+18pq)/\tau-27q^2/\tau^2,
\qquad T=0.001\log B .
```

对每个固定 $C>0$，

```math
\int_{\Delta\le C/T^2}|Z(g)|^2\,d\varpi\ll_C\mathcal B_\alpha/T .
\qquad (1)
```

若 $m(d)=\int_{\mathbb R}g(v,v+d) dv$ 不恒为零，则有固定 $0<c<C$，使

```math
\boxed{\int_{c/T^2\le\Delta\le C/T^2}|Z(g)|^2\,d\varpi
\asymp \mathcal B_\alpha/T .}\qquad (2)
```

例如任取非负非零 $g$ 即满足假设。两个结论皆对任意允许的 $\alpha$ 和两个窗编号一致。由第 374 轮的实三次式， $\Delta>0$ 对应三个不同实根。按上轮可略去离中心超过 $\sqrt\tau$ 的谱尾，在余下区域，远根与两个近根的距离均与 $\tau$ 可比。因而 (2) 中两个近根相距 $\asymp 1/T$。结论只关于整端的平方，未声称两端交叉项同样大。

## 放宽实测试的支集

令 $e=(1,1)$。需要比较 $g(x-se)$ 和 $g(x-s'e)$，其中 $|s|,|s'|\le T$。写 $a=e^s,b=e^{s'}$，这里右边使用自然指数。两处原测试的坐标尺度分别是 $a\sqrt Y,b\sqrt Y$，函数大小分别为 $O(a^2Y),O(b^2Y)$。平移长度 $N$ 不变。核对[第 377 轮](377-wide-shift.md)和[第 380 轮](380-shift-gram.md)的一致性如下。

* 第二组测试的支集给 $d_1\asymp n/(abYD_2)$， $d_2\asymp n/(abYD_1)$。用第 377 轮记号， $a_0\asymp b\sqrt Y d_1^2/d_2$， $b_0\asymp b\sqrt Y d_2^2/d_1$。相同的分部给 $|y|\le B^{0.04}(b/a)d_2/R$ 和 $|p_1|\le B^{0.04}(a/b)d_2/(Rd_1)$。违反任一限制时，对应导数至少有 $B^{0.029}$ 量级。
* 和原网格间距比较，第一处位移的相对上界是 $O(B^{0.04}u/(aMR\sqrt Y))$，第二处用 $b$ 与另一素数。均为 $O(B^{-0.058})$。网格间距乘 $N$ 至少有 $B^{0.087}$ 量级，因为最坏只损失 $B^{0.002}$。短元仍然消失。
* 命中后改用 $D=n/(abMhQY)$， $h\ll B^{16.3224}$。两处傅里叶尺度为 $aB^{10.4},bB^{10.4}$，记较小、较大者为 $K_-,K_+$。仍可截到 $|\xi|,|\eta|\le2B^{-10.3}$。带大系数的两项分别至多花 $aD\sqrt Y,bD\sqrt Y\ll B^{16.312}$ 的导数代价，沿第 378 轮的 $C$ 方向乘上 $O(B^{-10.3})$ 后，再加 $O((a+b)\sqrt Y/D)$，仍小于 $K_+$ 的常数倍。
* 实振幅的尺度仍是 $D^{-1}$，因 $a^2b^2Y^2$ 抵消外部因子的相应部分。第 380 轮对横向变量 $C$ 的衰减用 $K_-$，求导用 $K_+$。故实积分界变为 $O(K_+/(LK_-))$，损失至多 $B^{0.002}$。指数 $176+10.41+74.0002-74.6997-2(84.9999)-27+0.002$ 仍小于 $-11.28$。

于是对任意这两个平移，谱配对等于 $W_j\lVert\phi\rVert_2^2$ 乘实测试的普通内积，加上 $O(B^{-11.28}\mathcal B_\alpha)$。对角处测试不同，换掉共同伸缩后即得该普通内积，次序取对 $g$ 线性。相同论证适用于固定阶导数和任意总变差有界的平移平均。上轮的最大势函数除以 $\tau$ 变为 $O(B^{-6.198})$。因此对每个这样的输入 $G$，有

```math
\left\|\Delta Z(G)-Z(-\partial_e^2 G)\right\|_2
\ll B^{-6}\sqrt{\mathcal B_\alpha}.
\qquad (3)
```

这里 $\partial_e=\partial_1+\partial_2$。先逐个平移应用上轮的算子展开，再对参数积分。各项只需固定阶导数，不把增长的整个支集当成固定紧集。

## 从平均回到原向量

取非负偶函数 $w\in C_c^\infty(-1,1)$，积分为一。对 $0<S\le T$ 令

```math
G_S(x)=\int w(v)g(x-Sve)\,dv,\quad
u(s)=Z((g(x-se)+g(x+se))/2).
```

由 (3)， $u''+\Delta u=r_s$， $u'(0)=0$， $\lVert r_s\rVert_2\ll B^{-6}\sqrt{\mathcal B_\alpha}$。固定谱向量，在有限时间内解此方程。齐次部分为 $\cos(s\sqrt\Delta)Z(g)$，余项为 $r_v$ 在 $0\le v\le s$ 上与 $\sin((s-v)\sqrt\Delta)/\sqrt\Delta$ 的卷积，负参数用双曲函数。

为证 (1)，取 $S=T/(1+\sqrt C)$。在 $\Delta\le C/T^2$ 上， $0\le s\le S$ 时齐次乘子至少为 $\cos 1$。卷积核的绝对值至多是该乘子乘 $2S$，负参数用 $\sinh t\le t\cosh t$。按 $2w(s/S)/S$ 在 $[0,S]$ 平均，除以平均后的齐次乘子，因此逐点有

```math
|Z(g)|\le (\cos 1)^{-1}|Z(G_S)|+2S\int_0^S |r_v|\,dv.
```

先除再估计避免负参数的增长。由平移重叠， $\lVert G_S\rVert_2^2\ll 1/S$，故 (1) 成立。另一方面，在全部 $\Delta\ge0$ 上直接取 $S=T$，有

```math
|Z(G_T)|\le |Z(g)|+T\int_0^T |r_v|\,dv .
\qquad (4)
```

## 正判别式区间的下界

在坐标 $(t,t+d)$ 中， $\partial_e$ 就是固定 $d$ 时对 $t$ 微分。对 $\ell=0,1,2$，

```math
\partial_e^\ell G_T(t,t+d)
=T^{-1-\ell}\int w^{(\ell)}((t-v)/T)g(v,v+d)\,dv .
```

把 $w^{(\ell)}$ 的自变量改为 $t/T$，括号内误差为 $O(1/T)$， $d$ 在固定紧集， $t$ 的范围长 $O(T)$。所以

```math
T^{1+2\ell}\|\partial_e^\ell G_T\|_2^2=
 \|w^{(\ell)}\|_2^2\|m\|_2^2+O(1/T).
```

对测度 $|Z(G_T)|^2 d\varpi$ 考虑实变量 $X=T^2\Delta$ 的零至二阶矩。用配对公式和 (3)，一阶矩分部一次，二阶矩取 $\Delta Z(G_T)$ 的平方范数，所得三个矩依次为

```math
\frac{W_j\lVert\phi\rVert_2^2}{T}
 \left(\|w^{(\ell)}\|_2^2\|m\|_2^2+O(1/T)\right),
\qquad \ell=0,1,2 .
```

当 $m$ 非零时，三个主常数均正。对任何实数应用 $X\le c+X^2/C+C 1_{[c,C]}(X)$。先选 $c$ 足够小，再选 $C$ 足够大，使前两项积分合计至多为一阶矩的一半。于是该区间内的质量至少为常数乘 $\mathcal B_\alpha/T$。再用 (4)，其积分余项的平方范数为 $O(T^4B^{-12}\mathcal B_\alpha)$，得到 (2)。

因此不能把 (1) 对所有实测试加强为固定幂节省。这并不限制在两个不交素数集之间保留相位后的估计。下一步检查 $m=0$ 的实测试会删掉目标权的哪一部分，以及能否在不同尺度之间补回。

[WallBand.lean](../lean/WallBand.lean) 的 `B33.wb_ratio`、`B33.wb_exp`、`B33.wb_point`、`B33.wb_mass`、`B33.wb_transfer`、`B33.wb_scale` 核验位移尺度、指数余量、实变量矩不等式、区间质量和归一化。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/WallBand.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
