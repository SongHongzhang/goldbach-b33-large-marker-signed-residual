# 哪些奇异值的配对还需要四次矩形

**第 565 轮，2026-12-17。** 细分[上轮](564-spectral-cut.md)的第一列矩阵。对列对数指数 $`8.8`$ 至 $`11.4`$ 的部分，含有一端小奇异值的交叉项也可以移出。整个中段还有一个依赖两端奇异值乘积的删项。

## 两个条件

分 $`C_q\asymp T=B^\tau`$ 的倍比段，$`5.5\le\tau\le11.4`$。上轮矩阵 $`X`$ 的列已经归一到范数至多一。将 $`X^*X`$ 的特征值按 $`[0,2]`$ 和其上的倍比段分开，令 $`X_\lambda`$ 为右乘对应谱投影的矩阵，$`\lambda`$ 是该段上端。另一端上标用 $`\mu`$。这些参数是**奇异值的平方**所在区间的上端。

只需在以下两个条件同时成立时检验四次矩形：

```math
 \boxed{\lambda\mu>B^{2\tau-10.2},\qquad
 \min(\lambda,\mu)>2 B^{2\tau-17.6}.} \qquad (1)
```

这里第二个条件在 $`\tau<8.8`$ 时自动成立。每对谱段独立调权，仍然使用上轮的 $`\Phi`$ 分层。

第一个条件来自 $`\|X_\lambda\|_{\rm op}\le\sqrt\lambda`$。逐列对的二次型至多付 $`O_\circ(KL^2\sqrt{\lambda\mu})`$。对本段列对合计，相对目标至多

```math
 \ll_\circ \frac{B^p\sqrt{\lambda\mu}}{TL^2}.
```

若第一个条件失败，指数至多 $`p-5.1-2\ell<-0.07`$。剩余谱段至少一端的上端大于二。上轮式 (2) 对任意一个大谱段仍适用，故该轮式 (4) 及后面的重复项论证对每个保留的矩形均成立。谱段总数仅对数级。

## 一端使用原平方

令 $`\lambda\le\mu`$。对 $`\lambda`$ 端用算子范数，对 $`\mu`$ 端使用

```math
 X_\mu^* X_\mu\preceq X^* X .
```

该式是对单个矩阵的谱投影比较。先用三角不等式提出局部平均，固定两份局部变量，才对第二端在 $`k`$ 上取平方。对同一个向量 $`D_{h,\xi,w}\gamma_h`$ 使用上述比较，故可直接恢复该端固定局部变量的完整平方。这里不将谱投影与对角矩阵交换，也不将不同局部变量的投影当成同一投影。

沿用[第 561 轮](561-endpoint-energy.md)的 $`D=K/T,E=H^2D^2/Q,J=1+D/\sqrt H`$。在各边、共同倍数和素数上用柯西。第一端的平方除以 $`K L^4`$ 后至多 $`O_\circ(\lambda/L^2)`$，行边的平均数至多 $`O_\circ(E)`$。第二端把共同倍数放宽到完整盒，按该轮 (1) 用延拓数计重。因而相对成本至多

```math
 \ll_\circ \frac{B^p}T\frac{\sqrt\lambda}L\,\mathcal A^{1/2},
 \qquad
 \mathcal A=\frac1E\left\langle\sum_{h,a}d_q(h,a)
 \mathbb E_\xi A_{q,\xi}(h,a)\right\rangle .
```

$`A_{q,\xi}`$ 取第 561 轮的 $`A_q`$ 定义，但用固定局部变量的和。对固定变量的平方取平均正是该轮证明中凸性之后的量。

## 第二列取二十四次完整矩

只在 $`8.8\le\tau\le11.4`$ 估计 $`\mathcal A`$。[第 563 轮](563-two-divisors.md)的完整矩公式取 $`m=12`$，两分母清分母计数仍适用。因 $`d+\kappa-\tau<x-2`$，可继续用[第 562 轮](562-edge-triangle.md)的完整模数提升。第二列的新上界为

```math
 \left\langle\sum_{h,a} (G')^{12}\right\rangle
 \ll_\circ Q/T^{12}+L^{-2}.
```

用 $`d_q^2,d_q,F^3,(G')^{12}`$ 的 $`5/24,14/24,4/24,1/24`$ 次幂，得到

```math
 \mathcal A\ll_\circ L^{-2}+
 \left(\frac{DJ}{EL^2}\right)^{1/6}
 \left[L^{-1}+\left(\frac JE(Q/T^{12}+L^{-2})\right)^{1/24}\right].
```

若第二个条件失败，$`\sqrt\lambda/T\ll B^{-8.8}`$。置 $`m_0=\max(x-2d-\kappa+\tau,x-5d/2)`$ 及 $`c_1=p-8.8-\ell+(m_0-2\ell)/12`$。三个相对指数满足

```math
 p-8.8-2\ell<-3,\qquad c_1-\ell/2<-3,\qquad
 c_1+\frac{m_0-\kappa+\tau+\max(x-12\tau,-2\ell)}{48}<-0.08 .
```

这就证明了第二个删项。两次删项都在原二次型上作出，之后重新取迹。条件 (1) 内的四次矩形以及小列对数上的四次循环仍未证明。

此外，若 $`\mu\ge\lambda`$ 且 $`\mu>2`$，上轮 (4) 的右边可把两端 $`\Phi`$ 之和换成 $`O((\lambda/\mu)\Phi_q(h'))`$，其中 $`h'`$ 对应 $`\mu`$。因为

```math
 \|X_\lambda^*X'_\mu\|_{\rm HS}^2
 \le\lambda\|X'_\mu\|_{\rm HS}^2
 \le (2\lambda/\mu)\,\mathrm{tr}(((X'_\mu)^*X'_\mu)^2).
```

下一步检验大奇异值的子空间在不同端点上的重叠，先从同一端点只遇到少数行方向的部分开始。

[PairBandB.lean](../lean/PairBandB.lean) 的 `B33.bpband_contraction`、`B33.bpband_tail`、`B33.bpband_mix`、`B33.bpband_norm`、`B33.bpband_budget` 核验投影比较所用的单调性、单段特征值比较、四因子配比、归一化及截点余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/PairBandB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
