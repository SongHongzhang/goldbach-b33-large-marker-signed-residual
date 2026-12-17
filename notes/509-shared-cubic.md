# 两个方向共用一个三次多项式

**第 509 轮，2026-12-17。** 在[第 508 轮](508-split-graph.md)的范围内，先把相反的两条路径合成实数，再对两个方向用同一个函数。只需单向上界时，可以先固定原和的极大权。

## 无序对上的实数和

保持[第 486 轮](486-scalar-mean.md)的同对正频率满盒、全部星号限制、局部非零标量对 $`\beta`$ 和端点权 $`\Vert e\Vert_2^2=M`$，$`55.99\le s\le56`$。固定整数 $`N`$。记 $`A_{xy}=\Re C_{x,y}`$。同时反转行路径和两列，星号不变，故 $`C_{y,x}=\overline{C_{x,y}}`$，$`A`$ 对称，$`S=\sum_{x,y} A_{xy}`$ 是原和。

还有 $`A_{xx}=0`$。相同方向给出 $`k'_1 k_2=k'_2 k_1\bmod q`$。两边小于 $`q`$，故为整数等式。模 $`u`$ 取逆，两个局部列点与原点共线，已由[第 484 轮](484-mixed-path.md)移出。直接把上轮已匹配的复数乘积换成实部的乘积一般会改变数值，这里在匹配前合并。

取次数至多三的多项式 $`f`$ 及独立的平面仿射函数 $`L`$，系数按[第 506 轮](506-three-offsets.md)取公共整数，无须可逆。令 $`R=q/l_0`$，$`U_{xy}=R\mathbf1_{0\le L(x+y,xy)< l_0}`$，定义

```math
 Z=q^2\sum_{x\ne y} U_{xy} A_{xy} A_{f(x),f(y)},\quad
 Y^\omega=\sup_{\beta,e}\sqrt{[Z]_+},\quad
 y_0=\frac{\mathrm{med}_\omega\,\mathbb E_{\rm gr}Y^\omega}{M^3P^2}.
```

组平均和置零按[第 471 轮](471-residue-sieve.md)及第 486 轮。写 $`t=2s-107`$。对 $`0<\eta\le8`$ 有

```math
 G(N)\ll y_0^{1/4}+
 \begin{cases}
 B^{-5.5+o(1)} & l_0=q,\\[2pt]
 B^{-t-\eta/16+o(1)} & l_0=\lceil q B^{-50+\eta}\rceil.
 \end{cases}
```

中心处短区间版平均至多取 $`O(B^{80+\eta})`$ 个有序列四元组，补权约 $`B^{220-\eta}`$。均匀模系数下，每个非对角输入命中给定输出和区间的概率是 $`1/(q^2R)`$，换回公共系数只损失常数。

## 先固定原和的极大权

逐组预选使 $`|S|=W`$ 的 $`\beta,e`$。只需比较这个 $`S^2`$ 和相应的 $`Z`$，因为 $`Y^\omega\ge\sqrt{[Z]_+}`$。记 $`r_x=\sum_y A_{xy}`$，由上轮式 (2) 及 $`D=\sum_x d_x^2`$ 得

```math
 \sum_{x,y} A_{xy}^2\ll M^6D^2,\qquad
 \sum_x r_x^2\ll M^6P^2D(X+\rho)^2 .
```

此处 $`X=\lambda/(MP)`$，$`\rho=B^{-11}`$。先取均匀模系数。令 $`F_{xa}=q\mathbf1_{f(x)=a}-1`$，将 $`Z-S^2`$ 分为三部分。

1. $`U-1`$ 项。固定 $`f`$，无序对由和与积唯一确定，故不同对的取样条件两两独立。每对有两个相等的有序项。再对 $`f`$ 平均，二次矩至多 $`2Rq^2(\sum A_{xy}^2)^2`$。
2. 去掉 $`U`$ 后的双中心项 $`\sum_{x\ne y} A_{xy}\sum_{a,b}F_{xa}F_{yb}A_{ab}`$。由四点插值，不同无序对即使共享一点，乘积平均仍为零，因为有一个独立且只出现一次的中心因子。对同一对，内和为 $`q^2`$ 乘 $`A`$ 沿两轴减均值后在两个独立输出处的值。两次投影都不增加平方和。正向和反向相等，二次矩至多 $`2q^2(\sum A_{xy}^2)^2`$。
3. 两个单中心项合为 $`2\sum_{x,a} r_x F_{xa}r_a`$。两点独立给出二次矩上界 $`4q(\sum r_x^2)^2`$。

在 $`q=3,5,7,11`$ 上遍历共 17748 组四系数，取零对角、非对角为 $`((13xy+5x+5y+3)\bmod17)-8`$ 的矩阵。$`R=1`$ 时逐组核对分解，双中心二次矩恰为 $`2q^2`$ 乘原平方和及两次投影后平方和，单、双中心协方差为零。仅为有限等式检验。

## 单向比较

由 $`W\le Y^\omega+\sqrt{|Z-S^2|}`$，换回公共整数后，误差的期望除以 $`M^3P^2`$ 至多

```math
 \ll q^{1/2}R^{1/4}D/P^2+q^{1/4}\sqrt D(X+\rho)/P.
```

令 $`w=\mathbb E_{\rm gr}W/(M^3P^2)`$。在组平均不超过中位数的事件上平均，沿用上轮的柯西和吸收，使用 $`\mathbb E_{\rm gr}D\ll P B^{o(1)}`$ 及 $`\mathbb E_{\rm gr}X^2\ll w+\rho^2`$。记 $`h=B^{85/2}/P`$，$`R_*=\max_q R`$，得

```math
 w\le y_0+O\left(B^{o(1)}(h R_*^{1/4}+\sqrt{h(w+\rho^2)})\right)
 \ll y_0+B^{o(1)}(h R_*^{1/4}+\rho^2).
```

由 $`h\le B^{-32.46}`$ 及 $`h B^{4t}\le B^{-12.5}`$，再用第 486 轮式 (1) 即得结论。未得到双向误差界，仍须证明 $`y_0\ll B^{-4t-\delta}`$，$`\delta>0`$。

这个目标允许逐比值自由选权。下一步回到[第 456 轮](456-product-pair.md)的分离权，先在固定乘积下对一个列变量用柯西，检验倒数差相同的项能否借助两个模数的平均直接控制。

[SharedCubicB.lean](../lean/SharedCubicB.lean) 的 `B33.bshcb_reverse`、`B33.bshcb_cov`、`B33.bshcb_center`、`B33.bshcb_real`、`B33.bshcb_ranges` 核验反向对分类、重数平方界、减均值投影、反转的实部及指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SharedCubicB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
