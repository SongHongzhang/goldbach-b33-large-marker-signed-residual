# 在原大素数上同时匹配两个有理方向

**第 498 轮，2026-12-17。** 保留[第 486 轮](486-scalar-mean.md)全部限制和同对正频率满盒。按[第 457 轮](457-ratio-cost.md)，列的两个比值满足

```math
 x=k'/k,\qquad w/w'=\tau^2 x\pmod q .
```

在模 $`q`$ 下取均匀独立的 $`a,b`$，乘权

```math
 W=q\mathbf1_{x_2=a x_1+b} .
```

因此 $`w_2/w'_2=a w_1/w'_1+\tau^2 b`$ 也同时成立。给定第一方向，另一个方向唯一。因 $`K^2< q`$，每个方向在两侧都至多有一种既约正分数表示。若存在，所有整数列由这两个既约分数各乘一个正整数得到，须继续检查盒与互素条件。

## 平均只有对角量级的重复

用 $`d_x`$ 表示方向重数，记 $`D=\sum_x d_x^2`$。即使放开小素数互素条件，对每个 $`q`$ 也有

```math
 \mathbb E_\tau D\ll B^{o(1)}P,\qquad P=K^4/Q . \qquad (1)
```

两个列的第一方向相同，交叉相乘是整数等式。第二方向也相同，给出另一组独立整数等式。每组按一边乘积及其因子数计至多 $`K^{2+o(1)}`$ 种。给定八个整数后 $`\tau`$ 至多两种，故得 (1)。只按第一方向而未联动第二方向时不能这样计数。

## 任意列对系数

固定三行及两个局部标量。将模长至多一的列对系数按方向对合并为 $`A(x,y)`$。乘权后与原和的差记为 $`Z`$。两不同输入的像独立均匀，相同输入只命中一个输出。故

```math
 \mathbb E_{a,b}|Z|^2
 =q\sum_{x,y}|A(x,y)|^2-\sum_x\left|\sum_y A(x,y)\right|^2
 \le qD^2 . \qquad (2)
```

可在每组预先只选参数集 $`\mathcal A`$，占比 $`\theta\ge B^{-24}`$，再在其中均匀取样。均方根上界变为 $`\sqrt{q/\theta}\,D`$。例如可取所有非零斜率与一段长度 $`\lceil 2qB^{-24}\rceil`$ 的平移。中心全参数平均非零列对数至多 $`O(P^2/q)=O(B^{65})`$。在上述子集上总权的平均仍为 $`O(P^2)`$，这里还须对原组平均，对全一系数用 (2) 即可。

令 $`T`$ 为端点权与标量固定后带权五重和模长在所选集合的中位数，再对权和标量取上确界。按[第 497 轮](497-cross-triple.md)，先用三角不等式合并各组三行的均方根上界。除以 $`M^3P^2`$ 后平均误差至多

```math
 B^{o(1)}\sqrt{Q/\theta_0}/P,\qquad
 \theta_0=\inf\theta .
```

取 $`\theta_0\ge B^{-24}`$ 时至多 $`B^{-20.46+o(1)}`$，全参数时至多 $`B^{-32.46+o(1)}`$。所以

```math
 G(N)\ll B^{-5.11+o(1)}
  +\left(\mathbb E T/(M^3P^2)\right)^{1/4}.
```

四次方内的所需节省为严格超过 $`4(2s-107)\le20`$。取样只提供充分条件，没有得到 $`T`$ 的目标上界。下一步用全参数情形的余量，在已匹配方向上再取一次样，把小素数相位放进一个短区间条件。

[DualRatioB.lean](../lean/DualRatioB.lean) 的 `B33.bdqrz_ratio`、`B33.bdqrz_transfer`、`B33.bdqrz_variance`、`B33.bdqrz_tail`、`B33.bdqrz_ranges` 核验比值转换、仿射联动、方差放缩、子集代价及三个指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/DualRatioB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
