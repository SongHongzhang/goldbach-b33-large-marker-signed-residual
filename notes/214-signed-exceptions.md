# 全频修正项在每个倍比段至多有对数幂个例外

**第 214 轮，2026-12-16。** 回到[第 130 轮](130-second-gap.md)原来的 $S_1$。在目标整数变化时保留右除数的完整莫比乌斯和，可以直接估计这个带符号修正项，无需先换成粗数商或删去任何频率。

## 结论和边界

取 $N\le n\le2N$， $L=\log(2N)$。沿用[第 115 轮](115-wide-correction.md)的有理幂乘积比较区域，加上 $\alpha-\rho\ge0.06255$，故 $0.507 < \rho\le0.511475$。对任意固定 $J>0$，存在固定 $C_J$ 使

```math
 \boxed{\displaystyle
 \#\{n\in[N,2N]\cap\mathbb Z: |S_1(n)|>NL^{-J}\}
 \ll_J L^{C_J}.}
 \qquad (1)
```

这里用原来两份完整除数区间 $n^{0.05255} < d,j\le n^{1/16}$，保留 $pdk+qjl=n$ 的正整数解、左标记权 $H(p)$ 和四种右行。因而在这些例外以外，该区域的原带符号计数等于四素数项 $S_0(n)$ 加 $O_J(NL^{-J})$。没有给出 $S_0(n)$ 的符号，也没有排除指定偶数落入例外集。

## 按原始右列求非零移位相关

写 $q=rs$，其中 $r$ 为长素数， $s$ 是第 130 轮表内的余因子。对每个 $n$ 允许另取

```math
 B_n(v)=
 \sum_{qj\mid v} b_n(q)\mu(j),\qquad
 n^{0.05255} < j\le n^{1/16},\qquad v>0 .
```

$b_n(q)$ 含原行权及 $\log q$，允许任意单位置虚幂，保留右行的全部限制。只需支持在上述 $\rho$ 区间。对 $n,n'$ 的两列及任意整数 $1\le |z|\le 2N$，在 $v,v+z\in[1,2N]$ 内任取子区间 $I$，都有

```math
 \sum_{v\in I} B_n(v)\overline{B_{n'}(v+z)}
 \ll_M NL^{-M}
 \qquad(M>0).
 \qquad (2)
```

先减去同余密度。以 $N$ 为底，实际模数的指数 $x,y\le0.573975+O(1/L)$。只在一侧取内组。余因子在 $X$ 时取 $sj$，在 $Y$ 时只取 $s$，故内组指数在 $[0.19065,0.21055]$ 内，允许同样的 $O(1/L)$。该组与外组间只需按[第 60 轮](060-swap-means.md)分离标记乘积条件， $\log(rs)$ 可相加拆开。与[第 141 轮](141-period-reflection.md)相比，整个 $j$ 代替了当时的 $bW$。由该轮及[第 210 轮](210-right-shifts.md)的任意窗证明，碰撞、第二零频、非零频的最坏相对指数依次为

```math
 -0.0427,\qquad -0.278075,\qquad -0.000825 ,
```

略去可任意缩小的损失。故计数减密度省幂。两份不同的截点不影响分组。

再用[第 69 轮](069-twin-marker.md)的密度展开。令

```math
 A_n(a)=\sum_{a\mid qj}\frac{b_n(q)\mu(j)}{qj}.
```

密度系数是 $\sum_a R_a(z) A_n(a)\overline{A_{n'}(a)}$，其中 $R_a$ 是 Ramanujan 和。对 $a\le N^{0.01}$，有 $(a,q)=1$，只需 $a\mid j$。在 $j$ 的两个端点各用[第 5 轮](005-kernel-decay.md)的受限莫比乌斯和，均满足 $a$ 不超过截点的平方根。合计 $q$ 只需调和损失。因此 $A_n(a)\ll_M L^{-M}/a$。这里不允许给 $j$ 任意虚幂。小模用 $|R_a(z)|\le a$。大模用 $A_n(a)\ll N^{o(1)}/a$ 和非零差的约数尾

```math
 \sum_{a>N^{0.01}}\frac{(a,z)}{a^2}\ll \tau(|z|)N^{-0.01}.
```

这证明了 (2)。对角则由 $|B_n(v)|\ll L\tau(v)^{O(1)}$ 给出 $O(NL^C)$ 的平方和。

## 使左权不随目标整数改变

给定左加数 $m=pdk$，先不要求 $m < n$。将 $p$ 按素因子从小到大写出，保留平方自由。因每枚都大于 $n^{0.0394}$，可预取有界个位置并对枚数求和。按长位置分支， $H(p)$ 是这些位置的对数之和。给各变量预取不依赖 $n$ 的有限范围，例如各不超过 $2N$。用[第 60 轮](060-swap-means.md)分离所有涉及左参数与 $n$ 或右标记的比较，包括 $d$ 的上下端、长位置认定及区域 $\Omega$。纯右限制和 $j$ 的完整区间留在右列。

把 $n$ 也当作 $[N,2N]$ 中的一个整数变量，可能的乘积比在对数坐标上仍有 $N^{-O(1)}$ 间距。因此整个倍比段共用一套展开，其系数绝对和为 $O(L^{C_0})$。若保留无穷级数，可先截断再用绝对收敛取极限。固定分离指标 $\nu$ 后，左权 $A_\nu(m)$ 不依赖 $n$，逐点至多 $L^{O(1)}\tau(m)^{O(1)}$。只看 $1\le m\le2N$，有 $\sum_m|A_\nu(m)|^2\ll NL^{C_1}$。余下每一项形如

```math
 T_\nu(n)=u_\nu(n)\sum_{1\le m < n} A_\nu(m) B_{n,\nu}(n-m),
 \qquad |u_\nu(n)|\le1.
```

右标记上的虚幂可以拆给 $r,s$，故 (2) 一致适用。

## 用同一例外集求和

在任意集合 $\mathcal E\subset[N,2N]\cap\mathbb Z$ 上，取向量 $m\mapsto\mathbf1_{m < n}B_{n,\nu}(n-m)$。两个不同向量的内积在 $m < \min(n,n')$ 上令 $v=n-m$，则 $z=n'-n\ne0$，正好用 (2)。按[第 211 轮式 (1)–(3)](211-common-multiplier.md)展开平方，用 $NL^{-M}$ 代替非对角的幂次界。于是任取 $P>0$，选择 $M$ 足够大后，

```math
 \sum_{n\in\mathcal E}|T_\nu(n)|^2
 \ll_P N^2\left(L^{C_2}+|\mathcal E|L^{-P}\right).
```

这里 $C_2$ 与 $P$ 无关。先取同一集合，再按分离系数的绝对值加权用柯西，右边多付 $O(L^{2C_0})$。最后取 (1) 中的例外集为 $\mathcal E$，左边合并后至少为 $|\mathcal E|N^2 L^{-2J}$。选 $P>2J+2C_0+1$，吸收含 $|\mathcal E|$ 的误差就得到 (1)。

下一步检查四素数项 $S_0$。其右标记由两枚指数均大于 $0.24995$ 的素数构成，上述内组范围不再适用。例外集的大小界本身也不能替代逐偶数下界。

## 核验范围

[SignedExceptions.lean](../lean/SignedExceptions.lean) 核验原始两带的长度、谱预算、互素约去、区间交集、加权平方合计和例外数吸收。

按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SignedExceptions.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化，完整冻结命题未证。
