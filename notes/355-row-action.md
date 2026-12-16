# 第一端剩余类的矩阵系数与最小范数

**第 355 轮，2026-12-16。** [上轮](354-grid-filter.md)式 (2) 的权 $\widehat A_{V\bmod M}(k)$ 依赖第一模数。下面把这个依赖放在一个有限群的酉表示中，并计算所有平移共用一侧向量时的最小范数代价。结论针对给定的每个傅里叶系数。以下为纸面推导。

## 一个有限商

由 [Kıral 与 Nakasuji 式 (5.1)](https://arxiv.org/pdf/2001.01936#page=13)，矩阵 $g$ 的左下角就是第一正模数 $MV$。在 $\Gamma_0(M)$ 中取

```math
A=g_{\{1,2\},\{1,2\}}\bmod M,\quad
c=(g_{31}/M,g_{32}/M)\bmod M,\quad
d=g_{33}\bmod M .
```

把 $c$ 看成行向量。行列式为一，故 $A$ 可逆且 $d=(\det A)^{-1}$。得到有限商 $G$，乘法为

```math
(A,c,d)(A',c',d')=(AA',cA'+dc',dd').
```

映射满射。把 $A$ 提升到模 $M^2$，右上块取零，下行取 $Mc$ 和提升后行列式的逆元。这个模 $M^2$ 的特殊线性矩阵能提升到整数特殊线性矩阵。事实上在每个素数幂上用单位主元作消元，带符号交换和对角块 $\mathrm{diag}(t,1/t)$ 都是初等矩阵之积。后者可由两个带符号交换相乘得到，其中一个交换带比例。再用中国剩余定理逐个提升初等矩阵的参数。

设 $a_r(k)$ 为任意有限族， $r\bmod M$， $k$ 在有限指标集上。要实现的是

```math
a_{c_1}(k)=\langle\pi(A,c,d)\xi_k,\eta\rangle ,
\qquad \mathcal N=\lVert \eta\rVert\left(\sum_k\lVert \xi_k\rVert^2\right)^{1/2}.
```

内积第一变量线性， $\pi$ 为 $G$ 的任意有限维酉表示。还可要求所有向量由上三角幺幂子群固定，其像满足 $c=0,\ d=1$， $A$ 上三角且对角为一。

## 先按加性导子，再按乘法特征

对 $m\mid M$， $s\in U_m=(\mathbb Z/m)^\times$，令

```math
b_{m,s}(k)=\frac1M\sum_{r\bmod M}a_r(k)e_m(-sr),
\qquad
b_{m,\chi}(k)=\frac1{\varphi(m)}
 \sum_{s\in U_m} b_{m,s}(k)\overline{\chi(s)} .
```

为免混淆，第二个下标是特征时表示第二次变换。模一按单元素群理解。记 $P_m$ 为模 $m$ 的本原列向量集合，即两坐标与 $m$ 的公因子为一。写 $J_2(m)=|P_m|=m^2\prod_{p\mid m}(1-p^{-2})$。则精确最小值是

```math
\boxed{\displaystyle
\min\mathcal N=\sum_{m\mid M}\sum_{\chi\in\widehat U_m}
 \sqrt{J_2(m)\varphi(m)}\,
 \left(\sum_k|b_{m,\chi}(k)|^2\right)^{1/2}.} \qquad (1)
```

在 $\ell^2(P_m)$ 上定义

```math
\pi_{m,\chi}(A,c,d)e_x
=\overline{\chi(d)}e_m(cx/d)\,e_{Ax/d}.
```

乘法公式直接验证这是酉表示。取 $v=\sum_{t\in U_m}\chi(t)e_{(t,0)^\top}$， $w=\sum_{x\in P_m}e_x$，两者都满足上面的固定条件。令 $s=t/d$ 得

```math
\langle\pi_{m,\chi}(A,c,d)v,w\rangle
=\sum_{s\in U_m}\chi(s)e_m(sc_1).
```

各加性频率按既约分母出现恰一次。故取直和，在每个分量使用 $b_{m,\chi}(k)v$ 和 $w$，两次反演正好得到要求的值。每个非零分量可把前一族向量乘正数，后一向量除以该数，使两边的平方范数总量在这个分量相等。此时总成本就是 (1) 右侧。

## 为什么没有更小的实现

平移子群 $(I,c,1)$ 的各个特征空间恰为坐标轴，且不同 $m$ 的特征具有不同阶。行列式为一的二阶矩阵传递地作用在本原列上，因为可以用贝祖关系把任意本原列补为行列式一的矩阵，并提升到模 $M$。所以每个表示不可约。固定第一基列时，取 $A=\mathrm{diag}(d,d^{-2})$， $c=0$，任意单位 $d\bmod M$ 都适用。在该轴上作用为 $\overline{\chi(d)}$，故不同特征的表示互不等价。

由有限群矩阵系数正交，每种不可约表示的系数矩阵唯一。也可将两个表示之间的任意矩阵在群作用下平均，得到交织算子。对不等价表示它为零，对同一不可约表示它为迹除以维数乘恒等，取矩阵单位便得正交性。

在任意实现内，将同一种不可约表示的副本按 $i$ 标记。对每个 $k$ 必有

```math
\sum_i \xi_{k,i}\eta_i^\ast=b_{m,\chi}(k)vw^\ast.
```

以两边的单位向量 $v/\lVert v\rVert,w/\lVert w\rVert$ 取矩阵元，对 $i$ 用柯西再对 $k$ 求平方和，得

```math
\lVert v\rVert\lVert w\rVert\lVert b_{m,\chi}\rVert_2
\le\left(\sum_{k,i}\lVert \xi_{k,i}\rVert^2\right)^{1/2}
 \left(\sum_i\lVert \eta_i\rVert^2\right)^{1/2}.
```

再对所有分量用柯西就得到反向界。下界未要求向量满足固定条件。

## 只开一个分母

取 $a_r(k)=1_{r=r_0}z_k$， $r_0$ 为单位。此时

```math
M B^{-o(1)}\lVert z\rVert_2\ \ll\ \min\mathcal N
\ \ll\ M B^{o(1)}\lVert z\rVert_2 . \qquad (2)
```

上界可直接用 $G$ 在行向量 $(x,y,t)$ 上的右作用，其中 $x,y\bmod M$， $t$ 为单位。行向量右乘分块下三角矩阵，其左上块为 $A$，右上块为零，下行为 $(c,d)$。对函数作右平移，取 $\eta$ 为 $(0,0,1)$ 处的单位质量， $\xi_k$ 为 $z_k 1_{x=r_0}$，成本 $\sqrt{M\varphi(M)}\lVert z\rVert_2$。

下界只取 $m=M$。设 $G_\chi=\sum_{s\in U_M} e_M(-sr_0)\overline{\chi(s)}$。乘法正交给 $\sum_\chi |G_\chi|^2=\varphi(M)^2$。固定 $\chi$，把 $r_0$ 扩到全部剩余类，加性正交给平方和 $M\varphi(M)$。单位处绝对值相等，故 $|G_\chi|\le\sqrt M$。于是 $\sum_\chi |G_\chi|\ge\varphi(M)^2/\sqrt M$。代入 $b_{M,\chi}=G_\chi z/(M\varphi(M))$ 得 (2)。

上轮只取一个 $(u,h)$，单位权且 $(h,M)=1$ 时正是这个情形。由窗不交、删去的分子占比趋零及截断尾的快速衰减，有 $\lVert z\rVert_2\asymp\sqrt{Q/X}$。故中心的最小代价为 $B^{20.6+o(1)}$。这一计算只评价第一端系数的实现。单个分母对原问题非常稀疏，不能据此断言原和很大，也不能据此否定所有谱估计。

上轮 (2) 仍待证。下一步把要求放宽到只在实际既约分数上取给定的值，允许不同平移之间抵消，检验这样能否减小代价。

[RowAction.lean](../lean/RowAction.lean) 的 `B33.ra_lift`、`B33.ra_mul`、`B33.ra_phase`、`B33.ra_stabilizer`、`B33.ra_character`、`B33.ra_norm`、`B33.ra_mass`、`B33.ra_size` 核验分块乘法、相位、稳定子、换元、标量不等式和指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RowAction.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。有限群表示、最小值与解析估计未形式化，完整命题未证。
