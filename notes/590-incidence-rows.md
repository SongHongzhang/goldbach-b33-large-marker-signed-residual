# 用每行命中大原像的次数给两步路径调权

**第 590 轮，2026-12-17。** 把[上轮](589-small-fibres.md)第二列乘积余类的截点从 $`B^{12}`$ 提高到 $`B^{15.5}`$。这次只需在大原像段增加一项行权。先在有符号行之间组成非负标量矩阵，再把它的算子范数和元素平方和合用。

## 每个行坐标用一次原像数

在 $`B^{12}<R_q(\rho)\le B^{15.5}`$ 中取 $`R_q(\rho)\asymp T`$ 的一段，记 $`n_h`$ 为完整盒中有多少个 $`w`$ 使命中本段。由[第 528 轮式 (1)](528-fibre-tail.md)，逐素数有

```math
 n_h\ll_\circ K,\qquad \sum_h n_h\ll_\circ HK/T .
```

用上轮的 $`A,G,u_h`$，设 $`z_h=1+Tn_h/K`$，$`s_h=z_h^{5/6}`$。把 $`u_h s_h`$ 加到上轮的 $`p_h`$ 中，得到新的公共权，所有段的加数同时计入。因为 $`\sum_h u_h^6=H`$、$`\sum_h z_h\ll_\circ H`$，每段总成本为 $`O_\circ(H)`$，段数只付对数。由上轮未加权的单列对界，新块满足

```math
 \|N_{h l,\rho}\|_6
 \ll_\circ G\sqrt A/\sqrt{s_hs_l}.
```

## 先比较三次迹

写 $`S_T=\sum_{\rho\ {\rm in\ band}}Y_\rho^2`$。每个余类上定义实对称非负矩阵 $`B_\rho(h,l)=\|N_{h l,\rho}\|_6`$，缺项为零。写 $`P=\sum_\rho B_\rho^2`$。将 $`S_T^3`$ 的迹按行展开，先对每个块积用 Schatten 赫尔德，再对两步路径求和，有

```math
 \|S_T\|_3^3=\mathrm{tr}(S_T^3)\le\mathrm{tr}(P^3).
```

将 $`P=e+f`$ 按两端整数乘积是否相等拆开。对固定余类，$`e`$ 取 $`B_\rho^2`$ 在同一整数内的主块再合计。和上轮相同，每个整数至多涉及约数级个行，所以 $`0\preceq e\preceq O_\circ(1)\mathrm{diag}(P)`$。这里每个对角元恰为相应出边六次范数的平方和。由上轮式 (1)、(2)，$`\langle\|e\|_3^{1/2}\rangle/U\ll_\circ B^{-2}`$。于是只需估计 $`\|f\|_3`$。对可能有负特征值的 $`f`$ 使用奇异值。

## 末端不同整数的部分

给定 $`h`$，至多有 $`n_h`$ 个余类可用，每个余类最多给出 $`O(T^2)`$ 种中间行与另一端。用向量 $`(\sqrt{s_h})_h`$ 作 Schur 检验，

```math
 \frac1{\sqrt{s_h}}\sum_j f_{hj}\sqrt{s_j}
 \ll_\circ G^2 A\, T^2 n_h/s_h
 \ll_\circ G^2 A K T^{7/6}.
```

最后用 $`n_h/s_h\le(K/T)z_h^{1/6}`$ 和 $`z_h\ll_\circ T`$。故算子范数也受此界控制。另一方面，上轮两端的非零整数差计数给出

```math
 \sum_{h,j} f_{hj}^2\ll_\circ G^4 A^2 T^2 W_q,\qquad
 W_q=\sum_{h,j}(C^*_{hj})^2,\qquad \langle W_q\rangle\ll_\circ W_0.
```

用 $`\|f\|_3^3\le\|f\|_{\rm op}\sum f_{hj}^2`$，开六次根，再以 $`\langle G^6\rangle\ll_\circ1`$ 和赫尔德取平均，得

```math
 \left(\frac{\langle\|f\|_3^{1/2}\rangle}{U}\right)^6
 \ll_\circ \left(\frac{A T\sqrt{W_0}}{U^2}\right)^2
 \frac{A K T^{7/6}}{U^2}\ll_\circ B^{-0.7}.
```

具体地，取上轮的 $`b`$，指数至多为
$`2(b+x/2-\kappa+15.5)+b+x-d-\kappa+7\cdot15.5/6<-0.7`$。
仅用元素平方和时，中心在这一截点的根号内指数为 $`-49/3+2.5+15.5>0`$。

因此这批余类的平方和也可用于上轮的随机符号估计。开根后 $`0.7/6>0.06`$，与第一列组号、顶点筛选合用仍有余量。尚未控制更大的原像及互异余类上的带符号和。下一步保留一个列对的全部共同倍数，检验 $`W_q`$ 限于命中大原像的列对时有多少节省。

[IncRowsB.lean](../lean/IncRowsB.lean) 的 `B33.bincrow_young`、`B33.bincrow_schur`、`B33.bincrow_cube`、`B33.bincrow_cost`、`B33.bincrow_window` 核验六次权比较、Schur 检验的标量形式、三次矩插值、归一化与参数窗口。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/IncRowsB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
