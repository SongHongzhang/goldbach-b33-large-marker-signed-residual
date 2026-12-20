# 逐位置分配乘子，排除预定的行列关系

**第 693 轮，2026-12-20。** [第 692 轮](692-square-shifts.md)让同一余类的全部原像共用一份乘子表。现在允许每个位置 $`P=(h,w)`$ 独立选择可用乘子，仍在余类上合并正矩阵。这样可以同时排除一张预先给定的稀疏关系表。

## 允许的密度

沿用上轮余窗和 $`N,\mathcal D,\tau`$，乘子表 $`\mathcal D`$ 对所有素数共用。令

```math
 t_0'=\log_B\theta,\quad
 e=\max\left(0,\ p+0.10+t_0',\quad
       \frac{p+0.10-2\ell-\gamma+\nu}{2}\right),\quad
 \rho=m_0+r_0+e .
```

在公共盒的有序位置对中，任取不依赖 $`q`$ 的关系 $`\mathcal F`$，满足

```math
 |\mathcal F|\ll_\circ (HK)^2 B^{-\rho}. \qquad (1)
```

则可将上轮式 (1) 换成下文的逐位置版本，其中没有一对实际原像落在 $`\mathcal F`$ 中。中心 $`e=4.85,\ \rho=24.95`$。结论针对新的加权检验，不是直接从上轮已展开的内积中删除任意项。

## 先数禁用乘子，再移出位置

先作上轮筛选，包括对每个 $`z`$ 禁止整除其原像中任一 $`hw`$ 的素数。对 $`P=(h,w),P'=(l,v)`$ 属于指定关系的情形，若 $`a,b`$ 不同且

```math
 b^2h^2w-a^2l^2v\ne0,\qquad q\mid b^2h^2w-a^2l^2v,
```

就在 $`P`$ 处再禁用 $`a`$。给定两位置和两乘子，非零整数只有约数级个素因子。上轮筛选已保证可用的不同乘子不会给出整数等式。因此令 $`f_q`$ 为新增禁用超过 $`N/4`$ 个乘子的位置数除以 $`HK`$，有

```math
 \mathbb E_q f_q\ll_\circ \frac{N^2|\mathcal F|}{QNHK}
 \ll_\circ N R_0 B^{-\rho}\ll_\circ B^{-e}.
```

移出这些坏位置后，每个余下位置至少有 $`N/2`$ 个选择，因为上轮仅禁止 $`o(N)`$ 个。位置选择不依赖小分母。

## 一阶平均如何支付移出费用

先按[第 688 轮](688-mode-limit.md)移出例外素数，保留者的 $`\delta_q\le1`$。记 $`A_{\rm rest}`$ 为包括本轮筛选在内的剩余原和的归一化绝对值。此前移出项的平方代价记为 $`C_q`$，其平均已达标。用[第 684 轮式 (3)](684-grid-modes.md)处理新增坏位置，再对同一素数的完整原量用第 688 轮的逐素数界。令 $`U=B^{-p-0.10},\ R=gL^2`$，则

```math
 A_{\rm orig}^2\ll_\circ C_q+A_{\rm rest}^2+
      \min\{f_q^2/R+\theta f_q,\ UB^\nu\}
 \le C_q+A_{\rm rest}^2+f_q\left(\theta+\sqrt{UB^\nu/R}\right)
```

右端整体允许相同的小幂损失。这里用 $`\min(X+Y,Z)\le Y+\sqrt{XZ}`$，其中三项非负。对完整原量的上界不需要对任意删减后的和成立。由 $`e`$ 的两个非零候选，最后一项平均至多 $`O_\circ(U)`$。

## 每个位置的权可以不同

令 $`T_P`$ 为上轮 $`T_z`$ 中位置 $`P`$ 的正矩阵项，即在分子中只取该位置的 $`Z_hZ_h^*`$，保留整盒分母与 $`1/Q`$。对未移出的位置，记 $`c_a(P)`$ 为其允许集上的均匀概率。写

```math
 S_{z,a}=\sum_{P:\,h^2w=z}c_a(P) T_P,\qquad
 Y_a(t)=S_{a^2t,a}\xi_u ,
```

求和中的等式按模 $`q`$ 取。按上轮先开根，剩余原和只需估计 $`\mathcal E_*\langle\xi_u,\sum_P T_P\xi_u\rangle`$。有

```math
 \sum_{a,t} S_{a^2t,a}=\sum_P T_P,\qquad
 0\le S_{z,a}\le \frac2N\sum_{P:\,h^2w=z}T_P
 \le \frac{O_\circ(1)}{QN}\mathrm{Id}.
```

所以 $`q\sum_{a,t}\|Y_a(t)\|^2\ll_\circ \tau\langle\xi_u,\sum_P T_P\xi_u\rangle`$。代入上轮的基点柯西，仍只须用新的 $`Y_a`$ 证明上轮式 (1)。交叉项中若出现禁用对，则第一个位置必已禁用对应乘子，矛盾。该实部上界尚未证明。

## 行比和列比同时分离

有符号盒长为 $`X`$ 时，比值既约高度至多 $`D`$ 的有序非零对至多 $`O(XD)`$。按高度 $`j`$ 计，既约对有 $`O(j)`$ 种，公因子至多 $`O(X/j)`$ 种。故在中心可同时禁止行比高度至多 $`B^{26.05}`$ 和列比高度至多 $`B^{15.05}`$ 的情形，并保留上轮对全部有理平方列比的排除。

下一步允许预定关系依赖两乘子，检验进位的绝对值能否远离零。

[PacketSieveB.lean](../lean/PacketSieveB.lean) 的 `B33.bpacketsieve_prune`、`B33.bpacketsieve_cross`、`B33.bpacketsieve_diag`、`B33.bpacketsieve_density`、`B33.bpacketsieve_center` 核验坏位置计数、逐素数两界的合并、对角合计、密度归一化与中心指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/PacketSieveB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
