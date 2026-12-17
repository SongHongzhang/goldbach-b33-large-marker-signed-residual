# 第二列共用乘积余类时的两步路径

**第 589 轮，2026-12-17。** 在[上轮](588-frequency-signs.md)的六行循环中，还可要求第二列乘积余类 $`\rho=h^2w\bmod q`$ 的每次重复都满足 $`R_q(\rho)>B^{12}`$。这里 $`R_q`$ 按[第 528 轮](528-fibre-tail.md)的完整有符号盒计数。大原像上的重复仍未排除。

## 单个列对的总量

沿用[第 587 轮](587-square-path.md)的整边。先不加筛选，按乘积余类将矩阵写成 $`Y=\sum_\rho Y_\rho`$。给定有符号行 $`h`$ 与 $`\rho`$，第二列频率 $`w`$ 至多一个。用 $`M_e`$ 记未调权的单个列对块，$`e`$ 含两个行坐标与相应列对。按[第 576 轮式 (1)](576-scaled-cycles.md)，有

```math
 X_0=(HL^2)^{-1/3},\quad A=K^2(L^{2/3}+L^4 X_0),\qquad
 \|M_e\|_6^2\ll_\circ y_h y_j A.
```

这里 $`y_h=(1+\Phi_h/X_0)^{1/2}`$ 取该轮的第一列权，$`\langle\sum y_h^6\rangle\ll_\circ H`$。范数下标为 Schatten 指数。令 $`b_e`$ 在剩余列对数 $`C_{hj}\le B^5`$ 时取 $`\|M_e\|_{\rm HS}^2`$，否则取 $`A`$。上式右端可用 $`b_e`$ 代替 $`A`$。置

```math
 D_h=\sum_{e:\,h\to j} b_e,\qquad D=\sum_h D_h,\qquad
 \langle D\rangle\ll_\circ B^5H^2L^4K+B^{-5}A W_0. \qquad (1)
```

小段按[第 554 轮](554-shared-row.md)的端点二矩，先对单个列对块取元素平方和，故列对数只付一次。大段用 $`C_{hj}\le B^{-5}C_{hj}^2`$。这里 $`D_h,D`$ 专指本轮的量。

给第 587 轮的权再加 $`u_h+HD_h/D`$，其中 $`G=(H^{-1}\sum y_h^6)^{1/6}`$，$`u_h=y_h/G`$，零分母项省略。总权仍为 $`O_\circ(H)`$，记新权为 $`p_h`$。原来的块估计和路径上界继续成立。记 $`N_e=M_e/\sqrt{p_hp_j}`$。有

```math
 \|N_e\|_6^2\ll_\circ G^2 A,\qquad
 \sum_{e:\,h\to j}\|N_e\|_6^2
 \ll_\circ G^2 u_h D/H. \qquad (2)
```

第二式用 $`u_j/p_j\le1`$ 及 $`D_h/p_h\le D/H`$。

## 拆开两个端点

令 $`S_2=\sum_{R_q(\rho)\le B^{12}} Y_\rho^2`$。分解 $`S_2=E+F`$。每个平方中的路径按两端的整数 $`h^2w,j^2w'`$ 是否相同分别归入 $`E,F`$。

对固定 $`\rho`$，取 $`Y_\rho^2`$ 在每个相同整数内的主块，其直和为半正定矩阵。每个这样的整数只涉及约数级个行。把二次型写成这些行对应的向量和的模平方，用柯西即得

```math
 0\preceq E\preceq O_\circ(1)\sum_h P_h S_2 P_h ,
```

其中 $`P_h`$ 按有符号行分块。在每个对角行块上，三次范数至多为出边六次范数的平方和。由 (2) 及 $`\sum u_h^3\ll_\circ H`$，

```math
 \|E\|_3\ll_\circ H^{1/3}G^2 D/H.
```

对 $`F`$，记 $`C^*_{hj}`$ 为整个盒中两端乘积模素数相同、整数不同的列对数。不能对两步的端点沿用已筛的整边。由[第 518 轮](518-row-difference.md)，$`\langle\sum (C^*_{hj})^2\rangle\ll_\circ W_0`$。每个列对只决定一个余类，中间行至多有 $`B^{12}`$ 个，故

```math
 f_{hj}=\|P_h F P_j\|_3\ll_\circ G^2 A B^{12} C^*_{hj},\qquad
 \|F\|_3\le(\sum f_{hj}^2)^{1/2}.
```

末式可直接用两次拼接。先对固定行块的水平拼接取三次范数平方，即各块与伴随乘积之和的 $`3/2`$ 次范数，用三角不等式。再对这些行块竖直拼接，证明相同。

## 余量与两类重复的交集

先开根再取素数平均，用 $`\langle G^6\rangle\ll_\circ1`$ 与赫尔德。得到

```math
 \frac{\langle\|S_2\|_3^{1/2}\rangle}{U}
 \ll_\circ
 \left(\frac{H^{1/3}\langle D\rangle}{HU^2}\right)^{1/2}
 +\left(\frac{A B^{12}\sqrt{W_0}}{U^2}\right)^{1/2}
 \ll_\circ B^{-0.85}.
```

记 $`b=x+2p-d-2\kappa+\max(-10\ell/3,-(d+2\ell)/3)`$。前一项平方的两个指数为 $`d/3+2x+2p-d-5\kappa+5`$ 与 $`d/3+b-5`$，均小于 $`-4`$。后一项平方的指数为 $`b+x/2-\kappa+12<-1.7`$。

对第二列需排除的每对位置，用同组符号强制余类相等，并在涉及的位置限制原像大小。按上轮的链和容斥处理交集。若同时有第一列组号等式，先固定第二列符号，对涉及第一列等式的位置用上轮的六次矩。[第 587 轮式 (1)](587-square-path.md)在第二列带任何模长至多一的实余类乘子时仍有同一上界，可统一使用该轮证明中三角不等式后的非负量，因为乘子完全在第一列短和外。其余涉及第二列等式的位置直接用本轮的平方和。各位置用赫尔德，不要求独立。

所以每个涉及至少一种等式的位置，开根后的成本相对 $`U`$ 在平均上至多为 $`O_\circ(B^{-0.06})`$，未涉及者保留总迹六次根。至少涉及两个位置，仍足以支付顶点筛选的 $`B^{0.1152}`$。最后照旧扣除按绝对值计数的部分。剩余带符号和的实部上界仍待证明。

下一步在 $`F`$ 中保留每个余类实际能接出的中间行数，检验按原像三次矩与两端列对数联合计费能否提高截点。

[SmallRhoB.lean](../lean/SmallRhoB.lean) 的 `B33.brhosmall_cost`、`B33.brhosmall_fibre`、`B33.brhosmall_triangle`、`B33.brhosmall_normal`、`B33.brhosmall_window` 核验列对一次计重、同一整数的有限和、柯西、两类尺度归一化与参数界。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SmallRhoB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
