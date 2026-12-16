# 有界二维权可以让许多剩余类同时超支

**第 329 轮，2026-12-16。** [上轮](328-dual-slope.md)第一种权在短边和频率上分离。若允许每个模数任取一张有界矩阵，保留短边前缀积分和真实单位移位，也无法得到所需上界。即使先删除少量取样点，或删去短分数比，反例仍成立。以下是纸面论证。

## 一张矩阵作用于所有点

沿用 $r=qj,\ H=r/Y,\ b=\pm n/w$，指数偏差至多 $0.0001$。取

```math
\begin{aligned}
\mathcal V&=\{v=(x,a):X\le x\le2X,\ (x,j)=1,\ a\in(\mathbb Z/j)^\times\},\\ M&=|\mathcal V|=Xj B^{o(1)},\\ V_v(l,h)&=K_j^*(bla/q^3)e_j(ha/(qx))T(-blx/(j^2h)).
\end{aligned}
```

此处 $a$ 已经作过上轮的替换， $T$ 是归一化二阶和。取 $N\le l\le 2N,\ H\le h\le2H$，以外令系数为零。把 $\widehat V_2(h/H)$ 放宽为 $|c_{lh}|\le1$，仍要求它与 $v$ 无关。考虑

```math
R_v(c)=\sum_{l,h} c_{lh} V_v(l,h).
```

前缀参数 $2\le s\le4$ 时整个短段都在内。故上轮放宽后的非负平方至少为

```math
\frac{2C}{Xj}\sum_{v\in\mathcal V}|R_v(c)|^2,\qquad
C=\frac{(XY)^2}{q r^2}.
```

将证对每个允许的 $q,j,b$，都有一张这样的矩阵使至少 $M/4$ 个点满足

```math
\boxed{|R_v(c)|\ge B^{-o(1)}NH/\sqrt M.} \qquad (1)
```

所以在中心尺度，平方至少为 $B^{8-o(1)}$。更换任意 $o(M)$ 个点为零仍然如此。上一轮短分数比的计数只用有界性，对这样的矩阵依然成立，删去这些比值也无法恢复估计。

## 先对任意指定点估计行平方

对每个 $v$ 有

```math
\sum_{l,h}|V_v(l,h)|^2\ge NH B^{-o(1)} . \qquad (2)
```

写 $F(t)=|T(t)|^2$。在模 $q$ 的单位群上其平均为 $1+O(1/q)$，由展开后二次正交得到总和 $q-1-1/q$。对非主乘法特征 $\chi$，令 $\tau(\chi)=\sum_{t\ne0}\chi(t)e_q(t)$。则

```math
\sum_{t\ne0}\chi(t) F(t)
=\frac{\tau(\chi)^2}{q}\sum_{z\ne0,1}\chi(z)\chi(1-z),
\qquad
\left|\sum_{t\ne0}\chi(t)F(t)\right|\le\sqrt q .
```

确实， $T$ 为实数。展开 $T^2$ 后两变量和为零的项由 $\chi$ 正交消失。其余写成 $sz,s(1-z)$。先对 $t$ 求和，所得因子为 $\tau(\chi)\chi(sz(1-z))$，再对 $s$ 求和。最后的 Jacobi 和在 $\chi^2$ 非主时等于 $\tau(\chi)^2/\tau(\chi^2)$，按两变量的和分组即得。若 $\chi^2$ 为主，用 $z/(1-z)$ 换元得 $-\chi(-1)$。高斯和模长由单位正交性为 $\sqrt q$。

令 $A_l=|K_j^*(bla/q^3)|^2$。由[第 306 轮](306-mixed-cuts.md)的零频公式，在 $p\mid j$ 上局部平均为 $1-1/p-1/p^2-1/p^3$，即使 $p=2$ 也严格为正。由 $N\gg j$ 和完整周期的非负性， $\sum_l A_l\ge N B^{-o(1)}$。又有 $\sum_l A_l^2\ll N B^{o(1)}$。对 $F(-blx/(j^2h))$ 作乘法反演，主项给 $(1+O(1/q))\sum_{l,h} A_l$。非主项按上界和柯西至多为

```math
\sqrt q\left(\sum_l A_l^2\right)^{1/2}\sqrt{\#\{h\}}
\ll B^{o(1)}\sqrt{qNH}.
```

这里两段各自模 $q$ 无重复，故各自的特征平方平均可直接用正交性。由于 $NH/q>B^{2.99}$，得到 (2)，没有对 $b$ 取平均。

## 从一个点到正比例点

只对齐一个点时，用该行的共轭除以统一上界即可。为了同时对齐很多点，取独立等概率符号 $\epsilon_v$，置

```math
d_{lh}=\sum_v \epsilon_v\overline{V_v(l,h)},\qquad
D_0=1+\max_{v,l,h}|V_v(l,h)|\le B^{o(1)}.
```

对固定 $v$，条件于其余所有符号， $R_v(d)$ 为一个固定复数加减该行的平方和。两值相距两倍行平方和，故至少一个的模不小于行平方和。达标点数的期望至少为 $M/2$。

另一方面，令 $D=D_0\sqrt M\log B$。由 $\cosh t\le\exp(t^2/2)$ 对实部与虚部分别估计指数矩，得

```math
\Pr(|d_{lh}|>D)\le 4\exp(-(\log B)^2/4).
```

对多项式个位置合计，任一超标的概率小于 $1/8$。坏事件最多带走 $M/8$ 的达标点数期望。故存在合规选择使至少 $M/4$ 个点达标。用 $c=d/D$ 和 (2) 即得 (1)。

## 实际光滑权有不同的单点上界

回到上轮第一种权，取全部 $0 < |h|\le HB^{0.001}$ 和任意前缀。按上轮式 (1) 逆回 $y$，每个 $l$ 只有 $O(Y/j)$ 项，每项至多为 $B^{o(1)}$，逆回时乘 $H/\sqrt q$。常数修正与尾部也在界内。因此

```math
\left|\sum_{N\le l\le Ns}\sum_h \widehat V_2(h/H)V_v(l,h)\right|
\ll B^{o(1)}N\sqrt q.
```

这适用于整个 $W$ 支集。在实际平方中任意 $B^{18.9}$ 个点只花 $O(B^{-0.09})$，直接用 $CB^{18.9}N^2q/(Xj)$ 即得。这个界排除单点耗尽预算的可能，仍不能控制所有点。下一步回到首次柯西之前，用实际平方上界检验是否只需控制正密度取样上的一次绝对平均。

[DualSpike.lean](../lean/DualSpike.lean) 的 `B33.spike_sign`、`B33.spike_row`、`B33.spike_jacobi`、`B33.spike_density`、`B33.spike_cost` 核验两符号择一、共轭行平方、换元分式、期望扣除与指数余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/DualSpike.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析论证未形式化。反例仅针对允许逐模选择二维权的加强版，完整命题未证。
