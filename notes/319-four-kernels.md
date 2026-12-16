# 固定短权时配对系数的平方和

**第 319 轮，2026-12-16。** [上轮](318-small-mass.md)排除了用两份二阶范数直接控制整个小值区间的一种做法。若只用它们处理两端，仍可进一步缩小范围。这里不对短权的实频率作平均。以下均为纸面推导。

## 配对系数的总平方

沿用[第 317 轮](317-ratio-all-moduli.md)的短伸缩及尺度偏差，固定 $n,q,j,k$， $j\ne k$， $g=(j,k) < B^{1/8}$。写 $j=gj_1,k=gk_1$， $D=qgj_1k_1$。对[第 314 轮](314-conductor-split.md)的全部特征商有

```math
\boxed{\sum_{\theta\bmod D}|A_{jk}(\theta)|^2
=L_{jk}+O\left(n^{o(1)}\frac{N^4}{j_1k_1\sqrt q}\right)
\ll N^2 n^{o(1)}.} \qquad (1)
```

短权 $V$ 只须在固定倍比段内，大小至多为约数级。令 $P_j(l,x)$ 是 $T_{qj}(lx)$ 除去模 $q$ 的那个因子后，余下因子的乘积，保留[第 313 轮](313-primitive-rows.md)的全部局部伸缩。主项为

```math
L_{jk}=\mathbb E_{x\bmod [j,k]}^*
 \left(\sum_l |V(l)P_j(l,x)|^2\right)
 \left(\sum_v |V(v)P_k(v,x)|^2\right).
```

在上轮的素数检验中，两个平均分离，各侧等于对应的短权平方和去掉非单位再乘 $1-(p-1)^{-2}$，这里 $p=j$ 或 $k$。故 $L_{jk}\asymp N^2$。对一般平方自由模数只用上界。

## 四个斜率

按单位群 Parseval，左端为 $|F_{j,1}(x)|^2|F_{k,1}(x)|^2$ 的单位平均。先在模 $q$ 处展开，四个斜率及共轭标记依次为

```math
l/j^3,\quad l'/j^3,\quad v/k^3,\quad v'/k^3,
\qquad (+,-,+,-).
```

只取各自为单位的短变量。清分母后，正整数之和至多为常数乘 $NJ^3$，小于 $q$。因此没有两个斜率互为相反数，同侧相等要求短变量相同。跨侧相等会给出整数等式 $lk^3=vj^3$ 或改用带撇变量的版本。由 $(l,j)=(v,k)=1$ 得 $j^3\mid k^3$ 且 $k^3\mid j^3$，矛盾。

使用 [Fouvry、Kowalski、Michel 第 3.3 节与推论 3.4](https://arxiv.org/pdf/1405.2293#page=18)。秩三的特殊对合是取负。若 $l\ne l'$ 或 $v\ne v'$，至少有一个斜率只出现一次，正负次数差不被三整除，故四核平均为 $O(q^{-1/2})$。若两对分别相同，则两组模特殊对合互异，每组一正一负。该文第 3.3 节给出算术与几何单值群相同且对合拉回为对偶，故[推论 1.7 第二项](https://arxiv.org/pdf/1405.2293#page=7)给出平均 $1+O(q^{-1/2})$。在单位上把三阶核换为 $T_q$ 只改变 $O(q^{-2})$，去掉零点及归一化不影响误差。

## 单侧的收缩是必要的计费步骤

对 $p\mid j_1$ 用第 313 轮零频式。若参数是单位，这个局部平均为

```math
\frac p{p-1}\left(\mathbf1_{p\mid l-l'}-\frac1{p-1}\right).
```

所以单侧平均的绝对值至多为 $n^{o(1)}\sum_{d\mid j_1, d\mid l-l'}d/j_1$。固定 $d$ 后只有 $O(N^2/d)$ 对，因为 $d\le j_1\ll N$。于是合计至多为 $n^{o(1)}N^2/j_1$。另一侧同理，模 $g$ 的共享因子只用一致有界性及约数界。把模 $q$ 的误差乘回即得 (1)。相对 $N^2$ 的误差指数至多为 $-0.23+o(1)$，其中已允许 $g$ 接近 $B^{1/8}$。

## 只对两端分开取范数

在第 317 轮式 (1) 中，可将保留条件进一步改为

```math
\boxed{e\mid g,\qquad B^{-27.1}\le |W_{jk}(\xi,e)| < B^{-11.38}.} \qquad (2)
```

按 $g\asymp G,e\asymp E$ 分段，令 $F=QJ^2/(GE)$， $R=QJ^2/G$， $Y=(QJ^2)^2/M$。至多有 $O(R)$ 个三元组 $q,j,k$。给定一份商，其导子确定 $e$，所以 (1) 对本层给出总平方上界 $n^{o(1)}RN^2$，无须再乘 $E$。

在 $|W|\ge B^{-11.38}$ 上，用 $|W|^2\le B^{14\cdot11.38}|W|^{16}$，再用第 317 轮式 (2) 的多模大筛。由柯西和本原高斯和的模长，绝对贡献除以 $QY$ 至多为

```math
n^{o(1)}\frac{\sqrt{F R E}\,N}{QY}B^{7\cdot11.38}
\left(1+\frac{F^2}{(F/M)^8}\right)^{1/2}.
```

括号中的分式至多为 $B^{-0.4}$。其余指数至多为 $-0.32+o(1)$。在 $|W| < B^{-27.1}$ 上，每个三元组至多有约数级个 $e$，每个 $e$ 至多有 $O(F)$ 个商，故归一化后至多为

```math
n^{o(1)}\frac{R F N}{QY} B^{-27.1}\le B^{-0.09+o(1)} .
```

两项可以在取实部正部前删去。这里并未要求中间区间的任一单项很小。也不能由 (1) 直接断言 (2) 中配对系数的平方质量仍大。下一步在相异素数下检查固定短权时，多少质量可能集中到被删去的商上。

[RatioFour.lean](../lean/RatioFour.lean) 的 `B33.four_disjoint`、`B33.four_projector`、`B33.four_upper`、`B33.four_bounds` 核验跨侧斜率排除、局部对角系数、十六次矩切分及指数预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RatioFour.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
