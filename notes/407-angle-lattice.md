# 先把素数同余条件放进二维格

**第 407 轮，2026-12-17。** 回到[上轮式 (1)](406-farey-frame.md)，这次直接从整个角度区间开始，不依赖此前的小分母删除。把 $\theta$ 写成 $(\beta+r)/j$， $0\le\beta < 1$， $r=0,\ldots,j-1$。记

```math
N=\frac{Q^2}{jL},\qquad
\Lambda_\beta=\left\{\left(\frac{ja}{Q},\frac{L(a\beta-c)}Q\right):a,c\in\mathbb Z\right\}.
```

$B^{5.299}\ll N\ll B^{5.301}$。这是同类两分数在坐标 $(u/Q,L(u\theta-h)/Q)$ 中的差格。因为若分母差为 $ja$，分子差可以取 $c+ra$。格的余体积为 $1/N$。

## 过短向量的全部代价

取欧氏最短非零向量长度 $\lambda$。对 $0 < z\le1$，

```math
\mathrm{meas}\{\beta:\lambda\le z\}\ll N z^2 .\qquad (1)
```

确实此时 $a$ 不可能为零，变号后 $1\le a\le zQ/j$。对每个 $a$， $\Vert a\beta\Vert_{\mathbb R/\mathbb Z}\le zQ/L$ 的测度至多 $2zQ/L$。这也给出 $\lambda\ge j/Q$。

最短向量对应本原整数对 $(a,c)$，可补成 $ad-bc=1$ 的基。把第二个基向量沿第一向量减去最近整倍数，使平行分量不超过 $\lambda/2$，垂直分量恰有长度 $1/(N\lambda)$。由最短性， $\lambda\ll N^{-1/2}$。取一组可测选择即可，例如最短和取整遇并列按固定次序处理。

每个 $r,e_0$ 对应的点集落在一份格的平移内。测试函数和素数区间把两坐标限制在固定有界集。先数平行线再数线上格点，点数至多

```math
 O((1+N\lambda)(1+1/\lambda))\ll N+1/\lambda .
```

选 $\lambda_0=N^{-1/2}B^{-2.56}$。在 $\lambda < \lambda_0$ 处用素模 Weil 界，每个点的振幅为 $O(Q^{-1/2})$。按 (1) 和 $\lambda\ge j/Q$ 倍比分段，所有这些角度对上轮右端的代价为

```math
\begin{aligned}
&\ll \frac{jL^2}Q \int_{\lambda < \lambda_0}
 (N^2+\lambda^{-2})d\beta\\[2pt]
&\ll\frac{jL^2}Q(N^3\lambda_0^2+N\log B)
 \ll\mathcal B B^{-5.11}.
\end{aligned}
```

这里 $d\theta=d\beta/j$， $r$ 有 $j$ 种， $e_0$ 至多 $j$ 种， $\mathcal B=jL^2N^2/Q$。删去的量已小于目标。

## 两个方向与全部同余类

其余区域令 $X_1=1/\lambda,\ X_2=N\lambda$。则

```math
 X_1X_2=N,\qquad
 B^{0.089}\ll X_1,X_2\ll B^{5.211}.
```

两基向量长度分别为 $1/X_1$ 和 $O(1/X_2)$。它们都不能竖直，故 $a,b$ 非零且绝对值小于 $Q$。把原分数换成整数坐标

```math
\begin{aligned}
s&=(d+rb)u-bjh,& t&=ajh-(c+ra)u,\\[2pt]
u&=as+bt,& jh&=cs+dt+ru .
\end{aligned}
```

原点的两个实坐标即这组基向量分别乘 $s/j,t/j$ 后相加。由面积公式和支集限制， $|s|\ll jX_1,\ |t|\ll jX_2$。无须给平移类另找原点。给定 $e_0$ 与 $r$，要求

```math
(s,t)\equiv ((d+rb)e_0,-(c+ra)e_0)\pmod j.
```

反过来，对每个模 $j$ 的 $(s_0,t_0)$，只要 $e_0=as_0+bt_0$ 为单位，就有唯一 $r=-(cs_0+dt_0)/e_0\bmod j$。仍保留 $u$ 为允许素数的条件。因此 $X_i$ 是各坐标按步长 $j$ 计的区间长度上界参数，没有给素数个数作下界。

在新坐标中 $t\equiv ajh\bmod u$， $s\equiv-bjh\bmod u$。因两坐标的绝对值小于 $Q$，原条件 $u\nmid h$ 等价于 $st\ne0$。写 $A=\sigma n/M$。核与实权均已不含 $r$，

```math
\mathcal K_u(A/h)=\mathcal K_u(Aja/t)=\mathcal K_u(-Ajb/s),
\qquad
L(\theta-h/u)=\frac{L((a\beta-c)s+(b\beta-d)t)}{ju}.
```

于是对所有 $\lambda\ge\lambda_0$，把上轮积分中的 $r,e_0$ 求和换为对 $(s_0,t_0)$ 求和，测度为 $d\beta/j$。每一份平方在对应的短矩形上取和，内含素数权 $\gamma_{as+bt}/\sqrt{as+bt}$ 以及刚写出的两个因子。下一步利用 $ad-bc=1$ 限制固定 $(a,b)$ 出现的测度，考察能否去掉角度而仍保留同一素数权。

[AngleLattice.lean](../lean/AngleLattice.lean) 的 `B33.aglt_area`、`B33.aglt_class`、`B33.aglt_lift`、`B33.aglt_angle`、`B33.aglt_cost`、`B33.aglt_tail`、`B33.aglt_power` 核验基的面积、双向换元、平移消去、总量因子、分段预算及两个方向的指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/AngleLattice.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
