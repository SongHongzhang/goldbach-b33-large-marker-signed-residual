# 倒数配对留下的支集和六变量相位

**第 335 轮，2026-12-16。** 用[上轮](334-twisted-lift.md)的单侧乘子 $U=B^{13.7}$。写 $h=q-1$， $b=\pm n/w$， $A=b/j^3\bmod q$， $C=A^{-2}\bmod q$。置换取 $\pi(t)=C/t$。以下是纸面归约。

## 只移动大素数的坐标

令 $d_m=\sum_{xy=m}V_1(x/X)V_2(y/Y)$。对模 $q$ 单位 $\xi$，定义

```math
F(\xi)=\frac1r\sum_{m,l}d_m V_3(l/N)
 K_j^*(blm/q^3) K_q(A\xi lm).
```

由于各边和 $m$ 都小于 $q$，不必另加模 $q$ 的单位条件。由中国剩余定理， $F(1)=s$。以 $b_m(\xi)$ 表示将上式按 $m$ 分组的第 $m$ 项乘以 $M$。上轮的 $G,H$ 用这些系数构造，分别记为 $G_\xi,H_\xi$。不删 $p\mid l$。设

```math
L(\xi)=h\sum_{t\ne0}G_\xi(t)\overline{H_{\xi^{-1}}(C/t)} .
```

这些移位恰好对应模 $r$ 上一些不同的单位移位。[第 327 轮](327-ratio-steps.md)的单行界适用于任意单位，系数的平方界因而一致。对每个模数对先选误差最大的 $\xi$，再用上轮分离两列的估计，即有

```math
\mathbb E E_{qj}\ll B^{-0.047},\qquad
E_{qj}=\max_\xi |L(\xi)-F(\xi)\overline{F(\xi^{-1})}| .
\qquad (1)
```

用 $h$ 作前因子使常数项恰好相等。特别地， $L(1)$ 在此精度内给出所需平方。

## 精确计算留下的频率

将固定 $l$ 的长边权记为

```math
w_l(u)=\sum_{m\equiv u\bmod q}d_m K_j^*(blm/q^3).
```

固定 $p,l,l'$，在 $L$ 中先提出 $h V_3(l/N)\overline{V_3(l'/N)}/(P r^2)$。余下的是

```math
\sum_{t\ne0} W(t) K(A\xi t),\qquad
W(t)=w_l(t/p)\overline{w_{l'}(C/t)},\quad
K(z)=K_q(lz/p)\overline{K_q(l'/z)} .
```

两个核的参数乘积为 $ll'/p$。但 $W$ 要求 $pmm'\equiv C\bmod q$，因此即便在 $\xi=1$ 时也不能用完整单位群代替实际支集。固定 $m,p$ 时，至多 $16M$ 个 $C$ 使得 $m'$ 在原区间内。即使只让 $C$ 走所有非零平方，这个上限仍是群大小的一个省幂比例。这里指出的是换元留下的条件，没有断言实际整数的移位一定不利。

用 $\widehat L(\eta)=h^{-1}\sum_\xi\overline{\eta(\xi)}L(\xi)$。对上面这份余和，换 $z=A\xi t$，变换结果恰为

```math
\frac{\eta(A)}h\left(\sum_t W(t)\eta(t)\right)
\sum_z\overline{\eta(z)} K(z).
\qquad (2)
```

最后一因子有精确的六变量表达式

```math
\frac{\eta(l/p)}{q^2}
\sum_{x_1\cdots x_6=-ll'/p}^{*}
\overline{\eta(x_1x_2x_3)}\,e_q(x_1+\cdots+x_6).
\qquad (3)
```

确实，每个三阶核按三个单位之积展开。共轭后将后三个变量全部变号。前三个变量之积是 $lz/p$，后三个变量之积是 $-l'/z$。这也说明为何主频下仍有六个加性相位，不能按高斯和的模平方消掉它们。

## 可以整体舍弃一段频率

对每个 $q,j$，选乘法特征群的任意生成元，允许 $\mathcal I$ 为沿它连续的至多 $B^{68.9}$ 个特征。则

```math
\boxed{\mathbb E |s|^2
=\mathbb E\,\Re\sum_{\eta\notin\mathcal I}\widehat L(\eta)
+O(B^{-0.046}).} \qquad (4)
```

这里用[第 300 轮](300-conductor-mean.md)的区间最大均方。记 $T=MN$， $R=QJ$。按共同倍比尺度取长度上限，其积为 $O(T)$。三次分部求和支付对数幂。由于 $r=qj$ 由最大素因子唯一分解，允许把 $\xi$ 扩充到全部模 $r$ 单位移位，故

```math
\mathbb E\frac1h\sum_\xi |F(\xi)|^2
\ll B^{o(1)}\frac{(R^2+T)T}{R^3 Q}
\ll B^{-68.999}.
\qquad (5)
```

设 $D(\xi)=\sum_{\eta\in\mathcal I}\overline{\eta(\xi)}$。显然 $\max|D|\le|\mathcal I|$，而 $h^{-1}\sum|D|\ll\log q$，因为生成元的取值走遍全部 $h$ 次单位根，在第 $i$ 个非平凡根上几何和的模至多为 $O(h/\min(i,h-i))$。所以

```math
\left|\sum_{\eta\in\mathcal I}\widehat L(\eta)\right|
\le E_{qj}\frac1h\sum_\xi|D(\xi)|
 +\frac{|\mathcal I|}h\sum_\xi |F(\xi)|^2 .
```

第二项用了倒数置换和柯西。由 (1)、(5) 并在 $1$ 处反演，得到 (4)。同一证明也允许满足上述两项范数界的其他集合，例如任意不超过此大小的子群陪集，其归一化一范数为一。没有对任意散布的同样多个特征证明这个删项界。

下一步检验 (5) 中扩充小模数坐标所付的代价。若能在固定 $j$ 时把右侧改进为 $B^{o(1)}T/R^2$，可删长度会由约 $B^{69}$ 提高到约 $B^{80}$。仍须控制其余频率的有符号合计。

[InverseMask.lean](../lean/InverseMask.lean) 的 `B33.inv_pair`、`B33.inv_swap`、`B33.inv_factor`、`B33.inv_filter`、`B33.inv_budget` 核验倒数换元、对合、乘法变换的分离、频率截断误差与指数范围。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/InverseMask.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
