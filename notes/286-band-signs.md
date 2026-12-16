# 幂区间如何组合都保留同一批符号见证

**第 286 轮，2026-12-16。** [第 284 轮](284-power-band.md)可以改变两个参数，保持真实计数中的替换公式。即使允许负系数，组合这些右权后，每种符号的质量仍达到原来的对数面积指数。以下为纸面推导。

## 结论

记第 284 轮的 $T$ 为 $T_{\lambda,k}$，取任意有限实线性组合

```math
T^*(v)=\sum_i c_i T_{\lambda_i,k_i}(v),\qquad
\sum_i c_i=1,\qquad \sum_i|c_i|\le L^{o(1)},
```

其中 $0.001915\le\lambda_i\le0.010,\ 0.9\le k_i\le0.96936$， $L=\log(2N)$。参数及系数可随 $n$ 选定。各项替换误差在这个参数范围内一致，故组合仍满足该轮式 (2)。

用[第 281 轮](281-edge-slopes.md)的 $\mathcal S$，对 $\epsilon,\epsilon'\in\lbrace 1,-1\rbrace$ 设

```math
F(a,v)=\mathbf1_{\mathcal S}(a)
(\epsilon C(a))_+(\epsilon'T^*(v))_+,\qquad x_+=\max(x,0).
```

固定 $A,H,\delta>0$，取 $I,J\subseteq[N^{7/16+\delta},N^{2/3-\delta}]$ 为区间， $w(I)=\int_I dt/t,\ w(J)=\int_J dt/t$，两者均至少 $L^{-H}$。记 $\beta=1/\log 2,\ \eta=1-\beta+\beta\log\beta$。在 $[N,2N]$ 上，除至多 $O_{A,H,\delta}(NL^{-A})$ 个整数，其余偶数同时对所有这些区间、组合和符号满足

```math
\boxed{
\sum_{\substack{pa+qv=n\\a,v>B,\ p\in I,\ q\in J}}
(\log p)(\log q) F(a,v)
=n w(I)w(J)L^{-2\eta+o(1)} .}
\qquad (1)
```

两枚标记均为素数。严格地说，上界在单项时一致，对组合另乘 $\sum_i|c_i|$，对每个充分大的整数成立。下界连系数绝对和限制都不用。这里的质量估计可以超过第 284 轮替换公式的 $q$ 上端，替换本身仍限于 $q\le n^{0.510}$。

## 为什么共同下界仍然适用

按[第 274 轮](274-stable-signs.md)的两种固定符号下界权，其非零支集上的商写成 $sWP$， $1 < s\le N^{o(1)}$， $W\le N^{1/16}$ 和 $P>N^{1/4}$ 都是素数。下界权非零要求 $C_{N^{1/16}/W}(s)\ne0$，故 $W>N^{1/16}/s$。于是 $\log_n W=1/16+o(1)$。

在左商上，这些点都在 $\mathcal S$，详见[第 282 轮](282-slope-mass.md)。在右商 $v=sWP$ 上，第 284 轮的 $r$ 只能取 $W$。每个 $b\mid s$ 都小于 $n^{0.001915}$，并且

```math
(n^{1/16}/b)^k\le n^{0.060585}< W .
```

仅余 $Wb\le n^{1/16}$。因此在下界支集上逐点有

```math
T_{\lambda,k}(sWP)=-C_{n^{1/16}/W}(s)=C(sWP).
```

加权和在同一批点上也恰好等于 $C(sWP)$。所以第 274 轮对固定下界权的整个证明可以直接使用，例外集不随组合改变。即使在每一点重新选系数，只要和为一，这一下界都保留，但此时并未证明换权公式或上界。

## 变动的短截点

只须证明单项上界。记 $X=n^{1/16}$， $D=n^\lambda$。按第 284 轮末节，右权绝对值至多两份如下的和相加，

```math
\sum_{\substack{r\mid v,\ r\ {\rm prime}\\n^{0.04725}< r\le X}}
|C_{T_r}(v)|,\qquad
T_r=\min(D,X/r^\alpha),\quad \alpha=1\ \text{或}\ 1/k .
```

令 $z=n^{1/(\log L)^3},\ H_0=n^{1/\log L}$。按[第 273 轮](273-marker-area.md)删去大光滑部分和与目标共有的大素因子，成本可任意省对数。将 $v$ 的整个 $z$ 光滑部分记为 $A\le H_0$，按其余素因子组成的约数 $d\le T_r$ 展开 $C_{T_r}(v)$。于是提出的右短因子与绝对权为

```math
Y=Ard,\qquad w_r(Y)=|C_{T_r/d}(A)|,\qquad
P^-(d)>z,\quad (rd,n)=1.
```

因 $d\le D < r$， $r$ 是 $Y$ 的唯一最大素因子， $A,d$ 也可恢复。又 $rd\le X$， $Y\le H_0 X$，并未增大取整误差所用的幂次。

对 $g\mid n$，证明

```math
\sum_{g\mid Y}\frac{w_r(Y)}Y
\ll \frac{\tau(g)^2}g L^{1-\eta+o(1)}.
\qquad (2)
```

这里合计所有允许的 $r$。非空时 $g\mid A$。按[第 269 轮式 (2)](269-harmonic-tilt.md)先对 $A$ 合计。对固定的 $h\mid g$，只须证明

```math
\sum_{\substack{r,d\\dh\le T_r,\ P^-(d)>z}}
\frac{(\log(2T_r/(dh)))^{-\eta}}{rd}
\ll L^{-\eta+o(1)}.
\qquad (3)
```

在 $T_r=D$ 的段， $D/h\ge n^{0.001915-o(1)}$，先按第 273 轮式 (3) 的粗数调和估计合计 $d$，再用 $r$ 的倒数和有界即可。

在 $T_r=X/r^\alpha$ 的段，截点可能低至一。固定 $d$，按

```math
j\le\log(X/(r^\alpha dh)) < j+1,\qquad 0\le j\ll L
```

分组。每组的 $\log r$ 长度至多 $1/\alpha\le1$，且所有 $r>n^{0.04725}$，素数倒数和至多 $O(1/L)$。故这一部分至多

```math
\sum_{\substack{d\le D\\P^-(d)>z}}\frac1d
\cdot\frac1L\sum_{0\le j\ll L}(1+j)^{-\eta}
\ll L^{o(1)}L^{-\eta}.
```

这里的粗数倒数和由欧拉乘积给出 $O(L/\log z)$。第零格同样适用，这正是短截点的代价。得到 (3) 和 (2)。

左侧照用第 273 轮的短权。两个短因子都至多 $n^{1/16+o(1)}$，右商余部仍无小于等于 $z$ 的素因子。用该轮矩形筛，取整指数仍至多 $1/16+27/32+0.03 < 1$，面积项按 (2) 合计。这证明单项上界，再用三角不等式即得 (1)。

## 结论边界与核验

即使在 $q\le n^{0.510}$ 内限定两个固定正宽的内部指数区间，也不能通过组合幂区间使任一负符号部分有 $o(n)$ 的质量。这里没有排除在同一批点上计算带符号的和。下一步需要利用共同见证内部的符号变化。

[BandSigns.lean](../lean/BandSigns.lean) 的 `B33.band_atom`、`B33.band_mixture`、`B33.band_level`、`B33.band_cells`、`B33.band_triangle` 核验支集的指数比较、共同值的保持、因子长度、分格宽度与组合上界。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/BandSigns.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。(1)、(2) 与原命题尚未形式化。
