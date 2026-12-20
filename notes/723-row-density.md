# 对实际行的倒数相位先扣除均匀项

**第 723 轮，2026-12-20。** 在[第 722 轮](722-row-masks.md)的每个保留素数和小分母上，单个位置的区间可以再放宽。定义

```math
 \omega=\kappa-\frac{x+\ell-d+p+0.10}{2},\qquad
 \zeta=\max(0,2(\nu-\omega)),\qquad Z=B^\zeta .
```

则逐行移出后，任意长 $`\lfloor qu/(MZ)\rfloor`$ 的模区间内，实际 $`\alpha/(hr)`$ 至多有 $`O_\circ(K/M)`$ 个保留频率。中心 $`\omega=3.95,\ \zeta=1.3`$，长度指数由 $`64.3`$ 提至 $`67.6`$。当 $`\omega\ge\nu`$ 时达到平均密度尺度。这里 $`M=B^{p+0.10}`$，沿用第 722 轮的投影和重选分母，不要求不同素数使用同一个有理参数。

## 非零谐波的重数

置 $`m_*=qu,\ J=\lceil MZ\rceil`$。由[第 513 轮](513-shift-range.md)与[第 688 轮](688-mode-limit.md)的参数，

```math
 \omega>3.944,\quad \omega>r_0/2\ge\delta',\quad
 \zeta< 1.35,\qquad HJ=o(q).
```

前三项代入线性式即可。最后用 $`d\le54,\ p+0.10< 27.13,\ x\ge84.99999`$。取全部单位行和第一频率满盒 $`I_u`$。令

```math
 S(t)=\sum_{r\in I_u} e_{m_*}(t/r),\qquad
 R(t)=\#\{(h,j):1\le j< J,\ \alpha j/h=t\bmod m_*\}.
```

若两对同值，则 $`jl=j'h`$ 为整数等式，因为交叉差模大素数为零且绝对值小于它。对 $`j,l`$ 固定，非零积 $`jl`$ 只有约数级种分解 $`j'h`$，故

```math
 \sum_t R(t)^2\ll_\circ HJ .
```

不必将 $`j`$ 限成单位。排除 $`j=0`$ 是必要的。

另一方面，按[第 676 轮](676-arc-strips.md)在全部 $`m_*`$ 个剩余类上正交。每个存活的倒数等式也模 $`q`$ 成立。保留素数已在第 688 轮筛去仅模相等的归一化能量超过一者，有理等式按因子数估计。因此逐个保留的 $`q,u`$ 有

```math
 \sum_t |S(t)|^4\ll_\circ m_* K^2,\qquad
 \sum_h\sum_{1\le j< J}|S(\alpha j/h)|^2
 \le\left(\sum_t R(t)^2\sum_t |S(t)|^4\right)^{1/2}
 \ll_\circ K\sqrt{HJm_*}. \qquad (1)
```

后一个不等式的两份求和各自独立。没有对每条行分别使用完整四矩。

## 重段的每个点多付一个因子

对每个 $`h`$ 取圆周上的点 $`y_r=(\alpha/(hr)\bmod m_*)/m_*`$，点数 $`n_u=|I_u|`$。用[第 721 轮](721-inverse-density.md)的费耶尔核 $`F_J`$，写 $`P_h(y)=\sum_r F_J(y-y_r)`$。将圆等分成 $`8J`$ 段，设一段有 $`t`$ 个点。当

```math
 Jt>4Z\max(n_u,K)
```

时，移出该段全部频率。该段上 $`P_h\ge Jt/2`$，所以它给方差积分的贡献至少为

```math
 (Jt/2-n_u)^2/(8J)\ge KZt/32 .
```

其余段每段至多 $`O_\circ(K/M)`$ 个点，所称区间只跨有界段数。记移出集为 $`E_h`$。对行合计，先用有限傅里叶展开扣掉常数项，再用 (1)，

```math
 KZ\sum_h |E_h|\ll\sum_h\int_0^1|P_h(y)-n_u|^2\,dy
 \ll \sum_h\sum_{1\le j< J}|S(\alpha j/h)|^2
 \ll_\circ K\sqrt{HJm_*}.
```

从而

```math
 \frac1{HK}\sum_h |E_h|
 \ll_\circ \frac{\sqrt{Mm_*/H}}{K\sqrt Z}
 \ll_\circ B^{-\omega-\zeta/2}
 \le B^{-\max(\nu,\delta')}.
```

这同时支付原和移出和同乘子块的投影两项费用。取 $`Z=1`$ 时本估计在中心只给指数 $`-3.95`$，投影已够，原和所需的 $`-4.6`$ 还差 $`0.65`$。这只是目前估计的差距。

以上每次只控制一个位置。两位置在方差中共用一个末端时，倒数项的系数是两行系数之差。下一步在这些差上保留两行平均，检验能否减小逐差计数的损失。带权循环上界仍未证明。

[RowDensityB.lean](../lean/RowDensityB.lean) 的 `B33.browdensity_collapse`、`B33.browdensity_energy`、`B33.browdensity_fee`、`B33.browdensity_window`、`B33.browdensity_center` 核验分数碰撞的整数提升、重数与四矩的柯西、重段费用、余窗线性界和中心指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RowDensityB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
