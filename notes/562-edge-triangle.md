# 让不同本原列坐标共用一个无权短和

**第 562 轮，2026-12-17。** 把[上轮](561-endpoint-energy.md)式 (3) 的短差扩成三角权。做完这个平均后，就可以去掉依赖本原列坐标 $`a`$ 的第二列权。两类行的列对数截点一起降至 $`B^{12.7}`$。

## 权在哪一步可以移去

完全沿用上轮的 $`A_q,F_q,G_q,E,J,D,T`$。只须考虑 $`12.7\le\tau=\log_B T\le14.2`$。固定第二列的分母 $`v,j`$，记 $`R=L^2/(v,j)`$，$`M=q\,\mathrm{lcm}(v,j)`$。在 $`(v j,gha)=1`$ 时取

```math
 \theta_t=-b/(ghat)\pmod M,\qquad
 Z_c(z)=\sum_{0<|t|\ll T,\ (t,gvj)=1}c_t e_M(z\theta_t).
```

实际区间和列权放在 $`c_t`$ 中。按模长上界缩放后可设 $`|c_t|\le1`$。对上轮出现的全部 $`0<|z|\le C R`$，取整数 $`N\asymp R`$ 满足 $`N\ge 2CR`$。置 $`w(z)=\max(0,1-|z|/N)`$，则

```math
 \sum_{0<|z|\le CR}|Z_c(z)|^2
 \le 2\sum_z w(z)|Z_c(z)|^2
 \le 2\sum_z w(z)|Z_1(z)|^2 .
```

第二个不等式先展开 $`t,t'`$，再用

```math
 \sum_z w(z)e_M(z(\theta_t-\theta_{t'}))
 =\frac1N\left|\sum_{r=1}^N e_M(r(\theta_t-\theta_{t'}))\right|^2\ge0.
```

此时才能对每个系数乘积取模。$`Z_1`$ 在公共完整盒内取权一，仍保留 $`t`$ 的单位条件。补入的零差在上轮 (3) 的归一化下至多付 $`O(1/R)`$。再对分母对平均，由 $`\sum_{v,j}(v,j)\ll_\circ L^2`$，共付 $`O_\circ(L^{-2})`$。于是可用

```math
 G_q(h,a)\ll_\circ L^{-2}+G'_q(h,a)
```

作上界，其中 $`G'`$ 取上轮 (3) 的无权版本，非零差放宽到 $`|z|<N`$ 后对分母对平均。

## 合并列坐标

固定 $`q,v,j`$，现在 $`h,a`$ 只进入无权短和的频率。若 $`z/(ha)`$ 与另一份模 $`M`$ 相同，则有理数相等，因为交叉差为 $`O_\circ(RHD)=o(QR)`$。这一提升用的是 $`M\asymp QR`$，其中 $`HD=o(Q)`$ 由 $`d+\kappa-\tau<x-6`$ 保证。公共单位 $`-b/g`$ 可约去。

按 $`(|z|,|ha|)\asymp S`$ 分段。固定 $`h,a`$ 有 $`O_\circ(R/S)`$ 个差，每频率同时计算 $`z,h,a`$ 的重数至多 $`O_\circ(S)`$，因为约分后只须恢复公因子并分解 $`ha`$。用上轮十二次完整矩，得

```math
 \left\langle\sum_{h,a}(G'_q(h,a))^6\right\rangle
 \ll_\circ 1+Q/T^6 .
```

具体地，每段费用为 $`S^{-4}(1+Q/T^6)`$ 乘任意小幂，分母平均用凸性。这里已经没有逐 $`a`$ 的因子 $`D`$。

## 最后两项

在上轮 (1) 和 (2) 中，$`F`$ 一侧保持原估计，$`G'`$ 一侧用新的六次平均。[第 559 轮](559-short-normal.md)的一、二矩和上轮赫尔德给出相对成本

```math
 \ll_\circ \frac{B^p}T
 \left[L^{-2}+
 \left(\frac{DJ}E\frac Q{K^2}\right)^{1/4}
 \left(L^{-1}+\left(\frac JE(1+Q/T^6)\right)^{1/12}\right)\right].
```

括号内 $`L^{-1}`$ 来自补入的零差，对 $`d_q\sqrt F`$ 只须用 $`d_q^2,d_q,F^2`$ 的四分之一、二分之一、四分之一次幂。

令 $`m=\max(x-2d-\kappa+\tau,x-5d/2)`$，$`c_0=p-\tau+(m+x-2\kappa)/4`$。三个指数满足

```math
 p-\tau-2\ell < -7,\qquad c_0-\ell < -5,\qquad
 c_0+\frac{m-\kappa+\tau+\max(0,x-6\tau)}{12} < -0.1 .
```

至此[第 557 轮](557-rare-rows.md)的六次互异循环只用于两端均低且 $`5.5<\log_B C_q<12.7`$ 的部分。下一步在完整矩中同时平均两个小分母，检验第一列提高到六次完整矩时，非零倒数差能否进一步限制小分母。

[FejerEdgeB.lean](../lean/FejerEdgeB.lean) 的 `B33.bfjedg_positive`、`B33.bfjedg_coeff`、`B33.bfjedg_major`、`B33.bfjedg_norm`、`B33.bfjedg_budget` 核验完整双和的非负性、复系数比较、三角权下界、归一化和邻域余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/FejerEdgeB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
