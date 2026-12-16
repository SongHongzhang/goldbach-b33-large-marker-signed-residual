# 每个模数可独立删去任意中心的短弧

**第 209 轮，2026-12-16。** 在左商频率上，原来能删的是小分母附近的弧。现在可以逐个模数任意选中心，包括按该模数的实际频率和选取。结论的代价取决于弧数与总长度。

## 逐模上确界

固定 $K,C>0$。记 $L=\log(2n)$， $B_0=n^{0.573976}$， $I=(T,T+H]$， $H=T L^{-D}$。沿用[上一轮](208-uniform-prefixes.md)的局部配平权， $D$ 取充分大的固定值。设 $Z\le n^{0.641}$ 是正整数， $\tau(Z)\ll1$， $Z\nmid n$。对 $(b,Z)=1$，令

```math
 A_b(\Omega)=\frac1b
 \sum_{\substack{k\bmod b\\ Zk/b\in\Omega}}^{*}
 \mathrm e(-nk/b)
 \sum_{T < t\le X}F_{I,\theta}(t)\mathrm e(Ztk/b).
```

星号可限单位类，也可取完整网格。 $\Omega$ 在圆上至多由 $L^C$ 个区间组成，总长不超过 $L^C/H$，端点开闭任意。则

```math
 \boxed{\displaystyle
 \sum_{\substack{b\le B_0\\(b,Z)=1}}\tau(b)^C
 \sup_{\Omega,\,X,\,\theta}|A_b(\Omega)|\ll_{K,C,D}H L^{-K}.}
 \qquad (1)
```

其中 $X\in[T,T+H]$， $\theta$ 取第 200 轮允许的值。上确界在每个模数内部。类似地，可在各弧上另乘上确界与总变差至多为固定对数幂的函数，预留相应对数损失即可。

## 平移到段的起点

将区间并切成 $O(L^C)$ 个长度不超过 $1/H$ 的区间。先只取其中一段 $J$，使用完整模数 $d$。令 $a=\lfloor T\rfloor$，取同余代表元

```math
 Z(a+v)\equiv n\pmod d,\qquad -d/2 < v\le d/2 .
```

因 $(d,Z)=1$，换指标 $j\equiv Zk\pmod d$。提出整数平移后，完整网格上的和是

```math
 A_d(J)=\frac1d\sum_{j/d\in J}\mathrm e(-vj/d)f(j/d),\qquad
 f(\beta)=\sum_{T < t\le X}F_{I,\theta}(t)\mathrm e((t-a)\beta).
```

这一步用到了真实的 $\mathrm e(-nk/d)$。上一轮式 (1) 对所有前缀成立，故式 (2) 也可把终点改为 $X$。任取固定 $M>0$ 并相应选择 $D$，有

```math
 \sup_J|f|+{\rm Var}_J f\ll H L^{-M}.
```

当 $d\le H$，网格至多有两个点，得到 $O(HL^{-M}/d)$。若 $d>H$，等距点数至多 $1+d/H$，并且任一前缀的几何和至多常数倍的 $d/(1+|v|)$。分部求和给出

```math
 |A_d(J)|\ll L^{-M}\min\left(1,\frac{H}{1+|v|}\right)
 \qquad (d>H).
 \qquad (2)
```

## 小代表元不需逐个用最大约数界

对 $d\le H$，乘 $\tau(d)^C$ 后只有调和损失。对 $d>H$，固定 $v$，有 $d\mid |n-Z(a+v)|$，右边非零。此处用[第 207 轮式 (3)](207-shifted-neighbours.md)，取左商为 $a$。因为 $D$ 固定， $H\ge n^{0.1}$ 对充分大的 $n$ 成立，且 $H\le n^{0.38}$。所以

```math
 \sum_{|v|\le H}\sum_{d\mid |n-Z(a+v)|}\tau(d)^C
 \le\sum_{|v|\le H}\tau(|n-Z(a+v)|)^{C+1}
 \ll H L^{O_C(1)}.
```

对 $Y < |v|\le2Y$， $H\le Y\le B_0$，相同的估计把 $H$ 换成 $Y$，再由 (2) 乘回 $H/Y$。合计仅有对数损失。这样先固定 $Z,I$ 就得到所需界，无须把多个左商段拼在一起。

单位类网格按第 207 轮展开。对 $d\mid b$，系数为 $\mu(b/d)d/b$，位置 $Zk/b$ 在缩短网格后精确变为 $Zj/d$。上确界仍可逐项使用。再以

```math
 \sum_{\substack{b\le B_0\\d\mid b}}\tau(b)^C d/b\ll \tau(d)^C L^{O_C(1)}
```

合回原模数。除 $L^{-M}$ 外的对数指数只依赖 $C$，不依赖 $D$。先选 $M$ 吸收这些损失和弧数，再按上一轮选 $D$，得到 (1)。

## 放回实际计数

对[第 206 轮式 (1)](206-upper-denominator.md)的每一组参数，每个完整段都能独立指定这样的 $\Omega$。先在完整和中按第 207 轮移出 $Z\mid n$，再展开 Ramanujan 和。每个分母的右侧表示有界，外权为对数级，可分别取 (1) 的上确界。固定 $Z$，段长总和至多 $n/Z$。左侧表示有界且 $\sum_{Z\le n}1/Z\ll L$。所以删去全部指定频率的代价可取 $O_K(nL^{-K})$。同样适用于[第 205 轮](205-right-positions.md)的网格，因只在部分素数处要求单位类时，上述缩短网格的绝对估计不变。原有的归约误差仍在。

若贡献分散在许多弧上，这一估计还不够。用 (1) 逐段覆盖整个圆需要约 $H$ 条弧，不能得出全和小。下一步改在原频率 $k/b$ 上考察所有左参数共用的区间，检验右列在非零移位上的相关能否处理更多区间。这里仍只处理 $S_1$， $S_0$ 与其它区域保留。

## 核验范围

[MovingArcs.lean](../lean/MovingArcs.lean) 核验平移相位、有限分部求和及模长界、小网格与长网格预算、整除传递和合计。

按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/MovingArcs.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化，完整冻结命题未证。
