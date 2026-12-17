# 先对同一端点的两列一起取平方

**第 561 轮，2026-12-17。** 在[上轮](560-common-multiple.md)两列短和分别估计时，每列都要付小分子重合的代价。现在让同一端点的两列共用一对小模数。列对数达到 $`B^{14.2}`$ 即可移出，对行的层高没有要求。上轮低值截点是 $`16.1`$，[第 559 轮](559-short-normal.md)的高值截点 $`13.9`$ 仍保留。

## 放宽到单侧完整平方

记 $`T=B^\tau`$，先取 $`C_q\asymp T`$ 的一段，令 $`D=K/T`$，$`E=H^2D^2/Q`$，$`J=1+D/\sqrt H`$。下文取 $`\tau\ge14.2`$。记 $`P_q`$ 为[第 517 轮](517-integer-row.md)含原局部平均的和。对一条边 $`(h,h')`$，本原列对为 $`(a,b_1)`$，第二列为 $`(at,b_1t)`$。在对小模数合计后用

```math
 2|P_q(h,k,at)P_q(h',k,b_1t)|
 \le |P_q(h,k,at)|^2+|P_q(h',k,b_1t)|^2 .
```

于是对第一项可放宽到与 $`b_1,h'`$ 无关的完整有符号盒 $`|k|\ll K, |t|\ll T`$。原列权在原支集外补零，保留非零和单位限制。第二项交换左右。令

```math
 A_q(h,a)=\frac{\sum_{k,t}|P_q(h,k,at)|^2}{KT L^4}.
```

左端点的出现次数至多为第 559 轮的 $`d_q(h,a)`$。由 $`KT L^4 E/(N_1U)=B^p/T`$，相对[第 554 轮](554-shared-row.md)目标的成本至多

```math
 \ll_\circ\frac{B^p}{TE}\left\langle\sum_{h,a} d_q(h,a) A_q(h,a)\right\rangle. \qquad (1)
```

## 同对和异对

用凸性固定局部变量。每个 $`(u,v)`$ 对应一个 $`k`$ 向量和一个 $`t`$ 向量，两者分别含第一、第二相位和对应列权。将独立于 $`k,t`$ 的乘子提出。展开平方，完全相同的小模数对只付 $`O_\circ(L^{-2})`$。其余内积之积用柯西，得

```math
 A_q(h,a)\ll_\circ L^{-2}+\sqrt{F_q(h)G_q(h,a)} . \qquad (2)
```

这里及下文对右端取原局部平均。$`F,G`$ 为两列各自的异对内积模平方和，分别除以 $`K^2L^4,T^2L^4`$。第一列删除第二列的支集限制后与 $`a`$ 无关。以下给出可取的非负上界，也记为 $`F,G`$。

以第二列为例，取分母 $`v,j`$，写 $`s_1=(v,j)`$，$`R=L^2/s_1`$，$`M=qvj/s_1`$。对应两分子 $`u,i`$ 的差为 $`z=(uj-iv)/s_1`$。小分数既约，异对必有 $`z\ne0`$。每个差至多有 $`O(s_1)`$ 个表示，故 $`G`$ 可取为对 $`v,j`$ 按 $`L^2`$ 归一求和的

```math
 \frac1R\sum_{0<|z|\ll R}
 \left|\frac1T\sum_{t} c_t e_M(-bz/(ghat))\right|^2. \qquad (3)
```

只在 $`(a,gvj)=(h,vj)=1`$ 时使用，其余置零。$`t`$ 须与 $`gvj`$ 互素。固定 $`q,v,j,a`$ 和局部变量后，$`c_t`$ 不含 $`h,z`$，允许依赖 $`a`$。第一列 $`F`$ 交换两小模数角色，取 $`a=1`$，长度为 $`K`$。

## 同时使用四次和十二次完整矩

对 (3) 固定 $`a`$。将长度记为 $`P`$，取 $`m=2`$ 或 $`6`$。对完整频率的 $`2m`$ 次矩，先正交再对系数取模。由上轮最小公倍数计数及非零差限制素数，未归一短和的该矩按素数平均至多

```math
 \ll_\circ R(QP^m+P^{2m}).
```

按 $`(|z|,|h|)\asymp S`$ 分段。固定一行时本段有 $`O_\circ(R/S)`$ 个差。固定素数时，模 $`q`$ 的频率碰撞迫使 $`z/h`$ 有理相等，因为 $`HR=o(Q)`$。故固定 $`a`$ 后频率重数至多 $`O(S)`$。对 (3) 取 $`m`$ 次幂用赫尔德，合计行和素数平均至多

```math
 \ll_\circ\frac{(R/S)^{m-1}}{R^m P^{2m}}\cdot S R(QP^m+P^{2m})
 =S^{2-m}(1+Q/P^m).
```

再对分母对用凸性，故

```math
 \left\langle\sum_h F_q(h)^2\right\rangle\ll_\circ Q/K^2,
 \qquad
 \left\langle\sum_{h,a} G_q(h,a)^6\right\rangle\ll_\circ D.
```

这里 $`2\kappa<x-4`$，$`6\tau>x+0.1`$。第二项保留了逐个 $`a`$ 的代价。

## 回代

用第 559 轮的一、二矩，取 $`d_q^2,d_q,F^2,G^6`$ 分别以幂 $`1/3,1/3,1/4,1/12`$ 合成。第一列矩补上 $`O(D)`$ 个列坐标，(1) 至多为

```math
 \ll_\circ\frac{B^p}{T}\left(L^{-2}
 +\left(\frac{DJ}E\right)^{1/3}(Q/K^2)^{1/4}\right).
```

对角指数 $`p-\tau-2\ell<-9`$。令 $`f=x-2d-\kappa+\tau`$，$`w=x-5d/2`$，则 $`DJ/E=B^f+B^w`$。另一项的两个指数为

```math
 p-\tau+f/3+(x-2\kappa)/4<-0.14,\qquad
 p-\tau+w/3+(x-2\kappa)/4<-0.08 .
```

所以整个区间达标。下一步检查能否用非负三角权放宽 (3)，消去 $`c_t`$ 对列坐标的依赖，再同时对 $`h,a`$ 计重。

[EdgeEnergyB.lean](../lean/EdgeEnergyB.lean) 的 `B33.bedgenrg_diag`、`B33.bedgenrg_mom`、`B33.bedgenrg_holder`、`B33.bedgenrg_norm`、`B33.bedgenrg_budget` 核验两端的平方比较、二次与六次平均的计费、赫尔德配比、归一化与参数范围。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/EdgeEnergyB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
