# 用六次矩压低重复频率的代价

**第 57 轮，2026-12-14。** [第 56 轮](056-inner-divisors.md)把短变量补到了任意小的固定正指数，但与[第 55 轮](055-four-corners.md)合用时，四角估计中的重复频率使得 $\rho=\log_n q$ 到 $55/112$ 就难以越过 $pq=n$。这一轮将这部分改为六次矩。对任意固定

```math
7/16 < \sigma < 221/448,\qquad
n^{7/16} < q < p,\qquad q\le n^\sigma,\qquad pq\le n^{1.0019}
```

的素数对，沿用第 55 轮的 $Z_{pq}$，纸面上得到

```math
\sum_p\max_I\left|\sum_{\substack{q\in I\\\text{满足以上条件}}}Z_{pq}\right|
\ll_{A,\sigma}n\log^{-A}(2n)
\qquad (1)
```

对任意固定 $A>0$ 及充分大的整数 $n$ 成立。可取 $\sigma=0.4933$。逐行区间仍可分别选择。

## 矩阵不等式

设 $K$ 为实矩阵， $a,b$ 为实向量。令 $u=Kb$， $v=K^\mathsf{T}u$， $w=Kv$。两次转置给出

```math
\Vert u\Vert ^2=b^\mathsf{T}v,\qquad
\Vert v\Vert ^2=u^\mathsf{T}w .
```

由柯西， $\Vert u\Vert ^8\le\Vert b\Vert ^4\Vert u\Vert ^2\Vert w\Vert ^2$。当 $u\ne0$ 时约掉 $\Vert u\Vert ^2$，为零时直接成立。令 $D=KK^\mathsf{T}K$，对 $w=Db$ 逐行再用柯西，得

```math
|a^\mathsf{T}Kb|^6
\le\Vert a\Vert ^6\Vert b\Vert ^6\sum_{i,j} D_{ij}^2.
\qquad (2)
```

复权分实部、虚部即可。右端的矩阵平方和展开为六边形上的乘积和，按环序六条边为

```math
(i,x),\ (j,x),\ (j,y),\ (k,y),\ (k,z),\ (i,z).
```

这里 $i,j,k$ 表示三个行指标， $x,y,z$ 表示三个列指标。它们各自独立地在绝对值不超过 $T$ 的非零整数中取值，允许重复。

## 六个缩放何时全部成对

沿用第 55 轮式 (4) 的 $K_m$。 $R$ 为奇平方自由数， $(m,R)>1$ 时矩阵为零。对素数 $\ell\mid R$，单位 $m$ 上每条边 $(i,x)$ 对应

```math
\mathrm{Kl}_2(m(A_\ell i-B_\ell x);\ell),\qquad
A_\ell B_\ell\ne0\bmod\ell .
```

记六个斜率都能两两配对的素数之积为 $D_0\mid R$，允许配对因素数而异。先证明对任意 $d\mid R$ 有

```math
\frac{\#\{(i,j,k,x,y,z):d\mid D_0\}}{T^6}
\ll n^{o(1)}(d^{-2}+T^{-2}).
\qquad (3)
```

这里及下文 $R,T,N$ 不超过 $n$ 的固定次幂且至少为一。

固定 $\ell\mid d$ 的一种配对。六个斜率作为顶点的线性函数，加上第一个顶点值就能还原其余五个顶点。沿环行走时，每一步只须除以 $A_\ell$ 或 $B_\ell$。配对后只剩三个斜率值，所以满足该配对的解空间维数至多为四。于是六个坐标上至少有两条独立线性约束。每个素数只有十五种配对，合计选择数为 $15^{\omega(d)}=n^{o(1)}$，其中 $\omega$ 为不同素因子数。

将坐标按统一顺序排列，在每个素数上从最后一列往前消元，保留两个不同主元。每个主元由排在它前面的坐标唯一确定。把以第 $j$ 个坐标为主元的素数乘积记为 $D_j$。于是

```math
D_j\mid d,\qquad \prod_{j=1}^6D_j=d^2 .
```

从左到右逐坐标计数。给定前面坐标，在第 $j$ 处只剩一个模 $D_j$ 的类。故归一化计数至多为常数乘

```math
\prod_{j=1}^6(D_j^{-1}+T^{-1}).
```

展开后不取 $T^{-1}$ 的项等于 $d^{-2}$，只取一次的项至多 $1/(dT)$，其余至多 $T^{-2}$，即证 (3)。这也覆盖 $R$ 的不同素因子给出不同主元的情形。

## 零扭转与非零扭转分开

固定六元组，六个矩阵元的乘积记为 $G(m)$。由 [Fouvry、Kowalski、Michel 推论 3.3](https://people.math.ethz.ch/~kowalski/sums-of-products.pdf#page=18)，取秩二与六个缩放，得到任意整数 $\nu$ 上的界

```math
\left|\sum_{m\bmod R}G(m)e_R(\nu m)\right|
\ll n^{o(1)}\sqrt R\,(D_0,\nu)^{1/2}.
\qquad (4)
```

逐素数看，斜率为零的因子在单位上等于 $-1/\sqrt\ell$，已给足节省。其余均为可逆缩放，删去 $m=0\bmod\ell$ 只改变有界项。只有在缩放全成对且加性扭转为零时才用平凡界。各局部扭转与 $\nu$ 只差单位倍数，故中国剩余定理给出 (4)。

补全 $0 < |m|\le N$ 上的和。对零扭转，先用 (3) 平均，得到

```math
\frac{1}{T^6\sqrt R}\sum_{i,j,k,x,y,z}\sqrt{D_0}
\ll n^{o(1)}\sum_{d\mid R}\sqrt{d/R}(d^{-2}+T^{-2})
\ll n^{o(1)}(R^{-1/2}+T^{-2}).
```

对非零扭转，固定六元组即可。用区间几何和与

```math
\sum_{1\le\nu\le R/2}\frac{(R,\nu)^{1/2}}{\nu}
\ll \log(2R)\sum_{d\mid R}d^{-1/2}
```

可知除以 $N$ 后这一部分至多 $n^{o(1)}\sqrt R/N$。即使 $N < R$，这里也不必把重复频率的损失放大 $R/N$ 倍。

在 (2) 中取模长至多一的两组权，六次幂的范数乘积为 $O(T^6)$。先在 $m$ 上平均六次方，再开六次根，第 55 轮式 (4) 的右边因此可换成

```math
n^{o(1)}\left(T^{-2}+R^{-1/2}+\sqrt R/N\right)^{1/6}.
\qquad (5)
```

## 代回逐行估计

第 55 轮中 $t=rs_1s_2$， $R=A_0/r$， $N=Y/t$。换回 $A_0,Y$ 时 (5) 括号内只增加至多 $t$ 倍，外面仍有 $t^{-1/2}$。两内因子的公因子 $c$ 只需按 $c^{1/6}$ 平均。故该轮式 (5) 中的四次根因子改成

```math
\left(H^{-2}+W^{-1/2}+\frac{P'}{\sqrt W V^2}\right)^{1/6}.
```

取 $q\le n^\sigma$， $\sigma < 221/448$。按第 56 轮消去全部 $d\ge n^\ell$ 的左除数， $\ell>0$ 可任意小而固定。记 $\alpha=\log_n p$，只须三条直线各有固定余量，

```math
5\alpha/2+\rho < 31/16,\qquad
8\alpha+29\rho < 147/8,\qquad
28\alpha+61\rho < 355/8 .
\qquad (6)
```

确实，取 $a$ 为 $pd$ 的块指数， $\rho_0$ 为 $q$ 的块指数， $j_0\le1/16$ 为右除数指数， $\omega$ 为外因子指数。第一条线保证第 55 轮的第一类与第二类前两项均有余量，分组仍给出 $\omega\ge\rho_0/2+j_0$。取 $h=a+\rho_0+j_0-1$， $E=2h+\rho_0+j_0-\omega/2-a$，最后一项给出

```math
E-h/3,\qquad E-\omega/12,\qquad
E-(\omega/2+2(\rho_0+j_0-\omega)-a)/6 .
```

因 $a\ge\rho_0$（容许倍比误差），第二项不超过第三项。第一和第三项随 $\omega$ 递减，代入下界及 $j_0=1/16$，分别至多为

```math
(8a+29\rho_0-147/8)/12,\qquad
(28a+61\rho_0-355/8)/24.
```

由 (6) 及充分小的 $\ell$ 即得固定幂次节省。原零频的处理没有变化。代入 $\alpha+\rho\le1.0019$、 $7/16\le\rho\le221/448$，三条线都有严格余量，得到 (1)。等号 $\sigma=221/448$ 仍缺第 56 轮两个短段之间的余量。

## 核验范围

[SixCycle.lean](../lean/SixCycle.lean) 的 `B33.transpose_pairing`、`B33.cubic_from_two`、`B33.six_cycle` 核验实矩阵不等式 (2)， `B33.six_recover` 核验沿五条边还原顶点， `B33.six_budget` 和 `B33.six_wedge` 核验末段指数及 (1) 的参数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SixCycle.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。合数模计数、完全和及渐近估计仍为纸面论证。高乘积区整体的单边下界尚未证明。
