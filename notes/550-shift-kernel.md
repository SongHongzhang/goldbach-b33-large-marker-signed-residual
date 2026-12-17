# 把共同平移平均写成一个确定的差值核

**第 550 轮，2026-12-17。** [第 549 轮](549-two-parabolas.md)给出了两个图点集与跨组差的统一界。现在固定原权，先在平移上取完整平均。这样可以得到与[第 543 轮](543-primitive-rows.md)带权异频率矩形等价的估计目标。这里的等价只指允许固定幂节省的矩形上界。

## 卷积公式

取[第 548 轮](548-high-character.md)的 $`r=1`$，不用最后的字符取整。写 $`t=[\lambda\Phi_s(k)]_q`$，原项 $`f_s(k)=a_s(k)e_q(t)`$，保留所有实际权和已有位置限制。按第 549 轮记号令

```math
 M=P^2,\quad D=B^{29.9},\quad P\asymp Q/D,\quad
 x_i=iP+[i^2]_P,\quad y_j=jP+[2j^2]_P.
```

只用删去短差端点后的两组图点，共 $`g_1,g_2`$ 个。预先给每对行指定至多 $`B^{0.04}`$ 个禁用高位差，组成 $`E\subset\mathbb Z/P`$，可取 $`E=\{0\}`$。写

```math
 \begin{aligned}
 F_E(v)&=\frac M{g_1g_2T_q^2}
 \sum_{\substack{i,j\\[2pt] j-i\notin E}}e_P(j-i)
 \sum_{0\le a,b < T_q}
 {\bf1}_{y_j+b-x_i-a=v\bmod M},\\[2pt]
 K_E(d)&=(1-\theta)F_E(n)+\theta F_E(n+1),
 \qquad n+\theta=M[d]_q/q,\quad n\in\mathbb Z,\quad 0\le\theta < 1.
 \end{aligned}
```

函数 $`F_E`$ 按模 $`M`$ 取值。每对段内偏移至多四个图点对，故 $`|K_E|\le 4M/(g_1g_2)\ll1`$。以下规范傅里叶和不除以模数。对所有 $`h\bmod q`$，

```math
 \boxed{\left|\sum_{d\bmod q} K_E(d)e_q(-hd)
 -q{\bf1}_{h=1}\right|\ll_\circ B^{29.94}.} \qquad (1)
```

## 两次平移与中心化

把网格位置改为 $`u_\beta(t)=\lfloor Mt/q+\beta\rfloor`$，其中 $`\beta`$ 均匀取 $`0,1/q,\ldots,(q-1)/q`$。相邻间距仍至少为 $`T_q`$，因为对全体位置加同一个分数。固定 $`\beta`$，照旧取均匀整数平移 $`\tau\bmod M`$。对 $`d=t'-t`$，网格差以 $`1-\theta,\theta`$ 的概率等于 $`n,n+1\bmod M`$。这是因为 $`Mt/q+\beta`$ 的小数部分均匀遍历这 $`q`$ 个分数。给定图点和偏移，只要差相等便有唯一整数平移。交叉补权乘积再除以 $`M`$ 正好是 $`F_E`$ 前的系数。

先不禁用任何差，也不更换显式字符。对任意复向量 $`z,z'`$，分别取两侧补权和

```math
 U=\sum_t z(t)e_q(t)H_1(t),\qquad
 V=\sum_{t'} z'(t')e_q(t')H_2(t').
```

固定 $`\beta`$。对 $`\tau`$ 取平均，均值就是去掉 $`H_1,H_2`$ 的和。[第 547 轮](547-shared-rotation.md)的方差证明原样有效。展开中心化乘积，两个一次项均值为零，故

```math
 \left|{\bf E}_\tau\overline U V-
 \overline{{\bf E}_\tau U}\,{\bf E}_\tau V\right|
 \ll_\circ D\|z\|_2\|z'\|_2.
```

把 $`e_q(t'-t)`$ 换成 $`e_P(j-i)`$。第 548 轮的位置误差仍为 $`O(1/P)`$，额外平移 $`\beta`$ 在差中消失。按第 549 轮，任意位置对的补权乘积平均为 $`O(1)`$，故核的逐项误差为 $`O(1/P)`$，算子范数误差至多 $`O(q/P)`$。再禁用 $`E`$，受影响的每行每列至多有 $`O((q/P)|E|)`$ 项，元素仍有常数界。总算子范数误差为 $`O_\circ(B^{29.94})`$。对 $`\beta`$ 平均后得到差值核。用向量 $`e_q(-ht)`$ 测试即得 (1)。

## 放回实际矩形

以 $`\mathcal R`$ 表示原带 $`1/W_*`$ 的异频率和，令 $`\mathcal R_E`$ 为

```math
 \mathbb E\frac1{W_*}\sum_{k\ne l}\sum_{s,s'}
 \overline{a_s(k)}\,a_{s'}(l)\,
 K_E\left(\lambda(\Phi_{s'}(l)-\Phi_s(k))\right).
```

允许 $`E`$ 和 $`\lambda`$ 随行对变化，选择必须先于两次平移。[第 544 轮](544-phase-mass.md)的重数二矩同时控制整和与减回的同频率项，故

```math
 |\mathcal R_E-\mathcal R|\ll_\circ B^{29.94} r_0^2 KL^4
 \ll_\circ \mathcal B B^{-0.02}.
```

此误差对原权一致。可以在算完平移平均后取上确界，或直接使用确定的 $`K_E`$。不必估计中位数。反过来，(1) 表明新核仍有一个大小约为 $`q`$ 的傅里叶系数。因此仅用其算子范数和重数二矩，仍不能解决带符号和。需要使用原权与相位生成方式的关系。

对 $`(P,q)=(17,89),(23,157),(31,239),(41,431),(47,449)`$，每组单独构造两图，$`E=\{0\}`$。每组取 $`d=0,\lfloor q/12\rfloor,2\lfloor q/12\rfloor,\ldots < q`$，$`t=[73d+9]_q`$。共 65 组直接平移平均与插值式的数值差小于 $`3\cdot10^{-13}`$。遍历频率，(1) 左端除以 $`q/P`$ 在每组的最大值均小于 $`4.6`$。只作有限检验。

[SquareSelectB.lean](../lean/SquareSelectB.lean) 的 `B33.bsqsel_expand`、`B33.bsqsel_avg`、`B33.bsqsel_grid`、`B33.bsqsel_cost`、`B33.bsqsel_range` 核验中心化乘积、有限平均、取整距离、卷积归一及指数预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SquareSelectB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
