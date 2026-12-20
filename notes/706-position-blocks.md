# 按位置调整开根权，把全部小分子合成一组

**第 706 轮，2026-12-20。** 在[第 705 轮](705-clean-cycle.md)的循环中，每个顶点可指定禁用一批列。这里把 $`(a,h,w)`$ 相同的所有列合为一组，包含小分子和模 $`g`$ 的标签。中心每份名单能指定约 $`B^4`$ 个这样的组。关键是把开根的分母提前分配到各个位置，防止少数大行抬高组的代价。

## 加权开根

仍在[第 688 轮](688-mode-limit.md)的保留集上，记 $`P=(h,w),\ z=h^2w\bmod q`$，$`J=K/L`$。取[第 686 轮](686-joint-cuts.md)相位矩阵 $`Z_h`$，其列格拉姆矩阵的非对角部分的平方和开根为 $`E_h`$。设

```math
 b_0=2\ell+\log_B\theta,\qquad
 \beta=\max(0,b_0/2),\qquad
 \lambda_P=\lambda'_z+\Lambda\,E_h/(J B^\beta).
```

分母依赖 $`q,u,P`$，但不依赖乘子和分子。逐保留素数有

```math
 \sum_{u,P}^*\lambda_P\ll_\circ L Q R_0\Lambda . \qquad (1)
```

确实，第一项按余类合计，每类至多 $`O_\circ(R_0)`$ 个位置，用第 688 轮式 (3)。第二项中每行最多出现 $`O_\circ(K)`$ 次，第 688 轮给出 $`(HL)^{-1}\sum_{h,u} E_h^2\ll_\circ KY=J^2 B^{b_0}`$，行平均用柯西即可。

在该轮对 $`(P,i)`$ 作柯西时，将第一因子乘 $`\sqrt{\lambda_P}`$，第二因子除以它，同时合计 $`u,z`$。第一份平方和至多 $`O_\circ(L\sum_{u,P}^*\lambda_P)`$。第二份平方和至多

```math
 O_\circ\left(KL\sum_{u,z,c}^*
 b_{z,c}^*\widetilde W_z b_{z,c}\right),\qquad
 \widetilde W_z=\sum_{P:\,h^2w=z}^*\frac{Z_h Z_h^*}{\lambda_P}.
```

若已移出部分分子，就只取保留列。此前的移出费用不变。由 (1)，两个尺度合并后仍得第 688 轮的系数 $`\Lambda/(R_0 K)`$。又因 $`\widetilde W_z\le G_z/\lambda'_z`$，收缩界保留。故在[第 698 轮](698-base-gram.md)用 $`\lambda_P`$ 代替 $`\lambda'_z`$ 得到的新矩阵 $`F`$，其平均算子范数平方有界仍是充分条件。已有的逐分子乘子表、支撑限制与行平方质量上界均可沿用。

## 单个位置的代价

固定基点。写 $`U=(a,h,w)`$，$`F_U`$ 为该位置的列组。由于 $`Nc_a(P,i)\le2`$，核有界，按余类分成互不交叠的行块，有

```math
 \|F_U\|_{\rm op}^2
 \ll_\circ\frac{J+E_h}{\lambda_P}
 \ll_\circ \frac{J B^\beta}{\Lambda}
 =B^{\delta'+\beta}/R_0=:b. \qquad (2)
```

第一步用 $`\|Z_h\|_{\rm op}^2\ll_\circ J+E_h`$，第二步用 $`\lambda_P\ge\Lambda(1+E_h/(JB^\beta))`$。由第 688 轮的 $`r_0>2.398,\ r_0-2b_0>4.796,\ \delta'\le r_0/2`$，有 $`r_0-\delta'-\beta>1.199`$。中心 $`b_0=-1,\ b=B^{-4}`$。不调整分母时仅从行内误差平均不能推出这条逐位置界。

写 $`e_r=M/K,\ M=B^{p+0.10}`$。每行每个分子仅有一个标签，故

```math
 \|F_U(r,:)\|^2\ll_\circ L B^{\delta'}/(R_0 K)
 \ll_\circ e_r b .
```

中心左边上界指数为 $`-33`$，右边为 $`-16.9`$。同时每组列数至多 $`O_\circ(gL)\ll_\circ M`$，由 $`p+0.10-\ell-\gamma=\nu-(\log_B\theta)/2>0`$。

## 整组抽取的核查

在第 705 轮的每层，每个频率或完整列标签仍可指定自己的名单。名单中的禁用对象是其他层的频率或位置组，质量分别取 $`e_r,b`$，总质量仍要求 $`O_\circ(1)`$。命中位置组时，该次出现中的任意分子和标签都不可用。每个组只抽一个变量，名单权本身可以随组内列变化。

下面核对[第 704 轮](704-two-sides.md)和第 705 轮用到的估计。对一般矩阵 $`A`$ 按列分块 $`A_U`$，把单列外积换成 $`A_U A_U^*`$，把抽取代价改为

```math
 J_*=\max_U\|A_U\|_{\rm op}^2/p_U .
```

抽取概率为质量除以与第 703 轮相同的公共放大系数。第 704 轮式 (3) 对分块仍成立。组内插入的有界复对角权分成实、虚部各自的正负部分，每一份所得的正矩阵 $`B_U`$ 都至多为常数倍 $`A_U A_U^*`$。故 $`B_U^2\le O(J_*p_U)B_U`$，独立副本和符号证明不变，合并四个上界即可。左边乘投影不会增大 $`J_*`$，上下叠放时两份代价相加。

还需验证相邻层抽取后，$`J_*`$ 的每个固定阶均值开根仍至多任意小幂。

- 先抽列组再看行。每行归一化平方和的单项上界和期望之和分别由 $`\|F_U(r,:)\|^2\ll_\circ e_r b`$ 和总行界给出。第 704 轮的指数矩证明适用。
- 先抽行再看列组。对每个 $`F_U^*`$ 用第 704 轮的单侧抽取，其抽前算子范数平方与最大行质量除以行抽取概率均为 $`O_\circ(b)`$。故抽后的算子范数平方除以组抽取概率，各固定阶均值开根至多任意小幂。对多项式个组取最大值时，先把矩阶取得足够大，再降到所需阶数即可。
- 第 705 轮式 (2) 的迹估计中，每个抽取项的上界改为组列数乘 $`J_*`$。条件于前一次抽取后，用 $`1+(\max_U\#U)J_*`$ 加抽前迹作分母，指数矩证明仍给出 $`O_\circ(M)`$ 的迹均值开根。

因此第 705 轮式 (1) 对新矩阵及整组名单成立。它保留原相位，但尚未控制剩余循环和。下一步检验改用有限列权补齐分子后，能否保留位置组的估计，并把相邻频率间的相位条件缩至一个中心代表。

[PositionBlocksB.lean](../lean/PositionBlocksB.lean) 的 `B33.bpositionblocks_cs`、`B33.bpositionblocks_adjust`、`B33.bpositionblocks_total`、`B33.bpositionblocks_scale`、`B33.bpositionblocks_range`、`B33.bpositionblocks_center` 核验加权柯西、分母放大、行能量合计、比例界、全窗余量和中心尺度。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/PositionBlocksB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
