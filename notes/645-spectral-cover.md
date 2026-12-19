# 九次迹中分开十八个短频率

**第 645 轮，2026-12-19。** 仍用[第 643 轮](643-spectral-tail.md)的列非对角矩阵 $`E`$ 和[上轮](644-spectral-cycle.md)的谱绝对值 $`F=|E|`$，$`T_j=\mathrm{tr}(F^j)`$。在每个无序列对上给定固定个数的标签，允许随素数而变。每一栏中每个值至多命中 $`O_\circ(\sqrt Q)`$ 个列对。只限制不同循环位置之间的标签相等，可任选固定多个禁配条件。

令 $`S_9`$ 为保留位置上的 $`E_{i_1i_2}\cdots E_{i_9i_1}`$ 之和。则

```math
 \boxed{\mathbb E_q S_9\ll_\circ Q^8 K^4
 \quad\Longrightarrow\quad
 \mathbb E_q A_{\rm orig}^2\ll_\circ B^{-p-0.158}.}
```

左侧仅需上界，仍待证明。取列对中两个短频率为两栏，跨位置禁止四种相等，就只剩十八个不同标量。

## 压缩谱绝对值

由 $`E=U^*U-D`$ 和 $`\|D\|_{\rm op}\ll Q`$，所有负特征值的绝对值至多 $`C Q`$，故

```math
 F\le E+2CQ\,{\rm Id},\qquad
 T_9\le\mathrm{tr}(E^9)+2(CQ)^7 T_2 .
```

对取同一标签值的坐标投影 $`P`$，每项 $`E_{ij}\ll\sqrt Q`$，故 $`\|PEP\|_{\rm op}\ll_\circ Q`$。于是所有这些 $`P`$ 满足 $`\|PFP\|_{\rm op}\le M`$，其中 $`M\ll_\circ Q`$。这一步允许标签在一整组列上重复。

## 两个切口

仍按上轮容斥和独立符号处理。选中的一次相等给出两套投影 $`P_t,R_t`$，各自两两正交，按标签值 $`t`$ 对应。其他条件由对角收缩实现。在切口上的收缩可留在压缩块的两端，因其与坐标投影可交换，不增大相应范数。所需估计归为

```math
 \sum_t|\mathrm{tr}(P_t X R_t Y P_t)|,
```

其中 $`X,Y`$ 各有 $`r,9-r`$ 个 $`E`$，之间夹对角收缩。令 $`b=7/(r-1)`$。若 $`r=1`$，由 $`E=F^{1/2}\mathrm{sgn}(E)F^{1/2}`$，每块的算子范数至多 $`M`$。否则

```math
 \sum_t\|P_t X R_t\|_b^b\le M^{b-1}T_8,\qquad 2\le r\le8 . \qquad (1)
```

为证 (1)，写 $`X=F^{1/2}Z F^{1/2}`$。逐块选非零奇异值的左右单位奇异向量 $`u,v`$，分别属于两套投影的像空间。令 $`u'=F^{1/2}u,v'=F^{1/2}v`$，两者范数平方均至多 $`M`$。由极分解和标量凸性，

```math
 |\langle u',Zv'\rangle|^b\le \tfrac12 M^{b-1}
 \big(\langle u',|Z^*|^b u'\rangle+\langle v',|Z|^b v'\rangle\big).
```

左右两套向量在乘 $`F^{1/2}`$ 前各自跨块正交。合计后用
$`\mathrm{tr}(F|Z|^b)\le\|F\|_8\|Z\|_{8b/7}^b\le T_8`$，因 $`Z`$ 含总次数 $`r-1`$ 的谱因子。另一项同理。两段的指数共轭，包括 $`\infty,1`$，故总贡献至多 $`M T_8`$。

## 回代与间距

用 $`T_8\le T_2^{1/7}T_9^{6/7}`$，把固定多个交集的总贡献吸收到 $`T_9/2`$ 和 $`O_\circ(Q^7 T_2)`$ 中。由 $`T_2\ll_\circ Q K^4`$，得到

```math
 T_9/2\le S_9+O_\circ(Q^8 K^4).
```

于是上述假设给出前 $`H_0`$ 个正特征值之和的素数平均至多 $`O_\circ(H^{8/9} Q^{8/9}K^{4/9})`$。按第 643 轮的四次迹和单侧平方回代，相关项指数加 $`p`$ 后为

```math
 p+x/2-3\kappa/2-\ell+(4\kappa-x-d)/18 < -0.158 .
```

取 $`J=\lceil B^{2.48}\rceil`$。给每个标量 $`w`$ 赋两栏 $`\lfloor|w|/J\rfloor`$ 和该数加一。一个值每栏至多命中 $`O_\circ(JK)`$ 个列对，由 $`\kappa < x/2-2.48`$ 合格。跨位置禁止相等，可保证不同位置的标量绝对值相隔至少 $`J`$。

同一位置的两标量要另处理。先把全部频率对中绝对值相差小于 $`J`$ 的列对归入同一特殊类，大小 $`O_\circ(JK)`$。在第 643 轮中也可直接去掉这些列，因为它们的格拉姆矩阵算子范数至多 $`O_\circ(Q)`$（对角加非对角行和）。它们在 $`UU^*`$ 中加出的正项按第 641 轮对角界处理，只付 $`O_\circ(Q/K^3)`$。对剩余主子矩阵做本轮论证即得全部十八个绝对值的间距。下一步检查四个标量形成的完整相关还有哪些必须单独处理的退化。

[SpectralCoverB.lean](../lean/SpectralCoverB.lean) 的 `B33.bspecover_abs`、`B33.bspecover_odd`、`B33.bspecover_cost`、`B33.bspecover_power`、`B33.bspecover_window` 核验谱绝对值、奇次迹代价、吸收、共轭指数及全窗余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SpectralCoverB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
