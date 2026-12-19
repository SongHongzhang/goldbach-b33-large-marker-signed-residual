# 两个乘积坐标上的二阶核四次矩

**第 631 轮，2026-12-19。** 沿用[第 513 轮](513-shift-range.md)的参数，$`6a+4c+\gamma<5.1`$。固定素数 $`q`$ 和公共单位，令 $`c_0=b^2/g^2\bmod q`$。固定每个 $`h`$，矩阵行列改用有符号非零短频率 $`k,w`$，取整盒，互素限制放在权里。写

```math
 M_h(k,w)=K^{-1}\mathcal K_q(c_0/(h^2kw)),\qquad
 \mathcal K_q(z)=q^{-1/2}\sum_{x\ne0}e_q(x+z/x).
```

这里 $`K`$ 是频率长度尺度。与[上轮](630-kernel-isometry.md)的矩阵方向不同。四次范数的四次方是奇异值四次方之和。允许任意小幂损失，逐素数有

```math
 \boxed{\frac1H\sum_h\|M_h\|_{\rm op}^2
 \ll_\circ\left(\frac1H\sum_h\|M_h\|_4^4\right)^{1/2}
 \ll_\circ \frac{\sqrt Q}{H^{1/4}K}.} \qquad (1)
```

在[第 514 轮](514-scale-window.md)的 $`A`$ 中展开 $`D_g`$，固定 $`h,u,v,\xi`$ 后，两个相位和两个局部核分别乘到对应列权上，两列欧氏范数至多 $`O_\circ(\sqrt K)`$。于是 $`A\ll_\circ H^{-1}\sum_h\|M_h\|_{\rm op}`$。(1) 左侧再按素数平均若比 $`B^{-p}`$ 小固定幂就够。中心 $`(x,d,\kappa,p)=(85,51,40,27)`$ 时 (1) 只给 $`B^{-10.25}`$。

## 完整四重相关

暂用 $`a,b,c,d`$ 表示非零域元素。二次特征 $`\eta`$ 在零处取零，置

```math
 R_{ab}(s)=\eta((s-a-b)^2-4ab),\qquad
 f_{ab}(z)=\mathcal K_q(az)\mathcal K_q(bz).
```

有精确公式，求和包括零，

```math
 \sum_z f_{ab}(z) f_{cd}(z)
 =q{\bf1}_{a=b}{\bf1}_{c=d}+\sum_s R_{ab}(s)R_{cd}(s)-1-3/q. \qquad (2)
```

对 $`f`$ 作未归一负号加法变换，保留 $`a/x+b/y=\lambda`$，权为 $`e_q(x+y)`$。零频为 $`q{\bf1}_{a=b}-1`$。其余频率令 $`t=\lambda x-a`$，则 $`x=(a+t)/\lambda,\ y=b(a+t)/(\lambda t)`$，取遍除 $`0,-a`$ 外所有 $`t`$。固定 $`s=a+b+t+ab/t`$，允许 $`-a`$ 时原像数是 $`1+R_{ab}(s)`$。删掉该点即减一，故变换为

```math
 \sum_s R_{ab}(s)e_q(s/\lambda)-1.
```

由计数 $`\sum_s R_{ab}(s)=-1`$，又 $`R_{ab}(0)=1-{\bf1}_{a=b}`$。非零频率上两份字符和的共轭内积为 $`q\sum R_{ab}R_{cd}-1`$，单份总和为 $`qR_{ab}(0)+1`$。加回零频再除以 $`q`$，由核实值得 (2)。

若两个无序对不同，两个首一二次式各有两个不同根，且不能完全重合。乘积有单根，至多四个不同根。用[乘法特征 Weil 界，定理 A.1](https://www.cambridge.org/core/journals/forum-of-mathematics-sigma/article/subgraphs-of-the-projective-norm-graph/0E40F7783A6A1E41E4D7285DCEDB6DDB)，取奇素域、阶二特征、首一非平方多项式及常数一，特征和至多 $`3\sqrt q`$。所以除四个参数可两两配等外，完整相关为 $`O(\sqrt q)`$，配等时为 $`O(q)`$。限制到非零 $`z`$ 只扣去 $`q^{-2}`$。

在 3 至 31 的全部十个奇素数上，按每对内部和两对之间的交换对称，枚举 252032 组参数比较 (2)，最大绝对误差小于 $`4\cdot10^{-14}`$。这只检查有限公式。

## 先只补全一个变量

固定 $`k\ne k'`$，对 $`z\ne0`$ 合计

```math
 \left|\sum_w \mathcal K_q(z/(kw))\mathcal K_q(z/(k'w))\right|^2 .
```

展开后，可配等的 $`w,w'`$ 只有 $`w'=w`$ 或 $`k'=-k,\ w'=-w`$，总和至多 $`O_\circ(qK+\sqrt q K^2)\ll_\circ qK`$。代入 $`z=c_0/h^2`$ 时每值至多两次。相同行直接用[第 441 轮](441-prime-pair-phase.md)的二阶和界。四次迹平均至多 $`O_\circ(Q/(HK))`$，开根后中心只省 $`B^3`$。

## 再同时保留两个乘积

令 $`T(x,y)`$ 计 $`(h^2 k,h^2 k')=(x,y)\bmod q`$ 的三元组，令

```math
 C(x,y)=\sum_w\mathcal K_q(c_0/(xw))\mathcal K_q(c_0/(yw)).
```

在非零坐标上，四次迹总和正是 $`K^{-4}\sum T|C|^2`$。碰撞使 $`k/k'=l/l'`$，因 $`K^2=o(q)`$ 也是有理等式。按交叉乘积及约数界，至多 $`O_\circ(K^2)`$ 组。给定首行后次行至多两个，故 $`\sum T^2\ll_\circ HK^2`$。

将 $`\sum_{x,y}|C|^4`$ 按四个 $`w`$ 展开。两坐标各给一份相同的完整四重相关。至多 $`O_\circ(K^2)`$ 个四元组可配等，其余用 (2)，得

```math
 \sum_{x,y}|C|^4\ll_\circ Q^2K^2+QK^4\ll_\circ Q^2K^2.
```

两式用柯西相乘开根再除以 $`HK^4`$，即得 (1)。下一步保留小模数与实际局部平均，检查能以这条迹界处理多少奇异方向。

[DilationMomentB.lean](../lean/DilationMomentB.lean) 的 `B33.bdilm_fibre`、`B33.bdilm_quadratic`、`B33.bdilm_parseval`、`B33.bdilm_collision`、`B33.bdilm_trace`、`B33.bdilm_budget` 核验变换的分式、二次判别式、正交常数、碰撞消元、四次迹归一化与中心指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/DilationMomentB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
