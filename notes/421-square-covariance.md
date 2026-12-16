# 二阶和平方的精确协方差与差商异常集

**第 421 轮，2026-12-17。** 在[上轮](420-frame-mask.md)分开的第二端上，先忽略两端间的符号，计算实际核自身的能量。整个差商区间短于一个周期，这里仍可只用完整周期的二次矩。

## 一个素数上的等式

设 $v$ 是奇素数， $\chi$ 为其二次特征。令 $a,b$ 为模 $v$ 单位，定义

```math
 Z_a(c)=\mathcal K_v(ac)^2-(v-1)/v .
```

包括 $c=0$，有

```math
 \boxed{\sum_{c\bmod v} Z_a(c)Z_b(c)
 =v\,\mathbf1_{a=b}-\chi(a)\chi(b)-4/v .}\qquad (1)
```

展开两重和。两变量相加为零恰给出已减去的常数。其余写成 $sx,s(1-x)$，得到

```math
 Z_a(c)=v^{-1}\sum_{x\ne0,1}\sum_{s\ne0}
 e_v\left(s+\frac{ac}{sx(1-x)}\right).
```

对第二个因子用 $y,t$。先求 $c$，记 $A=a/(x(1-x)),\ D=b/(y(1-y))$，则 $t=-Ds/A$。余下的 $s$ 和为 $v\mathbf1_{A=D}-1$。所以左边是满足 $A=D$ 的 $(x,y)$ 数目减 $(v-2)^2/v$。

写 $l=b/a$。令 $X=1-2x,Y=1-2y$，须数

```math
 Y^2-lX^2=1-l .
```

若 $l=1$，两直线并集有 $2v-1$ 点。否则有 $v-\chi(l)$ 点。后者可直接数，因 $\sum_X\chi(X^2-d)=-1$ 对每个非零 $d$ 成立，数 $(X-Z)(X+Z)=d$ 即得。两种情形都减去 $X,Y$ 各取正负一的四个点。代回得 (1)。特别对任意复系数有

```math
 \sum_c\left|\sum_a z_a Z_a(c)\right|^2
 =v\sum_a |z_a|^2-\left|\sum_a\chi(a)z_a\right|^2
 -\frac4v\left|\sum_a z_a\right|^2 .
```

## 双方都可排除能量异常的素数对

仍取 $M=jN,\ H=Q/j,\ C=Aj$。取任意一个含有 $\asymp M$ 个整数的集合 $\mathcal M$，其中 $|m|\asymp M$。固定一端素数 $v$ 时，集合允许依赖该素数。对 $|c|\le H$ 定义

```math
 L_v(c)=\sum_{m\in\mathcal M}\mathcal K_v(-Cc/m)^2 .
```

参数 $-C/m$ 互异，差商也互异模 $v$。由 (1)，有

```math
 \#\{c:|L_v(c)-|\mathcal M|(1-1/v)|>M B^{-0.1}\}
 \ll Q B^{0.2}/M\ll H B^{-5.09}.
```

同一估计适用于每项乘有界实权且主项相应改变。用 $c=(p-u)/j$，先固定 $u$ 再固定 $p$ 分别应用。对固定有界多个这样的检验，可在原平方展开后删去任一端失败的整个素数对。由[第 412 轮](412-frame-multiplicity.md)，每对有 $B^{o(1)}M$ 个表示，故代价至多 $O(D_0 B^{-5.08})$。这里不要求素数在每个剩余类中均匀分布。

## 共用投影只能覆盖很少的能量

固定一组 $\mathcal M$，把上轮的 $Y_c$ 限于该组，写成 $Y_{u,p}$。取权 $M/|m|$ 应用上节。合计所有允许的同类异素数对得到

```math
 \sum_{u,p}\Vert Y_{u,p}\Vert^2\gg QHM/(\log Q)^2 .
```

确实[第 417 轮](417-flat-slope.md)给出 $\gg Q/\log Q$ 个允许素数，按模 $j$ 的类用柯西，再减去对角和异常集即可。此处是核本身的能量，没有包括可能消失的权。

设每个素数类列出至多 $R$ 组投影，每组有上轮的形式 $D_c^*P D_c$，秩至多 $d=\lfloor r B^{6.15}\rfloor$，调制由该组决定。允许每一对任取其中一组，记作 $P_{u,p}$。则

```math
 \sum_{u,p}\Vert P_{u,p}Y_{u,p}\Vert^2\ll QHRd .
```

先固定 $p$ 并补齐差商区间。对每一组的标准正交方向，按[第 419 轮式 (1)](419-gap-band.md)，每个方向至多贡献 $O(H)$，因权的平方根在该组坐标上有界。再把各组相加。即使 $R\le B^5$，由 $r\ll B^{5.12}$，覆盖比例仍为 $O(B^{-0.02}(\log Q)^2)$。这排除了用这样一个共用清单吸收第二端几乎全部能量的设想。没有排除每个 $u$ 分别选定的投影，也没有给出两端带符号内积的下界。

小素数检验覆盖从 3 到 101 的 25 个奇素数，共 73700 对有序非零参数。直接以复指数计算 (1) 左边，与右边的最大绝对偏差小于 $1.2\cdot10^{-13}$。下一步对同一素数处的两个不同差商使用乘积的完整变换，检验能否从行向量间的相关估计控制依赖第一素数的投影。

[SquareCovariance.lean](../lean/SquareCovariance.lean) 的 `B33.sqcv_scale`、`B33.sqcv_linear`、`B33.sqcv_conic`、`B33.sqcv_factor`、`B33.sqcv_count`、`B33.sqcv_negative`、`B33.sqcv_density`、`B33.sqcv_scale_budget` 核验齐次换元、强制的第二变量、二次曲线、计数与两个负项、异常比例和指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SquareCovariance.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
