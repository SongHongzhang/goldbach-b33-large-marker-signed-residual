# 三次项分到两端，保持原矩形的长度

**第 350 轮，2026-12-16。** [上轮](349-lifted-hexagons.md)消去了参数中的模逆。现在把分子中的差商立方也拆开。扩大模数后，局部因子在矩形上会变化。下面利用它的频率支集，在同一矩形上恢复六次迹。以下为纸面推导。

## 两个立方与一个双线性项

沿用[第 348 轮](348-simple-hexagons.md)的 $m=v^2s,\ t=vs,\ A,\ X,\ \omega,\ \mu_\omega$。写

```math
H_0=jt,\quad L=jH_0,\quad
u=\alpha+H_0 x,\qquad p=\beta+H_0 y,\qquad c=up .
```

仍取原来的两个整数区间， $x,y$ 各有 $O(X)$ 种取值。对任意整数 $\lambda$ 考察

```math
D^{(\lambda)}_{up}
=\mathcal K_{Lc}\left(ajs(u^3-p^3)+\lambda up\right).
```

因为 $p-u=jk$，有 $p^3-u^3=j^3 k^3+3up(p-u)$。分子模 $c$ 等于 $-aj^4sk^3$。除以 $L^2=j^4ms$，给出原参数 $-ak^3/m$。中国剩余定理适用，因为 $(c,L)=1$。所以

```math
D^{(\lambda)}_{up}=
 A_{up}\mathcal K_L\left(
 \frac{ajs(u^3-p^3)}{c^2}+\frac{\lambda}{c}
 \right). \qquad (1)
```

## 新因子只沿行列索引之和变化

记 $e=\alpha\bmod j,\ c_0=\alpha\beta$。由于 $H_0^2$ 被 $L$ 整除，

```math
c\equiv c_0+H_0 e(x+y),\quad
c^{-1}\equiv c_0^{-1}-H_0 e(x+y)c_0^{-2}\pmod L .
```

(1) 里含两立方的部分有因子 $j$，因此只须在模 $H_0$ 下代入端点。定义

```math
z_\lambda=ajs(\alpha^3-\beta^3)c_0^{-2}+\lambda c_0^{-1}\bmod L,
\qquad b_\lambda=-\lambda e c_0^{-2}\bmod j .
```

则局部因子是 $F_\lambda(x+y)$，其中 $F_\lambda(r)=\mathcal K_L(z_\lambda+H_0 b_\lambda r)$。

在模 $j$ 上用平均归一化的傅里叶系数，记 $\lVert F\rVert_{\mathcal A}=\sum_\nu|\widehat F(\nu)|$。有

```math
\|F_\lambda\|_{\mathcal A}\le B^{o(1)} . \qquad (2)
```

在局部和中对求和单位 $v$ 按 $v\bmod H_0$ 分组。换为 $v+H_0 h$ 时，相位分子模 $L$ 增加 $H_0h(1-z_\lambda/v^2)$。故一组能留下的必要条件是

```math
v^2\equiv z_\lambda\bmod j .
```

组内依赖 $r$ 的相位为 $e_j(b_\lambda r/v)$。因 $j$ 平方自由，根至多 $2^{\omega(j)}$ 个，这里 $\omega(j)$ 表示不同素因子的个数。若无单位根，整块为零。每个系数由 [Weil 界 (3.1)](https://arxiv.org/pdf/1609.06097#page=6) 至多为 $\tau(L)$，即得 (2)。论证允许 $j,t$ 有公因子。

## 反演短区间二次均值

取 $R=\lceil \sqrt L B^{0.01}\rceil$，对任意长度 $R$ 的整数区间取平均，记作 $\mathbb E_\lambda$。固定任意 $r$，局部参数作为 $\lambda$ 的仿射函数，斜率模 $L$ 是单位，因为它模 $H_0$ 等于 $c_0^{-1}$，且 $L,H_0$ 有相同的素因子。由上轮的完整变换估计，

```math
a_0=\varphi(L)/L,\quad E(r)=1-a_0^{-1}\mathbb E_\lambda F_\lambda(r)^2,
\qquad \|E\|_\infty\le B^{-0.009}.
```

这里 $L$ 仍为 $B$ 的有界幂， $a_0^{-1}=B^{o(1)}$。由卷积三角不等式， $\mathcal A$ 范数满足乘法次可乘性，故 (2) 给出 $\lVert E\rVert_{\mathcal A}\le B^{o(1)}$。只用这个上界还不足以直接求逆。先取固定高次幂，再用 Parseval，得到

```math
\|E^{700}\|_{\mathcal A}
\le\sqrt j\|E\|_\infty^{700}
\le B^{-0.79}.
```

因此 $1/(1-E^{700})$ 的 $\mathcal A$ 范数至多为二，乘回前七百项几何和可得

```math
G(r)=\left(\mathbb E_\lambda F_\lambda(r)^2\right)^{-1},
\qquad \|G\|_{\mathcal A}\le B^{o(1)} . \qquad (3)
```

这里的高次幂是短区间平均之后在有限群上取的逐点幂。没有增加需要估计的环长。

## 恢复完整迹

对函数 $f$ 记 $`(M_f C)_{up}=f(x+y) C_{up}`$。一个频率恰给左右各乘一个酉对角阵。因此对任意酉不变矩阵范数都有 $\lVert M_f C\rVert\le\lVert f\rVert_{\mathcal A}\lVert C\rVert$。由 (1) 及 (3) 有精确等式

```math
A=\mathbb E_\lambda M_{G F_\lambda}D^{(\lambda)} .
```

取 Schatten 六范数，即奇异值列的六范数，用三角不等式和凸性。由 (2)、(3) 以及反向的 (1) 得到

```math
\boxed{
B^{-o(1)}T_6(A)
\le\mathbb E_\lambda T_6(D^{(\lambda)})
\le B^{o(1)}T_6(A).
}
```

所有界在各矩形上一致，允许区间起点随矩形改变。于是只须证明

```math
\boxed{
\sum_\omega\frac{\mu_\omega}{X^6}
 \mathbb E_\lambda S_6(D^{(\lambda)})\ll B^{-30.65}.
}
```

这里仍取六个互异顶点。按第 348 轮 (1)，先把新矩阵的去重环和换回完整迹，重复项归一化后只花 $B^{-31.96+o(1)}$。上述双向比较给出原矩阵的完整迹上界，按该轮末节即可合计。若把端点各自固定到模 $L$ 的剩余类，区间长度要再除以 $j$，重复项的这个估计就没有原来的余量。

本轮只留下双线性混合项 $\lambda up$，模数仍为 $Lup$，所列上界未证。下一步检查把模 $Lup$ 的求和变量按模 $L$ 先分组时，能否使来自 $\lambda up$ 的相位在六条边上抵消，并核算恢复原模数的代价。

[CubicEndpoints.lean](../lean/CubicEndpoints.lean) 的 `B33.ce_cubic`、`B33.ce_scale`、`B33.ce_product`、`B33.ce_reciprocal`、`B33.ce_stationary`、`B33.ce_unroll`、`B33.ce_absorb`、`B33.ce_cost` 核验立方、参数缩放、乘积与逆元展开、平移项、有限几何和及吸收与指数余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/CubicEndpoints.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。局部和与矩阵归约未形式化，完整命题未证。
