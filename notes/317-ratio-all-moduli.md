# 固定目标整数，合计大素数上的特征商

**第 317 轮，2026-12-16。** [第 303 轮](303-rational-residue.md)的条件 (R) 本来就要对大素数 $q$ 求和。现在将这一层带到[第 314 轮](314-conductor-split.md)的特征商展开中。大值截点可以继续下降，并且剩余交叉项只须一个方向的估计。以下为纸面推导。

## 一个更弱的充分条件

固定目标整数 $n$， $B=n^{1/176}$。用[第 313 轮](313-primitive-rows.md)式 (2) 的参数，在一段 $q\sim Q$ 中固定 $J,M,N,w$ 和符号， $b=\pm n/w$。伸缩取一组固定的因子尺度和同一个上界窗， $T\le B^{0.05}$。例如只取一个尺度 $B^{0.04}$。令 $Y_q=(qJ^2)^2/M$。

按第 314 轮式 (2) 定义 $\mathcal C_{jk}^{\rm rem}$，只保留

```math
e\mid g,\qquad |W_{jk}(\xi,e)| < B^{-9.61}.
```

对各 $q$ 取任意允许的 $|\beta_{qj}|\le1$，定义

```math
R_q=\Re\sum_{\substack{j\ne k\\(j,k) < B^{1/8}}}
 \beta_{qj}\overline{\beta_{qk}}\mathcal C_{jk}^{\rm rem}.
```

只须对某个统一的 $\delta>0$ 有

```math
\boxed{\frac1Q\sum_{q\sim Q}\frac{\max(0,R_q)}{Y_q}
\ll B^{-\delta}.} \qquad (1)
```

只加满足原限定的素数。共同短权可依赖 $q$，仍用原来的支集和大小界。该条件仍待证。它不要求控制 $R_q$ 的负部，也不要求每个素数都取得节省。

## 所有导子一起求矩

沿用[上轮](316-common-ratio-sieve.md)的分层， $g\asymp G,e\asymp E$。现在写 $F=QJ^2/(GE)$。对每个固定正整数 $a$ 有

```math
\sum_{q\sim Q}\sum_{j,k}\sum_{\substack{e\mid g\\e\asymp E}}
\sum_{\xi\bmod f}^{\rm prim}|W_{jk}(\xi,e)|^{2a}
\ll n^{o(1)}E\left(1+\frac{F^2}{(F/M)^a}\right). \qquad (2)
```

固定 $e$ 后，给定 $f=q(g/e)j_1k_1$，其分解数仍为约数级， $q$ 也是因子。全部分母约为 $F$，不同既约分数的圆周间距至少为常数乘 $F^{-2}$。上轮式 (1) 中的 $FK$ 因此换为 $F^2$。用 $H_0=QJ^2/(GMT)$ 代替上轮的参考长度， $H/H_0$ 仍落在固定紧正区间。实傅里叶反演后各个 $q$ 用相同系数，因为 $P$ 的分布与上界窗共同选取，唯一额外的互素条件只涉及 $e$。由上轮相同的合并和取幂步骤得到 (2)。

## 大值的总费用

按[第 315 轮](315-ratio-moment-cut.md)式 (1)，配对系数至多为 $n^{o(1)}NG/J$。用 (2) 去掉 $|W_{jk}|\ge B^{-\lambda}$，对被删项逐个取绝对值，在 (1) 的归一化下至多花

```math
n^{o(1)}
\frac{E}{QY_Q}\frac{NG}J\sqrt F\,B^{(2a-1)\lambda}
\left(1+\frac{F^2}{(F/M)^a}\right),
\quad Y_Q=(QJ^2)^2/M .
```

利用 $EF/Q=J^2/G$，写 $u=\log_B(GE)$。中心尺度的指数为

```math
-37.5-u/2+(2a-1)\lambda+
\max(-(107-u),107-u-a(27-u)).
```

如上轮末节，取短伸缩时先按整行去掉 $g\ge B^{1/8}$，相对费用 $O(B^{-0.05})$。余下 $u\le1/4$，用 $a=8,\lambda=9.61$。容许四个指数偏差 $0.002$ 后仍至多为 $-0.2$，故所述删项成立。若保留长伸缩 $T\le B^{10.9}$，也可先按第 314 轮去掉 $g\ge B^4$，再用 $u\le8,a=10,\lambda=6.95$，此时大值费用的指数至多为 $-0.3$，仍未计约数级损失。

## 为何只要正部

记第 313 轮式 (2) 左端为 $D_q$。第 310 轮的伸缩用柯西和非负上界窗控制 $D_q^2$。逐行校正后的系数除以一个共同的约数级上界，使其绝对值至多一。把泊松展开的对角和上述各类删项都以绝对值计入误差 $E_q\ge0$，即有

```math
D_q^2\le n^{o(1)}(\max(0,R_q)+E_q),
\qquad \frac1Q\sum_{q\sim Q} E_q/Y_q\ll B^{-0.05}.
```

这里可在取实部之前把共同的正系数提出。由 (1)， $D_q^2/Y_q$ 在该段的平均省幂。第 313 轮对小修正的求和可对包含 $q$ 的平方范数使用同一个三角不等式。每组固定的 $d,a,c$ 都给共同的新尺度和分母，系数总费用仍至多为该轮的收敛级数。受限的素数子集可用零系数处理。由此回到[第 306 轮](306-mixed-cuts.md)的原单位行，也得其平方在该段的归一化平均省幂。

最后对各 $q$ 的原三重和按[第 301 轮](301-mixed-moduli.md)先选择每个小模数的权与相位，再在共同倍比段上反演。固定反演频率后，合并两边的系数平方和至多 $Mn^{o(1)}$。用柯西，写原单位行的范数为 $D_q^0$，对 (R) 的这一段只需支付约数级乘

```math
\sum_{q\sim Q}\frac{\sqrt M D_q^0}{(qJ)^2}
=\sum_{q\sim Q}\frac1q\frac{D_q^0}{\sqrt{Y_q}}
\ll\left(\frac1Q\sum_{q\sim Q}\frac{(D_q^0)^2}{Y_q}\right)^{1/2}.
```

可积包络、共同分段与第 303 轮的带权分母求和均可由固定幂次节省吸收。这里先处理全三重和，再扣掉已经估计过的窗口约数部分。这样就得到 (R)，并不需要把模数平均改回逐模上界。没有对 $n$ 或移位单位取平均。

剩下的困难是 (1) 中众多小值项的相位。下一步在相异小素数模的中心尺度上，检验只对两类系数分别用二阶矩会付出多大代价。

[RatioAllModuli.lean](../lean/RatioAllModuli.lean) 的 `B33.ratio_positive`、`B33.ratio_first_moment`、`B33.ratio_norm`、`B33.ratio_all_moduli` 核验正部上界、有限平均、归一化及两个截点的指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RatioAllModuli.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析归约未形式化，完整命题未证。
