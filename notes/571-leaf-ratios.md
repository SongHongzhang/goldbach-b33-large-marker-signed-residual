# 两步路径中叶端行的平方比

**第 571 轮，2026-12-17。** 在[第 569 轮](569-oriented-path.md)的两步路径中，设两端的有符号行坐标为 $`j,i`$，中间为 $`h`$。本轮按[第 570 轮](570-leaf-cost.md)的度数重新定向。令

```math
 u=23.65+(51-d)/4,\qquad P=B^u .
```

可以移出满足下述条件的全部路径：

```math
 \frac{j^2}{i^2}\equiv\frac ab\pmod q,\qquad
 a\ne0,\quad b>0,\quad (a,b)=1,\quad |a|b\le P^2 . \qquad (1)
```

中心时 $`P^2=B^{47.3}`$。条件只约束乘积，不要求分子、分母分别至多 $`P`$。若两条边的列对为 $`(w,w'),(z,z')`$，则 $`j^2/i^2\equiv wz'/(w'z)`$。因此可以在这个列比值约分后检验 (1)，也可用别的同余代表。下文不需要代表唯一。

## 有理平方

关系 (1) 对称，记第 $`j`$ 行的度数为 $`D_j`$。先看 $`a/b`$ 是有理平方的部分。写其既约正平方根为 $`s/r`$，故 $`sr\le P`$。因 $`HP=o(Q)`$，$`jr\equiv\pm is\pmod q`$ 提升为整数等式。于是 $`|j|=sm, |i|=rm`$，其中 $`m>0`$。

给定 $`j`$，先选其约数 $`s`$。可取的 $`r`$ 至多 $`O_\circ(\min(P/s,H/m))\ll_\circ (PH/|j|)^{1/2}`$。所以此支的度数 $`D_j^{(0)}`$ 满足

```math
 \sum_j (D_j^{(0)})^{3/2}
 \ll_\circ (PH)^{3/4}\sum_{1\le j\ll_\circ H}j^{-3/4}
 \ll_\circ H P^{3/4}.
```

## 其余代表的两个矩

对非平方的 $`a/b`$，按所有代表计数，记第 $`j`$ 行的这个上界为 $`N_j`$。非零差 $`bj^2-ai^2`$ 限制素数，代表数至多 $`O_\circ(P^2)`$，故

```math
 \left\langle\sum_j N_j\right\rangle\ll_\circ H^2P^2/Q .
```

平方展开时令另一代表为 $`c/e`$，对应另一行 $`i'`$。若两个非平方代表之商是有理平方，则 $`|abce|`$ 为完全平方数，不超过 $`P^4`$。先选平方数再用约数界分解，至多 $`O_\circ(P^2)`$ 组。每组先定 $`j,i`$，非零差限制 $`q`$，模关系对 $`i'`$ 至多给两个根。此支贡献至多 $`O_\circ(H^2P^2/Q)`$。不要求 $`i,i'`$ 之间的模关系能提升。

其余情形中 $`1,b/a,e/c`$ 属于三个不同的有理平方类。固定两个代表，应用[第 559 轮](559-short-normal.md)中固定三列后的短法向量计数。其输入只有两个固定比值

```math
 (i/j)^2\equiv b/a,\qquad (i'/j)^2\equiv e/c\pmod q.
```

分子分母绝对值均不超过 $`P^2=o(Q)`$。三行的本原直线按高度 $`V`$ 分段，选长度 $`O(\sqrt V)`$ 的整数法向量。两个比值不必有共同分子，四个共轭因子的乘积仍非零，清分母后只限制约数级个素数。法向量长度约 $`N`$ 时，投影行列式间距仍为 $`\gg qN`$。因此每组代表平均至多付

```math
 O_\circ(H^{3/2}/Q+H^3/Q^2)=O_\circ(H^{3/2}/Q).
```

乘上 $`O_\circ(P^4)`$ 组，连同前一支得到

```math
 \left\langle\sum_j N_j^2\right\rangle
 \ll_\circ (H^2P^2+H^{3/2}P^4)/Q .
```

## 代入定向权

以一次和及二次和作柯西，并加上有理平方分支，

```math
 \frac1H\left\langle\sum_j D_j^{3/2}\right\rangle
 \ll_\circ P^{3/4}+HP^2/Q+H^{3/4}P^3/Q .
```

在[第 513 轮](513-shift-range.md)参数及 $`6a+4c+\gamma<5.1`$ 下，右侧三项指数分别小于 $`19,15,24.21`$，这里 $`a`$ 恢复缩短参数的含义。又 $`d+u<x-8`$，故前面的提升成立。取 $`s_j=1+D_j/B^{16.2}`$ 后，第 570 轮式 (1) 成立。按该轮定向，关系内任意子集都可以逐项取模移出。重复叶端行已包含在 (1) 中，中间频率重复依旧按第 569 轮处理。

下一步把两条边的四个列坐标先固定，再检查与素数无关的关系最多可以选多少组。余下路径的带符号和仍未证明。

[LeafRatioB.lean](../lean/LeafRatioB.lean) 的 `B33.bleafratio_cross`、`B33.bleafratio_square`、`B33.bleafratio_count`、`B33.bleafratio_mix`、`B33.bleafratio_budget` 核验列比值交叉乘积的代数式、同平方类的乘积、有理平方支的计数比较、两个矩的合并及参数范围。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/LeafRatioB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
