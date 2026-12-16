# 局部单位元积分恢复整个异端目标

**第 403 轮，2026-12-17。** 取[上轮](402-positive-ray.md)的 $\mathcal I$ 与输入，固定同一个模类内的两组不交素数。对四种符号投影均有

```math
\boxed{\mathcal I=\mathfrak P_\chi(F_{k,1},F_{k,2})+O(B^{-80}).}\qquad (1)
```

右边沿用[第 390 轮](390-far-gamma.md)的极化与参数。于是还有

```math
12\pi^2(L/R_1)^m\mathcal A^\circ-\mathcal I
 \ll B^{-34.86}QH/X .\qquad (2)
```

这里对复数的估计取模。式 (2) 由 (1)、第 390 轮式 (1) 和[第 394 轮](394-principal-window.md)直接相减得到。它控制的是合计差值。没有逐个展开其余 Weyl 元，也没有在全局迹公式中任意截断。特别是，若只证明差值小，仍留下原先要估计的量。

## 负支可以先左移

上轮已处理正支。负支沿用 $b=j+2h,b'=i+2h'$， $m=i+j$，置 $z=1+b+b'-2x$。在上轮 $L^+$ 的公式中令 $x$ 取反，但将 $\widehat f$ 一项换为 $\widehat f(1+b)$，因为 $1+x+w=1+b$。另一端同理。周期变换把正弦变号，幂变成 $(2\pi^2Y/r)^{2x}$，其余外权不动。

在 $-1/100\le\Re x\le0$， $|\Im x|\le B^{\delta/4}$ 中，近 Gamma 分子 $\Gamma_{\mathbb R}(2x-2h)$ 在此带只可能在零有极点。两端的极点由上轮的径向微分消去，余下因子也在零正则。补回中心及控制横边与上轮相同，此次从尺度最多多付 $B^{2(16.301+0.02)/100}$，因 $dr/Y\ll B^{16.321}$。移到左边后 $\Re z\ge1.02$，关于 $d$ 的和绝对收敛，可以逐个频率作下列计算。

## 在频带内消去所有高阶

将正负虚部相同方向的远因子配对，写 $a=x-2h$， $c=1+2b-2h-x$，带撇的量用 $h',b'$。要展开的是

```math
\left(\frac T{2\pi}\right)^{1+b+b'-2x}
\frac{\Gamma_{\mathbb R}(a+\mathrm iT)}{\Gamma_{\mathbb R}(c'+\mathrm iT)}
\frac{\Gamma_{\mathbb R}(a'-\mathrm iT)}{\Gamma_{\mathbb R}(c-\mathrm iT)} .
```

两处幂指数之和是 $(a-c'+a'-c)/2=2x-1-b-b'$，故主幂抵消。相位的指数差 $(a-c'-a'+c)/2=j-i$ 为固定整数。用[第 390 轮的扇区展开](390-far-gamma.md)，在上述左边上得到从 $T^0$ 到 $T^{-9}$ 的多项式，余项 $O(T^{-10}(1+|x|)^C)$。具体地，以 $\pm\mathrm iT/2$ 为中心展开对数，逐个相减后保留九次，余项为 $O(T^{-10}(1+|x|)^{11})$。取 $\delta$ 充分小使非常数部分一致趋零，再展开指数即可。该论证也允许乘上密度中的 $1+x^2/T^2$，两个远差双曲正切与一相差指数小。

把 $T=Lz_0$ 代入，设多项式中的次数为 $a_0$。除 $W(T/L)dT/T=g_m(z_0)dz_0$ 外，所有频率依赖只剩

```math
 z_0^{-m-2h-2h'-a_0}.
```

选择[第 378 轮](378-null-band.md)的矩条件覆盖这些有限次数。故只有 $h=h'=a_0=0$ 留下。余项积分时保留 $(Rr_1/T)^{2h+2h'}$ 有界，其中 $r_1=dr$。由上轮的粗界、 $d$ 的绝对收敛与径向快速衰减，合计至多

```math
 O(B^{130+2(16.321)/100-270})=O(B^{-139}).
```

## 剩下的实权与有限和

首项直接用[第 401 轮](401-ray-density.md)的 Gamma 恒等式，在左线上成立。将首项的虚部积分补成整条线，因 $\mathcal M_J$ 快速衰减，误差任意次幂小。此处只延长已经去掉远因子的首项。由[第 370 轮](370-abel-angle.md)反演得

```math
\mathcal I=
\sum_{u,p}\alpha_u\beta_p
 \sum_{(d,up)=1}\frac{4C_{u,j}(np/(Md)) C_{p,i}(nu/(Md))}{upMd}
 \,\mathcal C_{ij}(U,V)+O(B^{-139}),
```

其中 $d\ge1$。四个 $\mathcal C_{ij}$ 按 $(0,0),(1,0),(0,1),(1,1)$ 依次为 $C_0,4\pi^2\mathrm i U C_0,-4\pi^2\mathrm i V C_0,(2\pi)^4 T_{\rm ray}$。 $J_{\ast}$ 支集给出 $r\gg Y$，所以 $d\ll B^{16.321}$，互素自动成立。又 $C_0$ 一致有界，因为以 $H/y^2$ 作输入时， $\sin\theta\asymp Y/r$ 的区域上 $d\theta/\sin\theta$ 的质量有界。

只有 $m\le1$ 才有中心修正。用[第 398 轮](398-periodic-diagonal.md)的定义和素模和的平凡界 $O(Q)$，两个 $C$ 的乘积去掉修正只差 $O(1)$。每组至多 $O(H)$ 个素数， $H=Q/j_0$，其中 $j_0$ 表示分组模数。于是代价至多

```math
\ll \frac{H^2}{Q^2M} B^{16.302}\log(2B)
\ll B^{-80},
```

因为 $-2(10.9999)-74.6997+16.302 < -80$。剩下的表达正是[第 369 轮](369-sign-window.md)的四个投影，证明 (1)。

本轮的实质是定位未解决的部分。把谱系数换成局部正交密度后，原算术困难仍完整存在。下一步把这个局部积分写回共同整数，保留负支的径向权，检验其有效长度能否改善原平方估计。

[NegativeRay.lean](../lean/NegativeRay.lean) 的 `B33.nry_shift`、`B33.nry_far`、`B33.nry_weight`、`B33.nry_zero`、`B33.nry_center`、`B33.nry_budget` 核验负支三个参数、远幂抵消、频率次数与矩选择、中心修正和误差预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/NegativeRay.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
