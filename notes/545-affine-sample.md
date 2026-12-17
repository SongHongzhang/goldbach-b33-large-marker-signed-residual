# 在同一仿射坐标中抽取两个相位区间

**第 545 轮，2026-12-17。** 采用[第 543 轮](543-primitive-rows.md)的矩形及[第 544 轮](544-phase-mass.md)的位置。令 $`D=B^{29.9}`$。对每个 $`q`$ 等概率选 $`a_q\ne0,b_q\bmod q`$，在该素数所有行上共用。取两个不交的模区间 $`I,J`$，长度均为 $`m=\lfloor q/D\rfloor`$。给位置 $`(s,k)`$ 乘

```math
 H_I(\Phi_s(k))=\frac qm{\bf1}_{a_q\Phi_s(k)+b_q\in I}
```

或相应的 $`H_J`$。原权和单位条件都保留。写 $`A_I(k)=\sum_s f_s(k)H_I(\Phi_s(k))`$，$`A(k)`$ 为未取样和。内积取 $`Q^{-2}`$ 倍全体素数、行对求和，每个位置带 $`1/W_*`$，记范数为 $`\|\cdot\|`$。令

```math
 L=\sup_{\text{原权}}\mathrm{Re}\sum_{k\ne l}
 \langle A_I(k),A_J(l)\rangle .
```

上确界允许零权。则对任意一个中位数，

```math
 \boxed{\sup_{\text{原权}}\left\|\sum_k A(k)\right\|^2
 \ll \mathrm{med}\,L+O_\circ(\mathcal B B^{-0.05}).}
```

这是局部充分条件，尚缺中位数的上界。

## 不放回取样的确切方差

以 $`z(t)`$ 表示单行对上按相位合并的系数，零处补零。对不同 $`t,u`$，两个标签在不同剩余类的有序对上均匀。单点补权均值一，方差 $`q/m-1`$，异点协方差 $`-(q/m-1)/(q-1)`$。所以

```math
 {\bf E}\left|\sum_t z(t)(H_I(t)-1)\right|^2
 =\left(\frac qm-1\right)
 \frac{q\sum_t|z(t)|^2-|\sum_t z(t)|^2}{q-1}.
```

在 $`q=5,7,13,23,41`$，对应 $`m=1,2,4,7,8`$，以 $`z(t)`$ 为 $`t^3+7t+19`$ 的模 31 最小非负代表减 13，遍历共 2364 个仿射变换，以上均值和方差按分数核对一致。只作有限检验。

## 同频率与上确界的次序

固定原权。写 $`X=\sum_k A(k)`$，$`X_I=\sum_k A_I(k)`$。对总和以及逐频率分别用方差式，再用上轮重数二矩，

```math
 {\bf E}\left(\|X_I-X\|^2+\sum_k\|A_I(k)-A(k)\|^2\right)
 \ll_\circ D r_0^2 KL^4\ll_\circ\mathcal B B^{-0.05}.
```

$`J`$ 亦然。原同频率平方由第 534、540、543 轮达标，所以 $`\sum_k\|A_I(k)\|^2`$ 和另一侧在期望中仍够用。对任意复内积空间有

```math
 \|X\|^2\le 2\mathrm{Re}\langle X_I,X_J\rangle+
 2\|X-X_I\|^2+2\|X-X_J\|^2,
```

右减左正是 $`\|X-X_I-X_J\|^2+\|X-X_I\|^2+\|X-X_J\|^2`$。同频率交叉项用两份平方控制。在 $`L`$ 不超过其中位数的事件上积分，事件概率至少一半，误差项可以扩大到全空间。最后才对事先固定的原权取上确界。这里不需要两组取样独立，也不要求每次取样都对所有权近似。

在中心每行对每侧入选位置的期望至多 $`O_\circ(B^{54.1})`$。区间不可任意改为固定斜率下的平移，下一步检查相位集的傅里叶系数能否弥补这一点。

[PhaseFilterB.lean](../lean/PhaseFilterB.lean) 的 `B33.bphfilt_cov`、`B33.bphfilt_var`、`B33.bphfilt_compare`、`B33.bphfilt_mass` 核验仿射取样的协方差、方差、实标量比较及中位数事件的估计。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/PhaseFilterB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
