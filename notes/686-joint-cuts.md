# 同一乘积余类内的相位矩阵

**第 686 轮，2026-12-20。** [第 685 轮](685-phase-groups.md)排除了只靠矩形分块投影覆盖满盒相位的做法。本轮改按 $`h^2w`$ 的余类合并行。在这一余类内，实际大素数核向量不变。以下估计保留原小分子，利用两行之间的列对重数，得到不同于预先排列行的投影条件。

## 逐余类的算子范数

沿用[第 681 轮](681-positive-mode.md)的参数和 $`I_u`$，取余窗 $`c_0>2\gamma`$。记

```math
 Y=\sqrt{Q/H},\quad R_0=HK/Q,\quad M=K/L,\quad
 \mathcal E=(QL)^{-1}\sum_{q,u},\qquad
 \mathcal A f=\mathcal E\, Q^{-1}\sum_{z\ne0\bmod q} f(q,u,z).
```

逐 $`q,u,h`$ 取原允许的正分子 $`v\asymp L`$，保持 $`(v,h)=1`$，$`(h,qu)=1`$。令 $`Z_h`$ 的各列为

```math
 L^{-1/2}\big(e_{qu}(\alpha v/(hr))\big)_{r\in I_u},\qquad
 G_z=\sum_{h^2w=z\bmod q}Z_hZ_h^*,\qquad \lambda_z=\|G_z\|_{\rm op}.
```

第二频率 $`w`$ 遍历公共非零短盒，禁用行给零。设

```math
 r_0=\log_B R_0,\quad A=3\kappa-x-2\ell,\quad b_0=2\ell+\log_B\theta,
 \quad \delta=\min\left(r_0,\frac{r_0-b_0}2,\frac A4,\frac{A-2b_0}6\right).
```

则

```math
 \boxed{\mathcal A\lambda_z\ll_\circ R_0 M B^{-\delta}.} \qquad (1)
```

全窗 $`\delta>0.70`$，中心 $`(r_0,A,b_0)=(6,13,-1)`$，故 $`\delta=2.5`$。逐行取算子范数再相加时，中心尺度是 $`R_0M=B^{35}`$，(1) 给 $`B^{32.5}`$。只断言平均上界。

## 行内与行间

写 $`m=qu,\ S(t)=\sum_{r\in I_u}e_m(t/r)`$。在 $`Z_h^* Z_h`$ 中对角至多 $`O_\circ(M)`$。令 $`E_h`$ 是非对角部分的平方和开根。由[第 680 轮式 (2)](680-column-mode.md)及该轮的行均方根，

```math
 \mathcal E H^{-1}\sum_h E_h^2\ll_\circ K Y=M^2 B^{b_0}.
```

确实，分子差非零，每个差至多 $`O(L)`$ 对，故 $`E_h^2`$ 由 $`L^{-1}\sum_{0< |j|\ll L}|S(\alpha j/h)|^2`$ 的常数倍控制。将分子限制放宽后系数与行无关。

对所有不同的行还有

```math
 \mathcal E\sum_{h\ne l}\|Z_h^*Z_l\|_{\rm HS}^2\ll_\circ K H^2 . \qquad (2)
```

展开内积，频率差是 $`v/h-v'/l`$。因 $`HL=o(Q)`$，模零差给有理等式，两分子为正且分数既约，迫使两行相同。其余按上轮式 (3) 的非零差证明，用全部行对和权 $`1/L`$，得 $`O_\circ(KH^2+K\sqrt Q H)`$。此处 $`H>\sqrt Q`$。不能把上轮含零差的整项也放进 (2)。

## 按整数表示与列对数分开

固定 $`q,u,z`$，对每个整数 $`h^2w`$ 将其各个不同表示编上不同的颜色。非零整数的约数界保证只需任意小幂种颜色。对 $`G_z`$ 逐色相加即可。固定一种颜色，则不同位置给不同整数，且每行至多一个位置，因为第二频率模素数互异。

取参数 $`F,U\ge1`$。在所有颜色中先移出 $`E_h>FM`$ 的位置。逐行取算子范数，代价至多任意小幂乘 $`E_h^2/(FM)`$。每行合计第二频率至多 $`O_\circ(K)`$ 个，故在 (1) 左边的代价为 $`O_\circ(R_0 M B^{b_0}/F)`$。

固定余类与颜色，对剩下的列并排组成矩阵，改估它的列格拉姆矩阵。对角行块的算子范数至多 $`O_\circ(FM)`$。令 $`C_q(h,l)`$ 为[第 518 轮](518-row-difference.md)的非零整数差列对数。非对角块只涉及 $`C_q(h,l)>0`$。

- 若 $`C_q(h,l)\le U`$，直接合计块的平方范数。对固定两行，在全部余类中出现至多 $`U`$ 次。由 (2)，这部分的希尔伯特–施密特范数平方在 $`\mathcal A`$ 下至多 $`O_\circ(UKH^2/Q)`$。中心 $`U=B`$ 时恰达到 $`M^2`$ 的尺度。
- 若 $`C_q(h,l)>U`$，对单块只用算子范数 $`\|Z_h^*Z_l\|_{\rm op}\ll_\circ FM`$。若本余类内共有 $`n_z`$ 个这样的有序块，则这部分算子范数至多 $`O_\circ(FM\sqrt{n_z})`$。确实，对单位向量按行块取长度 $`a_h`$，二次型中只须估计这些位置上的 $`\sum a_ha_l`$，而全部位置的乘积平方和为一。又由第 518 轮式 (2) 中的列比计数，

```math
 \mathcal A n_z\le \frac1{QU}\mathcal E\sum_{h,l} C_q(h,l)^2
 \ll_\circ R_0^2/U .
```

这里需要行对重数的二矩，不能将每个余类的行数直接当作有序块数。合并两类和行内部分，对平方界开根得

```math
 \frac{\mathcal A\lambda_z}{R_0M}
 \ll_\circ \frac F{R_0}+\frac{B^{b_0}}F+
 \sqrt{U B^{-A}}+\frac F{\sqrt U}.
```

取 $`F=B^{\max(0,\delta+b_0)}`$，$`U=F^2 B^{2\delta}`$，四项均合格。中心此时取 $`U=B^8`$，放宽了小重数部分，换取对大重数部分的控制。全窗下限由[第 513 轮](513-shift-range.md)参数直接代入 $`2\gamma<c_0`$ 得到。

## 实际核的投影条件

记 $`P_z`$ 为 $`G_z`$ 的像上的正交投影。写

```math
 b_{z,a}(r)=K^{-1/2}{\bf1}_{r\equiv a\bmod g}
 \beta_{u,r}\mathcal K_q(\alpha^2/(zr)).
```

由[第 635 轮式 (1)](635-column-traces.md)的单侧平方，保留原分子并合并同一 $`z`$，得

```math
 \mathbb E_q A_{\rm orig}^2
 \ll_\circ\frac1{R_0K}\mathcal A\sum_a b_{z,a}^*G_z b_{z,a}
 \le\frac{O_\circ(1)}{R_0K}\mathcal A\left(\lambda_z\sum_a\|P_z b_{z,a}\|^2\right).
```

第一步把第 633 轮列的 $`\sqrt{g/K}`$ 与分母 $`gL^2`$ 合并。单列的核和分子向量已分别含 $`K^{-1/2},L^{-1/2}`$。同一乘积余类的核向量确实相同，投影可以依赖该余类。故只需

```math
 \frac{\mathcal A\left(\lambda_z\sum_a\|P_z b_{z,a}\|^2\right)}
 {R_0 M B^{-\delta}}\ll_\circ B^{-p+\ell+\delta-0.10}.
```

中心右侧为 $`B^{-13.6}`$。这个加权投影估计仍未证明，(1) 只控制总权。下一步利用大重数行对的两个第二频率必有较大的公因子，检验能否用缩短后的乘积原像方差改进大块的算子范数。

[JointCutsB.lean](../lean/JointCutsB.lean) 的 `B33.bjointcuts_cut`、`B33.bjointcuts_pairs`、`B33.bjointcuts_degree`、`B33.bjointcuts_scale`、`B33.bjointcuts_window`、`B33.bjointcuts_balance` 核验截去高值的代价、单位向量的成对平方、重数层计费、两种归一化比值、全窗及平衡条件。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/JointCutsB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
