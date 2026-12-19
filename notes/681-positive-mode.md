# 先限制乘积原像，再用正平方移出任意列方向

**第 681 轮，2026-12-19。** [第 680 轮](680-column-mode.md)要求基向量在短盒中分布均匀。回到[第 514 轮](514-scale-window.md)的原和，在使用单侧平方前先对另一列作一次限制。这样可去掉基向量的坐标限制，第二频率上的投影秩在中心从 $`B^{2.76}`$ 提高到 $`B^{23.9}`$。本轮投影放在正平方内部，剩下的充分条件也随之改变。

## 局部结论

沿用[第 677 轮](677-residue-strips.md)的参数、实际单位及互素条件，限于 $`c_0>2\gamma`$。写 $`Y=\sqrt{Q/H},\ \theta=Y/K`$，取

```math
 D=\frac{K^2 B^{-p-0.10}}{K/L+\sqrt{KY}}.
```

中心 $`D\asymp B^{23.9}`$，全窗 $`D\gg B^{23.88}`$。逐素数 $`q`$、小分母 $`u`$，在上轮的第一频率盒 $`I_u`$ 上选择任意秩至多 $`D`$ 的正交投影 $`\Pi_{qu}`$，对全部行共用。这里在频率对中只作用一个坐标。

令 $`\mathcal G_q`$ 为下文保留的 $`(h,w)`$，$`V_h`$ 为上轮在模 $`qu`$ 上的完整相位矩阵。对 $`a\bmod g`$ 定义列向量

```math
 b_{h,w,a}(r)=K^{-1/2}{\bf1}_{r\equiv a\bmod g}
 \beta_{u,r}\mathcal K_q(\alpha^2/(h^2wr)),\qquad r\in I_u .
```

不合格频率补零。定义非负量

```math
 \mathcal R_q(\Pi)=\frac1{HLK}\sum_{h,u}
 \left(\sum_{w:(h,w)\in\mathcal G_q}\sum_{a\bmod g}
 \|V_h^{1/2}(1-\Pi_{qu}) b_{h,w,a}\|^2\right)^{1/2}.
```

其中求和要求 $`(h,qu)=1`$。有如下纸面估计

```math
 \boxed{\mathbb E_q A_{\rm orig}^2\ll_\circ B^{-p-0.10}
 +\mathbb E_q\mathcal R_q(\Pi)^2.} \qquad (1)
```

这里 $`\mathbb E_q=Q^{-1}\sum_{q\asymp Q}`$ 只取素数。余项还须证明。投影可以混合模 $`g`$ 的不同余类，因为分解向量发生在已经构成正平方之后。

## 限制第二列

令 $`N_x`$ 计整个有符号盒内 $`h^2w=x\bmod q`$ 的位置，$`R_0=HK/Q`$。按[第 528 轮](528-fibre-tail.md)的主特征与二次特征分解，存在 $`M_x\ll_\circ R_0`$，使 $`\sum_x|N_x-M_x|^2\ll_\circ HK`$。这里 $`2d>x_{\!Q}`$、$`2\kappa < x_{\!Q}`$，其中 $`x_{\!Q}=\log_B Q`$，符合该轮四矩的范围。令 $`\mathcal G_q`$ 保留 $`N_x\le 2M_*`$ 的位置，取 $`M_*\ge\max(R_0,\max_x|M_x|)`$ 且 $`M_*\ll_\circ R_0`$。则逐素数移出的比例 $`f_q\ll_\circ1/R_0`$。

在原和中先合计小模数对并保留实际 $`D_g`$。按 $`h,r,w`$ 用柯西，利用大素数核有界和第 528 轮式 (2)，移出部分的平方按素数平均至多

```math
 O_\circ\left(\frac1{R_0^2 L^2}+\frac\theta{R_0}\right)
 \ll_\circ B^{-p-0.10}.
```

确实若 $`r_0=d+\kappa-x_{\!Q}`$，则 $`r_0>3.3`$ 且 $`p-2r_0-2\ell,\ p-r_0+\log_B\theta < -0.10`$。此处先限制第二列，不在两核相关展开后逐项删去频率。

## 对每个行和小分母先开根

固定 $`q,h,u`$。原小分子 $`v`$ 与频率 $`w`$ 仍有各自的互素要求。将第一频率按 $`a\bmod g`$ 合计。第二边的列权、行权及相位有界，$`D_g`$ 在两个余类间的算子范数至多任意小幂，见[第 633 轮](633-frame-gram.md)。因此对 $`v,w`$ 用柯西，先提出 $`O_\circ(\sqrt{LK})`$。对每个 $`v,w`$，用局部矩阵相应一列的范数，再计入 $`b`$ 中的归一化，余下平方至多任意小幂乘

```math
 K\sum_{v,w,a}\left|\sum_{r} b_{h,w,a}(r)
 e_{qu}(-\alpha v/(hr))\right|^2 .
```

现在才放宽涉及 $`v`$ 的限制以及 $`w`$ 的单位条件，仍只取保留的 $`(h,w)`$。用[第 640 轮](640-row-lift.md)的非负列权在全部 $`v\bmod qu`$ 上补齐，所得至多常数倍

```math
 KL\sum_{w,a}\|V_h^{1/2} b_{h,w,a}\|^2 .
```

原和分母是 $`HK^2L^2`$，因此保留部分的模至多 $`O_\circ(\mathcal R_q(0))`$。在每个根号内对整族向量用三角不等式，除了 $`\mathcal R_q(\Pi)`$，只需估计把 $`1-\Pi`$ 换成 $`\Pi`$ 的一项。

## 两个平均分开估计

先估计 $`\lambda_{hu}=\|V_h\|_{\rm op}`$。按上轮非负系数 $`b_j`$ 写 $`V_h=Z Z^*`$，$`Z`$ 的列为 $`\sqrt{b_j}e_{qu}(\alpha j/(hr))`$。在 $`Z^*Z`$ 中，对角算子范数至多 $`O_\circ(K/L)`$，非对角平方和恰为上轮的 $`KB_h`$。由上轮行均方根及倒数能量平均，得

```math
 \mathbb E_q\frac1{HL}\sum_{h,u}\lambda_{hu}
 \ll_\circ K/L+\sqrt{KY}. \qquad (2)
```

再对任意固定单位向量 $`c`$ 估计内积。模 $`q`$ 完整正交给出

```math
 \sum_{t\ne0}\mathcal K_q(t/r)\mathcal K_q(t/r')
 =q{\bf1}_{r=r'}-1-q^{-1}.
```

事实上包含零时由[第 631 轮](631-dilation-moment.md)零频公式得到前两项，零输入贡献 $`1/q`$。所以完整二矩至多为 $`q`$ 乘系数平方和。将保留的 $`h^2w`$ 按原像合并，每个 $`t=\alpha^2/(h^2w)`$ 至多出现 $`O_\circ(R_0)`$ 次。每个余类的系数为 $`\overline{c(r)}\beta_{u,r}`$ 在该类的限制，不依赖行，故

```math
 \sum_{(h,w)\in\mathcal G_q,a}|\langle c,b_{h,w,a}\rangle|^2
 \ll_\circ R_0 Q/K=H.
```

这里只用一个乘积坐标。若直接展开任意向量的完整四矩，非配等项可能给 $`O_\circ(\sqrt Q K^2)`$，不能沿用双坐标的节省。按投影的任一组标准正交基合计，再对小分母求和，逐素数得到

```math
 \frac1{HL}\sum_{h,u}\sum_{w,a}\|\Pi_{qu} b_{h,w,a}\|^2
 \ll_\circ D . \qquad (3)
```

最后才在根号外对 $`h,u`$ 用柯西。投影项的平方按素数平均至多任意小幂乘 (2)、(3) 的右边之积再除以 $`K^2`$，恰为 $`B^{-p-0.10}`$。这就证明 (1)。若在 $`h,u`$ 合计后才开根，两个平均不能这样分开。

下一步保留相位矩阵的实际低频列，检验其中哪些方向已经被固定投影捕获，以及余下方向的总平方。这只检验新充分条件的范围。

[PositiveModeB.lean](../lean/PositiveModeB.lean) 的 `B33.bpositivemode_fibre`、`B33.bpositivemode_tally`、`B33.bpositivemode_diagonal`、`B33.bpositivemode_mean`、`B33.bpositivemode_scale`、`B33.bpositivemode_window` 核验原像截点、重数合计、实系数二矩修正的符号、根号外柯西、尺度与全窗余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/PositiveModeB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
