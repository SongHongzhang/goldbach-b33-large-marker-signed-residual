# 合并共同中间行后怎样估计重复项

**第 573 轮，2026-12-17。** 在[第 569 轮](569-oriented-path.md)的两步路径上固定两个叶端。先合计共同中间行，再对叶端使用柯西。所得平方中，中间行绝对值重复的部分在小列对数段有严格余量。其余部分仍未估计。

## 两个根和两种相等

路径的中间行为 $`h`$，叶端为 $`j,i`$。给定这两端和两列对后须有

```math
 h^2\equiv j^2 w'/w\equiv i^2 z'/z\pmod q .
```

短盒内行列非零且模素数可逆。若右边一致且为平方，两个模根互为相反数，每个根在盒内至多取一次。换号保留 $`(h,uv)=1`$ 及两个列单位条件 $`(k,gu)=(w,gv)=1`$，另一列对同理。局部平均中的行相位和两列相位会变，原支集或定向也可能只留下一个根。不能假设相消。

比较另一条路径，中间行为 $`l`$，列对为 $`(a,a'),(b,b')`$。若 $`|h|=|l|`$，则 $`w/w'=a/a'`$、$`z/z'=b/b'`$ 都是有理等式，因为交叉差是 $`O_\circ(K^2)=o(Q)`$。反之第一个有理等式就迫使 $`|h|=|l|`$。所以重复时每侧分别是同一本原列对的有符号倍数。若中间行绝对值不同，则两侧比值各不相同，但仍有

```math
 \frac{wz'}{w'z}\equiv\frac{ab'}{a'b}\pmod q .
```

这里的交叉差可达 $`O_\circ(K^4)`$。须区分整数为零与非零的模倍数，不能把前者都当作重复行。

## 按实际行能量增加分母

先按[第 570 轮](570-leaf-cost.md)定向，允许采用[第 571 轮](571-leaf-ratios.md)的度数。对有向行对，完整列对数记为 $`C_q(h,j)`$。各取一段 $`C_q\asymp T_r`$，$`r=1,2`$，定义

```math
 A^{(r)}_{hj}=\sum_{e:h\to j\ {\rm in\ band}\ r}\|M_e\|_{\rm HS},
 \qquad R^{(r)}_h=\sum_j(A^{(r)}_{hj})^2,\qquad
 D_r=T_r^2 H^2 L^4 K .
```

这里 $`M_e`$ 是[第 554 轮](554-shared-row.md)的单列对矩阵。该轮式 (2) 的证明给出

```math
 \left\langle\sum_h R^{(r)}_h\right\rangle\ll_\circ D_r .
```

事实上，固定两份局部变量，逐矩阵元的模都由同一个不含列对的第一列短和模乘小幂控制。先用局部平均的凸性，逐列对用这个上界，再将至多常数乘 $`T_r`$ 个范数相加。平方后放宽到所有行对，正是[第 534 轮](534-weighted-rectangle.md)的频率重数二矩与完整四矩。此处不需要列对间抵消。

保持定向，改用 $`p'_h=p_h+H\sum_r R^{(r)}_h/D_r`$。总权平均仍为 $`O_\circ(H)`$。若同时分所有倍比段，就把每段的项各加一次，对数代价允许。原路径的向量整体乘上 $`(p_h/p'_h)^{1/2}\le1`$，以前逐中间行取模控制的删项仍成立，包括[上轮](572-four-columns.md)的四列去重。新平方须从原二次型重新用柯西得到。

## 合并以后才用叶端权

固定两段和实际保留的路径，写

```math
 S_{h;ji}=\frac1{p'_h}\sum_{e:h\to j,\ f:h\to i}^{*} M_e^* M_f,
 \qquad \Sigma_{ji}=\sum_h S_{h;ji}.
```

星号含两侧段限制及删项。原路径和取实部前为 $`\sum_{j,i}c_j^*\Sigma_{ji}c_i`$。因 $`\sum_j\|c_j\|^2\ll_\circ H`$，逐素数取模再平均只付

```math
 O_\circ\left(H\left\langle\sum_{j,i}\|\Sigma_{ji}\|_{\rm HS}^2
 \right\rangle^{1/2}\right).
```

故将尖括号内的平均压到比 $`U^4`$ 小固定幂是充分条件，在中心目标指数为 324。展开这个平方，$`|h|=|l|`$ 的贡献即使对每个配对取模也至多

```math
 2\sum_{h,j,i}\|S_{h;ji}\|_{\rm HS}^2
 \le 2\sum_h\frac{R^{(1)}_h R^{(2)}_h}{(p'_h)^2}
 \ll_\circ D_1D_2/H .
```

第一步用两倍乘积界，每行至多有两个同绝对值的行。第二步将每个矩阵乘积的范数放宽成两范数之积，再去掉路径限制。最后逐行使用两个能量上限，故不需要对两个素数平均的乘积作独立性假设。

除以目标后得到

```math
 \frac{D_1D_2}{HU^4}
 =(T_1T_2)^2\frac{Q^4 B^{4p}}{H K^{10}}.
```

在[第 513 轮](513-shift-range.md)范围，$`4x+4p-d-10\kappa+0.2< -0.098`$。因此 $`T_1T_2\le B^{0.1}`$ 统一达标。中心常数项为 $`-3`$，可取 $`T_1T_2\le B^{1.4}`$。这只处理充分条件中的一部分。下一步尝试保留完整行的正半定矩阵，用算子范数处理更大的列对数。

[JoinRowB.lean](../lean/JoinRowB.lean) 的 `B33.bjoinrow_roots`、`B33.bjoinrow_cross`、`B33.bjoinrow_cap`、`B33.bjoinrow_ratio`、`B33.bjoinrow_window` 核验模根的两种符号、交叉乘积消元、两个行能量上限的合并、归一化与参数余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/JoinRowB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
