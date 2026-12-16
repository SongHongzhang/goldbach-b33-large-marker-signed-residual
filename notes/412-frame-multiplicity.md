# 平均同一个格的多组基，放宽各片的平方要求

**第 412 轮，2026-12-17。** 沿用[第 408 轮](408-frame-average.md)的定义，仍可任选一种允许的伸缩 $P$。置 $r=\max(1,X/Y)$， $D_0=Q^2N$。以下是比该轮式 (1) 弱的**充分条件**，每个长度片上只需

```math
 \boxed{\mathcal D\ll D_0 r B^{-5.07}.}\qquad (1)
```

因此 $r\ge B^{5.07}$ 时，由每个余类至多 $O(N)$ 个短向量及 Weil 界，这一片已经处理完毕。最平衡的片仍需原来的节省。

## 在展开平方前平均

取[第 407 轮](407-angle-lattice.md)的约化基。对于本片中每个 $\beta$，第一向量的长度至多 $1/X$，第二向量的长度为 $O(1/Y)$。用所有 $0\le k\le\lfloor X/Y\rfloor$ 同时换基

```math
(a,c),(b,d)\ \longmapsto\ (a,c),(b+ka,d+kc).
```

每次都是行列式一，第二向量长度仍为 $O(1/Y)$。因此新的两列都不竖直，且原来的长整数矩形上界仍成立，只需调整固定常数。短坐标变成 $(s-kt,t)$，仍在固定倍数的 $S,T$ 矩形内。这个变换置换模 $j$ 的全部类，与实际分母、分子和核参数相容。每个选择给出的是同一个原始平方和。

先对这些选择等权平均，再走第 408 轮的光滑展开。对固定的长整数对 $(a,b_*)$，所有出现处满足

```math
ad_*-b_*c=1,\qquad
 |a\beta-c|\ll Uj/L,\qquad |b_*\beta-d_*|\ll Vj/L.
```

其并集的测度仍为 $O(1/(UV))$。确实 $|a|\gg U$ 或 $|b_*|\gg V$，用较大一侧固定对应的整数分子，另一侧从行列式恢复。关键在于固定 $\beta$ 时， $a\ne0$ 保证 $b+ka$ 两两不同，故并集的测度就是按 $k$ 求和的测度。每个频率的系数仍有统一的可和上界。这样先平均再积分，本片对[局部平方](406-farey-frame.md)的代价至多

```math
 \ll\frac{L}{Qr}\sup_{\xi,\eta}\mathcal D .
```

这给出 (1)。这里没有对一个任意带符号的展开式直接除以 $r$。

## 固定两个素数后有多少行列式

设两个不同的素数 $u,p$ 在同一个长整数位置和同一个短余类出现。写

```math
 w=(s,t),\quad w'=w+jd,\quad d=(x,y),\quad
 c=(p-u)/j,\quad m=\det(w,d).
```

这里 $c,d$ 是新的局部记号。则 $c=ax+by$， $m\ne0$，且

```math
 uy-ct=am,\qquad ux-cs=-bm.
```

因此 $(s,x),(t,y)$ 是格 $uh\equiv cl\bmod |m|$ 中的有向两列，坐标为 $(l,h)$，行列式 $m$。因 $|m|\ll jN < u$，这个格的指数是 $|m|$，所以两列构成基。反向用上式除以 $m$ 恢复长整数，再检查原有矩形、非零条件和余类。它们自动给出 $u,p$。

固定 $u,p$，先选 $t,y$。因 $a\ne0$，整数 $uy-ct$ 非零，故其有符号因子 $m$ 只有 $B^{o(1)}$ 种。所有可能的 $m$ 总共至多

```math
 B^{o(1)}TY\ll B^{o(1)} jN/r .
```

然而[第 410 轮](410-frame-shear.md)对每个 $m$ 允许 $O(r)$ 次表示。两者相乘又给出 $B^{o(1)}jN$，不另计节省。[上轮](411-slope-frames.md)只控制同一模参数的重复。下一步固定短余类，比较同一对素数的两个可能不同的 $m$，利用两个整除条件的相容性估计重合。

[FrameMultiplicity.lean](../lean/FrameMultiplicity.lean) 的 `B33.fmlu_basis`、`B33.fmlu_coords`、`B33.fmlu_move`、`B33.fmlu_count`、`B33.fmlu_pair`、`B33.fmlu_back`、`B33.fmlu_length`、`B33.fmlu_budget`、`B33.fmlu_unbalanced` 核验换基、短坐标、实误差、平移互异、素数对等式及逆向恢复、长度与预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/FrameMultiplicity.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
