# 把一个乘子并入行，保留另一个乘子

**第 696 轮，2026-12-20。** [第 695 轮](695-prime-cover.md)固定了整数进位。若要直接指定禁用列对，应在模大素数下合计全部进位。只固定两列和一个乘子，另一乘子并入行坐标，能够控制同一有理斜率上行的倍数。

## 每个模根的表示数

保留[第 693 轮](693-packet-sieve.md)对高度至多 $`HB^{-\rho}`$ 的行比的排除。若 $`h/l`$ 为已启用交叉项中的行比，则 $`(|h|,|l|)\ll_\circ B^\rho`$。固定 $`q,a,w,v`$，在

```math
 b^2h^2w\equiv a^2 l^2v\bmod q
```

中取 $`X=bh,\ Y=l`$。于是 $`X/Y`$ 模素数至多有两个值。又因乘子 $`b`$ 不整除第二位置的行 $`l`$，

```math
 (|X|,|Y|)=(|h|,|l|)\ll_\circ B^\rho.
```

给一对 $`X,Y`$，按约数至多有 $`O_\circ(1)`$ 种 $`b,h,l`$。计数时只保留这条公因子上界和模根条件。记 $`U\asymp_\circ NH,\ V\asymp_\circ H`$ 为两个坐标的绝对值上限，允许对数等小幂因子。两者均小于模数。

固定一个根，将 $`X/Y`$ 约为分母正的既约分数 $`r/s`$，按 $`|r|\asymp R,\ s\asymp S`$ 分段。同根两不同分数的交叉差为非零的 $`q`$ 倍数，故实斜率间隔至少为 $`q/(4S^2)`$。它们落在长度 $`O(R/S)`$ 的区间内，每段合计的坐标对数至多

```math
 O_\circ\left((1+RS/Q)\min(B^\rho,U/R,V/S)\right)
 \ll_\circ B^\rho+UV/Q .
```

第二项用 $`U/R`$ 乘 $`RS/Q`$，再用 $`S\le V`$。由[第 513 轮](513-shift-range.md)的参数和第 694 轮的 $`e<5.13`$，

```math
 \rho=m_0+d+\kappa-x+e < m_0+2d-x-0.7.
```

合计各段，固定 $`q,a,w,v`$ 后的 $`b,h,l`$ 总数为 $`O_\circ(NH^2/Q)`$。中心指数 $`31.1`$。若同时固定 $`b`$，同一证明只给 $`O_\circ(B^\rho+H^2/Q)`$，中心两项指数为 $`24.95,17`$，不能直接舍去前项。

## 逐素数和单个乘子指定列关系

沿用上轮 $`e_1`$，令 $`\rho_1=m_0+r_0+e_1`$。对每个保留素数，给每个 $`a`$ 指定有序列对集合 $`\mathcal C_{qa}`$，只须

```math
 \sum_a|\mathcal C_{qa}|\ll_\circ NK^2 B^{-\rho_1}.
```

在此前尚可出现的交叉项中，对每个命中禁用第一位置的 $`a`$。总次数至多 $`O_\circ(N^2H^2 K^2 B^{-\rho_1}/Q)`$。按上轮方法移出新禁用超过小固定比例的坏位置，其占比至多

```math
 O_\circ\left(\frac{NHK}{Q} B^{-\rho_1}\right)
 = O_\circ(B^{-e_1}).
```

故原和中可以支付。最后仍用余下允许集上的均匀概率，删减不会使此前禁止的配对重新出现。中心 $`\rho_1=24.2`$，例如逐 $`q,a,w`$ 可以任意禁止 $`B^{15.8}`$ 个第二列值。交换两端的同类要求也可一并实施。

实际带权配对的实部上界仍未证明。下一步考察中间频率的相位差，自选列关系能否对同一相位差的全部表示生效。

[ShiftBucketsB.lean](../lean/ShiftBucketsB.lean) 的 `B33.bshiftbuckets_mod`、`B33.bshiftbuckets_gap`、`B33.bshiftbuckets_count`、`B33.bshiftbuckets_window`、`B33.bshiftbuckets_center` 核验同余行列式、斜率间距、倍数合计、全窗吸收和中心指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ShiftBucketsB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
