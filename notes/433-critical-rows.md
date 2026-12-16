# 小模数的临界秩与真实乘积权

**第 433 轮，2026-12-17。** [上轮式 (3)](432-shared-projection.md)对秩 $d$ 的共同左投影给出 $\sqrt{Td/(Qj^3)}$ 乘次幂小损失的界。本轮说明，若只对大素数列使用逐点上界、两列内积界及临界的逐列配对估计，这一界在

```math
 d=\lfloor Qj^3/T\rfloor\asymp B^6
```

处可以达到，至多差对数。以下模型用真实的素数、移位、小模数核和带筛选的三因子权。没有保留大素数核的周期和变换，结论只限制上述估计方法。

## 在每个单位类内保留足够多的乘积

取 $X=Y=B^{40}$， $N=B^{32}$， $T=XYN$， $Q=B^{85}$， $J=B^{11}/2$。令 $w=1$， $b=n$，取与 $n$ 互素的素数 $j\in(J,2J]$ 和 $q\in(Q,2Q]$。对任意固定的允许正 $\varepsilon$，充分大时这些参数满足[第 303 轮](303-rational-residue.md)的窗口。取两条长边用相同的非负固定光滑窗，三窗各在内部一段固定比例区间上为一。沿用 $c_t$，并要求 $t$ 无 $[B^{22},B^{26}]$ 内的约数。

对正比例的这些 $j$，每个单位类 $a$ 同时满足

```math
 \frac{T}{j\log^3 B}\ll S_a=\sum_{t\equiv a\bmod j} |c_t|^2
 \ll \frac Tj B^{o(1)}. \qquad (1)
```

上界由约数界得。下界只用三窗内部的素数三元组，它们的每个素因子都大于 $B^{26}$。设长边内段素数有 $M\asymp X/\log B$ 个，模 $j$ 各类计数为 $M_a$。这里及下文用[第 9 轮](009-balanced-cutoff.md)的固定比例素数计数。由加法正交及[第 428 轮](428-joint-sieve.md)的不交小区间采样，

```math
 \sum_{j} j\sum_{a\bmod j}|M_a-M/j|^2
 \ll (X+4J^2)M .
```

这是在所有 $h/j$、 $1\le h < j$ 上采样内段素数的指数和。故正比例的 $j$ 使单位类关于 $M/(j-1)$ 的平方偏差和为 $O(X^2/J^2)$，改取单位类均值只会减小偏差。对每个单位 $u$，由 $a\mapsto u/a$ 是置换及柯西，

```math
 \sum_{a\bmod j}^*M_a M_{u/a}
 =\frac{M^2}{j-1}+O(X^2/J^2)\gg \frac{X^2}{j\log^2 B}.
```

再逐个取短边素数 $\ell$ 并令 $u=a/\ell$，得到 (1)。一个乘积有多种内段表示时， $|c_t|^2$ 至少为这些表示的个数。

## 只取连续的 d 个类

固定上述任一好 $j$，取单位 $e\bmod j$，令

```math
 C_e(t)=\overline{c_t K_j^*(bt/e^3)},\qquad
 R=\{t:t\bmod j\in[1,d]\},\qquad
 z_e=\frac{{\bf1}_R C_e}{\Vert {\bf1}_R C_e\Vert_2}.
```

由[第 299 轮](299-merged-weights.md)的素模二阶均值与非零加性频率界，统一地有

```math
 \sum_{a=1}^d|K_j(ba/e^3)|^2=d+O(d/j+\sqrt j\log j)\sim d .
```

确实，区间指标的未归一化变换在频率 $0 < |h|\le j/2$ 处至多 $O(j/|h|)$，而 $d\gg B^6$。结合 (1) 可知

```math
 \sqrt{\frac{Td}{j\log^3 B}}\ll\Vert{\bf1}_R C_e\Vert_2
 \ll B^{o(1)}\sqrt{\frac{Td}j}. \qquad (2)
```

所有 $`z_e`$ 都在同一个至多 $`d`$ 维的空间中，由 $`\overline{c_t}{\bf1}_{t\equiv a\bmod j}`$ 张成， $`1\le a\le d`$。即使用完整二次矩给出的 $`|K_j|\le\sqrt j`$，仍有 $`\Vert z_e\Vert_\infty\ll B^{o(1)}j/\sqrt{Td}=o(Q^{-1/2})`$。

## 替换大素数列

在全部乘积支集外另留长度 $\asymp T$ 的一段，上轮的固定窗 $W$ 可在此也取一。该段上取不同的归一化傅里叶向量 $y_q$，延零到别处。令 $L=T/Q$，取模型列

```math
 \widetilde\Phi_q=z_{q\bmod j}+\sqrt{L-1}\,y_q .
```

每项为 $O(Q^{-1/2})$，列的平方长度为 $L$，不同列间的内积模至多为一。故上轮用到的各项矩阵界均成立。即使把 $C_e$ 换成同一盒中任意许可光滑测试 $C'_e$，也有

```math
 \sqrt Q\,|{C'_e}^*\widetilde\Phi_q|
 \le\sqrt Q\,\Vert{\bf1}_R C'_e\Vert_2
 \ll B^{o(1)}Qj,\qquad e=q\bmod j ,
```

因为 (2) 上界对这些测试都成立。取原测试及 $\gamma_q=1$ 时，各项均为正，且

```math
 \frac{\sqrt Q}{Q^2j}\sum_q C_{q\bmod j}^*\widetilde\Phi_q
 \gg (\log B)^{-5/2}.
```

这里 $\sqrt{QTd/j}\asymp Qj$。把各列投到 $z_e$ 的公共空间，配对完全不变。因好素数 $j$ 占正比例，合计时也无法得到任意对数次幂的节省。模型没有给出原算术和的下界。下一步利用实际列在大素数处的加性变换，检查能否排除这类投影。

[CriticalRows.lean](../lean/CriticalRows.lean) 的 `B33.bcla_uniform`、`B33.bcla_cross`、`B33.bcla_gram`、`B33.bcla_balance`、`B33.bcla_range` 核验均匀项分离、偏差的柯西界、对角补偿、临界平衡和指数关系。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/CriticalRows.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
