# 对称加权后只看没有重复行的路径

**第 574 轮，2026-12-17。** [上轮](573-joined-rows.md)用元素平方和卸去叶端权，重复中间行的估计受列对数限制。改在两端对称加权，控制每个整行的算子范数。这样覆盖全部列对数，且在任意固定长度的路径中都能移出行绝对值的重复。余下路径的算子范数仍待估计。

## 给整行加权

从[第 554 轮](554-shared-row.md)的厄米矩阵 $`M`$ 出发，只移出整数等式。沿用[第 569 轮](569-oriented-path.md)的 $`X_0,\Phi_h,B_0,W_0,U`$，置 $`x_h=(1+\Phi_h/X_0)^{1/2}`$。不定向。单个列对矩阵记为 $`M_e`$。由该轮式 (2) 的分母加入前的推导和[第 570 轮](570-leaf-cost.md)的六次平均，

```math
 \|M_e\|_{\rm op}^2\ll_\circ B_0 x_h x_j,\qquad
 \left\langle\sum_h x_h^6\right\rangle\ll_\circ H .
```

第一式用两个第一列矩阵的算子范数，在固定局部变量后估计，再平均。没有固定叶端向量。尖括号是除以 $`Q`$ 的素数和。

令 $`D_h=\sum_j C_q(h,j)^2`$。第 554 轮给出 $`\langle\sum_h D_h\rangle\ll_\circ W_0=H^2K^2/Q`$。另有逐行界 $`D_h\ll_\circ K^2`$。确实，在本原列对最大绝对值约为 $`A`$ 的一段有 $`O(A^2)`$ 个代表，每个代表给定 $`q,h`$ 后至多接出两个有符号行 $`j`$。反过来每个相邻行只用一个本原比值，倍数至多 $`O_\circ(K/A)`$ 个。按倍比段合计即得。

先看未加权的行。块范数平方和至多 $`O_\circ(B_0\sum_{h,j}C_q(h,j)^2 x_h x_j)`$。用两倍乘积界及对称性，只须估计

```math
 \left\langle\sum_h x_h^2D_h\right\rangle
 \ll_\circ H^{1/3}(KW_0)^{2/3}
 =W_0(Q/H)^{1/3}.
```

这已比 $`HU^2/B_0`$ 小固定幂。两端同时加权还可以把损失的指数减半。置

```math
 R=\frac{W_0}{H}(Q/H)^{1/6},\qquad
 p_h=x_h(1+D_h/R),\qquad
 Y_{hj}=\frac{M_{hj}}{\sqrt{p_h p_j}},\qquad
 m_q=\frac1H\sum_h p_h .
```

用赫尔德和逐行界，有

```math
 \left\langle\sum_h x_hD_h\right\rangle
 \ll_\circ H^{1/6}(K^{2/5}W_0)^{5/6}=HR,\qquad
 \langle m_q\rangle\ll_\circ1.
```

对每行用三角不等式合计列对，得到

```math
 \sum_j\|Y_{hj}\|_{\rm op}^2
 \ll_\circ B_0\frac{D_h}{1+D_h/R}\le B_0R\cdot O_\circ(1).
```

将两种符号放在同一块，以下用正整数 $`a`$ 表示行绝对值，$`P_a`$ 表示相应正交投影。令 $`\sigma^2=\max_a\|P_aY\|_{\rm op}^2`$。水平拼接矩阵的算子范数平方至多各块的算子范数平方和，合并两种符号只多常数。由第 569 轮的余量和[第 513 轮](513-shift-range.md)参数，

```math
 \frac{\sigma^2}{U^2}\ll_\circ \frac{B_0W_0}{HU^2}(Q/H)^{1/6}
 \ll_\circ B^{-9.77}.
 \qquad (1)
```

这里 $`6a+4c+\gamma<5.1`$ 中的 $`a`$ 指缩短参数，$`x-d\le39.11002`$。中心的指数为 $`-32/3`$。每个对角块 $`P_a Y P_a`$ 为零。因为原行权向量为 $`L c_h`$，$`\|c_h\|\ll_\circ1`$，有

```math
 |\gamma^*M\gamma|\ll_\circ HL^2 m_q\|Y\|_{\rm op}.
```

不能将右端的两个依赖素数的量分开取平均。

## 一处重复和多处重复

对固定整数 $`r\ge2`$，定义

```math
 W_r=\sum_{a_0,\ldots,a_r\ {\rm pairwise\ distinct}}
 P_{a_0}Y P_{a_1}Y\cdots Y P_{a_r}.
```

记 $`t=\|Y\|_{\rm op}`$。则

```math
 \boxed{\|Y^r-W_r\|_{\rm op}\ll_r \sigma^2 t^{r-2}.} \qquad (2)
```

先看距离为二的一处重复。令 $`C_a=Y P_a Y`$。它正半定且范数至多 $`\sigma^2`$，故 $`\sum_a C_a^2\preceq\sigma^2\sum_a C_a=\sigma^2Y^2`$。这是四步路径中两个中间行绝对值相等时的比较，保留了完整的行和。

一般情形对重复事件用容斥。每个非空交集挑一个等式 $`a_i=a_j`$，$`i<j`$。相邻时为零。对其余每个等式分别取一组按行绝对值独立的均匀随机正负号，在该等式两处各乘相同行的符号。不同等式使用独立副本，故取期望恰好恢复所有这些限制，即使等式相互蕴含也成立。

固定符号，所有附加因子都是块对角的酉矩阵。所选等式把中间长 $`d_1=j-i`$ 的乘积 $`A`$ 变成 $`\sum_a P_a A P_a`$，端点符号可以放到外面。各块独立作用，故其范数取最大。每块两头各用 $`\|P_aY\|_{\rm op}=\|Y P_a\|_{\rm op}\le\sigma`$，中间因子各用 $`t`$，至多付 $`\sigma^2 t^{d_1-2}`$。其余部分付 $`t^{r-d_1}`$。取期望并合计有限个交集即得 (2)。

## 新的充分条件

厄米性给出 $`\|Y^r\|_{\rm op}=t^r`$。若 $`t`$ 大于只依赖 $`r`$ 的充分大常数乘 $`\sigma`$，(2) 可吸收一半。故只须对任意选定的一个固定长度证明

```math
 \left\langle m_q\|W_r\|_{\rm op}^{1/r}\right\rangle
 \ll_\circ U B^{-\eta},\qquad \eta>0.
```

这条路线没有沿用定向平方中关于四个列频率的删项，也没有证明[第 573 轮](573-joined-rows.md)的元素平方和界。下一步尝试让路径首尾闭合，检查去掉重复时能否保留长段的奇异值分布。

[WalkCapB.lean](../lean/WalkCapB.lean) 的 `B33.bwalkcap_power`、`B33.bwalkcap_six`、`B33.bwalkcap_row`、`B33.bwalkcap_psd`、`B33.bwalkcap_window` 核验六次幂的标量比较、度数插值、归一行上界、二次项吸收和参数余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/WalkCapB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
