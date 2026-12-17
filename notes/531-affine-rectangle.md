# 矩形的大素数相位可以指定一批

**第 531 轮，2026-12-17。** 对[第 529 轮](529-row-rectangle.md)的未取样矩形，先看第一列的倒数差。给定 $`q,\rho,m,m'`$ 后，指定一个 $`1/k-1/l\bmod q`$，每行每列至多有一个位置，因为 $`0<|k|,|l|\ll K=o(q)`$。由[第 530 轮](530-pair-sieve.md)，小、大原像各可移出至多 $`B^{6.9},B^{0.33}`$ 个指定差。这里不必为同一个差的表示数再付一次代价。

但矩形中的大素数相位还含第二列和四组小模数。下面直接按这一相位计数。这里的相位只指显式指数在模 $`q`$ 部分的参数，不包括任取的复权。

## 相位与指标

给定 $`q,\rho`$、两个不同整数 $`m,m'`$。在 $`\overline{y_m(k)}y_{m'}(k)y_m(l)\overline{y_{m'}(l)}`$ 中，取四处行 $`(h_j,w_j)`$ 满足

```math
 h_1^2w_1=h_3^2w_3=m,\qquad
 h_2^2w_2=h_4^2w_4=m',\qquad m\equiv m'\equiv\rho\bmod q .
```

每处各有小模数对 $`(u_j,v_j)`$，保留全部单位条件。依次令 $`X,Y,Z,W`$ 为四个 $`v_j/(u_jh_j)\bmod q`$。移去共同的单位因子 $`b/g`$，模 $`q`$ 的参数是

```math
 \Phi=\frac{X-Y}{k}+\frac{W-Z}{l}+c,\qquad
 c=\frac{X^{-1}-Y^{-1}-Z^{-1}+W^{-1}}\rho .
```

由[第 517 轮](517-integer-row.md)的整数提升，$`X\ne Y`$ 且 $`W\ne Z`$。这一点用到了 $`m\ne m'`$。即使两次取同一整数的不同表示也成立。

对每组 $`q,\rho,m,m'`$ 及四处行，在小原像任意指定至多 $`B^{0.9}`$ 个 $`\Phi`$ 值，在大原像任意指定至多 $`B^{12.9}`$ 个。也允许先固定前三对小模数再选这些值。记展开后命中部分的逐项模长和为 $`U_{\rm hit}`$。沿用第 529 轮的 $`C,J_i`$，有

```math
 \boxed{\mathbb A_i U_{\rm hit}
 \ll_\circ \frac{C^2 B^{-2p-0.06}}{J_i}.} \qquad (1)
```

特别可去掉 $`\Phi=0`$ 的全部贡献。这里对每个命中项都取了模长，别处仍需保持原符号。

## 非零右端

固定一值 $`t`$ 及全部小模数，若 $`t\ne c`$，写 $`A=(X-Y)/(t-c)`$，$`D=(W-Z)/(t-c)`$，均非零。条件为 $`kl=A l+D k\bmod q`$。取 $`M`$ 为 $`(q/K)^{1/3}`$ 的整数部分。把 $`M^2+1`$ 个点 $`(jA,jD)\bmod q`$ 按两个方向各等分 $`M`$ 份。取落入同格的两点之差，得到

```math
 1\le d\le M^2 < q,\qquad a\equiv d A,\quad b_1\equiv d D\bmod q,\qquad
 |a|,|b_1|\ll q/M .
```

于是对某个整数 $`z`$ 有

```math
 dkl-a l-b_1 k=zq,\qquad
 (dk-a)(dl-b_1)=a b_1+d zq .
```

右端模 $`q`$ 非零。给定 $`z`$，用约数界只有 $`B^{o(1)}`$ 个有符号解。进位数至多为常数乘

```math
 1+M^2 K^2/q+K/M\ll 1+K^{4/3}q^{-1/3}.
```

后一幂大于一。对给定的行及一个命中值，合计四对小模数，成本至多 $`B^{o(1)} L^8 K^{4/3}Q^{-1/3}`$。

## 零右端

若 $`t=c`$，上述乘积法失去非零右端。但前三个小模数对及 $`t`$ 已经确定 $`W^{-1}`$。行固定后，$`v_4/u_4`$ 模 $`q`$ 的值唯一。由于 $`L^2=o(Q)`$，两份表示交叉相乘给出整数等式，而 $`(u_4,v_4)=1`$，所以第四对至多一种。再给定 $`k`$，由 $`W\ne Z`$ 得 $`l`$ 至多一个。此项只付 $`O_\circ(L^6 K)`$。

## 放回两段

每个整数只有约数级个行表示，整数对平均个数至多 $`O_\circ(J_i)`$。各项权及局部平均只付任意小幂。记 $`\sigma_s=0.9,\sigma_b=12.9`$，则

```math
 \mathbb A_i U_{\rm hit}\ll_\circ
 J_i B^{\sigma_i}\left(L^8 K^{4/3}Q^{-1/3}+L^6 K\right).
```

用 $`C=K r_0^2 L^4`$，$`J_s=r_0^2,J_b=r_0`$。相对 $`C^2 B^{-2p}/J_i`$ 的两个指数分别为

```math
 2p-\kappa+(\kappa-x)/3+\sigma_i-\nu_i<-0.06,\qquad
 2p-\kappa-2\ell+\sigma_i-\nu_i<-7,
 \quad \nu_s=0,\quad\nu_b=2r .
```

这里 $`r=\log_B r_0`$。中心两段的第一项均为 $`-0.1`$。第 530 轮抽样若额外乘补权，须另核这些余量。

在 $`q=233,277,349,503`$，$`g=5`$，$`0<|h|\le20`$，$`0<|w|\le9`$ 上，每模抽取 15000 组，核对两列的大素数相位及上述展开。对两系数均非零且 $`t=\Phi\ne c`$ 的样本另核对乘积分解模 $`q`$ 的等式。小参数不保证所有整数提升假设，故这项实验不用于证明非退化性。

剩余的是跨越许多相位的带符号和。下一步检查哪些斜率能用单系数逼近替换这里的双系数逼近，并分别核算相位命中和斜率数量。

[AffineRecB.lean](../lean/AffineRecB.lean) 的 `B33.baffrec_factor`、`B33.baffrec_unique`、`B33.baffrec_expand`、`B33.baffrec_cut`、`B33.baffrec_power`、`B33.baffrec_big` 核验整数乘积分解、非零倒数项唯一性、相位组合、抽屉尺度与两段指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/AffineRecB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。矩阵与解析推导未形式化，完整命题未证。
