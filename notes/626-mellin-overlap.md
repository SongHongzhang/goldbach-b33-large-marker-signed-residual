# 乘积支撑的交叠与逐行选邻居

**第 626 轮，2026-12-19。** 取[上轮](625-mellin-grid.md)的参数，写 $`P=K^2`$。这次保留完整特征和，分两种方式返回乘积坐标。每个素数可任取有符号行之间的有向关系，每行出度和入度都不超过 $`D`$，允许依赖所有权。得到两条结论。

- 在上轮矩阵的希尔伯特–施密特范数平方中，可以移出 $`D=B^{10.8}`$ 的关系。此处不删特征列或特征对，行关系对所有特征共用。
- 在[第 515 轮](515-four-colours.md)原平方的展开式中，可直接移出 $`D=B^{45.8}`$ 的关系，先合计小模数和真实局部平均。这里甚至允许在每个入选行对中再任选乘积配对项。

第二条是原带权平方的估计，不推出第一条所需的算子界。

## 一、在矩阵平方里分开奇异值

沿用上轮 $`X_h,Z_h,B_h,U_*`$。令 $`Y_h`$ 把 $`X_h`$ 的列按 $`h^2kw\bmod q`$ 合并。因 $`P=o(Q)`$，先合并整数 $`y=kw`$ 即可，每个只有约数级表示。乘法正交给出

```math
 \mathrm{tr}(B_h B_l)=(q-1)^2\|Y_hY_l^*\|_{\rm HS}^2 .
```

两份列坐标都要落在交集中。记 $`I_{hl}`$ 为 $`0<|y|,|z|\ll_\circ P`$ 下满足 $`h^2 y\equiv l^2 z\bmod q`$ 的对数。逐行有

```math
 \sum_{l\sim h} I_{hl}\ll_\circ DP^2/Q+\sqrt D\,P . \qquad (1)
```

这里 $`l\sim h`$ 表示关系的邻居。为证 (1)，令 $`r=l^2/h^2`$，取格 $`y\equiv rz`$ 中最大坐标绝对值最小的非零向量 $`(a,b)`$，记长度为 $`T`$。由抽屉原理 $`T\ll\sqrt q`$，且向量本原，否则可约去公因子。同一直线 $`by-az=jq`$ 上步长为 $`T`$，当 $`I_{hl}>0`$ 时 $`T\ll_\circ P`$。总数至多任意小幂乘

```math
 (1+PT/q)P/T=P/T+P^2/q .
```

固定 $`h`$，高度至多 $`T`$ 的比值至多 $`O(T^2)`$ 个，每个给至多两个有符号行。按高度合计即得 (1)。特别地，当行比有足够小的有理表示，交叉积绝对值小于 $`q`$ 时，同余就提升为整数等式。

## 异对改为用完整四次矩

记 $`E_h`$ 为 $`X_hX_h^*`$ 去掉对角后的矩阵。用[第 514 轮](514-scale-window.md)的记号，得到

```math
 \left\langle\sum_h\|E_h\|_{\rm HS}^2\right\rangle
 \ll_\circ QL^6 K^2 . \qquad (2)
```

固定 $`u,i`$，令 $`t=(u,i),R=L^2/t,M=qui/t`$。异对内积由两列短和相乘。乘积的模平方至多为两列四次方的平均。第一列频率是 $`\Delta/h`$ 乘公共单位，$`\Delta=(vi-ru)/t\ne0`$，$`|\Delta|\ll R`$。每个 $`\Delta`$ 至多对应 $`O(t)`$ 个分子对，固定非零 $`\Delta`$ 和频率后，大素数处唯一确定短盒内的 $`h`$。故每个频率的重数至多 $`O(L^2)`$。第一列权不含 $`h,v,r`$，模 $`M`$ 的完整四次矩平均至多 $`O_\circ(QRK^2)`$，见第 514 轮的倒数能量估计。乘上重数再对 $`u,i`$ 合计，第二列交换两侧小模数即可。这一步利用了异对，不能将零频率按同一重数计。

取 $`K_0\ll_\circ K^2`$ 控制所有对角元。把 $`X_h`$ 按奇异值平方是否超过 $`2K_0`$ 分成高低两部分。高部四次奇异值和至多 $`4\|E_h\|_{\rm HS}^2`$。事实上对每个高部左奇异单位向量，其在 $`E_h`$ 上的二次型至少是对应奇异值平方的一半，按正交系合计平方即可。合并乘积列后的高部四次奇异值和只多任意小幂。低部合并后算子范数平方至多 $`O_\circ(P)`$，且高低部均为左投影，逐列平方范数至多 $`O_\circ(L^2)`$。

若至少一侧为低部，用其算子范数和另一侧在交叠列上的平方和，每对行代价至多 $`O_\circ(P L^2 I_{hl})`$。两侧均高则用四次奇异值和的几何平均，再用双侧次数。由 (1)(2)，

```math
 \left\langle\sum_{h\sim l}\mathrm{tr}(B_h B_l)\right\rangle
 \ll_\circ Q^2\left[HL^2P^2(DP/Q+\sqrt D)+DQL^6 P\right].
```

除以 $`U_*^2`$，记 $`e=2x+2p-d-2\ell-4\kappa`$。取 $`D=B^{10.8}`$，三项指数依次为

```math
 e+10.8+2\kappa-x<-3,\quad e+5.4<-3,\quad
 e+10.8+x+4\ell-d-2\kappa<-0.19 .
```

因此开根后仍有固定幂节省。

## 二、原带权平方中逐行使用乘积列

回到[第 517 轮](517-integer-row.md)的 $`P_q(h,k,w)`$，保留真实 $`D_g`$。对 $`y=kw`$ 置

```math
 b_h(y)=\sum_{kw=y}|P_q(h,k,w)|,\qquad
 M_0=\frac1{gL^2}+\frac{\sqrt{Q/H}}K.
```

取整数区间 $`I=\{0<|y|\ll_\circ P\}`$ 覆盖所有乘积，视为非零剩余类集合。约数界与第 514 轮平方估计给出

```math
 \sup_{h,y}b_h(y)\ll_\circ L^2,\qquad
 \left\langle\sum_{h,y}b_h(y)^2\right\rangle\ll_\circ HP L^4 M_0 .
```

固定 $`h`$ 后仅用选中的出邻居，置 $`n_h(y)=\sum_{l\sim h}{\bf1}_I(h^2y/l^2)`$，平均值为 $`\mu_h\ll_\circ DP/Q`$。有

```math
 \sum_{y\bmod q}^*|n_h(y)-\mu_h|^2\ll_\circ QD . \qquad (3)
```

事实上把邻居平方比看成乘法群上的计数函数，重数至多二，平方和至多 $`2D`$。与区间作乘法卷积，去掉主特征后，各乘子至多 $`O_\circ(\sqrt Q)`$。将非主特征作高斯变换，再用几何级数可直接得到这一界，完整加性频率的绝对值和至多 $`O(q\log q)`$，高斯因子为 $`q^{-1/2}`$。

展开原平方，在关系内对乘积配对取绝对值，用两倍乘积至多为平方和。因每个 $`h,l,y`$ 至多对应一个 $`z\in I`$，只须估计

```math
 \left\langle\sum_{h,y} b_h(y)^2 n_h(y)\right\rangle
```

及反向关系的同类量。对均值项直接合计，偏差项用 (3) 与 $`\sum b_h(y)^4\ll_\circ L^4\sum b_h(y)^2`$。乘回原平方系数 $`O(Q/(HP L^2)^2)`$ 后，总代价至多

```math
 O_\circ\left(\frac DH M_0+
 \frac Q{HP}\sqrt{\frac{QD}P M_0}\right).
```

取 $`D=B^{45.8}`$。第一项的两部分加 $`p`$ 后指数分别小于 $`-0.16,-1.16`$。第二项用 $`M_0\ll B^{0.36}/(gL^2)`$，加 $`p`$ 后指数小于 $`-4.32`$。所以均在目标以内。这里用的是对小模数先求和后取模，行关系可随素数选取，但每个起点须对所有乘积共用邻居集合。

这给出了两种排除稀疏行关系的办法。下一步检验能否在原平方抽取更少的行，另行限制样本中行比的有理高度。

[MellinOverlapB.lean](../lean/MellinOverlapB.lean) 的 `B33.bmelov_lift`、`B33.bmelov_high`、`B33.bmelov_split`、`B33.bmelov_spectral`、`B33.bmelov_direct` 核验整数提升、高奇异值截点、非负量合并及两种全窗指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/MellinOverlapB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
