# 改变所有非单位频率也不能缩短原窗

**第 405 轮，2026-12-17。** [上轮式 (3)](404-ray-fourier.md)中的整数权可以按 $q=up$ 折回一个周期。三阶和乘积的有限变换在 $(d,q)>1$ 时为零。这给出一批任意可调的权系数。下面允许每对不同素数独立调整，证明在这个范围里无法压短支集。

## 矩形上的一般事实

设有限矩形 $I\times J$ 的每行、每列均非空， $A$ 为复矩阵， $S$ 为其支集。每行和每列上 $S$ 的占比都不超过 $\eta$。对任意复数 $a_i,b_j$ 令 $Z_{ij}=a_i+b_j$。写 $N_0$ 表示非零项数， $N_1$ 表示模长之和。则

```math
N_s(A+Z)\ge N_s(A)+(1-6\eta)N_s(Z),\qquad s=0,1 .\qquad (1)
```

确实，分别取 $f(z)=1_{z\ne0}$ 或 $f(z)=|z|$。两者均次可加，且在变号下不变。对任意 $i',j'$ 有

```math
Z_{ij}=Z_{ij'}+Z_{i'j}-Z_{i'j'} .
```

故 $f(Z_{ij})$ 至多为本行、本列及全矩形上 $f(Z)$ 的平均值之和。在 $S$ 内求和，每一项至多给出 $\eta N_s(Z)$。在 $S$ 外 $A+Z=Z$，在 $S$ 内用反向三角不等式，即得 (1)。特别地，若 $\eta < 1/6$，任一非零修正都会同时增加这两个量。

对未归一的平方和范数，还可取

```math
\Vert A+Z\Vert _2^2\ge(1-2\eta)\Vert A\Vert _2^2 .\qquad (2)
```

把全局常数分配给行项，使 $\sum_j b_j=0$。行列两项正交。用 $|a_i+b_j|^2\le 2(|a_i|^2+|b_j|^2)$ 得 $\Vert 1_S Z\Vert _2^2\le2\eta\Vert Z\Vert _2^2$。内积只用 $S$ 内的值，柯西后配方即得。也可直接算出最优修正，它是全体平均减去本行平均与本列平均，所得矩阵的行列和全为零。

## 回到素数对

按中国剩余定理取 $I=\mathbb Z/u$， $J=\mathbb Z/p$。对固定非零紧支光滑函数 $W$，令

```math
A_{l\bmod u,l\bmod p}=\sum_{a\in\mathbb Z} W((l+aq)/L_0),\qquad L_0=PT_0 .
```

有限傅里叶频率 $d$ 在两坐标为 $d\bar p\bmod u,d\bar u\bmod p$。故保持所有 $(d,q)=1$ 的系数等价于只改动两条坐标轴，时域的全部自由度正是 $a_i+b_j$。每行至多 $O(1+L_0/u)$ 个非零项，每列至多 $O(1+L_0/p)$ 个。由[第 359 轮](359-ratio-cutoff.md)的尺度，

```math
\eta\ll L_0/(up)\ll B^{-16.29}.
```

原窗有 $\asymp L_0$ 个非零余数，且 $N_1(A),\Vert A\Vert _2^2\asymp L_0$。因为支集所在区间短于一个周期，非零的固定子区间又给出下界。由 (1)、(2)，在这个自由度内不能减少非零余数或绝对值和，平方和相对下降至多 $O(B^{-16.29})$。即使把权放在多个周期上再折回，也不能用更少的整数代表这些余数。平方和结论只针对折回后的矩阵。

这个障碍要求逐个保留单位频率。若利用实际三阶和之间的抵消，仅要求保持一个加权总和，则允许的修正更大。下一步将分数按实轴上的近邻分组，考察同一小区间内所有素数共同受到的限制。

[SparseRay.lean](../lean/SparseRay.lean) 的 `B33.sry_rect`、`B33.sry_triangle`、`B33.sry_sparse`、`B33.sry_gain`、`B33.sry_strict`、`B33.sry_square`、`B33.sry_width` 核验四点关系、复数三角界、任意有限矩形上的稀疏加权求和、增量与严格性、平方配方和尺度。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SparseRay.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
