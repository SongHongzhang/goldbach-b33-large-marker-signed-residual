# 同时依赖两处四元组与列对的比值表

**第 542 轮，2026-12-17。** 沿用[第 541 轮](541-phase-ratio.md)。现在每组 $`s,s',k,l,w,w'`$ 可分别指定一张表，只须先于 $`q,h,h'`$。长度仍为 $`B^{26.8}`$，高度仍为 $`B^{O(1)}`$。每个位置按是否命中计一次。该轮结论成立，包括下文调整尺度后的[第 535 轮](535-ratio-selector.md)固定平移筛选。

## 先丢掉整批行列式为零的情形

若两个有理式 $`E_x,E_y`$ 同时为零，必有

```math
 \begin{aligned}
 T&=yz(wx^2+k)(w't^2+l)-xt(w'y^2+k)(wz^2+l)\\[2pt]
  &=U(xyztww'-kl)+V(xzw-ytw')=0,\\[2pt]
 U&=xt-yz,\qquad V=lxy-kzt .
 \end{aligned}
```

这一步只作交叉乘法。直接移出所有 $`T=0`$，完全不用比值表。若 $`U=0,V\ne0`$，则 $`x^2w=y^2w'`$，与行条件矛盾。若 $`U\ne0`$，用

```math
 \begin{aligned}
 (Uxyztw-Vyt)(Uxyztw'+Vxz)&=xyzt(klU^2-V^2),\\[2pt]
 V^2-klU^2&=(lx^2-kz^2)(ly^2-kt^2).
 \end{aligned}
```

右边非零时清分母，约数界给出每组 $`s,s',k,l`$ 至多 $`O_\circ(1)`$ 个列对。若为零，包括 $`U=V=0`$ 的情形，按共同平方自由核计至多 $`O_\circ(K)`$ 个频率对。给定 $`x,y`$ 后至少有一个正分数 $`z,t`$ 确定，故两处四元组合计至多 $`O(L^6)`$ 种，放宽至所有列对。

给定行后仍由非零整数行乘积差确定素数。即使乘以 $`B^{5.7}`$，相对 $`\mathcal B`$ 的两类指数为

```math
 2p-2\kappa+5.7 < -20,\qquad
 2p-\kappa-2\ell+5.7 < -2 .
```

此外 $`T\ne0`$ 而 $`T=0\bmod q`$ 的部分，也能由其分子确定素数。沿用第 541 轮非零差的行格界，即使补权，指数 $`2p+5.7-d-30 < -21`$。其余位置上比值是行方向 $`h'/h`$ 的非退化分式线性函数。此时第 541 轮的有理差必非零，按该轮计数即可，表取决于列对不会影响定素数的次序。

## 固定平移的权如何补回

只需处理[第 518 轮](518-row-difference.md)尚未覆盖的 $`8a+6c+2\gamma+(56-s)/2 < 9.6`$，故 $`\ell>6.19`$。第 535 轮的辅助素数改为

```math
 P\asymp L^2,\qquad R\asymp B^{5.7},\qquad M_1\asymp L^2/R .
```

保持 $`P,M_1 R`$ 大于盒内任意两小模数的乘积，$`M_1`$ 也大于单个小模数。标签重数仍至多三。用该轮未简化的范数界，误差矩阵范数指数至多

```math
 5.7+\max(5.7,\ell)+\max(5.7,\ell-2.85)\le24.85
```

（略去对数）。故可以先对整个异频率矩形施加筛选。固定一个先于素数与行的平移，入选的四元组对数至多 $`O(P^2 M_1^2 R)=O(L^8/R)`$。于是非零差计数中的 $`L^8`$ 可换成 $`L^8/R`$，正好吸收 $`R-1`$ 的补权。整批行列式为零的部分已另算。这也说明为什么仅用未缩短盒的总位置数不足以推出这里的统一比较。

余下仍需带符号估计。下一步在柯西权中保留行公因子，让每个本原方向上的多个行代表合计只付对数。

[PhaseBivarB.lean](../lean/PhaseBivarB.lean) 的 `B33.bphbiv_det`、`B33.bphbiv_product`、`B33.bphbiv_square`、`B33.bphbiv_ratio`、`B33.bphbiv_range` 核验行列式展开、乘积分解、退化因子、平方比值及指数范围。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/PhaseBivarB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
