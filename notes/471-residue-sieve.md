# 沿等差数列合计大素数处的偏差

**第 471 轮，2026-12-17。** [上轮式 (2)](470-slope-gram.md)把高重投影与相同行放入了逐移位可控项。在剩下的行差上，先扣除均值，再对不同大素数用有理数大筛。这样可以估计同一个整数决定三个移位时的例外数。

## 整数与频率盒

固定 $B$ 和上轮的正频率盒， $55.99\le s\le56$， $Q=B^{85}$， $P=B^{4s-149}$。素数 $q$ 取自 $[Q,2Q]$，其个数为 $J=B^{85+o(1)}$。仍以 $R$ 标记上轮的有序素数对 $(u,v)$。令

```math
 f_{q,R}(N)=(MP)^{-1}\mathbb E_\tau L_\tau(N),
 \qquad G(N)=\mathbb E_R\mathbb E_q f_{q,R}(N).
```

三处移位分别为 $N$ 在 $q,u,v$ 处的余类，任一处非单位时该项置零。还可预先在各处乘以单位，允许依赖 $q,R$。行列权可随所有参数而变，已由上确界包含。

取固定 $0<\kappa<8.5$。对任意连续整数区间 $\mathcal I$，长 $Y\ge1$，有

```math
 \boxed{\#\{N\in\mathcal I:G(N)> B^{-\kappa}\}
 \ll B^{4\kappa+o(1)}P^{-1/2}
 \left(\frac{Y}{Q}+QB^{22}\right).} \qquad (1)
```

当 $Y\asymp B^{176}$ 且 $\kappa=5+\delta$， $0<\delta<3.5$ 时，例外数至多为 $B^{89.52+4\delta+o(1)}$，比例至多为 $B^{-86.48+4\delta+o(1)}$。若只看偶数仍有相同估计。此处控制的是[第 456 轮](456-product-pair.md)第二次平方中两份小模数对相同的局部量，不能把这个指数用于整个临界区或原题。

## 固定小素数对及其余类

令 $Z$ 如上轮式 (2)，任何非单位处置零。对固定 $R$ 和 $r\bmod uv$，取 $N=r+uvd$，令

```math
 z_q(d)=Z_{q,R}(r+uvd),\qquad
 \mu_q=\mathbb E_{d\bmod q}z_q(d),\qquad g_q(d)=z_q(d)-\mu_q .
```

这里省略了 $r,R$ 下标。两处局部移位已固定，且 $uv$ 在模 $q$ 下可逆。于是 $z_q$ 是周期为 $q$ 的非负函数，满足

```math
 \mu_q\le B^{o(1)}P^{-1/4},\qquad
 \mathbb E_{d\bmod q}|g_q(d)|^2\le B^{o(1)}P^{-1/2}.
```

将 $g_q$ 写成 $\sum_{a=1}^{q-1}c_{q,a}e(ad/q)$。没有零频，所以不同大素数的频率在圆上相隔至少 $1/(4Q^2)$，同一大素数内也成立。Parseval 给出 $\sum_a|c_{q,a}|^2\le B^{o(1)}P^{-1/2}$。

对所取余类内的 $d$，数目至多 $1+Y/(uv)$。用[第 460 轮](460-local-rank.md)有理数大筛的对偶式，

```math
 \sum_{d:\ r+uvd\in\mathcal I}
 \left|\mathbb E_q g_q(d)\right|^2
 \ll \frac{Q^2+Y/(uv)}{J^2}\sum_{q,a}|c_{q,a}|^2
 \ll B^{o(1)}\frac{Q^2+Y/(uv)}{Q}P^{-1/2}.
```

对偶式只需在该轮取样矩阵中交换行与列并取共轭，二范数算子范数不变。区间平移只给系数乘单位复数。特别当 $Y\asymp B^{176}$ 时，进程长度约为 $B^{154}$，大筛中的 $Q^2$ 大了 $B^{16}$ 倍，须保留这项。

## 换回同一个整数

令 $g_{q,R}(N)$ 表示使用 $N$ 实际余类时的 $g_q(d)$。按 $r$ 相加，再对 $R$ 使用柯西，得到

```math
 \sum_{N\in\mathcal I}
 |\mathbb E_R\mathbb E_q g_{q,R}(N)|^2
 \ll B^{o(1)}P^{-1/2}(Y/Q+QB^{22}).
```

若 $G(N)>B^{-\kappa}$，由上轮式 (2)，由于确定项的平均至多为 $B^{-8.5+o(1)}$，必有 $\mathbb E_R\mathbb E_q \sqrt{Z_{q,R}(N)}\gg B^{-\kappa}$。再由柯西， $Z$ 的平均至少为常数乘 $B^{-2\kappa}$。各自均值至多为 $B^{-18.74+o(1)}$，故所余偏差的平均仍 $\gg B^{-2\kappa}$。代入平方和即得 (1)。

若先对包含相同行的整个代价取矩，就不能在最后单独使用 $P^{-1/2}$。下一步检验只靠移位的这些条件矩能否压低 (1) 的指数。

[ResidueSieveB.lean](../lean/ResidueSieveB.lean) 的 `B33.brsvz_center`、`B33.brsvz_spacing`、`B33.brsvz_remove`、`B33.brsvz_sample`、`B33.brsvz_budget` 核验均值扣除、不同有理点间距、移去确定项、进程长度和尾界指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ResidueSieveB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
