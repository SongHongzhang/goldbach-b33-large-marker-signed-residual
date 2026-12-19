# 零均值相位权控制一批行方向

**第 679 轮，2026-12-19。** 使用[第 640 轮](640-row-lift.md)的同一有限列权。先在完整的倒数差空间里估计相位矩阵的算子范数，再限制到实际的两频率。由此可以移出真实两核相关的部分行方向。这里不先删[上轮](678-row-cells.md)中行数过多的小段。

## 完整相位矩阵

沿用[第 677 轮](677-residue-strips.md)的参数及单位条件，取 $`c_0>2\gamma`$。固定 $`q,u`$，令 $`m=qu`$。保留原行盒内与 $`m`$ 互素的非零行。行集可以先缩小，但须对所有倒数差共用。设 $`P`$ 是第 640 轮模 $`m`$ 上的三角函数之差。对任意复行权有

```math
 \boxed{\sum_{X\bmod m}\left|\sum_h z_h P(X/h)\right|^2
 \ll_\circ Q\sum_h |z_h|^2.} \qquad (1)
```

注意 $`X`$ 不限于单位。即使只有一行，左侧也达到右侧的尺度，因为 $`P`$ 在原点附近长为常数倍 $`q`$ 的区间上有正下界。

令 $`b_j=m^{-1}\sum_s P(s)e_m(-js)`$。由第 640 轮的几何和式和 $`R\asymp Q`$，对中心代表有

```math
 b_0=0,\qquad |b_j|\ll\min(1/L,L/j^2)\quad(j\ne0).
```

若保留非零均值，常数向量可能带来行数因子。对 $`J\le|j| < 2J`$ 的一段记上述上界为 $`b(J)`$。完整正交要求

```math
 jl-j'h=m t,\qquad |t|\ll_\circ HJ/m.
```

固定 $`h`$ 后选 $`j'`$ 和 $`t`$，非零整数 $`j'h+mt`$ 的分解给出 $`j,l`$。整数不可能为零，因为 $`h`$ 可逆且 $`j'`$ 不为零模 $`m`$。所以每端的碰撞次数均至多 $`O_\circ(J(1+HJ/m))`$。两倍乘积用两端平方和支配，得到本频段的二矩上界

```math
 O_\circ\left(m b(J)^2 J(1+HJ/m)\sum_h |z_h|^2\right).
```

当 $`J\le L`$ 时用 $`HL\ll m`$。当 $`J\ge L`$ 时，括号中的系数至多常数倍 $`mL^2/J^3+HL^2/J^2\ll m/L`$。对数个频段用三角不等式合计，得 (1)。这个证明保留了高频的非零进位。

## 限回频率对

先去掉同频率，再移出[第 678 轮](678-row-cells.md)中模 $`m`$ 的倒数差相等而有理值不同的全部频率对。其贡献至多 $`O_\circ(B^{-p-0.10})`$。具体地，在被移出的对中，整除例外 $`h\mid A(r'-r)`$ 直接用 $`O_\circ(1/H)`$，其余按上轮 $`\delta_1`$ 的证明。**保留对中不删这些行**，故相位权仍完整。

记保留的有序对集为 $`E_{qu}`$，包含 $`r\equiv r'\bmod g`$ 和实际单位条件。令

```math
 X_{rr'}=\alpha(1/r-1/r')\bmod m,\qquad
 V(h;r,r')=P(X_{rr'}/h),\qquad
 U(h;r,r')=T_h(r,r').
```

两者均是行对频率对的矩阵。每个 $`X`$ 对应的列至多约数级个，故由 (1) 有 $`\|V\|_{\rm op}^2\ll_\circ Q`$。另一方面由第 677 轮式 (3)，

```math
 \|U\|_{\rm HS}^2\ll_\circ HK^2(Q/K^3+\theta/g)
 \ll_\circ HK^2\theta/g .
```

原频率权 $`\overline{\beta_{u,r}}\beta_{u,r'}`$ 和常数倍 $`m/(RL)`$ 放在列端，不依赖行。故两个界都允许各列再乘模长至多任意小幂的系数。

## 投影与原和

给每组 $`q,u`$ 选择行空间上的正交投影 $`\Pi`$，秩至多

```math
 D_*=\frac{g\rho H K^2}{QL^2}=\frac{g\rho}{L^2\theta^2}.
```

可在看到两矩阵后作选择。在保留对上，将 $`U`$ 换为 $`(1-\Pi)U`$，原单侧平方在每组中除以 $`HK^2`$ 的改动至多

```math
 O_\circ\left(\frac{\|U\|_{\rm HS}\|\Pi V\|_{\rm HS}}{HK^2}\right)
 \ll_\circ\sqrt{\frac{\theta}{g}\frac{D_*Q}{HK^2}}
 =\frac{\sqrt{\theta\rho}}L=B^{-p-0.10}. \qquad (2)
```

这里把列权放在 $`V`$ 一侧并按内积方向共轭，使用了 $`\|\Pi V\|_{\rm HS}^2\le D_*\|V\|_{\rm op}^2`$。剩余式只需估实部上界，投影后无需假定逐列非负。对右侧频率对空间的正交投影也有同样的估计，此时须先说明列权在哪个矩阵内，再在配对中移动投影。

全窗 $`14.74 < \log_B D_* < d`$，中心 $`D_*=B^{14.8}`$。例如可移出 $`U`$ 的前若干个左奇异向量，或者把行分成至多 $`D_*`$ 组，在每组内减去各列的平均。结论不要求这些组在行盒中连续，但所有列共用同一分组。若先按 $`X`$ 各自删去重段，就不再直接具备 (1) 的卷积形式。

仍需控制投影后的带符号和。下一步检验在限制到短频率列以后，能否利用 $`P`$ 的变换系数非负，把相位矩阵的行内积改写成一个短和的模平方，进一步改进部分奇异值的估计。

[PhaseFrameB.lean](../lean/PhaseFrameB.lean) 的 `B33.bphaseframe_ends`、`B33.bphaseframe_nozero`、`B33.bphaseframe_tail`、`B33.bphaseframe_projection`、`B33.bphaseframe_cost`、`B33.bphaseframe_window` 核验双端次数合计、零乘积排除、高频尾界、投影平方求和、归一化及全窗指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/PhaseFrameB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
