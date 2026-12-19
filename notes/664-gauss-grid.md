# 两个对边商固定后出现的四对四超几何和

**第 664 轮，2026-12-19。** 在[第 663 轮](663-phase-loop.md)两个对边商各自避开区间后，还能逐素数指定一批**有序商对**同时移出。允许的个数为

```math
 O_\circ(Q K\sqrt R\,B^{-27}).
```

短版可取 $`\lfloor B^{108.79}\rfloor`$，长版可取 $`\lfloor B^{110.92}\rfloor`$。商对所在的空间有 $`(q-1)^2`$ 个位置。这批位置无需由单独的两个区间给出。

## 剩下一个自由特征

沿用上轮的 $`G,W,L,D_q`$。固定 $`\xi=Y/Z,\ \zeta=X/U`$，再给定第一行积 $`A=XY`$。第二行积 $`B'=A/(\xi\zeta)`$，列积为 $`A/\xi,\xi B'`$，总积 $`\Delta=AB'`$。自由特征为 $`Y`$。为使用完整和，将四个核上原先扣去的主特征加回，代价由上轮的绝对估计覆盖。设

```math
 M_\xi(A,B')=\sum_Y G(A/Y)G(Y)G(Y/\xi)G(\xi B'/Y).
```

在四个盒系数的乘积非零时，有

```math
 \boxed{|M_\xi(A,B')|\le4N/\sqrt q.} \qquad (1)
```

展开四个高斯和平方，因 $`\tau(\bar\lambda)^2=\overline{\tau(\lambda)^2}`$，被加项等于

```math
 q^{-4}\tau(\bar A Y)^2\tau(\overline{\xi B'}Y)^2
 \overline{\tau(Y)^2\tau(\bar\xi Y)^2}.
```

设两列参数为

```math
 \mathcal X=(\bar A,\bar A,\overline{\xi B'},\overline{\xi B'}),\qquad
 \mathcal Y=(1,1,\bar\xi,\bar\xi).
```

对 $`Y`$ 完整正交，等价于将两组各四个非零元的乘积限为相同，再乘 $`N`$。第一组用 $`\mathcal X`$，第二组用 $`\overline{\mathcal Y}`$，指数为第一组的和减第二组的和。若两列有交，则 $`A=1,A=\xi,\xi B'=1,B'=1`$ 至少一项成立。这正是一个行积或列积为主特征的情形，被 $`W(1)=0`$ 排除。

用 Katz 定理 8.4.2，按 [Fouvry、Kowalski、Michel 第 3.4 节](https://arxiv.org/pdf/1405.2293#page=19)的归一化及 [Xi 引理 2.2](https://arxiv.org/pdf/1809.04286#page=4)。两列长度都为四，列内重复允许，跨列不交。归一化超几何和为上面的受限和乘 $`-q^{-7/2}`$。它在参数一的模长至多四。这里用秩四、权零的中间延拓在该点的迹界，茎维数至多四，权至多零。两列等长时不能假设层在一处光滑。乘回 $`Nq^{-4}q^{7/2}`$ 即得 (1)。这一步只用于纸面推导。

## 合计同一商对上的全部伸缩

写 $`P(A)=W(A)W(B')W(A/\xi)W(\xi B')`$。因四个自变量都是 $`A`$ 的排列，用赫尔德及[第 662 轮](662-two-box-truncation.md)的定义，

```math
 \sum_A |P(A)|^2\le\sum_\lambda |W(\lambda)|^8\le D_q q K^4.
```

另一方面 $`L(\Delta)`$ 是行权 $`(\Phi-1)/R`$ 在 $`\alpha^2/h^2`$ 上的乘法变换。该映射每值至多两个原像，且 $`\Delta=A^2/(\xi\zeta)`$ 每值也至多两次。由 $`0\le\Phi\le R,\ \sum_h\Phi(h)=q`$ 得

```math
 \sum_A |L(\Delta)|^2\ll q \sum_{h\ne0}|(\Phi(h)-1)/R|^2\ll q^2/R .
```

于是上轮式 (1) 中单个商对在素数平均之前的绝对代价为

```math
 \frac{q^2}{D_qN^4}\sum_A |L(AB')P(A)M_\xi(A,B')|
 \ll \frac{K^2}{\sqrt{D_qR}} .
```

此处可以保留任意 $`A`$ 子集，甚至只在其中某些 $`A`$ 上移出。若 $`Y`$ 还受限制，(1) 不能直接套用。按开头个数相加，因 $`D_q\ge1`$，合计至多 $`O_\circ(QK^3B^{-27})`$。

## 剩余目标

按上轮取两商都在禁区外，再去掉上述有序商对。记余集为 $`\mathcal R_q`$。由上轮和本轮，以下单侧上界足以得到第 662 轮的局部结论，

```math
 \mathbb E_q\Re\left[
 \frac{q^2}{D_qN^4}\sum_{(\xi,\zeta)\in\mathcal R_q}
 \ \sum_{A:\,(AB')^2\ne1} L(AB')P(A)M_\xi(A,B')
 \right]\ll_\circ QK^3 B^{-27}. \qquad (2)
```

上界仍未证明。把单商对的估计用于全部位置，短版中心多出 $`B^{58.5}`$。下一步保留 $`M_\xi`$ 的矩阵结构，检验在共同伸缩上作乘法变换时，能否用相位而非逐项模长估算。

[GaussGridB.lean](../lean/GaussGridB.lean) 的 `B33.bgaussgrid_repack`、`B33.bgaussgrid_disjoint`、`B33.bgaussgrid_scale`、`B33.bgaussgrid_cost`、`B33.bgaussgrid_window` 核验行列积与商换元、跨列不交、正规化常数、单商对代价及全窗指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/GaussGridB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
