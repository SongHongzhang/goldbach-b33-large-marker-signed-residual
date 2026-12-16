# 只在实际有理移位上求无窗口约数部分的平均

**第 303 轮，2026-12-16。** [第 298 轮](298-unit-boxes.md)给出越过两斜边交点的逐模充分条件 (U)。现在把[第 302 轮](302-divisor-window.md)的小模数平均带回原标记问题。余下只需在目标整数决定的一族有理移位上做加权平均。以下是纸面归约，**余下的估计仍待证**。

## 一个新的充分条件

令 $L=\log(2n)$， $B=n^{1/176}$，固定有理数 $0 < \varepsilon\le10^{-7}$。沿用第 298 轮的素数 $q$、平方自由 $r=qj_0$ 及三边 $H_i$ 的全部窗口，取整数

```math
1\le w\le n^{229\varepsilon},\qquad (nw,r)=1,\qquad
w\le n^{29\varepsilon}(n^{1/16}/j_0)^2 .
```

再限制

```math
H_1H_2H_3\le n^\varepsilon r^3w/n . \qquad (1)
```

写 $y=t_1t_2t_3$，用上轮的 $\mathcal D(y)$ 检测 $y$ 有无落在 $[B^{22},B^{26}]$ 的约数。记

```math
\mathcal E_n(q,j_0,w)=
\sup\left|\sum_{\substack{t_i\ge1\\(y,r)=1\\\mathcal D(y)=0}}
 K_r(\pm n\overline w y)\prod_i V_i(t_i/H_i)\right| .
```

上确界取允许的长度、符号及一族统一控制的光滑权。具体地， $V_i$ 紧支于 $[1,2]$，每个固定阶导数均以预先给定的对数幂和常数为界。空族取零。以下估计要求对任一这样的固定导数界成立。若对任意 $A>0$，逐个充分大的 $n$ 有

```math
\boxed{\displaystyle
\sum_w\frac{\tau(w)^{24}}{w}
\sum_{q,j_0}\frac{\mathcal E_n(q,j_0,w)}{(qj_0)^2}
\ll_A L^{-A},}
\qquad (\mathrm R)
```

其中只加上面允许的三元组，那么[第 297 轮](297-sloped-gate.md)在 $0.4618 < \rho\le1/2,\ \rho < \alpha$ 的标记估计也适用于

```math
\alpha+\rho\le197/176+\varepsilon .
```

区域描述和误差量词不变。没有使用对 $n$ 的平均。条件 (R) 仍取绝对值，但无需对每个模数或每个分母逐一省幂。

## 真实分母

只看第 298 轮留下的三变量分支。[第 101 轮](101-staged-markers.md)先写原模数 $Q=qj=sD$， $s=(Q,n)$。记 $h_0=dp_0$ 为左除数和左标记短积之积， $s_0=(s,h_0)$， $c_0=s/s_0$。将那一轮的两个容斥因子改记为 $g_1,g_2$，均整除 $s$。设

```math
P=h_0c_0g_1g_2 .
```

原三变量的尺度积为 $x$，故 $n^{1-\eta}\ll xP\ll n$。模 $D$ 的单位移位是 $(n/s)\overline{(h_0/s_0)g_1g_2}=n\overline P$。这里用到了 $Q$ 平方自由以及保留分支上 $(h_0,D)=1$。

再按第 298 轮按局部零指标写 $D=kr$， $r=qj_0$， $j=skj_0$。第 $i$ 个对偶频率提出 $e_i f_i\mid k$，其中 $e_i$ 来自公因子， $f_i$ 来自容斥。记 $E=\prod_i e_i$， $F=\prod_i f_i$。由每个 $p\mid k$ 至少整除一个频率，

```math
k\mid E,\qquad EF\mid k^3,\qquad
w=P\frac{k^3}{EF}\in\mathbb N,\qquad 1\le w\le Pk^2 .
```

于是核的参数恰为

```math
b\equiv\pm n\overline P\,\overline k^{\,3}EF
\equiv\pm n\overline w\pmod r .
```

有 $h_0\le n^{28\varepsilon}$， $s\le n^\eta$， $k < n^{100\varepsilon}$ 且 $kj_0\le n^{1/16}$。选 $4\eta < \varepsilon$ 即得所列 $w$ 上限。三个频率截点相乘给出

```math
H_1H_2H_3\ll n^{3\eta}\frac{D^3}{xEF}
=n^{3\eta}\frac{r^3 w}{xP}\ll n^{4\eta}\frac{r^3w}{n},
```

故也满足 (1)。各辅助小参数可事先取得足够小，使截点、首尾段常数都在此余量内。

## 非单位频率的权与重数

第 298 轮式 (1) 是相对于 $x/D$ 的系数上界。乘回这一尺度后，精确地有

```math
\frac{x}{D}\frac E{Dk^2}
=\frac{xP}{w F k r^2}
\ll \frac{n}{w k r^2}. \qquad (2)
```

即使 $EF=k^3$，仍然保留了 $1/k$。固定 $w,k,q,j_0$ 后逐项计数如下。

- 因 $P\mid w$， $h_0$ 的所有因子均为 $w$ 的约数。[八阶展开](018-marker-power.md)除两枚自由因子后，至多有十四枚标记因子，再加 $d$，共至多十五个位置。各自至多有 $\tau(w)$ 种选择。
- 还有 $c_0,g_1,g_2$，也都是 $w$ 的约数。由 $s_0\mid h_0$、 $s=s_0 c_0$ 知 $s\mid w$。第 101 轮分配 $s$ 的两个逐次公因子均整除 $s$。连同 $s_0$ 本身，以上再付至多六个 $\tau(w)$。原 $j$ 此时由 $s,k,j_0$ 决定。
- 六个 $e_i,f_i$ 均为 $k$ 的约数。各素数上的零指标位置已经由 $e_i$ 确定。取符号、展开的阶数及长因子位置只有固定种数。

因此允许 $\tau(w)^{24}\tau(k)^6$ 便足够。这里尚未计入小盒和切分，它们只花固定对数幂。对任何固定正整数 $a$， $\sum_{d\le n}\tau(d)^a/d\ll L^{2^a}$，由 $\tau(d)^a\le\tau_{2^a}(d)$ 和调和和即得。故 (2) 中可先合计 $k$，只增加固定对数幂。余下正是 (R) 的权，另有整体系数 $n$。

## 窗口约数部分已能合计

把 $\mathcal E_n$ 中的条件换为 $\mathcal D(y)=1$。对每个 $w,q$ 按 $j_0\sim J$ 分段，上轮 (1) 给出

```math
\sum_{j_0\sim J}\frac{\sup|\text{窗口约数子和}|}{(qj_0)^2}
\ll \frac{qJ^2 B^{-0.15}}{q^2J^2}
=\frac{B^{-0.15}}q .
```

合计倍比段、 $q$ 和带权的 $w$，右端仍然有固定幂次节省。这一部分无须假设 (R)。对 $\mathcal D(y)=0$ 的部分才用 (R)。

## 怎样回到原计数

只对第 298 轮已归入临界窗口的项作上述替换。其余完整盒、非单位部分过大或频率过短的段、平均项和截频尾部保留该轮的幂次节省。对临界项，直接使用 (2)，这里不把任何 $n^{o(1)}$ 或 $n^{O(\eta)}$ 乘在 (R) 上。常数阶的原权、对数权、分段和非负光滑边带只需固定对数幂。对偶权的归一化导数界由原权的傅里叶变换及分部积分给出，伸缩时的因子由变换的衰减吸收。

按第 101 轮先固定小盒相对宽度 $L^{-C}$，使穿界盒和过渡层的单位平均总体积项低于所需误差。对边界计数也用非负光滑上界，估计其计数减单位平均时同样可把绝对误差放在所有模数上合计。每组原标签至多对应固定对数幂个小盒，故在 (R) 中选足够大的 $A$，可吸收这些盒、导数和 (2) 的全部对数损失。单位平均还原、公因子分配的逆操作与密度合并不变。这样便得到开头的条件性结论。

[第 298 轮](298-unit-boxes.md)的 (U) 也足以控制 (R)，因为可从全和减去已估的窗口约数子和。反方向在此没有证明。下一步要检查 $j_0$ 还有非平凡分解时，能否让一部分小模数因子与 $q$ 一起固定，从而改变可用的约数区间。

[RationalResidue.lean](../lean/RationalResidue.lean) 的 `B33.residue_dvd`、`B33.residue_scale`、`B33.residue_fraction`、`B33.residue_weight`、`B33.residue_support`、`B33.residue_range` 核验整除与商界、移位、系数和尺度恒等式及指数余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RationalResidue.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析归约未形式化，(R) 与完整命题未证。
