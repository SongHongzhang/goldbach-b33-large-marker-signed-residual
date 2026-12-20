# 两个位置共用一个末端时的中心代表碰撞

**第 715 轮，2026-12-20。** [第 714 轮](714-quot-bands.md)给 $`hs`$ 分组。现在直接分离中心代表 $`s`$，允许在两条边上分别变号。固定一个端点和 $`s`$ 后，行不再是给定整数的因子。改在两侧方差展开后，对两个位置一起计数。

## 可以重选的系数

写 $`m_*=qu,\ P=NR_0`$。每层每个位置 $`U`$ 选一个模 $`m_*`$ 单位 $`\lambda_U`$，要求在该层模 $`q`$ 两两不同。给异频边配标签

```math
 f(r,U,x)=\lambda_U(1/r-1/x)\pmod {m_*}.
```

各层可以分别选择。两层之间可以排除标签相等，也可以先各作单射再比较。不同事件可以用不同组系数。与[第 712 轮](712-quot-cycle.md)的其余限制并用时，其式 (1) 仍是充分条件。也可只取模 $`q`$ 的标签，用下面证明时将计数所用的 $`m_*`$ 改为 $`q`$。

例如取 $`\lambda_U=A/(Cgh)`$。由[第 711 轮](711-quot-edges.md)每个行值只有一个位置，且行盒短于素数，故系数合格。由 $`u\mid n_h`$，实际 $`s`$ 即标签的中心代表。比较反号用一层标签取负的单射，计算单层方差时仍只比较同号相等。

## 异位置的模双曲线

固定第一端 $`r`$，考虑 $`U\ne V`$ 和共用的最后一端 $`x`$。若 $`f(r,U,x)=f(z,V,x)`$，设 $`D=r\lambda_V/\lambda_U\bmod m_*`$，则

```math
 z(x-r)\equiv D(x-z)\pmod {m_*},\qquad
 D\not\equiv0,r\pmod q .
```

有贡献的边满足 $`r\equiv x\equiv z\bmod g`$。写 $`v=(x-z)/g`$。如[第 708 轮](708-cycle-lift.md)，取 $`T=\lfloor\sqrt{m_*/(Kg)}\rfloor`$ 及 $`1\le b_1\le T,\ |a|\le m_*/T`$，使 $`a\equiv b_1Dg\bmod m_*`$。于是

```math
 b_1 z(x-r)-av=m_*j,\qquad
 |j|\ll_\circ 1+K^{3/2}/\sqrt{m_*g}.
```

固定 $`j`$ 有

```math
 (gb_1z-a)(gb_1(x-r)+a)
 =g^2 b_1 m_*j+gb_1ar-a^2 .
```

右侧模 $`q`$ 为 $`g^2b_1^2D(r-D)\ne0`$，这里 $`T < q`$。因子唯一确定 $`z,x`$，故总对数至多 $`O_\circ(1+K^{3/2}/\sqrt{m_*g})`$。中心用完整模数时指数为 $`12`$。固定 $`x`$ 至多一个 $`z`$，固定 $`z`$ 至多一个 $`x`$，后者用 $`\lambda_U-\lambda_V`$ 模素数非零。交换边的方向，两个标签同时变号，反向计数相同。

## 抽取后的方差

按第 712 轮使用 $`D_r,D_U,D'_x`$ 三层抽取权。对每个标签合并

```math
 B_j(r,x)=\sqrt{D_rD'_x}\sum_{U:f(r,U,x)=j}D_U\omega_{r,U,x} A_U(r,x),
 \qquad |\omega_{r,U,x}|\ll1 .
```

对 $`\sum_j B_j B_j^*`$ 看第 $`r`$ 行绝对值和。同位置 $`U=V`$ 时标签相等迫使 $`z=r`$。这部分正由第 712 轮式 (2) 控制。

对异位置固定 $`r,U,V`$。上节的 $`x,z`$ 对数乘 $`\epsilon^2`$ 至多任意小幂，即使只看模 $`q`$ 也成立，因为 $`3\kappa/2-x/2 < 18`$ 且 $`\epsilon\le B^{-12.8}`$。两侧次数各至多一，因此两端都抽中的对数各固定阶均值开根至多任意小幂。这里 $`x`$ 和 $`z`$ 来自不同层，不需要条件于 $`r`$ 被抽中。对全部 $`r,U,V`$ 取最大值仍成立，见[第 713 轮](713-quot-links.md)的逐坐标矩估计。

位置入选数除以 $`1+Pb`$ 也满足相同矩界，且 $`Pb=NB^{\delta'+\beta}\ge1`$。由[第 709 轮](709-local-pairs.md)，$`|A_U(r,x)|\ll_\circ\epsilon/P`$。故异位置部分的最大绝对行和，在任意固定阶均值开根下至多任意小幂乘

```math
 (Pb)^2 b^{-2}\epsilon^{-2}(\epsilon/P)^2=1 .
```

四项依次来自两位置的入选数、两位置的抽取权、$`\sqrt{D_rD_z}D'_x`$ 及两个矩阵元素。各个随机上界相乘用赫尔德。厄米矩阵的算子范数由最大绝对行和控制，取最大坐标的特征向量即可看出。另一侧交换频率层，结论相同。由第 712 轮的符号及截断论证得所述筛选。全部计数只在有贡献的异频边上使用，未参与层仍用完整矩阵。

剩余循环和仍待估计。下一步把相等改成短区间内的差，这时异位置同余的三个系数不再能只用一次一维逼近。

[SharedCenterB.lean](../lean/SharedCenterB.lean) 的 `B33.bsharedcenter_relation`、`B33.bsharedcenter_split`、`B33.bsharedcenter_residue`、`B33.bsharedcenter_size`、`B33.bsharedcenter_scales` 核验共用末端的展开、双曲线分解、非零余项的同余、抽后质量抵消与中心指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SharedCenterB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
