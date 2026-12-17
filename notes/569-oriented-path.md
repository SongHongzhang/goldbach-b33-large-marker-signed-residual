# 把能量较高的行放在两步路径的中间

**第 569 轮，2026-12-17。** 对[第 517 轮](517-integer-row.md)的局部平方，给出一条覆盖全部列对数的充分条件。只需估计带符号的两步路径，三个行坐标的绝对值两两不同，在中间行上使用的两个第二列频率的绝对值也不同。**这个带符号估计仍待证明。**

[上轮](568-scalar-bands.md)在两端都固定了原行权，再取四次迹。这次只在每条边的一端收缩原行权，另一端保留向量。这样会在路径中多保留叶端的权，但不必分谱，也不必先处理列对数较大的部分。

## 定向与权

沿用[第 554 轮](554-shared-row.md)的 $`M,N_1=HL^2,U`$。先移出整数等式。把原行权写成 $`L c_h`$，故 $`\|c_h\|\ll_\circ1`$。取[第 564 轮](564-spectral-cut.md)的第一列归一矩阵 $`X_{h,\xi}`$，记

```math
 \Phi_h=L^{-4}\mathbb E_\xi\|(X_{h,\xi}^*X_{h,\xi})_o\|_{\rm HS}^2,
 \quad X_0=(HL^2)^{-1/3},\qquad p_h=1+\Phi_h/X_0.
```

下标 $`o`$ 表示置零对角。$`\Phi_h`$ 依赖素数和第一列权。由[第 563 轮](563-two-divisors.md)的三次平均与赫尔德，

```math
 \left\langle\sum_h\Phi_h^3\right\rangle\ll_\circ L^{-2},
 \qquad
 \left\langle\sum_h p_h\right\rangle\ll_\circ H . \qquad (1)
```

尖括号始终表示除以 $`Q`$ 的素数和。第二式只在平均上使用。

把每对行从 $`\Phi`$ 较高的一端指向另一端，相等时按行的整数顺序决定。对固定出发行 $`h`$，记一条边为 $`e=(j,w,w')`$，其中 $`h\to j`$ 且

```math
 h^2w\equiv j^2w'\pmod q,\qquad h^2w\ne j^2w'.
```

取有符号的完整列对盒。原支集、单位条件与实际局部平均都放在此列对对应的矩阵块 $`M_e`$ 内。定义

```math
 v_{h,e}=p_h^{-1/2}M_e c_j,\qquad
 V_h=\sum_e v_{h,e}.
```

由于原矩阵厄米，原二次型除以 $`L^2`$ 正好是 $`2\Re\sum_h\sqrt{p_h}\,c_h^*V_h`$。在每个素数上取模，再用 (1) 和柯西，总平均至多 $`O_\circ(H^{1/2}\langle\sum_h\|V_h\|^2\rangle^{1/2})`$。目标是小于 $`HU`$ 一个固定幂。

## 单条边为何可以统一估计

固定局部变量时，第一列 Gram 阵的对角至多一，故

```math
 \mathbb E_\xi\|X_{h,\xi}\|_{\rm op}^2\le1+L^2\sqrt{\Phi_h}.
```

在第 564 轮的单列对分解中，两侧只余算子范数为小幂量级的对角乘子。局部变量独立，先按原权平均，再对两端各用柯西。由 $`\Phi_j\le\Phi_h`$，

```math
 \|v_{h,e}\|^2
 \ll_\circ K^2\frac{(1+L^2\sqrt{\Phi_h})(1+L^2\sqrt{\Phi_j})}{1+\Phi_h/X_0}
 \ll_\circ K^2(1+L^4 X_0)=:B_0 . \qquad (2)
```

这里的 $`K`$ 来自两份第一列矩阵的归一化。定向在取平方之前完成。若任意选出发行，(2) 的分母未必能控制另一端。

## 两种重复

一条路径由同一 $`h`$ 发出的两条边 $`e=(j,w,w'), f=(i,z,z')`$ 构成。令 $`W_0=H^2K^2/Q`$，$`J=1+K/\sqrt H`$。

- 若 $`|i|=|j|`$，固定 $`h,j`$ 后至多有常数乘 $`C_q(h,j)^2`$ 个选择，因为 $`j`$ 换号不改变完整列对数。由第 554 轮的列对数二矩，路径数的平均至多 $`O_\circ(W_0)`$。
- 若 $`|w|=|z|`$，固定 $`h,w`$ 后至多有常数乘 $`d_q(h,w)^2`$ 个选择，同时改变两列的符号保持非零进位。按[第 559 轮](559-short-normal.md)取列长 $`K`$，路径数的平均至多 $`O_\circ(W_0 J)`$。

对任一重复项取内积的模，用 (2)。两类交集可以多计。设 $`v=x+2p-d-2\kappa`$，则

```math
 \frac{B_0 W_0}{H U^2}=B^v(L^{-4}+X_0)
 \ll B^{-16.29},\qquad
 \frac{B_0 W_0 J}{H U^2}\ll B^{-1.78}.
```

这里使用[第 513 轮](513-shift-range.md)参数及 $`6a+4c+\gamma<5.1`$。中心这两个指数分别是 $`-49/3`$ 与 $`-11/6`$。相邻行的绝对值相同会迫使两列相同，因 $`2K<q`$，故已经排除。

## 剩下的充分条件

综上，对所有允许权，只须对某个固定 $`\eta>0`$ 证明

```math
 \boxed{\left\langle\sum_h
 \sum_{\substack{e,f:\ |j|\ne|i|\\ |w|\ne|z|}}
 \Re\langle v_{h,e},v_{h,f}\rangle\right\rangle
 \ll_\circ H U^2 B^{-\eta}.} \qquad (3)
```

中心的 $`HU^2=B^{213}`$。只求实部上界，允许素数间抵消。每个素数内所有边共用原权和公共单位。中间行上的小模数对在内积中相同，两个叶端仍用各自原权。这个条件与逐边自由选择向量的估计有区别。

还可在 (3) 中移出逐 $`q,h`$ 指定的关系，每条边在两侧各至多配 $`B^{16.2}`$ 条边。用两倍乘积界和 $`\langle\sum_{h,j} C_q(h,j)\rangle\ll_\circ W_0`$ 即可。若先在原二次型中限 $`C_q\asymp T`$，则边数至多 $`O_\circ(W_0/T)`$，次数可升至 $`T B^{16.2}`$。同一段也可用第 554 轮式 (2) 的证明，对单列对平方和只付 $`T`$，因为每对行有 $`O(T)`$ 条边，权 $`p_h^{-1}`$ 至多一。此时

```math
 \frac{\langle\sum_{h,e}\|v_{h,e}\|^2\rangle}{H U^2}
 \ll_\circ\frac{T H^2L^4 K}{H U^2}
 = \frac{T Q^2 B^{2p}}{H K^5}< T B^{-26.99+o(1)} .
```

后一估计也允许次数 $`B^{26.9}/T`$。分段时先在原和上用三角不等式，再对每段另查 (3)。下一步检验整批中间频率所允许的关系矩阵。

[PathWingB.lean](../lean/PathWingB.lean) 的 `B33.bpathwing_deg`、`B33.bpathwing_cs`、`B33.bpathwing_low`、`B33.bpathwing_budget`、`B33.bpathwing_orient`、`B33.bpathwing_all` 核验度数计重、两种归一化、定向后的标量权比较、低段与全段的参数余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/PathWingB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
