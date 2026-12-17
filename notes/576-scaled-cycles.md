# 逐素数归一化后只需八个互异行

**第 576 轮，2026-12-17。** 用[上轮](575-block-cycles.md)的闭合路径比较。对每个素数分别归一化第一列的行能量与第二列的列对数平方和。只须检验八个行绝对值互异的带符号循环，覆盖全部列对数，取根后无需再带上轮的 $`m_q`$。这个循环估计仍开放。

## 单个列对的奇异值矩

沿用[第 574 轮](574-simple-walk.md)的 $`x_h,D_h,X_0,W_0`$ 及未调权的矩阵 $`M`$。下标 $`s`$ 的范数为 Schatten 范数，即奇异值的 $`s`$ 范数。对固定整数 $`m\ge2`$，令

```math
 B_m'=K^2(L^{2/m}+L^4 X_0).
```

从行 $`h`$ 到 $`j`$ 的单列对矩阵 $`M_e`$ 满足

```math
 \|M_e\|_{2m}^2\ll_\circ B_m' x_h x_j. \qquad (1)
```

固定局部变量后，取[第 564 轮](564-spectral-cut.md)的第一列归一矩阵 $`X`$。其 Gram 阵的对角元素至多一，个数至多常数乘 $`L^2`$。对非对角部分用元素平方和开根，得

```math
 \|X\|_{4m}^2=\|X^*X\|_{2m}
 \ll_\circ L^{1/m}+L^2\sqrt{\phi_{h,\xi}} .
```

因此局部平均后右端至多 $`O_\circ((L^{1/m}+L^2\sqrt{X_0})x_h)`$。对两端使用 $`\|X^*X'\|_{2m}\le\|X\|_{4m}\|X'\|_{4m}`$，对角乘子只付小幂，先用凸性再用两份局部平均的独立性，乘回归一化即得 (1)。

## 先验列对数的二矩

若先按[第 563 轮](563-two-divisors.md)在原二次型移出 $`C_q\ge B^{11.4}`$，只在余下的边计算 $`D_h`$，则

```math
 \left\langle\sum_h D_h^2\right\rangle
 \ll_\circ W_0(K^2/\sqrt H+K B^{11.4}).
```

确实，$`C_q\asymp T`$ 时本原列对的高度至多常数乘 $`A=K/T`$。本段的 $`D_h`$ 至多 $`O_\circ(T^2\sum_{|a|\ll_\circ A}d_q(h,a))`$，其中 $`a`$ 非零，$`d_q`$ 用[第 559 轮](559-short-normal.md)取列长 $`A`$。柯西及该轮式 (1) 给出本段二矩至多

```math
 O_\circ\big(T^4 A (W_0/T^2)(1+A/\sqrt H)\big).
```

各段数只花对数。故第 574 轮乘法权中的 $`R`$ 可以改取

```math
 (W_0/H)\max(1,Q/H^{3/2},QB^{11.4}/(HK))^{1/6}.
```

这里用 $`\langle\sum D_h^{6/5}\rangle`$ 的一、二矩插值，幂为 $`4/5,1/5`$。用 (1) 代替算子范数界，按下文同样的块拼接，$`F_4/U^8`$ 的指数至多

```math
 d-4\cdot16.29+\tfrac23\max(0,x-3d/2,x+11.4-d-\kappa)< -7.8 .
```

这已足够，但仍有额外素数权。下面改用另一组权。

## 让两项各自的总量受控

恢复全部非零进位。置

```math
 G=\left(\frac1H\sum_h x_h^6\right)^{1/6},\qquad
 D=\sum_h D_h,\qquad
 u_h=x_h/G,\qquad v_h=HD_h/D .
```

$`D=0`$ 的素数直接置零矩阵，略去空盒。其余取 $`p_h=u_h+v_h`$，$`Y_{hj}=M_{hj}/\sqrt{p_h p_j}`$。由 $`\sum_h u_h^6=\sum_h v_h=H`$ 与行数上界，逐素数有 $`\sum_h p_h\ll_\circ H`$。故原二次型只要求 $`\langle\|Y\|_{\rm op}\rangle`$ 比 $`U`$ 小固定幂。

固定一行，把同一行对上的各列对用三角不等式相加。水平拼接后右乘自身的伴随得到各块与其伴随的乘积之和，故

```math
 \|Y_{h,*}\|_{2m}^2
 \le\sum_j\|Y_{hj}\|_{2m}^2
 \ll_\circ B_m'G^2\frac{u_h D_h}{u_h+v_h}
 \le B_m'G^2\frac DH u_h\cdot O_\circ(1).
```

第二步用 $`u_j/p_j\le1`$。右边不必逐行一致，取 $`m\le6`$ 时有 $`\sum_h u_h^m\ll_\circ H`$。把正负行竖直拼接，仍可应用同样的范数平方比较。因此上轮的行块矩满足

```math
 F_m\ll_\circ H(B_m' G^2 D/H)^m,\qquad
 \left\langle F_m^{1/(2m)}\right\rangle
 \ll_\circ H^{1/(2m)}(B_m' W_0/H)^{1/2}. \qquad (2)
```

末步用 $`\langle D\rangle\ll_\circ W_0`$ 及 $`\langle G^6\rangle\ll_\circ1`$ 对 $`G\sqrt D`$ 用柯西。无需逐素数估计 $`G`$ 或 $`D`$。

## 取八次迹

写 $`v=x+2p-d-2\kappa`$，此处 $`p`$ 是[第 513 轮](513-shift-range.md)的目标指数。由[第 569 轮](569-oriented-path.md)的参数界，

```math
 \frac{B_4' W_0}{HU^2}
 =B^v(L^{-4+1/2}+X_0)\ll B^{-16.29},\qquad
 d-4\cdot16.29< -11.45.
```

于是 (2) 在 $`m=4`$ 时达标。用上轮式 (1)，剩下的充分条件是对全部允许权和某个固定 $`\eta>0`$ 证明

```math
 \boxed{\left\langle\max(0,Z_8)^{1/8}\right\rangle
 \ll_\circ U B^{-\eta}.}
```

这里 $`Z_8`$ 用本轮加法权，按八个行绝对值两两不同取迹，保留每条边的完整列对和。若直接用 (2) 取 $`m=3`$，中心的六次预算指数为 $`51-3\cdot49/3=2`$。下一步区分第一列短和与第二列共同倍数的贡献，检查哪一段可以再降两次。

[CycScaleB.lean](../lean/CycScaleB.lean) 的 `B33.bcycscale_split`、`B33.bcycscale_four`、`B33.bcycscale_avg`、`B33.bcycscale_ratio`、`B33.bcycscale_budget`、`B33.bcycscale_short` 核验加法权的单边比较、四次与六次平均、外层乘积、八次归一化和两种度数估计的参数余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/CycScaleB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
