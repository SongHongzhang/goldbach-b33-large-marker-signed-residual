# 把不同小模数的分数平移放到同一素模上

**第 308 轮，2026-12-16。** [上轮](307-clean-kernel.md)式 (4) 的平方是一个充分条件。这里把它化成同一个大素数模上的短频能量。每个小模数的每个单位类只需选一个代表元，允许各自移动很多个周期。所有分数平移仍互不重合。以下为纸面推导。

## 共同的有限傅里叶变换

省去上轮式 (4) 的撇号，写 $b=\pm n/w$。用 $B=n^{1/176}$ 作底， $M,N,q,J$ 的指数分别在 $80,32,85,11$ 左右，偏差均不超过 $0.002$。 $W$ 非负，支集固定且有界， $V$ 支于 $l\asymp N$，允许对数幂大小。定义

```math
S_r(y)=\sum_{v\bmod r}^{*} e_r(v+y/v),\qquad
L_A(x)=
\begin{cases}
q^{-1/2}S_q(-A/x),&x\ne0,\\ 0,&x=0.
\end{cases}
```

每个 $j$ 选一组单位类代表 $\mathcal A_j$，只要求

```math
|a|/j\le B^2,\qquad a\in\mathcal A_j.
```

用 $x$ 表示模 $q$ 的变量，定义

```math
\begin{aligned}
c_{jal}&=\gamma_j\sqrt{J/j} V(l)
 j^{-1/2} S_j\left(-\frac{bl}{q^2a}\right),\\ G(x)&=\sum_j\sum_{a\in\mathcal A_j}\sum_l c_{jal}
 L_{bl/j^3}(x+a/j),\\ \mathcal F G(m)&=\frac1q\sum_{x\bmod q}G(x)e_q(-mx).
\end{aligned}
```

第一行的分式在模 $j$ 下计算，第二行两个分式都在模 $q$ 下计算。

上轮式 (4) 等价于下列估计，两个方向允许改变幂次节省的大小

```math
\boxed{\sum_m W(m/M)|\mathcal F G(m)|^2
\ll \frac{qJ^5}{M} B^{-\delta}}
\qquad(\delta>0). \qquad (1)
```

在中心尺度上右端要求低于 $B^{60}$ 一个正幂。可用任意一套满足上界的代表元，包括依赖各模数的选择。

## 精确反演多出一个相位

先对 $m$ 作正号完整变换。由上轮式 (1)，若频率 $t$ 与 $qj$ 不互素，结果为零。否则由中国剩余定理

```math
\sum_{m\bmod qj} U_{qj}(b;l,m)e_{qj}(tm)
=S_q\left(-\frac{bl}{j^2t}\right)
 S_j\left(-\frac{bl}{q^2t}\right).
```

确实，在 $p\mid j$ 处局部的核参数含 $(qj/p)^{-3}$，频率含 $(qj/p)^{-1}$，所以相除后留下 $(qj/p)^{-2}$，正是第二个普通和的局部缩放。这对 $p\mid l$ 也成立。

写 $t=jx+a$。当 $x+a/j=0\bmod q$，定义中的零值正好删去这一极点。反演得到

```math
\sum_j\gamma_j\sum_l V(l)U_{qj}(b;l,m)
=\sqrt{q/J} \mathcal F G_m(m),
```

其中 $G_m$ 与 $G$ 的区别仅是每个 $c_{jal}$ 要乘

```math
\exp\left(-2\pi\mathrm i \frac m q\frac aj\right).
```

这里 $a/j$ 是实数。不能因这个相位趋近一就直接丢掉它，逐项绝对值之和太大。

## 用完整平均控制误差

对 $G$ 中每个系数再乘任意模不超过一的数，记所得为 $G_*$。有

```math
\frac1q\sum_x |G_*(x)|^2
\ll n^{o(1)}\left(J^2 N+\frac{J^4N^2}{\sqrt q}\right)
\ll B^{65.52+o(1)}. \qquad (2)
```

先由普通 Kloosterman 和的 Weil 界和平方自由乘法性得 $|c_{jal}|\ll n^{o(1)}$，在 $p\mid l$ 处只用 $S_p(0)=-1$。若 $a/j=a'/k\bmod q$，则 $|ak-a'j|\ll B^2J^2 < q$，故两有理数相同。最简分数且分母为正，迫使 $j=k,a=a'$。

同一平移时，对 $A,C\ne0$ 有

```math
\frac1q\sum_x L_A(x)\overline{L_C(x)}
=\mathbf1_{A=C}-1/q-1/q^2,
```

见[第 306 轮](306-mixed-cuts.md)的单位正交计算。因短边小于 $q$，同一平移的主项只许同一 $l$，总计 $O(n^{o(1)}J^2N)$。不同平移之差为 $d\ne0$，由素模上的变换与 Parseval，

```math
\frac1q\sum_x L_A(x)\overline{L_C(x+d)}
=\frac1q\sum_{y\bmod q}K_q(Ay)\overline{K_q(Cy)}e_q(-dy)
\ll q^{-1/2}.
```

最后用 [Maynard 引理 14.1](https://arxiv.org/pdf/2006.08250#page=69)， $y=0$ 只贡献 $q^{-3}$。这证明了 (2)。

把实相位按幂级数展开，取 $(a/(jB^2))^k$ 放进 $G_*$。每一阶在 $m$ 上只剩一个共同系数。由于 $W$ 的支集内 $m$ 对模 $q$ 不重复，Parseval 与三角不等式给出

```math
\begin{aligned}
&\left(\sum_m W(m/M)|\mathcal F(G_m-G)(m)|^2\right)^{1/2}\\ &\qquad\ll B^{65.52/2+o(1)}
 \sum_{k\ge1}\frac{(C_0 M B^2/q)^k}{k!}
\ll B^{65.52/2-2.99+o(1)} .
\end{aligned}
```

其中 $C_0$ 由固定支集决定。平方后指数至多 $59.54+o(1)$，而 $qJ^5/M\ge B^{59.98}$。乘回 $q/J$ 恰得上轮平方尺度。再次用三角不等式便得两个方向。

## 还缺多少

完整平均的逐对估计在中心给 $B^{65.5}$。即使短频能量只占完整上界中的长度比例 $M/q=B^{-5}$，也仅到 $B^{60.5}$。这只是比较两个尺度，尚未证明该比例上界。实际要对带小模数相位的 $G$ 验证 (1)。下一步利用可自由选择代表元的结论，在某个与 $j$ 互素的小整数的倍数中取代表，检查能否在一批乘法伸缩之间保留共同系数。

[ShiftAverage.lean](../lean/ShiftAverage.lean) 的 `B33.shift_crt`、`B33.shift_fraction`、`B33.shift_budget`、`B33.shift_cost`、`B33.shift_scale`、`B33.shift_moment` 核验有限域分式、尺度与预算、同一平移的常数化简。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ShiftAverage.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。完整傅里叶推导未形式化，(1) 与原题未证明。
