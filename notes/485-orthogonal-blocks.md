# 沿互相垂直的方向同时分行和列

**第 485 轮，2026-12-17。** 在[上轮](484-mixed-path.md)的三行两列中，可进一步要求任一小素数处，**任意两行之差与两列之差的内积非零**。这个条件同时用到四个位置。先把正交条件分成两组平行线，处理包住中间行的两端，再处理相邻行。

## 结论与预处理

沿用[第 482 轮式 (1)](482-joint-path.md)及[第 483 轮](483-inverted-lines.md)的删组和删行，限于同对正频率满盒。保留第 484 轮末尾的全部限制。写 $p=u$ 或 $v$，第 484 轮的行点和列点分别记为 $R_i$ 和 $\xi_j$。在两处再同时要求

```math
 (R_a-R_b)\cdot(\xi_j-\xi_k)\ne0,\qquad
 (a,b)=(i,r),(i,l),(l,r).
```

所得带符号和模长对两端行权的最大值记为 $W$，未保留组仍置零。则对指定整数，

```math
 G(N)\ll B^{-5.5+o(1)}+
      \left(\frac{\mathbb E W}{M^3P^2}\right)^{1/4}. \qquad (1)
```

这里还作一次筛选。把[第 460 轮](460-local-rank.md)的四余类方差门槛从 $B^{12}P$ 调到 $B^7P$。超标组占比至多 $B^{-7+o(1)}$，且此前已保留组满足 $n\ll M,m\ll P$，所以损失也至多 $B^{-7+o(1)}$。固定 $p$ 处一个列点，或在两个小素数处各给一条指定直线，所许四余类数均为 $O(B^{22})$，故列数至多

```math
 \ll P B^{-22}+(B^{22+7}P)^{1/2}\ll P B^{-22}.
```

在一处给一条直线，仍有 $O(P/p)$ 列、 $O(M/p)$ 行。下文记 $\rho=1/p$。

## 正交的分块

用 $V,J,A,T$ 和 $a=V^*e$ 表示上轮的矩阵、两个最大值和列向量， $e$ 为达到 $T$ 的行权。写

```math
 x=\sqrt{T/(M^3P^2)},\qquad
 A\le\sqrt{nT}\ll M^2P x .
```

令 $d$ 遍历平面的 $p+1$ 个一维子空间。对每个 $d$，按平行于 $d$ 的直线分列，按平行于 $d^\perp$ 的直线分行。记列块为 $C$，行块为 $H$，子矩阵为 $V_{HC}$，保留全部行的列块为 $V_C$。用 $e_H,a_C$ 表示相应限制。所选两行在同一行块、两列在同一列块的次数恰为

```math
 \mathbf 1_{(R_a-R_b)\cdot(\xi_j-\xi_k)=0}
  +p\,\mathbf 1_{R_a=R_b}\mathbf 1_{\xi_j=\xi_k}.
```

非零列差确定 $d$，非零行差也确定 $d$，此处包括各向同性方向。双重合项即使乘 $p$ 也只占 $O(p\rho^3)=O(\rho^2)$，用行直线界和列单点界即可。

## 两端行差

先不加任何其他限制，只求上面次数加权的第 484 轮式 (1)。当两端 $i,r$ 同块时，这个和为

```math
 \sum_{d,C,H}\Vert V_C V_{HC}^* e_H\Vert_2^2 .
```

固定 $d,C$，令 $K_C=V_C^*V_C$。因 $\Vert e_H\Vert_2^2\le |H|\ll M\rho$，在半正定矩阵的顺序下

```math
 \sum_H V_{HC}^*e_H e_H^* V_{HC}
 \ll M\rho\sum_H V_{HC}^*V_{HC}=M\rho K_C .
```

左乘 $K_C$ 后取迹，得到原和至多为 $O(M\rho\sum_{d,C}\mathrm{tr}(K_C^2))$。按两个列点相同与否，

```math
 \sum_{d,C}\mathrm{tr}(K_C^2)
 =\mathrm{tr}(J^2)+p\sum_\xi \mathrm{tr}((V_\xi^*V_\xi)^2)
 \ll mA+M^2P^2\rho .
```

这里 $V_\xi$ 为单个列点对应的全部列，单点至多 $O(P\rho^2)$ 列，内积模长至多 $n$。故两端项为 $O(M^3P^2\rho(x+\rho))$。

## 相邻行差

取 $i,l$ 同块，另一种由共轭反转得到。按五个位置展开，加权和为

```math
 \sum_{d,C,H} (V_{HC}^*e_H)^* V_{HC}^* V_{HC} a_C .
```

对两向量作柯西。第一份平方和至多 $O(M^2P)$。确实每个列编号在每个方向上，对行块求和的代价至多 $\sum_H |H|^2\ll M^2\rho$。第二份用 $\Vert V_{HC}\Vert_{\rm op}^2\le |H|\thinspace|C|\ll MP\rho^2$，得到

```math
 \begin{aligned}
 \sum_{d,C,H}\Vert V_{HC}^* V_{HC} a_C\Vert_2^2
 &\ll MP\rho^2\sum_{d,C}\Vert V_C a_C\Vert_2^2 ,\\[3pt]
 \sum_{d,C}\Vert V_C a_C\Vert_2^2
 &=\Vert Je\Vert_2^2+p\sum_\xi\Vert V_\xi a_\xi\Vert_2^2
 \ll T+MP\rho A .
 \end{aligned}
```

最后用单点块的算子范数平方至多 $O(MP\rho^2)$。两份合计后，原和模长至多

```math
 \ll M^3P^2\rho\sqrt{x^2+\rho x}
 \le M^3P^2\rho(x+\rho).
```

## 去掉重合并合并限制

每个四位置条件只在两个差均非零时施加。与上面加权和的差，除双重合修正外，还有行点相同或列点相同的项。各自单独施加由第 484 轮的两位置估计控制，其交集直接计数。因而每个四位置条件单独施加时，代价均为 $O(M^3P^2\rho(x+\rho))$。

固定四个位置中任意三个，剩下一处若有可选值，须落在一条指定直线上。故与不同位置集合的条件相交时，沿用上轮的两次计数。相同四个位置在两个小素数处同时受限时，固定两行和第一列，第二列在两处各落在一条直线上，开头的 $O(P B^{-22})$ 界适用。于是所有交集项都在 $O(M^3P^2B^{-22})$ 内。

容斥后 $x^2\le W/(M^3P^2)+O(B^{-11}x+B^{-22})$，吸收一次项即得 (1)。

另在 $p=3,5,7,11,13$ 上用含重复点的六行七列测试。行点为 $(1,1),(1,1),(2,1),(2,2),(1,2),(-1,1)$，列点为 $(2,1),(1,2),(1,1),(1,1),(2,2),(1,-1),(-1,-1)$。行列从零编号，取 $V_{ij}=\mathrm i^{i^2(j+1)+(i+2)j^2+3i+1}$， $e=(1,\mathrm i,1,-1,\mathrm i,-1)$。两种分块和都等于直接正交项加上双重合修正，相邻情形保留了虚部。这只核对有限等式。

下一步检验同时涉及五个位置的局部总相位为零时，能否用局部移位平均代替沿方向分块。指定整数所需的其余带符号和仍待证。

[OrthogonalBlocksB.lean](../lean/OrthogonalBlocksB.lean) 的 `B33.bopbz_orth`、`B33.bopbz_repeat`、`B33.bopbz_absorb`、`B33.bopbz_pair`、`B33.bopbz_cost`、`B33.bopbz_scales` 核验正交方向、重计修正、平方吸收、相邻项开方、两类尺度及方差门槛。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/OrthogonalBlocksB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
