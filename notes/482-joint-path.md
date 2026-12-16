# 共用中间行的两个行差

**第 482 轮，2026-12-17。** [上轮](481-difference-cost.md)说明，在指定移位下，分批补全单个行差再逐项计算碰撞会丢失所需的节省。这里将两个行差连接起来。它们共用一行，另外两行保留权。任两行或两列在任意一个局部坐标上相同的项都可以移出。

## 目标

取[第 471 轮](471-residue-sieve.md)的 $G(N)$，限同对正频率满盒及 $55.99\le s\le56$。取 $M=B^{129-2s}$， $P=B^{4s-149}$， $t=2s-107$。沿用[第 457 轮](457-ratio-cost.md)的行列与相位矩阵 $V$。对三处均为单位的指定移位，在下文保留的每组 $(q,\tau,u,v)$ 内，定义

```math
 W=\max_{|e_i|\le1}\left|
 \sum_{i,l,r,j,k}^{*}\overline{e_i} e_r
 V_{ij}\overline{V_{lj}}V_{lk}\overline{V_{rk}}\right| .
```

$i,l,r$ 为行， $j,k$ 为列编号。星号表示如下逐坐标限制。

- 三行的 $h$ 模 $u$ 两两不同， $h'$ 模 $u$ 也两两不同，模 $v$ 同样要求。
- 两列的四个局部坐标 $(k\bmod u,k'\bmod u,w\bmod v,w'\bmod v)$ 在每个位置都不同。此处括号内沿用原列的变量名。

未保留组和非单位移位取 $W=0$。则对指定的 $N$，

```math
 \boxed{G(N)\ll B^{-5.5+o(1)}
       +\left(\frac{\mathbb E W}{M^3P^2}\right)^{1/4}.} \qquad (1)
```

期望仍按第 471 轮遍历全部组。为使该同对量省过 $t$，只需 $\mathbb E W\ll B^{517-6s-\delta}$，其中 $\delta>0$ 固定，因为 $M^3P^2 B^{-4t}=B^{517-6s}$。在 $s=56$ 时所需指数为 $181-\delta$。此项仍待证。

## 两类余类的大小

先按[第 464 轮](464-reverse-center.md)只保留高度大于 $B^{37}$、四余类方差至多 $B^{12}P$ 的组。短比值由[第 468 轮](468-local-shift-gram.md)的计算至多花 $B^{-5.98+o(1)}$，方差筛选至多花 $B^{-6+o(1)}$，均按 $MP$ 归一化。行列数 $n\ll M,m\ll P$。固定一个局部列坐标，合并至多 $O(B^{33})$ 个四余类。由[第 460 轮](460-local-rank.md)的均值与柯西，同一值下的列数至多

```math
 \ll P B^{-11}+(B^{33+12}P)^{1/2}\ll PB^{-11}.
```

再取 $p=u,v$，在 $h'=\tau h\bmod q$ 的行格内加条件 $p\mid h$ 或 $p\mid h'$，每次只加一个条件。所得子格行列式绝对值为 $z=qp$。若有非零格向量的最大范数至多 $z/H$，去掉这个比值。两分量都小于 $q$，不能有零分量，故每个向量决定一个比值。例外比例为

```math
 \ll (z/H)^2/(pq)\ll p/M\ll B^{-6}.
```

余下任意单坐标余类都在一个格陪集中。设子格最短向量长度为 $d$。若 $d>H$，至多一个点。否则沿最短向量方向分直线。行列式取值的步长为 $z$，每条线上点距至少为 $d$，故点数

```math
 \ll (1+dH/z)(1+H/d)\ll H^2/z\ll MB^{-11}.
```

设两行在上述四个位置之一相同即为相关，两列同理，包含自身。每行至多相关 $D_r\ll MB^{-11}$ 行，每列至多相关 $D_c\ll PB^{-11}$ 列。

## 怎样在只有一个限制时保留符号

令 $J=VV^*$，定义

```math
 A=\max_{|e_i|\le1} e^*Je,\qquad
 T=\max_{|e_i|\le1} e^*J^2e .
```

原组矩阵和的上确界 $L$ 满足 $L^2\le mA$， $A^2\le nT$，两次都是柯西。还有

```math
 \mathrm{tr}(J^2)=\sum_j V_j^*J V_j\le mA ,
```

因为每个列向量 $V_j$ 都是允许的行权。取达到 $T$ 的 $e$，展开得去掉星号的五重和。先只加下列四种相关限制中的一种。

1. **首行与中间行相关。** 将 $J$ 只保留相关位置，记作 $J_0$。每行每列绝对值之和至多 $mD_r$，故 $|e^*J_0Je|\le mD_r\sqrt{nT}$。中间行与末行相关同理。
2. **首行与末行相关。** 因 $J^2$ 半正定，条目模长至多是两个对应对角元的算术平均。合计至多 $D_r\thinspace\mathrm{tr}(J^2)\le D_r mA$。
3. **两列相关。** 写 $a=V^*e$，条目模长至多 $n|a_j a_k|$，合计至多 $nD_c\Vert a\Vert_2^2\le nD_c A$。

不同限制中至少两种同时成立时，若两种都是行限制，三行沿两条边至多有 $n D_r^2$ 种选择。若一行一列，至多有 $nD_r mD_c$ 种行列选择。故所有交集项可直接估到 $O(M^3P^2 B^{-22})$。同一对上的多个坐标重合已并成一个关系，不在这里重复计数。

按四个限制容斥，利用 $A\le\sqrt{nT}$，得到

```math
 T\le W+O\left(M^{3/2}PB^{-11}\sqrt T+M^3P^2B^{-22}\right)
 .
```

用平方不等式吸收 $\sqrt T$ 项，得 $T\ll W+M^3P^2B^{-22}$。于是 $L^4\le m^2nT$，平均开四次方并补回移去的组，即得 (1)。

在这个论证中，行列相关可以换成任意满足相同最大次数界的对称关系。单个限制原本只省 $11$，这里通过保留另一个行差或两端的权，吸收后省到 $22$。下一步检验三行在某个小素数处共线时能否得到同样的效果。

[JointPathB.lean](../lean/JointPathB.lean) 的 `B33.bjhpz_factor`、`B33.bjhpz_edge`、`B33.bjhpz_absorb`、`B33.bjhpz_bound`、`B33.bjhpz_count`、`B33.bjhpz_margin` 核验共轭因子整理、相邻项比较、平方吸收、四次方上界、仿射格计数及指数余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/JointPathB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
