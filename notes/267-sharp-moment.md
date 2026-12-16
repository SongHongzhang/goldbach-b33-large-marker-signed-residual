# 短区间约数最大值的调和矩精确指数

**第 267 轮，2026-12-16。** 对[第 264 轮](264-divisor-maximum.md)的 $Q$，不同素数段可以给不同权重。最大值会选择一个连续段集中约数。下面确定这种集中给任意固定正阶矩增加的对数指数。

## 结论

记 $L=\log(2n)$， $z=n^{1/(\log L)^2}$。回顾

```math
Q(A)=\max_{T\ge2,\ Z>0}
\#\{d\mid\mathrm{rad}(A): Z/T < d\le Z,\ P^-(d)\ge T\}.
```

取固定的非负有界分段常数函数 $\lambda$，在 $[0,1]$ 上仅有有限个分段。取非负乘性权 $w=w_n$， $w(1)=1$。要求一致有

```math
W_p=\sum_{e\ge1}w(p^e)=O(1/p),\qquad
W_p=\frac{\lambda(\log\log p/\log L)}p+O(1/p^2)
\quad(3\le p\le z,\ p\nmid n).
```

对固定实数 $\theta>0$ 定义

```math
B=\int_0^1\lambda(x)\,dx,\qquad
D_\theta=\max_{0\le u\le v\le1}
\int_u^v \left((2^\theta-1)\lambda(x)-\theta\right)\,dx .
```

空段允许，故 $D_\theta\ge0$。则

```math
\boxed{\sum_{P^+(A)\le z}w(A)Q(A)^\theta
=L^{B+D_\theta+o(1)}.}
\qquad (1)
```

特别地，[上轮](266-moving-window.md)的两段权分别对应 $t_1,2t_2$。三次矩不增加固定对数指数的充要条件是 $\max(t_1,2t_2)\le3/7$。上轮用的 $26\max(t_1,2t_2)<1$ 只是充分条件。一阶矩的相应阈值为 $1$。结论针对这里的调和矩，不是对反射和的必要条件。

## 集中的下界

将素数按 $2^i\le\log p < 2^{i+1}$ 分层，第一层 $i=0$ 兼收二。只取 $p\le z$，层数 $r=O(\log L)$。由素数倒数和与 $\sum_{p\mid n}1/p=O(\log\log L)$，有 $\prod_p(1+W_p)=L^{B+o(1)}$，此处及下文的乘积限于 $p\le z$。若在 $L^u\le\log p\le L^v$ 内把每个 $W_p$ 乘以 $2^\theta$，则指数增加

```math
(2^\theta-1)\int_u^v\lambda(x)\,dx+o(1).
\qquad (2)
```

误差对端点一致，因为 $\log\log z=\log L+O(\log\log L)$，且仅有固定个分段。

取达到 $D_\theta$ 的非空段，若 $D_\theta=0$ 直接用 $Q\ge1$。设 $k$ 为 $A$ 在此段内的不同素因子数。按 (2) 所用的加权，限制 $k\le C\log L$ 不改变指数。确实再乘 $2^k$ 后仍只有固定次对数，取 $C$ 足够大即可。段内生成的 $2^k$ 个平方自由约数都满足 $P^-(d)\ge T=\exp(L^u)$，且 $\log d\in[0,kL^v]$。分成至多 $2+kL^{v-u}$ 个左开右闭、对数长度为 $L^u$ 的窗口，包括含一的窗口。故

```math
Q(A)\ge 2^k L^{u-v-o(1)}.
```

对 $A$ 合计，(2) 给出 (1) 的下界。

## 固定区间外的选择

上界中先固定整数 $s>\max(2,\theta)$，最后才让 $s$ 增大。置 $m=\lceil\sqrt r\rceil$， $R=2^{2s/m}$。对每个 $A$，取达到 $Q(A)$ 的一个窗口及其中的约数集合。把约数看成在 $p\mid A$ 上取零或一的向量。

对任一连续层段 $I$，固定段外所有位，记与这些固定位相符的约数个数为 $q$。允许空段。选择使 $q/R^{|I|}$ 最大的层段及固定位。和全段比较有

```math
Q(A)\le q R^r=q L^{o_s(1)}.
```

给定所选段，设 $k$ 为其中 $A$ 的不同素因子数。若 $|I|<2m$，用 $q^\theta\le 2^{\theta k}$ 即可。任意这样一段的素数倒数和为 $O(m+1)$，欧拉乘积只增加 $L^{o_s(1)}$，包括空段也只有 $O(r^2)$ 种选择。

以下设 $I=[i,j]$ 含至少 $2m$ 层。若再固定最初 $m$ 层的位，则因剩余层段仍连续，任何固定方式留下的约数至多 $q/R^m=q\cdot 2^{-2s}$ 个。末尾 $m$ 层也如此。特别地，最初 $m$ 层至少有一位在某个约数上取一。这给出原窗口参数的上界 $\log T\le 2^{i+m}$。

## 用上端的素数解出多个对数

在上述 $q$ 个约数中依次选 $s$ 个，要求在末尾 $m$ 层的投影仿射无关。已有 $a$ 个仿射无关投影时，若 $1\le a < s$，它们的仿射张成空间至多含 $2^{a-1}$ 个零一向量。因为可选 $a-1$ 个坐标使投影在该空间上单射。这些禁止的位样合计排除不到一半，故有 $\gg_s q^s$ 个合格有序组。

把后 $s-1$ 个约数的位向量分别减去第一个，得到 $s-1$ 行。末尾 $m$ 层中可选 $s-1$ 个不同素数，使相应的方阵可逆。固定这些列的位样，留空其素数及幂次，固定其余素数和段内位样。各行与 $\log p$ 的点积是两个约数之比的对数，绝对值至多 $2^{i+m}$。段外的位相同，全都抵消。方阵元素只取 $-1,0,1$，行列式为非零整数，逆矩阵元素有只依赖 $s$ 的界。于是每个留空位置的 $\log p$ 都在长度 $O_s(2^{i+m})$ 的一个区间中。

由[第 265 轮](265-window-moment.md)的单位对数区间估计，在 $\log p\ge 2^{j-m+1}$ 上，每个位置合计 $W_p$ 至多 $O_s(2^{i-j+2m})$。先对各位置取包含其可能值的区间，再放宽互异限制，故这些节省可以相乘。选可逆列时按一个固定次序给位置编号，位样选择总数只依赖于 $s$。无需枚举段外的共同选择，因为每个 $A$ 只取了一组固定位，给定段内的 $s$ 个位样就确定了全部约数。

## 高阶计数还原目标阶

固定 $I=[i,j]$，以下带星号的和只计选了该段的 $A$。令 $H_I=\sum_A w(A)2^{\theta k}$，这里和下式均限于 $z$ 光滑数。由上面的计数，

```math
\sum_A^* w(A)2^{(\theta-s)k}q^s
\ll_s 2^{-(s-1)(j-i)+O_s(m)} H_I .
\qquad (3)
```

确实每个未留空的段内素数出现时有至多 $2^s$ 种位样，乘 $2^{\theta-s}$ 后恰为 $2^\theta$。留空位置的固定因子并入常数。剩余素数可任意选择，给出 $H_I$。对 $s$ 次计数先作这一调整，再用 Hölder 不等式，

```math
\sum_A^* w(A)q^\theta
\le
\left(\sum_A^* w(A)2^{(\theta-s)k}q^s\right)^{\theta/s}
 H_I^{1-\theta/s}
\ll_s H_I\,2^{-\theta(1-1/s)(j-i)+O_s(m)}.
```

取 $u=i\log2/\log L$， $v=\min(1,(j+1)\log2/\log L)$。由 (2)，末式至多

```math
L^{B+D_\theta+\theta/s+o_s(1)}.
```

合计 $O(r^2)$ 个层段，先对 $n$ 取对数指数的上极限，再令 $s$ 趋于无穷，得到 (1)，包括临界值。没有要求随 $n$ 增长的矩阶上一致的常数。

下一步在[第 260 轮式 (2)](260-smooth-cut.md)内分离两个素因子段。小素数只出现在一份截断和中，检验能否对这一段只用一阶矩，并去掉近根窗口的先决条件。完整余权的反射下界仍未证明。

## 严格核验范围

[SharpMoment.lean](../lean/SharpMoment.lean) 中 `B33.fiber_loss`、`B33.fiber_avoid`、`B33.pivot_separation`、`B33.local_labels`、`B33.holder_cost`、`B33.cube_threshold` 核验固定附加位后的数量上界、避开有限禁集、逆线性组合的误差界、整数阶的位样权、插值指数及三次临界值。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SharpMoment.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。完整的解析论证和原命题尚未形式化。
