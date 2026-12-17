# 四个小模数之间的大公因子

**第 512 轮，2026-12-17。** 同一对或共用一项之外，还可以移出一批四个值互异的配对。若两个跨对公因子都大，分别计数会多付一次重数。这里给共同约数分配独立符号，第二个条件只付约数级的代价。

## 结论

保留[第 511 轮](511-shared-factor.md)全部记号和平均，特别是 $`55.99\le s\le56`$ 和原分离权。用 $`(u,v),(i,r)`$ 表示两对。记 $`\mathcal D_T`$ 为满足

```math
 \max\{(u,i),(u,r),(v,i),(v,r)\}>T
```

的配对，括号内为最大公因子。则对 $`1\le T\le L`$ 有

```math
 \boxed{\frac1Q\sum_q\frac q{(HK^2L^2)^2}
 \left|\sum_{\mathcal D_T}\sum_z F_{uv}(z)\overline{F_{ir}(z)}\right|
 \ll B^{-28+o(1)} L/T .} \qquad (1)
```

取 $`T=B^{2s-102+\varepsilon}`$，$`0<\varepsilon<1`$，所得指数为 $`85-2s-\varepsilon+o(1)`$。在中心可取 $`T=B^{10+\varepsilon}`$。足够大时共用一项的配对自动包含在内，单独去掉共用项可用上轮的结论。

## 先固定一对位置

对固定 $`q`$，视 $`F_{uv}`$ 为 $`z`$ 上的向量，定义

```math
 A_u=\sup_{|a_v|\le1}\left\Vert\sum_v a_v F_{uv}\right\Vert_2,\qquad
 C_v=\sup_{|c_u|\le1}\left\Vert\sum_u c_u F_{uv}\right\Vert_2 .
```

每行和每列可分别选权，它能归入 $`\gamma_{uvh}`$。上轮式 (1) 和交换版本给出

```math
 \frac1Q\sum_q\left(\sum_u A_u^2+\sum_v C_v^2\right)
 \ll B^{o(1)} H K^3 L^2 . \qquad (2)
```

以 $`(u,i)>T`$ 为例。每个 $`u`$ 只能选 $`O(B^{o(1)}L/T)`$ 个 $`i`$，因为先取 $`u`$ 的大约数，再取其倍数。反向次数同样有界。固定 $`u,i`$ 后，无附加条件时向量内积至多 $`A_u A_i`$。若还要求 $`(u,r)\le T`$ 或 $`(v,i)\le T`$，仍然成立，因为条件分别只涉及一个自由变量。

## 两条不相接的边

若还要求 $`(v,r)\le T`$，写 $`f(n)=\mathbf1_{n\le T}`$，$`c=\mu*f`$ 为狄利克雷卷积。于是

```math
 f((v,r))=\sum_{d\mid v,\ d\mid r}c(d),\qquad |c(d)|\le\tau(d).
```

取独立等概率符号 $`\epsilon_d=\pm1`$，则上式为

```math
 \mathbb E\left[
 \left(\sum_{d\mid v} c(d)\epsilon_d\right)
 \left(\sum_{e\mid r}\epsilon_e\right)\right].
```

两个因子逐点都至多 $`B^{o(1)}`$，仍可并入各侧的行权。因此给定 $`u,i`$ 的和至多 $`B^{o(1)}A_u A_i`$，保留任何前述单变量限制也成立。

按固定顺序取四个大公因子条件中首个满足者。此前条件都取补集，恰为上述单变量限制及至多一条不相接的边。交换位置时改用相应的行或列范数。按次数及平方平均，四部分合计至多

```math
 B^{o(1)}(L/T)\left(\sum_u A_u^2+\sum_v C_v^2\right).
```

代入 (2) 即得 (1)。这也说明首个条件可以换为任一双侧次数有界的关系，代价改为最大次数，前提是其余不相接的限制仍有上述分离表示。

未估的是所有跨对公因子都小的部分。下一步把上轮的平均界代回[第 449 轮](449-mixed-pairs.md)的缩短范围，尤其检查两小模数内部的公因子 $`g`$。这个公因子与这里的跨对公因子不同。

[DivisorRelationB.lean](../lean/DivisorRelationB.lean) 的 `B33.bdivre_union`、`B33.bdivre_sign`、`B33.bdivre_cost`、`B33.bdivre_threshold` 核验四条件分拆、正交符号求和、次数计费及门槛指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/DivisorRelationB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
