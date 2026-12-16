# 联合补全的最优阶数与未采样的零频

**第 463 轮，2026-12-17。** [上轮](462-all-moment-cost.md)先把局部相位分离。现在让全部相位一起参加正交。在同一小模数对的正频率满盒上，直接用完整偶次矩仍然过不了门槛。障碍之一来自从未采样的频率，因而有理由先将它扣掉。

## 两个方向的代价

沿用[第 457 轮](457-ratio-cost.md)的中心参数及单位权， $55.99\le s\le56$，固定相异小素数 $u,v\asymp B^{11}$。取模 $q$ 的加法群和[第 460 轮](460-local-rank.md)的局部群作直积，记作 $G$，大小 $g=qD\asymp B^{129}$， $D=(uv)^2$。写

```math
 Y_i=(1/h_i,r_i),\qquad Z_j=(bX_j,\xi_j),\qquad
 S=\sum_{i,j}\chi_{Z_j}(Y_i).
```

这里 $\chi$ 为各坐标标准加性特征的乘积。记行列数为 $n,m$，行变换为 $F(z)=\sum_i\chi_z(Y_i)$。列的重数为 $\nu(z)$。按列用 Hölder，补全行变换的频率，代价为

```math
 \|\nu\|_{p'}\|F\|_p
 \ge m^{1-1/p}\max(n,g^{1/p}\sqrt n),\qquad
 p\ge2,\quad 1/p+1/p'=1.
```

第一项取 $F(0)$，第二项用二次均值，因正交后至少有 $n$ 个对角。交换行列同理。若先用偶次正交再给每一碰撞按非负量计费，单位模权也恢复这个代价。实数阶只用单位权直接计算。限定每组都在整个盒上做这一步，允许按组在两个方向、所有阶数与平凡界之间取小。

令 $Q=B^{85}$，记

```math
 M=H^2/Q=B^a,\quad P=K^4/Q=B^c,\quad
 a=129-2s,\quad c=4s-149,\quad t=2s-107.
```

在高度大于 $B^{37}$ 的比值上， $n\ll M$。第 460 轮方差不超过 $BP$ 时，

```math
 m=\frac{\sum_\lambda N_\lambda}{q-1}+O(\sqrt{DBP})\asymp P .
```

确实分子为 $\asymp K^4$，误差为 $o(P)$。该轮证明这些组在全部大素数与长比值上保留 $\gg Q^2MP/\log Q$ 的 $nm$ 合计，且 $n$ 小于充分小常数乘 $M$ 的组至多用去其中一半，因为组数为 $O(Q^2/\log Q)$。所以可在保留正比例质量时同时取 $n\asymp M,m\asymp P$。

## 最好的两项约束仍差多少

写 $z=1/p$，相对 $nm$ 的节省指数分别至多为

```math
 f(z)=\min(cz,a/2-(129-c)z),\qquad
 r(z)=\min(az,c/2-(129-a)z).
```

这里和下文忽略固定倍数。两个折线的峰值都是 $ac/258<4.946$，分别在 $z=a/258,c/258$ 达到。若只用偶次矩，最有利的阶数如下。这里优化的是两项下限，未声称实际矩可以达到下限。

- 行变换取 $p=16$，节省上限为 $c/16$。当 $p\le14$ 时第二项至多 $8.51-54/14<c/16$，当 $p\ge16$ 时第一项至多 $c/16$。
- 列变换取 $p=4$，节省上限为 $a/4$。二次时第二项为负，四次以上第一项至多为 $a/4$。

由于 $a/4<c/16$，按[第 456 轮式 (1)](456-product-pair.md)合计相异小素数对并对大素数平均，代价至少为 $B^{-22-c/16-o(1)}$。所需的指数为 $85-2s=-22-t$，故

```math
 \boxed{t-c/16\ge0.295.}
```

## 怎样绕开第一项

每个 $Y_i$ 的第一个坐标非零，每个 $Z_j$ 的四个局部坐标都是单位。即使 $X_j=0$，也没有一列等于联合原点。令 $E$ 为有序列和 $Z_j+Z_k=Z_l+Z_d$ 的解数， $T(y)=\sum_j\chi_y(Z_j)$。反向四次矩可直接用

```math
 |S|^4\le n^3\sum_{y\ne0}|T(y)|^4
 =n^3g\left(E-\frac{m^4}g\right).
```

行点互异，因为 $h$ 唯一决定 $h'$。在上面的典型尺度，若能将括号压至 $B^{4c-129+a-4t-\delta}$，就会省过 $t$，其中 $a-4t=557-10s$ 在 $-3$ 和 $-2.9$ 之间。该估计待证。实际还可扣掉首坐标为零的整层，下一步检验这个改动及其在平均中的效果。

这里没有给出带符号和的下界，也没有排除先扣除未采样频率、改变分组或利用实际权的方案。

[JointMomentB.lean](../lean/JointMomentB.lean) 的 `B33.bjcmz_real`、`B33.bjcmz_even`、`B33.bjcmz_reverse`、`B33.bjcmz_opt`、`B33.bjcmz_edge`、`B33.bjcmz_center` 核验实阶约束、偶次最优阶、端点差额与扣除零频的代数恒等式。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/JointMomentB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
