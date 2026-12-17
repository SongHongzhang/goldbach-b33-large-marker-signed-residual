# 缩短后保留公共因子上的完整和

**第 513 轮，2026-12-17。** 将[第 511 轮](511-shared-factor.md)放回[第 451 轮](451-neighbourhood-arcs.md)的邻域。两小模数内部的最大公因子 $`g`$ 会缩短频率盒，直接把它的完整和取绝对值会丢掉对角所需的节省。这里在取平方后再分开处理。

## 局部命题

沿用[第 456 轮](456-product-pair.md)的记号。取

```math
 84.99999\le x\le85.00001,\quad10.99999\le y\le11,\quad
 111.9999\le t_0\le112.0001,\quad53.3\le s\le56.01.
```

设 $`a,c,\gamma\ge0`$，$`g\asymp B^\gamma`$ 固定且平方自由，先限 $`\gamma\le5.3`$。写

```math
 \begin{aligned}
 Q&=B^x,\qquad J=B^{y-a-c},\qquad L=B^\ell,\quad \ell=y-a-c-\gamma\ge0,\\[2pt]
 H&=B^d,\quad d=x+2y-2a-c-\gamma-s,\qquad
 K=B^\kappa,\quad\kappa=s+x+y-t_0,\\[2pt]
 p&=2s-x-8a-6c-2\gamma .
 \end{aligned}
```

取素数 $`q\asymp Q`$，互异平方自由小模数 $`gu,gv`$，$`u,v\asymp L`$，$`g,u,v`$ 两两互素。保持[第 449 轮](449-mixed-pairs.md)的共同单位 $`b`$、$`(h,uv)=(k,gu)=(w,gv)=1`$ 及非零有符号频率。取与第 511 轮相同的分离权，两个相位中的 $`b`$ 改为 $`b/g`$。定义 $`F_{uv}(z)`$ 时每项再乘

```math
 D_g=\frac1g\sum_{\xi\bmod g}
 \mathcal K_g(b\xi/((qu)^2 k))
 \overline{\mathcal K_g(b\xi/((qv)^2 w))}
 e_g(h\xi/(quv)).
```

这正是第 449 轮提出局部项数 $`g`$ 后的平均。模一取一。对两份小模数对 $`(u,v),(i,r)`$，记 $`\mathcal D`$ 为共用任一项的情形。则

```math
 \boxed{\frac1Q\sum_q\frac q{(HK^2L^2)^2}
 \left|\sum_{\mathcal D}\sum_z F_{uv}(z)\overline{F_{ir}(z)}\right|
 \ll B^{-p-0.15+o(1)}.} \qquad (1)
```

还可加入任意一个跨对公因子大于 $`L B^{-0.1}`$ 的全部情形，右边改为 $`B^{-p-0.05+o(1)}`$。若门槛小于一，则包含全部。截频放宽 $`B^\eta`$ 时各指数另加 $`O(\eta)`$，可任意缩小。这里只估实际带 $`D_g`$ 的平方，不能把这个界用于已把每个 $`\xi`$ 的权独立放宽再取上确界的量。

## 真正的对角

固定 $`q,u,z`$，仍先对 $`k`$ 用柯西，提出公共列权。展开第二份平方再合计 $`z`$。先只看 $`h^2w=h'^2w'`$ 为整数等式且 $`v/h=v'/h'`$ 为有理等式的情形。此时 $`v=v',h=h',w=w'`$。两个局部因子合成 $`|D_g|^2`$。逐 $`k,w,u,v`$ 对完整的 $`h\bmod g`$ 用正交，

```math
 \sum_{h\bmod g}|D_g|^2
 =\frac1g\sum_{\xi\bmod g}
 |\mathcal K_g(b\xi/((qu)^2 k))\mathcal K_g(b\xi/((qv)^2 w))|^2
 \ll B^{o(1)}.
```

这里使用第 449 轮的局部界。因 $`d>\gamma+28`$，放宽互素限制后合计 $`h`$ 只付 $`B^{o(1)}H/g`$。在 $`(QL)^{-1}\sum_{q,u}\sum_z|\sum_v F_{uv}(z)|^2`$ 的柯西上界中，此项至多

```math
 B^{o(1)} H K^3 L/g .
```

## 另外两项

现在才展开 $`\xi,\xi'`$，分别固定。模 $`g`$ 的两份第一列因子放入 $`T`$ 的 $`k`$ 权中，其余模 $`g`$ 因子不依赖 $`k`$。这个 $`T`$ 可依赖 $`q,u,g,\xi,\xi'`$，对 $`h,h',v,v',w,w'`$ 完全相同。对完整四次矩先正交再对系数取模，仍至多为 $`B^{o(1)}qu E_K(qu)`$。第 511 轮式 (3) 的证明只需 $`K^2< QL`$，这里 $`2\kappa< x-4`$。整数等式中的频率碰撞只用 $`HL=o(Q)`$，这里 $`d+\ell< x-20`$。

因此第 511 轮的非零整数差和整数等式中有理频率非零的部分，在同一柯西上界中分别至多为下列两式乘 $`B^{o(1)}`$。

```math
 K(L^2H^2K^2/Q)^{1/2}
 \left[(H^4L^4/(QL)+H^2L^4)QLK^2\right]^{1/4},
 \qquad K^2(HL^2)^{3/4}L^{1/4}(QLK^2)^{1/4}.
```

平均 $`\xi,\xi'`$ 不再损失。交换两小模数时共轭与否不影响完整平方和及权的模长界，故列和也适用。

## 归一化与跨对条件

乘回 $`QL/(HK^2L^2)^2`$，再加目标指数 $`p`$。对角、非零整数差的两项及最后的有理差项依次得到

```math
 \begin{aligned}
 p+x-d-\kappa-2\ell-\gamma&< -0.97,\\[2pt]
 A=p+x/2-3\kappa/2-\ell&< -1.49,\\[2pt]
 A+(x+\ell-2d)/4&< -2.9,\\[2pt]
 A+3x/4-5d/4&< -0.15 .
 \end{aligned}
```

最后一式随 $`\gamma`$ 增长，系数为 $`1/4`$。这解释了暂时设定的上端。两侧仍可按每行或每列单独在 $`\gamma_{uvh}`$ 上乘任意模长至多一的权。按[第 512 轮](512-divisor-relation.md)的首个满足条件分拆和符号正交，取相等关系时次数一，取大公因子关系时次数至多 $`B^{0.1+o(1)}`$，即得两项结论。门槛小于一时直接以全部关系的次数 $`O(L)`$ 计。

下一步对 $`\gamma\ge5.3`$ 改回按 $`h,k,w`$ 同时用柯西，仍将局部平均保留到平方后。测试真正的对角能否省下 $`1/g`$，其余项则对 $`q`$ 平均倒数能量。

[ShiftRangeB.lean](../lean/ShiftRangeB.lean) 的 `B33.bsidewe_diag`、`B33.bsidewe_nonzero`、`B33.bsidewe_exact`、`B33.bsidewe_scales`、`B33.bsidewe_saving` 核验三类项的归一化恒等式、邻域内全部线性指数界和次数损失后的余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ShiftRangeB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
