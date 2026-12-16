# 用两个长整数的平均消去角度积分

**第 408 轮，2026-12-17。** [上轮](407-angle-lattice.md)的格方法不需要固定伸缩到最大值。这里允许任选一个整数 $1\le P\le\lfloor B^{41.7}\rfloor$，只须有一种选择可行。仍记 $L=PT_0$， $M=wj^3P$， $A=\sigma n/M$， $N=Q^2/(jL)$。整数样点 $l=Pt$ 的权和三阶和不变，因此[第 406 轮式 (1)](406-farey-frame.md)仍适用。上轮只须将 $N$ 的上界改为 $B^{47.001}$。短向量的测度与成本证明原样适用。

## 离散的充分条件

把 $1/\lambda$ 分成 $X\le1/\lambda < 2X$ 的倍比片，令 $Y=N/X$，置

```math
 S=jX,\qquad T=jY,\qquad U=Q/S,\qquad V=Q/T .
```

这里 $T$ 是新坐标的长度，原三边乘积仍写作 $T_0$。只需 $X\gg\sqrt N$， $Y\gg\sqrt N B^{-2.56}$。于是 $S,T\ll B^{37.061}$， $U,V\gg B^{47.93}$， $UV=L/j$。用固定的足够大常数界定以下矩形。取 $0 < |a|\ll U,0 < |b|\ll V$，对任意 $\xi,\eta\in\mathbb R$，记

```math
\begin{aligned}
R_{a,b}(s_0,t_0)&=
 \sum_{\substack{0 < |s|\ll S,\ 0 < |t|\ll T\\ s\equiv s_0,\ t\equiv t_0\bmod j\\ u=as+bt\ \mathrm{allowed}}}
 \gamma_u e(\xi s+\eta t)\mathcal K_u(Aja/t),\\[2pt]
\mathcal D&=\sum_{a,b}\sum_{s_0,t_0\bmod j}|R_{a,b}(s_0,t_0)|^2 .
\end{aligned}
```

允许条件沿用[第 337 轮](337-prime-gap-trace.md)，特别是 $Q < u\le2Q$ 为素数，且 $(u,jnw)=1$。 $\gamma$ 是全体矩形共用的任意模长至多一的素数权。每次估计也只用两个共用的实频率。以下为**待证**的充分条件，对每个上述长度片一致要求

```math
\boxed{\mathcal D\ll UVj^2N^2 B^{-5.07}.}\qquad (1)
```

## 去掉角度

取上轮的基，写 $ad-bc=1$。由基向量长度，

```math
 |a|\ll U,\quad |b|\ll V,\quad
 |a\beta-c|\ll Q/(LX)=Uj/L,\quad
 |b\beta-d|\ll Q/(LY)=Vj/L.
```

因 $b(a\beta-c)-a(b\beta-d)=1$ 以及 $UV=L/j$，必有 $|a|\gg U$ 或 $|b|\gg V$。在第一种情况下，对固定 $c$， $\beta$ 的范围长 $O(j/L)$。给定 $(a,b)$ 后， $c$ 在模 $|a|$ 下固定， $0\le\beta < 1$ 故只有有界种取值。第二种情况交换两列。因此每对 $(a,b)$ 只出现于总测度 $O(1/(UV))$ 的区域，无须逐一找出约化基的分界点。

写 $s=Sx,t=Ty$。把 $Q^{-1/2}$ 提出后，原来的 $\sqrt{Q/u}$ 和 $\Phi$ 合成的实权是

```math
 z^{-1/2}\Phi\left(\frac{L((a\beta-c)Sx+(b\beta-d)Ty)}{jQz}\right),
 \qquad z=(a/U)x+(b/V)y .
```

给 $z$ 加上在 $[1,2]$ 恒为一、支集远离零的光滑截断，给 $x,y$ 各加上覆盖原支集的紧支截断。在固定的较大周期盒中，任意固定阶导数一致有界。故傅里叶系数由与基和角度无关的可和序列控制。对模式求和使用带权柯西，先把每个模式的平方分开，再按上面的测度界积分。模式只给出公共 $\xi,\eta$，无须对每个基单独取上确界。各平方非负，可以把 $(a,b)$ 补至整个矩形。这里 $(a,b)$ 和 $(s,t)$ 各自原本就互素，因为公因子整除 $u$，而各坐标均小于 $u$。

连同上轮的 $d\beta/j$，每个长度片至多贡献

```math
 \ll\frac{L^2}{jQ UV}\sup_{\xi,\eta}\mathcal D
 =\frac LQ\sup_{\xi,\eta}\mathcal D .
```

因 $(L/Q)UVj^2N^2=Q^3/j$，式 (1) 即使合计对数个长度片，加上坏格的 $O(\mathcal B B^{-5.11})$，仍达上轮要求。

## 对角与其余项

固定 $a,b$ 后， $as+bt$ 相等要求坐标差为 $(b,-a)$ 的整数倍。若有允许素数， $|a|\gg U$ 或 $|b|\gg V$，否则无法达到 $Q$。由长短两边的严格间隔，只能为零倍。因此对角至多 $O(UVST)=O(UVj^2N)$，相对 $N^{-1}\ll B^{-5.299}$，有严格余量。

对角以外设 $p=as'+bt'$。行列式 $D=st'-s't$ 是 $j$ 的倍数，且 $|D|\ll ST=j^2N$。因两向量本原且对应不同正素数， $D\ne0$。恒等式 $ut'-pt=aD$ 表明当 $D$ 在两素数处可逆时，两种参数可写作 $-Ajp/D$ 及 $Aju/D$。事实上 $j^2N\ll B^{69.002}$，可逆自动成立。故直接展开又出现早先的成对核。当前表达另外保留了长整数的独立区间、共同素数权及短坐标上的线性结构。下一步先固定一对短坐标和一个素数，检查沿整数直线的核能取得怎样的消去，以及它能否用于平方。

[FrameAverage.lean](../lean/FrameAverage.lean) 的 `B33.frav_product`、`B33.frav_det`、`B33.frav_ratio`、`B33.frav_total`、`B33.frav_parallel`、`B33.frav_diag`、`B33.frav_budget` 核验两个长边的乘积、行列式、角区长度、放大代价、两个模参数、对角与指数预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/FrameAverage.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
