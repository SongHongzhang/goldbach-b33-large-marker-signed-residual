# 斜截点余项的四种符号仍达到原面积指数

**第 282 轮，2026-12-16。** [上轮](281-edge-slopes.md)只留下粗数与靠近截点的右除数两项。这里在真实移位方程上分别计算各符号的质量。右除数的下截点依赖左商，取上界时须保留这种依赖。

## 结论

沿用上轮的 $\mathcal R,\mathcal S,J(a),C=C_U$。对 $a\in\mathcal S$ 记 $D_a(v)=C(v)-C_{J(a)}(v)$，取 $\epsilon,\epsilon'\in\lbrace 1,-1\rbrace$，写 $x_+=\max(x,0)$。考虑六种非负权

```math
F_{\epsilon,\epsilon'}(a,v)=
\mathbf1_{\mathcal S}(a)(\epsilon C(a))_+(\epsilon'D_a(v))_+,
\qquad
F_{0,\epsilon'}(a,v)=\mathbf1_{\mathcal R}(a)(\epsilon'C(v))_+ .
```

指示函数为零时整项定义为零。给定标记区间 $I,K$，写 $w(I)=\int_I dt/t$，定义

```math
M_F(n;I,K)=
\sum_{\substack{p\in I,\ q\in K\\pa+qv=n,\ a,v>B}}
(\log p)(\log q)F(a,v).
```

两枚标记均为素数。取 $L=\log(2N)$， $\eta=1-b+b\log b,\ b=1/\log2$。固定 $A,H,\delta>0$，取

```math
I\subseteq[N^{7/16+\delta},N^{2/3-\delta}],\qquad
K\subseteq[N^{0.4618+\delta},N^{0.510}],
\qquad w(I),w(K)\ge L^{-H}.
```

在 $N\le n\le2N$ 中，除至多 $O_{A,H,\delta}(NL^{-A})$ 个整数外，其余偶数同时对所有这些区间及符号有纸面估计

```math
\boxed{
M_F(n;I,K)=n\,w(I)w(K)L^{-e(F)+o(1)},\quad
e(F_{\epsilon,\epsilon'})=2\eta,\qquad
e(F_{0,\epsilon'})=1+\eta .}
\qquad (1)
```

其中上界对每个充分大的整数成立。没有要求 $p>q$，需要此顺序时可选有严格间隔的区间。

## 下界的构造没有损失符号

使用[第 274 轮](274-stable-signs.md)证明中对整段 $[N,2N]$ 共用的非负下界。粗数取素数。非粗数的两种符号均用

```math
a=sWP,\qquad 1 < s\le N^{o(1)},\qquad
W\le U_N=\lfloor N^{1/16}\rfloor,\quad P>N^{1/4},
```

其中 $W,P$ 是素数， $W>N^{0.057525}$。在该轮下界权严格为正的点必有 $C_{U_N/W}(s)\ne0$，故 $W>U_N/s$，否则已是完整莫比乌斯和。于是 $W=n^{1/16+o(1)}$。左商不含 $P$ 的约数是 $s$ 的约数或其 $W$ 倍，指数趋于零或 $1/16$。含 $P$ 的约数指数超过 $0.24$。所以左商避开第 281 轮的两个闭窗，只有一枚指定素因子 $r_1=W$，而且

```math
n^{0.06122}< J(a)< n^{0.0614}
```

在充分大时一致成立。粗数一侧的素数见证本身也避开两窗。

右商两种符号用同一构造 $v=s'W'P'$。有 $s' < J(a)< W',P'$。故 $v$ 不超过 $J(a)$ 的约数恰为 $s'$ 的全部约数， $s'>1$ 给出 $C_{J(a)}(v)=0$。因此在这一批点上 $D_a(v)=C(v)$，连模长都不变。第 274 轮的共同下界权可以直接用于 (1)，包括短区间网格和共同例外集。这里使用了该轮的具体支集，仅靠其总量结论不足以传递下界。

## 上界须先把两枚左素因子固定下来

粗数项直接用[第 273 轮](273-marker-area.md)对粗数配绝对权的矩形估计。非粗数项中， $|C(a)C(v)|$ 同样已估。还需处理 $|C(a)C_{J(a)}(v)|$。

沿用该轮 $z=n^{1/(\log L)^3},\ H_0=n^{1/\log L}$。删去任一商的 $z$ 光滑部分超过 $H_0$ 或 $(pa,n)$ 含大于 $z$ 的素因子的点，按固定阶约数矩有任意次对数节省，因移动截断和也不超过约数个数。对 $n^{0.06122}\le T\le U$，光滑部分为 $A$ 时提出 $X=Ad$，其中 $A\le H_0$， $P^-(d)>z,\ (d,n)=1,\ d\le T$，权为 $w_T(X)=|C_{T/d}(A)|$。对 $g\mid n$ 一致有

```math
\sum_{g\mid X}\frac{w_T(X)}X
\ll \frac{\tau(g)^2}g L^{1-\eta+o(1)}.
\qquad (2)
```

这是第 273 轮式 (3) 的证明。非空时 $g\mid A$，对每个 $h\mid g$ 均有 $\log(T/h)\asymp L$，故[第 269 轮式 (2)](269-harmonic-tilt.md)和粗数调和和给相同指数。

左商使用 $T=U$。将实际决定 $J(a)$ 的一枚或两枚素数的乘积记为 $R$。当只有一枚时仍用上轮的单因子截点。提出

```math
X'=[X,R],\qquad a=X'u,\qquad P^-(u)>z .
```

保留 $(R,n)=1$，此时 $J(a)$ 已由所选素数确定。现在可以放宽它们是最小两枚的要求，仍按已选素数计算截点，所有权非负。对每个 $X$ 有

```math
\sum_R\frac1{[X,R]}\ll \frac1X .
\qquad (3)
```

事实上，单个素数 $r$ 若整除 $X$，只付一，且 $X\le n^{1/16+o(1)}$ 最多有常数枚这般大的素因子。其余付 $1/r$，在该固定指数区间的素数倒数和有界。两枚必须不同，故用这两个代价之和的平方即可。由于 $R$ 与 $n$ 互素， $g\mid X'$ 等价于 $g\mid X$。这说明 (2) 对扩大的左短因子仍成立。

对每个 $X,R$，用相应的 $T=J(a)$ 提出右短因子 $Y$，写 $v=Yb'$。在第 273 轮的矩形筛中， $g=(n,v)=(X',v)$， $g\mid X',Y$。固定 $X,R,Y,b'$ 后，筛 $p,u,q$，面积项按该轮式 (4) 计算。先用 (2) 合计右权再用 (3) 合计左权。合计主项只需

```math
n\, w(I)w(K)L^{-2+o(1)}
\sum_{g\mid n}g
\sum_{\substack{X,R\\g\mid X'}}\frac{w_U(X)}{X'}
\left(\sum_{g\mid Y}\frac{w_{J(a)}(Y)}Y\right)
\ll n\,w(I)w(K)L^{-2\eta+o(1)} .
```

括号中的截点仍随外层 $R$ 变化。

最后核对取整误差。将左标记的相对网格宽度改成至多 $n^{-0.001}$。网格面积的二次误差合计 $n^{0.999+o(1)}$，用 (3) 或 $X'$ 的约数界即可。每个 $X'\le n^{3/16+o(1)}$ 至多有约数级的 $X,R$ 选择，每个 $v\le n^{1-0.4618}$ 的 $Y$ 也一样。第 273 轮末节的两项误差指数至多

```math
3/16+3(1-0.4618)/2+0.001=0.9958,\qquad
3/16+2/3+0.001 < 0.856 .
```

这完成 (1)。右标记下端在这里用于支付两枚左素因子的代价。

## 被排除的做法

在任一内部固定正宽指数矩形中，例如 $0.60 < \log_N p < 0.61$ 和 $0.508 < \log_N q < 0.509$，即使只取第 281 轮余项，各非粗符号的质量对几乎所有偶数也有 $nL^{2-2\eta+o(1)}$。只用非负性丢掉正贡献，再估计负项绝对值，不能在这类矩形推出所需的 $-o(n)$ 下界。未排除不同符号相抵，亦未推翻原命题。下一步须在截点附近保留符号，检验是否能合并同一光滑部分的跳点。

## 严格核验范围

[SlopeMass.lean](../lean/SlopeMass.lean) 中 `B33.slope_small_divisor`、`B33.slope_vanish`、`B33.slope_mass_cost`、`B33.slope_mass_window` 核验小约数来自光滑部分、截断约数集合相等、矩形预算和单因子截点位置。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SlopeMass.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计与原命题尚未形式化。
