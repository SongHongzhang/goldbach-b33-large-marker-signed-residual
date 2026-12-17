# 两段行差的联合相位之间可以排除哪些关系

**第 490 轮，2026-12-17。** 在[上轮](489-atom-layers.md)的列分层之外，再对原矩阵的行分层。相应的依据是一行与其余行形成的相位重数。这样可以同时使用三处模数上的信息，允许按两段各自的小素数相位选取大素数相位值。

## 两段各有三个坐标

沿用上轮的正频率满盒和记号， $55.99\le s\le56$。用 $R_{i,p}$ 表示行 $i$ 在小素数 $p$ 处的倒数点， $\xi_{j,p}$ 为列点。对一段行差及一列，记

```math
 U_{il}(j)=\left((h_i^{-1}-h_l^{-1})X_j,
 (R_{i,u}-R_{l,u})\cdot\xi_{j,u},
 (R_{i,v}-R_{l,v})\cdot\xi_{j,v}\right)
 \in \mathcal H=\mathbb F_q\times\mathbb F_u\times\mathbb F_v .
```

先不乘可变的局部标量。两段分别记作 $x=U_{il}(j),y=U_{lr}(k)$，总相位三元组是 $x+y$。对每组三行 $T=(i,l,r)$，可再移出落在任意关系 $\mathcal R_T\subset\mathcal H^2$ 内的列对，只要

```math
 \max\left(\max_x\#\{y:(x,y)\in\mathcal R_T\},
           \max_y\#\{x:(x,y)\in\mathcal R_T\}\right)
 \ll K=B^{39}. \qquad (1)
```

例如，对每一组 $x_u,x_v,y_u,y_v$，可以各选 $B^{17}$ 个大素数总相位值 $x_q+y_q$。固定 $x$ 后有 $uv$ 种局部选择，每种确定至多 $B^{17}$ 个 $y_q$，反过来也一样。也可让整个三元组 $x+y$ 落在任意选取的 $B^{39}$ 个值内。

## 从列对数得到行和

先做[第 473 轮](473-fiber-lines.md)的两次额外删列，其在 $G(N)$ 内的代价至多 $B^{-11+o(1)}$。在此之后、上轮列分层之前，计算

```math
 g_{il}(x)=\#\{j:U_{il}(j)=x\},\qquad
 F_{il}=\left(\sum_x g_{il}(x)^2\right)^{1/2}.
```

只有当两行符合[第 484 轮](484-mixed-path.md)全部纯两行条件时才用此定义，否则置 $F_{il}=0$。这是对称非负矩阵，因反转只改变三个坐标的符号。置 $S=\sum_{i,l}F_{il}$。则

```math
 \boxed{\mathbb E S\ll B^{-11+o(1)} M^2 P^{3/4}.} \qquad (2)
```

为说明平均次序，记 $D,D_u,D_v,D_0$ 为大素数投影相同的列对数，依次不另加条件、要求在 $u$ 处列点相同、在 $v$ 处相同、两处都相同。按[第 479 轮](479-direction-norm.md)记两处行差方向的重数除以 $M^2$ 后的平方和为 $w$。由[第 474 轮](474-row-directions.md)， $\mathbb E w\ll B^{-22+o(1)}$。

两处列点都不相同时，给定列对至多指定一对行差方向。只在一处相同则只指定另一处的方向，对应的边际重数平方和至多 $O(B^{11}w)$。故按方向对重数与列对数平方根用柯西，得到

```math
 S/M^2\ll\sqrt{wD}+\sqrt{B^{11}w(D_u+D_v)}+\sqrt{D_0}.
```

这里直接数联合相位相等的有序对，不需要对指定移位取平均。由[第 470 轮](470-slope-gram.md)、第 473 轮和[第 480 轮](480-dual-triples.md)，上式三个列计数 $D,D_u+D_v,D_0$ 的平均依次至多 $B^{o(1)}P^{3/2}$ 乘 $1,B^{-11},B^{-22}$。再对全部组用柯西即得 (2)。

## 双向次数如何进入四次方

按 $\sum_l F_{il}$ 的倍比段划分行，零值自成一层。非零值在 $1$ 与 $O(MP)$ 之间。某层 $I$ 有 $n_I$ 行，最大行和为 $d_I$，则 $n_I d_I\le2S$。列仍按上轮分层，层 $J$ 有 $m_J$ 列。对每个矩形分别作[第 486 轮](486-scalar-mean.md)的归约。行列子集均在变动局部标量前确定，全部计数上界仍有效。置

```math
 \alpha_I=n_I/M,\qquad \theta_J=m_J/P .
```

记 $W_{IJ}$ 为该矩形中施加上轮各项限制及 (1) 后，按两处单位和 $\Vert e\Vert_2^2=M$ 取的最大值。则

```math
 \boxed{G(N)\ll B^{-321/64+o(1)}
 + B^{o(1)}
 \left(\frac{\mathbb E\max_{I,J}\alpha_I^2\theta_J^2 W_{IJ}}
 {M^3P^2}\right)^{1/4}.} \qquad (3)
```

确实，每个矩形原上确界的平方至多 $n_I m_J$ 乘该矩形的最大 Gram 算子范数。重复上轮推导，四次方中的额外因子正是 $\alpha_I^2\theta_J^2$。上轮的两项新增代价逐矩形仍满足原界，行差比重数的平方和只会变小。矩形数只有对数的平方量级。

固定三行，移出的列对数至多 $K F_{il}F_{lr}$ 乘常数。将关系上的 $g_{il}(x)g_{lr}(y)$ 相加，柯西后两份平方和各至多重复相应的次数界。即使有旧限制或另取列子集，仍可用这个上界。于是带端点权的代价至多常数乘

```math
 K\sum_{l\in I}\left(\sum_{i\in I} F_{il}|e_i|\right)^2
 \le K d_I\sum_{i,l\in I} F_{il}|e_i|^2
 \le K M d_I^2 .
```

乘回 $\alpha_I^2\theta_J^2$ 再除以 $M^3P^2$，至多为常数乘 $K(S/(M^2 P))^2$。**先开四次方**，再用 (2)，得到

```math
 \ll K^{1/4}\left(B^{-11+o(1)} P^{-1/4}\right)^{1/2}
 \ll B^{-5.12+o(1)} .
```

这已足够并入 (3)。这一步不需要 $S$ 的二次矩。剩余目标是 (3) 分子中的期望至多 $B^{517-6s-\delta}$， $\delta>0$，尚未证明。

下一步检查带符号的替换。若只改动大素数相位上的权，可以利用它的加性傅里叶系数，但旧限制可能会切开同一个联合相位值下的列。

[JointCellB.lean](../lean/JointCellB.lean) 的 `B33.brspz_pair`、`B33.brspz_schur`、`B33.brspz_class`、`B33.brspz_scale`、`B33.brspz_caps` 核验两列乘积比较、带权柯西、行层大小、四次方归一化与三个模数的指数余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/JointCellB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
