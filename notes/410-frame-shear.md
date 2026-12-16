# 同一对素数的重复表示与行列式删选

**第 410 轮，2026-12-17。** 沿用[第 408 轮](408-frame-average.md)的 $\mathcal D$，置 $D_0=UVj^2N^2$。本轮在原平方上展开，不在[上轮](409-fixed-line.md)已经删频后的配对上操作。

## 固定行列式的表示

设 $u=as+bt,\ p=as'+bt'$ 是不同的允许素数， $s'\equiv s,\ t'\equiv t\bmod j$。记

```math
D=st'-s't,\qquad ut'-pt=aD .
```

由第 408 轮， $D$ 是非零的 $j$ 倍数且 $(D,up)=1$。固定 $u,p,D$。若有两个选择 $(a_i,t_i,t'_i)$，就有

```math
u(t'_1 t_2-t'_2 t_1)=D(a_1t_2-a_2t_1).
```

因此右端括号是 $u$ 的倍数。把 $(a,t)$ 缩放成 $(a/U,t/T)$，它在固定矩形内。不同斜率间的行列式绝对值至少 $u/(UT)\ge S/T\gg1$，最后一步用 $X\gg\sqrt N$ 及 $XY=N$。所以按角度分离只有有界多条直线。又 $(a,t)=1$，因为公因子整除 $u$。每条直线上至多两个本原选择。若 $S/T$ 足够大，按行列式上界甚至只有一条直线。

给定 $(a,t)$， $t'$ 已由等式确定。所有其余解由其中一组经

```math
 b\mapsto b-ka,\qquad s\mapsto s+kt,\qquad s'\mapsto s'+kt'
 \quad(k\in\mathbb Z)
```

给出。确实第一式来自 $as+bt=u$ 和互素性，再由 $p$ 确定 $s'$。反过来此变换保持两个素数、行列式和同余关系，允许剩余类本身改变，因为正在对所有类求和。矩形条件截出一个整数区间，坐标取零的情形由素性和长度排除。因 $|a|\gg U$ 或 $|t|\gg T$，区间长 $O(1+S/T)$。

沿此区间，两核参数固定为 $-Ajp/D$ 与 $Aju/D$。素数权不变，外部加性相位只多出 $e(k\xi(t-t'))$。所以相位合计的模至多

```math
 \ll\min(1+S/T,\ \Vert \xi(t-t')\Vert_{\mathbb R/\mathbb Z}^{-1}).
```

在 $\xi=\eta=0$ 时，甚至跨所有这些区间，每一个表示贡献完全相同。这排除了只靠固定三元组内部相消来统一改善逐项模长和。它不排除在不同三元组之间相消。

## 每对长整数都能分别删选

固定 $a,b$。对给定非零整数 $m=D/j$，满足条件的有序短向量对至多 $B^{o(1)}jN$ 个。此界不使用素性，也不使用长整数的大小。

写 $s'=s+jx,\ t'=t+jy$，则 $|x|\ll X,|y|\ll Y$， $sy-tx=m$。按 $g=(x,y)\mid |m|$ 分组，令 $x=gx_1,y=gy_1$。若 $x_1\ne0$，解之间相差 $(x_1,y_1)$ 的整数倍。固定 $(x_1,y_1)$ 后数目为 $O(1+S/|x_1|)$。对这个 $g$ 合计至多

```math
 \ll (1+Y/g)(X/g+S\log(2X))\ll jN\log(2B).
```

这里 $X,Y\gg B^{0.089}$， $S=jX$。若 $x_1=0$ 则 $|y_1|=1$， $s$ 固定，代价 $O(T)$。由 $|m|\ll jN$ 和约数界即得结论。

故可在每个 $a,b$ 独立删去任意至多 $\lfloor jN B^{-5.14}\rfloor$ 个非零 $m$。用素模 Weil 界，全部代价至多

```math
\ll B^{o(1)}UV(jN B^{-5.14})jN
=D_0 B^{-5.14+o(1)}.
```

取最大伸缩时可删数目的中心指数是 $11.16$。这与上轮的逐线删频是两种不同选择，尚未证明可以前后叠加。两者都没有给出剩余项的上界。下一步考虑先对共同素数权作对偶，把不同直线放到同一个素模下，检查单个模参数的重复次数和总能量。

[FrameShear.lean](../lean/FrameShear.lean) 的 `B33.frsh_det`、`B33.frsh_lock`、`B33.frsh_preserve`、`B33.frsh_phase`、`B33.frsh_kernel`、`B33.frsh_budget`、`B33.frsh_central` 核验短向量差、斜率行列式、三处平移、相位、域中参数、删选预算和中心指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/FrameShear.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
