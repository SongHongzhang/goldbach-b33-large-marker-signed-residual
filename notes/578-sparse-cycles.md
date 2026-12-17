# 列对数较大时只需四个互异行

**第 578 轮，2026-12-17。** 在[上轮](577-common-determinant.md)取 $`10.6\le\tau\le11.4`$，可以把六次条件降为四次，四个行绝对值两两不同。需要从原二次型中单独取出这一段，先作谱分解，再重新调权。较小列对数可另用上轮的六次条件。两种条件中的带符号估计都未解决。

## 去掉小奇异值

沿用上轮的 $`T=B^\tau,A=K/T,E=H^2 A^2/Q,J=1+A/\sqrt H`$。在每个端点和固定局部变量上，用上轮以 $`(k,t)`$ 为行的联合矩阵 $`Z`$，其列范数至多一。将 $`Z`$ 右乘 $`Z^*Z`$ 在 $`(2,\infty)`$ 上的谱投影，记为 $`Z_+`$。只保留两端都取 $`Z_+`$ 的项。

确实，一端取余下的低段时算子范数至多 $`\sqrt2`$。另一端取完整矩阵或高段时，对同一个输入向量作用后，范数都不超过完整矩阵给出的值。先固定局部变量，输入仍是原行权乘不依赖 $`k,t`$ 的对角乘子。该端完整平方正是[第 561 轮](561-endpoint-energy.md)含共同倍数的平方，在固定局部变量后使用。于是[第 565 轮](565-paired-bands.md)的单侧柯西证明适用，取该轮 $`\lambda=2`$，相对成本至多

```math
 \ll_\circ (B^p/T)L^{-1}\mathcal A^{1/2}\ll_\circ B^{-0.08}.
```

这里 $`\mathcal A`$ 取该轮按延拓数计重的平均。唯一用到投影之处是低端的算子范数和另一端的平方比较，均在恢复局部平均之前进行。不能将这两个投影与列乘子交换。

写 $`C`$ 为 $`Z^*Z`$ 去掉对角的矩阵。由对角至多一，对特征值 $`\lambda>2`$ 的单位特征向量 $`u`$ 有 $`\lambda\le2\langle u,Cu\rangle`$。用谱分解和凸性，再对正交特征向量求和，得

```math
 \|Z_+\|_8^2\le 2\|C\|_4 .
```

下标为 Schatten 范数。若不去掉低段，单用对角项的四次范数在中心仍会超出预算。

## 大公因子的间距

按上轮的 $`S=(|\Delta|,|h|)`$ 分倍比段，记本段矩阵为 $`C_S`$，非零元为 $`f_{ss'}g_{ss'}`$。以下 $`S`$ 在估计中表示段尺度。先取 $`S\ge B^{12}`$。每行每列至多 $`O_\circ(L^2/S)`$ 个非零元。固定一个小模数对 $`(u,v)`$，先指定 $`|h|`$ 的一个约数 $`d_1\asymp S`$。因 $`d_1\mid vi-ju`$ 且 $`u,i`$ 与之互素，所有相邻的既约分数 $`j/i`$ 在模 $`d_1`$ 下相同。任意两个不同的分数实数距离至少为常数乘 $`d_1/L^2`$，且都在有界区间内。又非零行列式给出 $`S\ll L^2`$，故上述次数成立。

若各行各列至多有 $`D_0`$ 项，展开四次迹，对四项乘积用四次幂平均。固定其中一项后，同行同列各至多有 $`D_0`$ 种选择，末项确定。因此

```math
 \mathbb E_\xi\|C_S\|_4^4
 \ll_\circ (L^2/S)^2 (L^4 S P_h)^{2/3}(L^4/S)^{1/3}
 =L^8 P_h^{2/3}S^{-5/3}.
```

这里用上轮 $`P_h`$ 的定义及 $`|g_{ss'}|\ll_\circ1`$，赫尔德同时覆盖局部变量。故 $`\mathbb E_\xi\|C_S\|_4\ll_\circ L^2P_h^{1/6}B^{-5}`$。

## 小公因子的两个偶次平均

设 $`1\le S=B^\beta\le B^{12}`$，记

```math
 V_j=L^{-4}\mathbb E_\xi\sum_{s\ne s'\ {\rm in\ band}} |g_{ss'}|^j,\quad j=2,4.
```

它们依赖 $`q,h,a`$，其中 $`a`$ 为本原列坐标。上轮式 (1) 中保留 $`|g|^3`$，再用柯西，得

```math
 \big(\mathbb E_\xi\|C_S\|_4\big)^2
 \le \mathbb E_\xi\|C_S\|_{\rm HS}^2
 \ll_\circ L^4 P_h^{1/3} (S V_2 V_4)^{1/3}. \qquad (1)
```

以下说明怎样同时放宽两个偶次平均。用[第 562 轮](562-edge-triangle.md)的短差 $`z`$、分母尺度 $`R`$、模数 $`M\asymp QR`$。由上轮的共同公因子，实际的 $`z`$ 是某个 $`d_1\mid |h|`$、$`d_1\asymp S`$ 的非零倍数。逐个 $`d_1`$ 在 $`z/d_1`$ 上取长度约 $`R/d_1`$ 的三角权，覆盖实际范围。其傅里叶和非负。对二次、四次分别展开两项、四项的乘积，故两者都可换成无权的完整 $`t`$ 盒，再放宽三角权。原单位条件保留。补入的零差每个约数付 $`O_\circ(1/R)`$，对两分母平均后至多 $`O_\circ(L^{-2})`$。

其余非零差满足 $`(|z|,|ha|)\gg S`$。因为 $`HA=o(Q)`$，可按第 562 轮在完整模数下提升 $`z/(ha)`$ 的碰撞。约分公因子约为 $`D_1`$ 时，固定 $`h,a`$ 的分子数至多 $`O_\circ(R/D_1)`$，每频率计重至多 $`O_\circ(D_1)`$，多算的约数仍只花小幂。由[第 563 轮](563-two-divisors.md)式 (1) 取二十次完整矩，写 $`n=20/j`$，得到

```math
 V_j\ll_\circ L^{-2}+V'_j,\qquad
 \left\langle\sum_{h,a}(V'_j)^n\right\rangle
 \ll_\circ S^{2-n}(Q/T^{10}+L^{-2}).
```

这里 $`V'_j`$ 是非零差的无权上界。因 $`D_1^{2-n}\ll S^{2-n}`$，可以合计全部段。

## 在实际边上合计

置 $`\mathcal M(F)=E^{-1}\langle\sum_{h,a}d_q(h,a)F\rangle`$，取[第 559 轮](559-short-normal.md)的延拓数。记 $`v=x+2p-d-2\kappa`$，

```math
 r=d/2+v-(d+2\ell)/3+0.05,\qquad
 \frac JE(Q/T^{10}+L^{-2})\ll B^{-10r}.
```

最后一式只须比较 $`10r`$ 与
$`\min(2d+2\kappa-2\tau-x,5d/2+\kappa-\tau-x)+\min(10\tau-x,2\ell)`$。
[第 513 轮](513-shift-range.md)的参数及缩短条件给出严格小于，也有 $`r<9.3`$。对 $`d_q^2,d_q,(V'_j)^n`$ 用 $`1/n,1-2/n,1/n`$ 次幂，得到

```math
 \mathcal M(V_2)\ll_\circ B^{-\min(2\ell,r+4\beta/5)},\qquad
 \mathcal M(V_4)\ll_\circ B^{-\min(2\ell,2r+3\beta/5)} .
```

两项指数中的两个最小值相加再减 $`\beta`$，结果至少为 $`3r`$。逐种展开，只需要 $`\beta\le12`$、$`2\ell\ge r+4.8`$、$`2\ell\ge2r+2.4`$、$`4\ell\ge3r+12`$ 及 $`\beta\ge0`$。因 $`\mathcal M(1)\ll_\circ1`$，赫尔德给出

```math
 \mathcal M\big((S V_2 V_4)^{1/3}\big)\ll_\circ B^{-r}.
```

这一步计入了一个或两个平均都来自零差的情形。若漏掉补入的零差，无法从三角权推出此处的结论。

## 四次迹

合计 (1) 与大公因子估计，可以取非负 $`R_{h,a}`$ 满足

```math
 \mathbb E_\xi\|Z_+\|_8^2\ll_\circ L^2 P_h^{1/6} R_{h,a},\qquad
 \mathcal M(R_{h,a}^2)\ll_\circ B^{-r}.
```

例如取各小段 $`(S V_2 V_4)^{1/6}`$ 之和加 $`B^{-5}`$，大段的对数损失计入小幂。用上轮 $`x_h`$。两端都投影后，新的块 $`M^+_{hh'}`$ 满足
$`\|M^+_{hh'}\|_4^2\ll_\circ x_h x_{h'} b_{hh'}`$，其中

```math
 b_{hh'}=K^2T^2 L^4 X_0 R_{h,a}R_{h',b_1},\qquad
 \left\langle D\right\rangle
 =\left\langle\sum_{h,h'} b_{hh'}\right\rangle
 \ll_\circ K^2 W_0 L^4 X_0 B^{-r}.
```

这是两端 Schatten 八范数的乘积估计，边计数用两倍乘积界。每段单独取上轮加法权，按行绝对值分块，得[第 575 轮](575-block-cycles.md)的 $`F_2`$ 满足

```math
 \left(\frac{\langle F_2^{1/4}\rangle}U\right)^4
 \ll_\circ H\left(\frac{\langle D\rangle}{HU^2}\right)^2
 \ll_\circ B^{d+2(v-(d+2\ell)/3-r)}=B^{-0.1}.
```

故这一段只须对某个统一的 $`\eta>0`$ 证明 $`\langle\max(0,Z_4)^{1/4}\rangle\ll_\circ U B^{-\eta}`$，其中 $`Z_4`$ 用本轮高段矩阵调权后取四个行绝对值互异的循环。这里投影可随本原列坐标变化，但原行权仍须共用。尚未获得四行间的抵消。下一步考察两个端点的第二列短差是否能同时取得极值。

[SparseCycB.lean](../lean/SparseCycB.lean) 的 `B33.bspcycle_interp`、`B33.bspcycle_sparse`、`B33.bspcycle_weight`、`B33.bspcycle_fejer`、`B33.bspcycle_budget` 核验三次插值、稀疏矩阵的尺度与四项乘积比较、零频率合并及参数余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SparseCycB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
