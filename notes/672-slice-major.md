# 先合计两段列中心，三个平移差可同时远离零

**第 672 轮，2026-12-19。** 仍取[第 671 轮](671-shift-face.md)的三个独立平移。只把两个列中心的求和挪到平方内。两份中心可以落在同一短段，段内分别求和。此时可以放宽对平移差的限制，还可按每一对列段单独指定要避开的关系。

## 分段与结论

仍限 $`c_0>0`$，取

```math
 e,f\ge0,\qquad 2e+f\le7.32,\qquad R=\lceil KB^{-e}\rceil,\quad P=\lfloor B^f\rfloor .
```

将允许的 $`w,v`$ 中心分别按连续整数分成长度至多 $`R`$ 的段，各有 $`O_\circ(K/R)`$ 段。设 $`A,B'`$ 是选中的两段。用 $`\mathbb E_{A,B'}^*`$ 表示对段对求和再乘 $`(R/K)^2`$，末段也用此归一化。照旧用 $`b=k'`$。写 $`u=(i,j,l)`$，$`r=k+i`$，令

```math
 L_u=\frac1{R^2}\sum_{w\in A,v\in B'}{\bf1}_{G}(k,b,w,v)
 F_{r,w+j}F_{b,w+j}F_{r,v+l}F_{b,v+l}.
```

若 $`(h,r,b)`$ 在[第 637 轮](637-pair-collision.md)的标记集中，则置 $`L_u^*=0`$，否则 $`L_u^*=L_u`$。标记只看两个整数乘积在模素数下有无另一对不同的整数值。对每个 $`q,h,k,b,A,B'`$，任选 $`J^3\times J^3`$ 中的有序关系 $`E`$，每个点的入度、出度均至多 $`O_\circ(Pm^2)`$。用方括号表示 $`\langle\mathbb E^*_{A,B'}(\cdot)\rangle_{q,h,k,b}`$。有充分条件

```math
 \boxed{\left[\mathbb E_{u,u'}{\bf1}_{(u,u')\notin E} L_u^*L_{u'}^*\right]
 \ll_\circ\tau^2\quad\Longrightarrow\quad
 \mathbb E_q A_{\rm orig}^2\ll_\circ B^{-p-0.10}.} \qquad (1)
```

左侧未证。例如同时移出 $`|i-i'|,|j-j'|,|l-l'|`$ 中至少一项不超过 $`P`$ 的情形，两个方向各至多 $`3(2P+1)m^2`$ 个邻点。可以取 $`(e,f)=(0,7.32)`$ 或 $`(3.5,0.32)`$。后者的中心段长指数为 $`36.5`$。平移分离不保证两份平移后的列频率分离，因为两份段内中心独立。

## 一个同时支配所有切片的界

固定 $`q,A,B',j,l`$，令 $`X=h^2r,Y=h^2b\bmod q`$，写

```math
 g_z=\mathcal K_q(\alpha^2/(Xz))\mathcal K_q(\alpha^2/(Yz)).
```

在 $`A+j,B'+l`$ 上分别按[第 669 轮](669-block-transport.md)补零并二分，两轴都从整段开始。对两树中的所有块 $`C`$ 求和，设

```math
 W(X,Y)=R^{-2}\sum_C\left|\sum_{z\in C}g_z\right|^2 .
```

$`G`$ 的两轴切片各只有任意小幂段，平移后仍成立。每对尺度上的双差分系数矩阵行列绝对和均至多任意小幂。由 $`2|ab|\le a^2+b^2`$，对每个块对用两边的块和平方，再合计尺度，得 $`|L_u|\ll_\circ W(X,Y)`$。这里网格不随 $`h,k,b,i`$ 改变。段和窗口可预先固定为全盒中的公共分段。

逐点有 $`W\ll_\circ1`$。对每个长度至多 $`R`$ 的块，按[第 631 轮](631-dilation-moment.md)的双坐标完整四矩，

```math
 \sum_{X,Y\ne0}\left|\sum_{z\in C}g_z\right|^4
 \ll Q^2 |C|^2+Q|C|^4\ll Q^2|C|^2 .
```

因此由三角不等式，$`(\sum W^2)^{1/2}\ll_\circ Q/R`$。此处只补全已经不含切片条件的非负量。

## 两种标记处理次序

若标记保留到平方之后，令 $`n(X,Y)`$ 为被标记重数。一个整数值对给出的重数至多任意小幂。标记处至少有两个不同的整数值对，故 $`n^2`$ 至多为来自不同值对的有序碰撞数乘任意小幂。确实，同值对部分至多为最大组大小乘 $`n`$，而跨组有序碰撞数至少为 $`n`$。由[第 643 轮](643-spectral-tail.md)，

```math
 \mathbb E_q\sum n^2\ll_\circ H^2K^2/Q,\qquad
 \frac1{HK^2}\mathbb E_q\sum nW^2
 \ll_\circ\frac{\sqrt Q}{KR}.
```

第二步用 $`\sum W^4\ll_\circ\sum W^2`$。对每个固定 $`i`$，$`k\mapsto r`$ 单射。未标记部分的二矩至多 $`O_\circ(Q^2/(HK^2R^2))`$，因为各原像只有约数级个。在 $`e=0`$ 时两部分的中心指数分别为 $`-37.5,-41`$。保留标记至此也可取 $`f=3.78`$。

更好的次序是先处理一矩。由上轮标记占比与 $`|L_u|\ll1`$，

```math
 \left|\frac{T_\nu}{HK^4}-[\mathbb E_u L_u^*]\right|\ll_\circ H/Q\ll_\circ\tau .
```

现在才对方括号中的外层变量用柯西。完整二矩等于 (1) 左侧加上关系内的和。按入度和出度，其内部分取绝对值的代价至多

```math
 O_\circ\left(\frac Pm[\mathbb E_u |L_u^*|^2]\right)
 \ll_\circ \frac Pm\frac{Q^2}{HK^2R^2}\ll_\circ\tau^2.
```

末步写 $`t=\log_B\theta,\ m_0=\kappa-c_0`$，全窗有

```math
 d-x < t-c_0-1.76,\qquad
 2x-d-4\kappa+2e+f-m_0<2(t-c_0).
```

中心取整段且 $`f=7.32`$ 时第二式的两边为 $`-64.48,-64.4`$。故得 $`T_\nu\ll_\circ\mathcal B`$，由[第 670 轮式 (2)](670-grid-shift.md)得到 (1)。这里改变了二矩，不能把差值下界直接套到上轮共用两列中心的式子。

下一步把两份行也分开，检查能否先按任意行子集控制四次迹的分布，再移出依赖两行的关系。

[SliceMajorB.lean](../lean/SliceMajorB.lean) 的 `B33.bslicemajor_degree`、`B33.bslicemajor_collision`、`B33.bslicemajor_cost`、`B33.bslicemajor_window` 核验行列度数的二次型估计、标记重数、碰撞代价及两种处理次序的全窗指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SliceMajorB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
