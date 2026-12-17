# 中点处的相位和形式导数

**第 597 轮，2026-12-17。** 考虑[第 595 轮](595-middle-relations.md)的两步路径，使用[上轮](596-joint-square.md)的公共权。给定中点 $`z=(l,m,n)`$，在模 $`q`$ 下写

```math
 X=n/(ml),\quad w=\rho/l^2,\quad
 A=k^{-1}-{k'}^{-1},\quad D=\rho^{-1}-{\rho'}^{-1}.
```

只用在中点有实际表示的联合标签，故 $`k,w`$ 都在有符号短盒中。第一列与第二列的相等项可按第 595 轮移出。现在还可以同时作以下筛选。

- $`AX+D/X`$ 与 $`AX-D/X`$ 各自避开至多 $`B^2`$ 个指定值。两张表可随素数和完整中点任取。
- 对任意非零有符号整数 $`a,b_1`$，若 $`|a|,|b_1|\le B`$，则 $`aAX+b_1D/X\ne0`$。

第一项的加号给出大素数处的中点相位差，略去共用单位及整体符号。减号给出对 $`X`$ 作形式微分再乘 $`X`$ 的结果。把零列入两张表即可排除零值和驻点。这里不把有限域的形式导数当作实区间上的振荡估计。

## 固定一边后有多少邻点

用 $`a,b_1`$ 为上述整数，也包括两张指定值表的系数 $`1,\pm1`$。固定一边后，另一边要解的方程形如

```math
 a n^2/k+b_1 m^2/w=t\pmod q.
```

确实，乘以 $`mnl`$ 即得。若 $`t\ne0`$，用[第 531 轮](531-affine-rectangle.md)的双同时逼近，把方程写成 $`kw=P w+R k`$，其中 $`P,R`$ 都是单位。取 $`J=\lfloor(q/K)^{1/3}\rfloor`$。同时逼近得到 $`1\le d_1\le J^2`$ 以及 $`d_1P,d_1R`$ 的代表 $`u,v`$，二者绝对值均为 $`O(q/J)`$。于是

```math
 (d_1 k-u)(d_1 w-v)=uv+d_1 z_1 q,\qquad
 |z_1|\ll_\circ 1+J^2K^2/q+K/J .
```

右端模素数非零，每个进位只付约数界，故有 $`O_\circ(1+K^{4/3}Q^{-1/3})`$ 个邻点。

若 $`t=0`$，因 $`1+2\ell+\kappa<x`$，有整数等式 $`a n^2w=-b_1m^2 k`$。以 $`m,n`$ 互素，$`m^2\mid a w`$，给定 $`w`$ 后 $`k`$ 唯一。每条关系至多付 $`O_\circ(1+BK/L^2)`$。反向同理。故全部联合关系的两侧度数至多

```math
 \ll_\circ B^2(1+K^{4/3}Q^{-1/3}+BK/L^2).
```

## 不能把零值也按非零值计

用上轮的 $`\beta,e,j`$。先看前两项，由 $`(4\kappa-x)/3<25.02`$，上轮式 (1) 已足够。最后一项保留上轮分段指数，有

```math
 e\le\kappa+25.52,\qquad
 \beta+\kappa+25.52+\kappa-2\ell<-4 .
```

第一式来自 $`j-d-\kappa<20.52`$，两次取最大值的各项均小于 $`30`$。所以零值成本连同 $`B^3`$ 后相对平方预算仍省一幂以上。三个上界都是先开根再作素数平均。

用第 595 轮的直和公式，先扣两张单列表，再对新联合关系只计仍然保留的部分。它是零一矩阵，两侧度数不增，算子范数不超过上述度数上界。最后取首尾不同行块。因此对新保留的路径矩阵 $`P`$ 仍有

```math
 \langle\|Y\|_{\rm op}\rangle\ll_\circ
 \langle\|P\|_{\rm op}^{1/2}\rangle + U B^{-0.005}.
```

这只约束一个中点，不能对任意多步乘积逐处套用。下一步保留小模数上的相位，检验能否进一步减少同一相位的表示数。

[LabelMixB.lean](../lean/LabelMixB.lean) 的 `B33.blabelmix_eval`、`B33.blabelmix_pair`、`B33.blabelmix_div`、`B33.blabelmix_height`、`B33.blabelmix_zero` 核验中点相位、导数、乘积提升及全窗计数余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/LabelMixB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
