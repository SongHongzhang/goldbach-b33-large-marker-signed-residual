# 按最大公因数切去碰撞，控制两频率矩阵的前段奇异值

**第 674 轮，2026-12-19。** [第 673 轮](673-weighted-anchor.md)保留了行和一个频率。现在保留两个频率，先把[第 637 轮](637-pair-collision.md)中只在模素数意义下相等的碰撞移出。借助最大公因数，可以在对角部分保留算子范数，在非对角部分保留平方和。两者使用不同的估计。

## 结论

取同一整盒 $`I=\{r:0 < |r|\le K_0\}`$，$`K_0\ll_\circ K`$。仍限 $`c_0>0`$。沿用上轮任意公共分划的 $`W_h(r,b)`$，对每个素数固定实际行的整个集合。若 $`(h^2r,h^2b)`$ 模素数有另一个不同的整数值对，则把这一项置零。所得矩阵称 $`W_h^*`$，星号在这里表示删项。它逐项非负，但无需半正定。令 $`s_j`$ 为降序奇异值，$`J_h`$ 是非负整数。逐素数有

```math
 \boxed{\sum_h\sum_{j\le J_h}s_j(W_h^*)^2
 \ll_\circ Q+\frac{Q^2}{K^4}\sum_h J_h .} \qquad (1)
```

特别地，每行平均可以取 $`J_*=K^4/(QH)`$ 个方向。中心 $`J_*=B^{24}`$，右侧除以 $`HK^2`$ 为 $`O_\circ(\theta^2)`$。行与方向可在观察矩阵后选择。

## 碰撞条件是方块的和

固定 $`h`$。若 $`(l,t,a)`$ 命中同一模坐标，则 $`ra=tb`$ 是整数等式。写

```math
 \frac tr=\frac ab=\frac uv,\qquad v>0,\quad u\ne0,\quad (u,v)=1 .
```

所以 $`v\mid (r,b)`$，且 $`t=ur/v,\ a=ub/v`$。行条件是 $`h^2v\equiv l^2u\bmod q`$，标记要求 $`h^2v\ne l^2u`$ 为整数不等。对每个 $`1\le d\le K_0`$，在所有满足这些行条件且 $`v\mid d,\ 0 < |u|\le K_0`$ 的约分表示中取

```math
 T_d=\max\left\lfloor\frac{K_0v}{|u|}\right\rfloor ,
```

空集取零。于是标记恰为 $`\max(|r|,|b|)\le T_{(r,b)}`$。反向只需用达到最大值的表示构造 $`t,a`$，两者均在原盒中。行集合可以不连续，但此处必须对整个频率盒一起标记。

用莫比乌斯反演，令 $`P_{d,e}`$ 为投到 $`de\mid r,\ |r|\le T_d`$ 的对角投影。对任一矩阵 $`M`$，只保留标记项的操作满足

```math
 M_{\rm mark}=\sum_{de\le K_0}\mu(e) P_{d,e}M P_{d,e}.
```

固定 $`r,b`$，在 $`d\mid(r,b)`$ 后内和为 $`\sum_{e\mid(r,b)/d}\mu(e)`$，只留 $`d=(r,b)`$。每个非零 $`r`$ 被投影覆盖至多 $`\sum_{d\mid r}\sum_{e\mid r/d}1\ll_\circ1`$ 次。对任意两个单位向量 $`x,y`$，先估每项的双线性式，再对投影索引用柯西，

```math
 |x^* M_{\rm mark}y|\le\|M\|_{\rm op}
 \left(\sum_{d,e}\|P_{d,e}x\|^2\sum_{d,e}\|P_{d,e}y\|^2\right)^{1/2}
 \ll_\circ\|M\|_{\rm op}.
```

故删去标记也只损失任意小幂。一般的逐项删点不能直接用这个结论。

## 分别处理两部分

沿用上轮的同块无序异对矩阵 $`U`$ 和 $`UU^*=V(D+E)V^*`$。限制到 $`X=h^2r,Y=h^2b`$ 的子矩阵乘以 $`2/K^2`$，再加上相同列频率的项即为 $`W_h`$。相同列频率的项逐项 $`O_\circ(1/K)`$，所以删点后算子范数至多 $`O_\circ(1)`$。由上节，$`D`$ 部分删点后算子范数至多 $`O_\circ(Q/K^2)`$。两者合称 $`P_h`$。

记剩余的 $`E`$ 部分为 $`N_h`$。每个未标记的模坐标对只能来自同一对非零整数值，行数至多为首坐标的约数级，频率随之确定。故

```math
 \sum_h\|N_h\|_{\rm HS}^2
 \ll_\circ K^{-4}\|VEV^*\|_{\rm HS}^2\ll_\circ Q .
```

对 $`W_h^*=P_h+N_h`$ 右乘投到前 $`J_h`$ 个右奇异向量的正交投影。相应的平方和至多 $`2J_h\|P_h\|_{\rm op}^2+2\|N_h\|_{\rm HS}^2`$，求和即为 (1)。同一证明允许任意指定的右投影。

## 回代范围

[第 637 轮](637-pair-collision.md)给出的标记比例按素数平均至多 $`O_\circ(H/Q)`$。用 $`W_h\ll_\circ1`$，在原迹一矩的归一化下损失至多此量。它在全窗比 $`\tau`$ 至少小 $`B^{1.76}`$ 倍。$`10.49 < 4\kappa-x-d < \kappa`$，所以 (1) 中的秩范围确实介于一和盒长之间。

当分划只有一块，常数方向本就在 (1) 的范围内。直接用柯西仍只得到 $`O_\circ(\theta)`$，需要的是 $`O_\circ(\theta\rho)`$。下一步把右投影用在分组指示上，允许每行和第一频率分别选取第二频率所在的组，量化可移出的区间数。

有限核对取素数 $`17,31,47,53,67,83,97,101,173,239,401`$，令 $`K_0=\lfloor\sqrt{(q-1)/2}\rfloor`$。分别用 $`1\le h\le\lfloor q/4\rfloor`$ 及 $`1\le h\le\lfloor q/3\rfloor,\ h\not\equiv1\bmod 3`$。对 605 个行实例的 246,524 个位置比较整数原像、最大公因数截点和投影系数，三者完全一致，标记 147,332 个位置。这个实验只核对有限等式。

[GcdSquareB.lean](../lean/GcdSquareB.lean) 的 `B33.bgcdsquare_ratio`、`B33.bgcdsquare_scale`、`B33.bgcdsquare_cut`、`B33.bgcdsquare_packet`、`B33.bgcdsquare_sum`、`B33.bgcdsquare_rank`、`B33.bgcdsquare_window` 核验比例消元、缩放、方块条件、投影求和、平方拆分、秩归一化与全窗指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/GcdSquareB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
