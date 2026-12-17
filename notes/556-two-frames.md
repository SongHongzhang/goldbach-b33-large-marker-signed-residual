# 同时使用两侧小分子的平方和

**第 556 轮，2026-12-17。** 在[第 554 轮](554-shared-row.md)全段的二矩中，先固定两行和两个分母，把所有小分子都留到第一列求和之后。沿用该轮记号，$`r_0=HK/Q`$。有

```math
 \boxed{\frac1Q\sum_q D_q\ll_\circ D_8,\qquad
 D_8=\frac{H^2 K^4 L^4}{Q}\left(\frac1L+\frac1{r_0}\right).} \qquad (1)
```

中心从 $`B^{221}`$ 降至 $`O_\circ(B^{215})`$。这里不要求先去除短方向。

## 两个矩阵

如第 554 轮，先展开两份实际局部平均并用凸性。固定局部变量和 $`q,h,h',u,i`$，第二列因子在 $`k`$ 和外取模。第一列为

```math
 Z_{vj}=\sum_k c_k\overline{X_{kv}}Y_{kj},\qquad
 X_{kv}={\bf1}_{(k,gu)=1}e_{qu}(-bv/(ghk)).
```

$`Y`$ 把 $`h,u,v`$ 换为 $`h',i,j`$。非单位处直接置零。$`c_k`$ 含第一列分离权与局部因子，独立于两份小分子。只在 $`(h,u)=(h',i)=1`$ 时使用。小分子的互素及支集限制在取模平方后放宽到完整区间，不改变 $`k`$ 权。于是

```math
 \sum_{v,j}|Z_{vj}|^2
 \ll_\circ \|XX^*\|_{\rm HS}\|YY^*\|_{\rm HS}
 \le \tfrac12(\|X^*X\|_{\rm HS}^2+\|Y^*Y\|_{\rm HS}^2)
```

（第一步允许任意小幂损失）。这里 $`\|\cdot\|_{\rm HS}`$ 是元素平方和开根。第一步展开两份 $`k`$ 后对矩阵元素用柯西，第二步用迹的循环性。列对可以先按个数平方计费，因为第一列的和不含 $`w,w'`$。

用[第 529 轮](529-row-rectangle.md)的无权短和 $`T_{qu}`$，令

```math
 \Delta_q(h)=\frac1L+\delta_q(h),\qquad
 \delta_q(h)=\frac1{L^2}\sum_u\sum_{0<|a|\ll L}
 \frac{|T_{qu}(-ba/(gh))|^2}{K^2}.
```

这里短和取模平方，与第 529 轮的定义不同。分母 $`u`$ 要求 $`(u,gh)=1`$。小分子相等给 $`O_\circ(LK^2)`$，每个非零差至多有 $`O(L)`$ 对。故 $`\sum_u\|X^*X\|_{\rm HS}^2\ll_\circ K^2L^3\Delta_q(h)`$。对称合计并恢复局部平均，得

```math
 D_q\ll_\circ K^2L^4 \sum_h A_q(h)\Delta_q(h),
 \qquad A_q(h)=\sum_{h'} C_q(h,h')^2 .
```

## 保留短差的重数

写 $`W=H^2K^2/Q`$。第 518 轮已给 $`Q^{-1}\sum_{q,h}A_q(h)\ll_\circ W`$。又逐 $`q,h`$ 有 $`A_q(h)\ll_\circ K^2`$。确实，展开平方的两对列比值在整数上相同，只有约数级乘 $`K^2`$ 种。每一组最多给两种模 $`q`$ 的 $`h'`$，且 $`2H < q`$。

固定 $`u`$，令 $`(|a|,|h|)\asymp S`$。计入 $`Q^{-1}`$ 后，此段上 $`A_q(h)`$ 的总质量至多 $`O_\circ(WL/S)`$，因为对固定 $`h`$，每个这样的约数只允许 $`O(L/S)`$ 个差。另一方面，固定 $`q`$，该段每个模 $`qu`$ 的频率有 $`O(S)`$ 个原像。相等先在模 $`q`$ 下给出 $`a/h=\tilde a/\tilde h`$，因 $`HL=o(Q)`$ 可提升为有理等式，约分后只剩符号与公因子。

因此该段 $`A_q(h)|T_{qu}|^4/K^4`$ 的总量至多

```math
 O_\circ\left(K^2 S\frac{QL K^2}{K^4}\right).
```

这里用第 529 轮对素数平均的完整四次矩，公共单位逐素数固定。两界相乘开根，得到 $`O_\circ(HKL)`$，其中 $`S`$ 恰好约去。对分母合计后再除以 $`L^2`$，得

```math
 \frac1Q\sum_{q,h} A_q(h)\delta_q(h)
 \ll_\circ HK=W/r_0 .
```

加回小分子相等的 $`W/L`$ 即证 (1)。若先在 $`a`$ 上直接用凸性，就不能得到这个频率重数的节省。

## 八次循环

[上轮](555-separated-loops.md)的切段证明改用八次迹。长度 $`a`$ 的一段用 $`1/p=(a-2)/4`$，以 $`\|Y\|_6=1`$ 归一，迹比较中的共轭指数改为 $`3,3/2`$。此处 $`Y`$ 恢复第 554 轮的调权矩阵。重复项至多常数乘 $`(D_q/N_1)\,\mathrm{tr}\,Y^6`$，故

```math
 \|Y\|_{\rm op}\ll_\circ\max(0,Z_8(q))^{1/8}
 +D_q^{1/2}N_1^{-3/8},
 \qquad \frac{D_8^4}{N_1^3 U^8}\ll B^{-6}.
```

$`Z_8`$ 仍只要求行权下标两两不同。于是平均后第二项比 $`U`$ 小至少 $`B^{3/4}`$ 倍，允许任意小幂损失。若要改用六次，中心的同一预算指数为 $`3\cdot215-2\cdot73-6\cdot81=13`$，仍然超出。下一步检验能否利用 $`\delta_q(h)`$ 较大的行数很少，单独处理这些行。

[TwoRowFrameB.lean](../lean/TwoRowFrameB.lean) 的 `B33.bdualrow_am`、`B33.bdualrow_balance`、`B33.bdualrow_reduce`、`B33.bdualrow_mom`、`B33.bdualrow_budget` 核验两侧平方和比较、约分前后的计费、归一化和八次预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/TwoRowFrameB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
