# 非零倒数差同时限制两个小分母

**第 563 轮，2026-12-17。** 继续[上轮](562-edge-triangle.md)的单端点估计。完整频率正交后，先保留两个小分母再计数。用第一列六次矩和第二列十八次矩，列对数的统一截点由 $`12.7`$ 降到 $`11.4`$。

## 完整矩的两分母平均

沿用[第 561 轮](561-endpoint-energy.md)式 (3) 的记号。任取一列，长度为 $`P`$，两分母记为 $`v,j`$，取 $`R=L^2/(v,j)`$ 和 $`M=q\,\mathrm{lcm}(v,j)\asymp QR`$。给定 $`q,v,j`$ 后，$`c_t`$ 与完整频率 $`f`$ 无关，模长至多为任意小幂。对固定整数 $`m\ge2`$，有

```math
 \frac1{QL^2}\sum_{q,v,j}\frac1{R P^{2m}}
 \sum_{f\bmod M}
 \left|\sum_{0<|t|\ll P,\ (t,gM)=1}c_t e_M(f/t)\right|^{2m}
 \ll_\circ Q/P^m+L^{-2}. \qquad (1)
```

完整正交后再去掉系数。只数两组各 $`m`$ 个倒数的差在模 $`M`$ 下为零的有符号元组。原单位条件保证可以清分母。若有理差为零，由[第 560 轮](560-common-multiple.md)的最小公倍数论证，共 $`O_\circ(P^m)`$ 个元组，每组放宽到 $`O(QL^2)`$ 份模数参数。

若有理差非零，固定全部 $`2m`$ 个分母，用它们的乘积清分母得到非零整数。素数 $`q`$ 和两个小分母 $`v,j`$ 各自都是这个整数的约数，即使 $`(v,j)>1`$ 也只有约数级个三元组。因 $`M/R\asymp Q`$，两部分合计至多

```math
 \ll_\circ\frac{Q}{Q L^2 P^{2m}}(QL^2P^m+P^{2m}).
```

这正是 (1)。固定小分母后只利用素数的整除性，会把第二项放宽到一。

## 用回短差

取 $`11.4\le\tau\le12.7`$，$`T=B^\tau,D=K/T`$，$`E=H^2D^2/Q,J=1+D/\sqrt H`$。第一列取第 561 轮的 $`F`$，第二列取上轮三角权放宽后的 $`G'`$。对固定两分母，每段短差按公因子 $`S`$ 放入完整矩前，赫尔德与频率计重的因子是

```math
 \frac{(R/S)^{m-1}}{R^m P^{2m}}\,S
 =\frac{S^{2-m}}{R P^{2m}}.
```

第一列按 $`(|z|,|h|)`$ 分段，第二列按 $`(|z|,|ha|)`$ 分段。第二列仍有 $`d+\kappa-\tau<x-5`$，可用完整模数提升。对小分母平均先用凸性，再用 (1)，有

```math
 \left\langle\sum_h F^3\right\rangle\ll_\circ Q/K^3+L^{-2}\ll_\circ L^{-2},
 \qquad
 \left\langle\sum_{h,a} (G')^9\right\rangle\ll_\circ Q/T^9+L^{-2}.
```

第一列用 $`x-3\kappa+2\ell<-4`$。第二列共用无权短和，故完整频率矩不必再按 $`a`$ 求和。

## 截点

对 $`d_q\sqrt{F G'}`$ 用赫尔德，$`d_q^2,d_q,F^3,(G')^9`$ 的幂依次为 $`4/18,10/18,3/18,1/18`$。第一列补上 $`O(D)`$ 个列坐标。对上轮三角权添入的零差，改用 $`d_q^2,d_q,F^3`$ 的 $`1/6,2/3,1/6`$ 次幂。由[延拓二矩](559-short-normal.md)，相对目标至多付

```math
 \ll_\circ\frac{B^p}T\left[L^{-2}+
 \left(\frac{DJ}{EL^2}\right)^{1/6}
 \left(L^{-1}+
 \left(\frac JE(Q/T^9+L^{-2})\right)^{1/18}\right)\right].
```

令 $`m_0=\max(x-2d-\kappa+\tau,x-5d/2)`$，$`c_0=p-\tau+(m_0-2\ell)/6`$。对应三个指数为

```math
 p-\tau-2\ell < -6,\qquad c_0-\ell < -5,\qquad
 c_0+\frac{m_0-\kappa+\tau+\max(x-9\tau,-2\ell)}{18} < -0.04 .
```

因此两类行均可移出 $`C_q\ge B^{11.4}`$ 的部分。尚未估计的是更小列对数上的带符号循环。下一步在原二次型中检查第一列的大值能否按行数另作分层，缩短六次条件的区间。

[DualDivB.lean](../lean/DualDivB.lean) 的 `B33.bddvavg_div`、`B33.bddvavg_norm`、`B33.bddvavg_mix`、`B33.bddvavg_weight`、`B33.bddvavg_budget` 核验最小公倍数的整除传递、两分母平均、赫尔德配比、代数归一化和参数余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/DualDivB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
