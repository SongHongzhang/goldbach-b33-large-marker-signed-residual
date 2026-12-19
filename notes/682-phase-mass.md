# 共用投影只能捕获很少的相位质量

**第 682 轮，2026-12-19。** [第 681 轮](681-positive-mode.md)可以把同一小分母的一个共用投影从正平方中移出。本轮检验能否选它覆盖大部分相位方向。结论是在完整盒的平均意义下做不到。这个限制只涉及相位矩阵的迹，不给原带权核配对任何下界。

## 矩阵与结论

沿用上轮 $`c_0>2\gamma`$ 的参数，$`m=qu`$。令 $`\mathcal H_{qu}`$ 为行盒中与 $`m`$ 互素的行，可按小分母取任意子集。记

```math
 G_{qu}=\sum_{h\in\mathcal H_{qu}}V_h,\quad
 N_{qu}=|\mathcal H_{qu}|,\quad
 \mathcal E=(QL)^{-1}\sum_{q,u}.
```

这里 $`V_h`$ 是[第 680 轮](680-column-mode.md)的完整相位矩阵，未乘列权。其对角元为 $`P(0)=2`$。令 $`\Pi_{qu}`$ 是逐组自选的秩至多 $`J`$ 的正交投影，则

```math
 \boxed{\frac{\mathcal E|\mathrm{tr}(\Pi_{qu}G_{qu})-
 2N_{qu}\mathrm{rank}(\Pi_{qu})|}{HK}
 \ll_\circ \sqrt J\left(\theta+(HL^3)^{-1/4}\right).} \qquad (1)
```

若把 $`\mathcal E`$ 换为 $`Q^{-1}\sum_q\sup_u`$，则末项换为 $`(HL^2)^{-1/4}`$。因此取上轮的秩上限 $`D`$，把主项也计入，得

```math
 \frac{\mathcal E\mathrm{tr}(\Pi_{qu}G_{qu})}{HK}\ll_\circ B^{-5.05},
 \qquad
 \frac1Q\sum_q\sup_u\frac{\mathrm{tr}(\Pi_{qu}G_{qu})}{HK}
 \ll_\circ B^{-2.4}.
```

中心 $`D\asymp B^{23.9}`$，第一式实际给出 $`O_\circ(B^{-9.05})`$。在同一中心尺度，即使允许任意秩，(1) 的误差也只有 $`O_\circ(B^{-1})`$，因 $`J\ll_\circ K`$。特别地，选择投到 $`G_{qu}-2N_{qu}\mathrm{Id}`$ 的正谱或负谱，中心的平均迹范数至多 $`O_\circ(HKB^{-1})`$。

## 倒数差的两种重数

固定 $`q,u`$。对于 $`X\bmod m`$ 定义

```math
 F(X)=\sum_{h\in\mathcal H_{qu}}P(X/h).
```

[第 679 轮式 (1)](679-phase-frame.md)给出 $`\sum_X|F(X)|^2\ll_\circ QH`$。对异频率 $`r,r'`$ 所能给出的 $`X=\alpha(1/r-1/r')\bmod m`$，还逐点有 $`|F(X)|\ll_\circ H/L`$。确实 $`X\bmod q`$ 非零，若该行有贡献，中心代表 $`s_h`$ 满足 $`|s_h| < q/2`$，且 $`hs_h`$ 是 $`X`$ 的整数提升。提升数至多 $`O_\circ(H/L)`$，每个非零提升的有符号约数给出行。

以 $`n(X)`$ 计给出该值的有序异频率对。如果这些对在有理数上只有一个倒数差，则 $`n(X)\ll_\circ1`$，见[第 636 轮](636-numerator-pairs.md)。其余称为碰撞值。记 $`C_{qu}`$ 为碰撞值上的 $`\sum n(X)^2`$，有

```math
 \mathcal E C_{qu}\ll_\circ K^4/(QL),\qquad
 Q^{-1}\sum_q\sup_u C_{qu}\ll_\circ K^4/Q .
```

逐值按有理倒数差分组，每组至多约数级个。组内有序对总数至多约数级乘 $`n(X)`$，组间有序对至少有 $`n(X)`$ 个。因此只数有理差不同的碰撞就足够。清分母的非零整数必须被 $`qu`$ 整除，按统一的频率盒计数，每个四元组只付约数级种 $`q,u`$。第二式直接用总和支配上确界。

## 在碰撞值上插值

记 $`E_{qu}=G_{qu}-2N_{qu}\mathrm{Id}`$。它的平方范数为 $`\sum_X n(X)|F(X)|^2`$。非碰撞值给 $`O_\circ(QH)`$。其余先对重数用柯西，再把四矩中的两个因子改用逐点界，得

```math
 \|E_{qu}\|_{\rm HS}^2\ll_\circ
 QH+\sqrt{C_{qu}}\,\frac HL\sqrt{QH}.
```

取两种平均，再除以 $`H^2 K^2`$，第一项都是 $`O_\circ(\theta^2)`$。第二项分别是

```math
 O_\circ\left(\frac{1}{\sqrt{HL^3}}\right),\qquad
 O_\circ\left(\frac{1}{\sqrt{HL^2}}\right).
```

因 $`|\mathrm{tr}(\Pi E)|\le\sqrt J\|E\|_{\rm HS}`$，即得 (1) 及其变式。写 $`j=\kappa+\ell-p-0.10`$，上轮 $`D\le B^j`$。全窗有

```math
 \max(j-\kappa,j/2+\log_B\theta,j/2-(d+3\ell)/4)<-5.05,\qquad
 j/2-(d+2\ell)/4<-2.4.
```

## 对原相位方向的限制

把 $`V_h`$ 写成列向量 $`v_{h,j}(r)=e_m(\alpha j/(hr))`$ 的非负加权外积和。则 $`\mathrm{tr}(\Pi G)`$ 正是 $`\sum_{h,j} b_j\|\Pi v_{h,j}\|^2`$。对原允许分子 $`v`$，[第 640 轮](640-row-lift.md)给出 $`b_v\gg1/L`$，因为补列权在原段上至少为一。故只取原允许分子、每个按 $`1/L`$ 计时也有上述捕获上界。这里允许分子集合随行缩小。

对完整相位矩阵，总迹为 $`2N_{qu}|I_u|`$。若所取盒的平均总迹达到 $`HKB^{-o(1)}`$，秩不超过 $`D`$ 的共用投影所捕获的比例就趋于零。对只取实际分子的版本，同样的比例结论要求其自身的加权总量也达到这个尺度。对于任意稀疏子集，只断言绝对上界。不能凭相位质量推断[上轮式 (1)](681-positive-mode.md)中包含实际核和列权的余项也大。

下一步将行盒分段，每段改用独立投影。先核算各段内 $`h^2w`$ 的原像方差，合计移出部分的损失，检验能否保持上轮的单段秩。

[PhaseMassB.lean](../lean/PhaseMassB.lean) 的 `B33.bphasemass_two`、`B33.bphasemass_collision`、`B33.bphasemass_ratio`、`B33.bphasemass_window`、`B33.bphasemass_center` 核验碰撞部分的二矩插值、重数比较、两种归一化中的合计尺度、全窗与中心指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/PhaseMassB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
