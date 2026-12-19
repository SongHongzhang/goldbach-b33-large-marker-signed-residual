# 两行的共同素因子与交叉因子

**第 642 轮，2026-12-19。** 沿用[第 640 轮](640-row-lift.md)的有限列权，保留原单位条件。固定 $`q,k,k'`$，$`k\ne k'`$，写 $`a=A(k'-k),\, D=Cgkk',\, z_h=h s_h`$。同频率、[第 637 轮](637-pair-collision.md)的标记和 $`h\mid a`$ 已先移出，令

```math
 F_h=(a-Dz_h)/q,\qquad e=(a,D).
```

两个整数 $`z_h,F_h`$ 均非零，$`(z_h,q)=1`$ 且 $`(F_h,D)=e`$。所有高度均为 $`B`$ 的固定次幂以内。以下两步可以连续进行。

## 本原一次式的计数

若 $`(\alpha,\beta)=1`$，则 $`\alpha t+\beta\equiv0\bmod d`$ 有解时，$`\alpha`$ 必与 $`d`$ 互素，故只余一个类。两个这样的一次式在 $`t`$ 处的非零绝对值的最小公倍数若被 $`d`$ 整除，把 $`d`$ 的每个完整素数幂分给能承担它的一式。分法至多约数级，每种由中国剩余定理至多给一个类。因此在长度 $`M`$ 的区间中至多有 $`O_\circ(1+M/d)`$ 个参数。这里及下文所计的除数也只有多项式高度。

## 平方之前

逐 $`q,k,k'`$ 任取非零整数 $`N`$，高度为 $`B`$ 的固定次幂以内。记 $`P_N(m)`$ 为正整数 $`m`$ 中所有素因子都整除 $`N`$ 的最大因子。可移出满足

```math
 P_N\big(\mathrm{lcm}(|z_h|,|F_h|/e)\big)\ge B^{7.8}
```

的行。此处计全部重数。确实，若 $`z_0`$ 是 $`a/D`$ 模 $`q`$ 的中心代表，写 $`z_h=z_0+qt`$，则 $`|t|\ll_\circ H`$，每个参数只有约数级个行原像。两式 $`z_h,F_h/e`$ 在 $`t`$ 中均本原，第二式的斜率为 $`-D/e`$。

对任意固定 $`C_0`$，不超过 $`B^{C_0}`$ 且全部素因子整除 $`N`$ 的正整数只有任意小幂个。对固定 $`\epsilon>0`$，个数至多
$`B^{C_0\epsilon}\prod_{r\mid N,\ r\ {\rm prime}}(1-r^{-\epsilon})^{-1}`$。因素数个数至多 $`O(\log B)`$，第 $`i`$ 个素数至少为 $`i+1`$，乘积的对数为 $`o(\log B)`$。再令 $`\epsilon`$ 任意小即可。逐个枚举上述大因子，行数至多 $`O_\circ(H B^{-7.8})`$。

用第 640 轮的小分母计数，再按第 637 轮式 (2) 用赫尔德，代价至多 $`O_\circ(\Psi L^{-1}B^{-3\cdot7.8/4})`$，比 $`B^{-p}`$ 省 $`B^{0.087}`$。可取 $`N=aD`$。

## 平方之后

现固定小分母 $`u`$。只有 $`u\mid F_h`$ 时才有贡献。令

```math
 \delta=(a,qu),\quad
 E_h=\mathrm{lcm}\left(\frac{|z_h|}{\delta},\frac{|F_h|}{ue}\right).
```

因为 $`(D,qu)=1`$，有 $`(z_h,qu)=\delta`$ 和 $`(F_h/u,D)=e`$。若 $`z_h-z_l=qu b_0`$，则第二行的两个有符号标签为

```math
 z_l/\delta=z_h/\delta-(qu/\delta)b_0,\qquad
 F_l/(ue)=F_h/(ue)+(D/e)b_0 .
```

二者在 $`b_0`$ 中本原。这里必须去掉共用的 $`u`$。固定第一行，按 $`E_h`$ 的约数枚举 $`d\ge B^{9.12}`$，要求 $`d\mid E_l`$。上面的计数和每个进位的约数界给出双向次数至多

```math
 O_\circ\left(1+\frac H{LB^{9.12}}\right).
```

反向只须交换两行。由[第 641 轮](641-column-trace.md)末节可同时移出全部 $`(E_h,E_l)\ge B^{9.12}`$ 的行对，在行平均的平方中比 $`B^{-2p}`$ 省 $`B^{0.084}`$。这也控制一行的第一标签与另一行第二标签之间的交叉因子。与已指定进位可取并集。小公因子的带符号和仍待估计。下一步另从列矩阵的谱检查完整四次迹。

[RowGraphB.lean](../lean/RowGraphB.lean) 的 `B33.browgraph_linear`、`B33.browgraph_shift`、`B33.browgraph_cost`、`B33.browgraph_window` 核验本原一次式根的唯一性、两行进位、代价缩放及全窗余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RowGraphB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
