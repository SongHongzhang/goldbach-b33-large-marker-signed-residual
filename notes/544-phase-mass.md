# 合并相位后允许逐行选择模关系

**第 544 轮，2026-12-17。** 采用[第 543 轮](543-primitive-rows.md)的 $`W_*`$，不施加四元组筛选。对每个素数和每对行，可以在看到全部数据后给出复矩阵 $`P`$，指标为两个非零模 $`q`$ 相位，要求 $`\|P\|_{\rm op}\le B^{29.9}`$。则

```math
 \boxed{\mathbb E\frac1{W_*}
 \left|\sum_{k\ne l}\sum_{s,s'}
 \overline{f_s(k)} f_{s'}(l) P_{\Phi_s(k),\Phi_{s'}(l)}\right|
 \ll_\circ\mathcal B B^{-0.05}.}
```

这次允许逐模任取，条件是同一行对的所有位置共用矩阵。特别地，任意至多 $`B^{29.9}`$ 个非零比值、任意这么多加法差值、甚至任意这么多置换的并都可移出。事实上每行每列至多这么多个非零元且模长至多一就够了，对每一项用两倍乘积不超过平方和即可。

## 重数平方

按[第 540 轮](540-phase-disjoint.md)保留位置，邻频表包含频率自身。令 $`n(a)`$ 为 $`\Phi_s(k)=a`$ 的位置数，$`N=KL^4`$。记 $`r_0=HK/Q`$。有

```math
 \mathbb E W_*^{-1}\sum_a n(a)(n(a)-1)
 \ll_\circ r_0^2 (N^2/Q+L^4),\qquad
 \mathbb E W_*^{-1}\sum_a n(a)^2\ll_\circ r_0^2N .
```

同一频率已无重复。不同频率重合正是上轮最后的比值一估计。对整位置对角用 $`\mathbb E1\ll_\circ r_0^2`$，再用 $`N/Q\ll B^{-0.9}`$。这里没有从均值推断每对行上都是单射。

写 $`z_k(a)=\sum_{\Phi_s(k)=a} f_s(k)`$，$`z=\sum_k z_k`$。因为每项模长至多任意小幂，

```math
 \|z\|_2^2+\sum_k\|z_k\|_2^2\ll_\circ\sum_a n(a)^2 .
```

故 $`z^*Pz-\sum_k z_k^*Pz_k`$ 满足所述估计，相对指数 $`2p+29.9-\kappa-4\ell < -0.05`$。若还在每对位置上附加任意模长至多一的系数，可在逐项取模后要求 $`|P|`$ 的算子范数满足该界，仍由重数控制。一般复矩阵不能随意逐项改动。

这个结果允许按实际相位选关系，却没有对稠密的全一矩阵给出节省。下一步在原权固定以后随机抽取相位子集，考察能否用重数二矩控制补权的误差。

[RootMassB.lean](../lean/RootMassB.lean) 的 `B33.brootms_split`、`B33.brootms_pair`、`B33.brootms_remove`、`B33.brootms_norm`、`B33.brootms_range` 核验重数分解、配对、减回同频率及相对预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RootMassB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
