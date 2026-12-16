# 实值、零均值与完整傅里叶等模仍不足以控制原平方

**第 417 轮，2026-12-17。** [第 409 轮](409-fixed-line.md)在每条直线上利用了完整变换的零均值和非零频率模长。[上轮](416-determinant-twist.md)说明给行列式商加相位时例外频率很少。本轮给出一个**针对这些条件的反例**。用的是与[第 408 轮](408-frame-average.md)相同的素数、长短矩形和余类。唯一替换的是把实际的 $\mathcal K_u(Ajz)$ 换为另一个实函数 $F_u(z)$。

## 结论

取最大伸缩，并取允许的倍比片 $r=X/Y\asymp B^3$，即 $X\asymp\sqrt N B^{1.5}$，在所要求的长度范围内。矩形常数固定且足够大。每个素数只用一个函数，满足

```math
 |F_u(z)|\le 2,\quad
 \widehat F_u(0)=0,\quad
 |\widehat F_u(h)|=\sqrt u\quad (h\ne0),\qquad
 \widehat F_u(h)=\sum_{z\bmod u} F_u(z)e_u(-hz).
```

特别地，第 409 轮逐线的任意实频率不完全和上界原样成立。可是取公共实频率 $\xi=\eta=0$ 和 $\gamma_u=1$，可以使

```math
 \mathcal D\gg Q^2N/(\log Q)^2 .
```

这超过[第 412 轮](412-frame-multiplicity.md)放宽后的 $O(Q^2NrB^{-5.07})$。因此多数频率的结论也不能仅靠这些条件转移到零频。这个模型不保留实际变换的逆元相位。

## 先把一行赋成同一个符号

斜率为 $z=a/t\bmod u$。取任意非零的 $a,t$ 在长短矩形的对应范围中，要求 $(a,t)=1$。若两对给出同一斜率，则

```math
 u\mid a_1t_2-a_2t_1,\qquad |a_1t_2-a_2t_1|\ll UT=Q/r < u
```

（最后比较包含固定矩形常数）。所以只有同时变号的自由，统一取 $a>0$。所有实际表示都在此范围，因为公因子整除素数 $u$。对每个正 $a$ 和 $t\bmod j$ 选一个独立等概率符号 $\epsilon_{a,t\bmod j}$，在全部素数中共用。上述斜率处令 $W_u(z)$ 为对应符号，其他处为零。在固定行 $(a,b,s_0,t_0)$ 上，原始 $a$ 的符号已固定，故规范化后各项的符号完全相同。

可同时做到

```math
 \max_{u,h}\frac{|\widehat W_u(h)|}{\sqrt u}
 \ll \sqrt{(Y/r)\log B} = o(B^{-1/2}).
 \qquad (1)
```

对固定 $u,h$，变换是独立符号的复线性和。一个符号出现 $O(1+T/j)=O(Y)$ 次，出现总数 $O(UT)$，所以系数模平方和为 $O(YUT)$。实系数 $c_i$ 的符号和用 $\cosh x\le\exp(x^2/2)$ 和指数矩，超过绝对值 $t$ 的概率至多 $2\exp(-t^2/(2\sum c_i^2))$。对实虚部和 $O(Q^2)$ 个选择合计即可。这里 $Y\ll B^{(5.301-3)/2}$。

## 实值且非零频率严格等模

固定满足 (1) 的选择，置 $\delta=B^{-1/2}$。对两个符号 $\sigma=\pm1$ 分别构造。令 $\chi_u$ 为模 $u$ 的二次特征，零处为零。它的零频为零，非零频率模长为 $\sqrt u$。后一性质也可直接展开模平方，令第一变量等于第二非零变量乘 $v$，内层和在 $v=1$ 时为 $u-1$，其他非零 $v$ 时为负一。

在 $h\ne0$ 处令

```math
 b_h=(1-\delta)\frac{\widehat\chi_u(h)}{\sqrt u}
       +\frac{\sigma}{2}\frac{\widehat W_u(h)}{\sqrt u}.
```

由 (1)， $1-2\delta\le |b_h|\le1$。每对 $h,-h$ 选一处，写 $b_h=d\zeta$， $|\zeta|=1$。用一个新的独立等概率符号 $\epsilon$ 取

```math
 c_h=\zeta(d+\mathrm i\epsilon\sqrt{1-d^2}),\qquad
 c_{-h}=\overline{c_h}.
```

这样 $|c_h|=1$，均值为 $b_h$，波动至多 $2\sqrt\delta$。令 $\widehat F_{u,\sigma}(h)=\sqrt{u} c_h$，零频另设为零。反演为实函数。在每个 $z$ 处，成对合并后的误差是独立实符号和，每个系数至多 $4\sqrt{\delta/u}$。再用相同的指数矩及有限并集界，可以让所有 $u,z,\sigma$ 同时满足

```math
 F_{u,\sigma}(z)
 =(1-\delta)\chi_u(z)
 +\frac{\sigma}{2}\left(W_u(z)-\frac{\widehat W_u(0)}u\right)
 +O(\sqrt{\delta\log B}) .
```

因此充分大时模长小于二。注意这里先在频域严格满足模长，再控制实空间逐点误差。

## 原平方的下界

每行记项数为 $n_i$，两个模型在此行的实和为 $R_{i,+},R_{i,-}$。因该行 $W$ 同号， (1) 和反演界给出

```math
 |R_{i,+}-R_{i,-}|\ge (1-o(1))n_i .
```

故两个平方和中较大者至少是常数乘 $\sum_i n_i^2$。这里对所有行合计之后才在两个模型中选一个。

对每个允许的 $u$，取 $S/2\le s\le S,\ T/2\le t\le T$ 的互素对，有 $\gg ST$ 个。确实删去公因子 $m\ge2$ 的并集，主项比例至多 $\sum_{m\ge2}m^{-2}<1$，取整误差 $O((S+T)\log(2ST))$。每对取 $U/4\le a\le U/2$ 且 $as\equiv u\bmod t$，有 $\gg U/T$ 种，所得 $b=(u-as)/t$ 在 $[V/2,4V]$ 中。所以每个素数至少有常数乘 $Q$ 个表示。

区间 $(Q,2Q]$ 中有 $\gg Q/\log Q$ 个素数，去掉整除 $jnw$ 的只损失有界个，因为[有理移位的范围](303-rational-residue.md)只涉及 $B$ 的固定次幂。为说明所用下界，记 $\vartheta(x)=\sum_{p\le x}\log p$。由中心二项式系数的上界逐次折半可得 $\vartheta(x)\le 2x\log 2+O(\log^2(2x))$，每次将 $x/2$ 向上取整即可。取 $m=\lfloor Q\rfloor$，中心系数 $\binom{2m}m\ge 4^m/(2m+1)$。其中 $p\le\sqrt{2m}$ 的总对数贡献至多 $\sqrt{2m}\log(2m)$，因每个素数幂在阶乘指数差中至多贡献一次。较大素数只出现至多一次，且 $2m/3 < p\le m$ 的指数为零。因此 $\vartheta(2m)-\vartheta(m)\ge 2m\log 2-\vartheta(2m/3)-o(m)\gg m$。

最后 $\sum_i n_i\gg Q^2/\log Q$，行数至多 $O(UVj^2)=O(Q^2/N)$，柯西给出所称下界。

下一步回到实际变换 $\sqrt{u} e_u(Aj/h)$，在非零频率的倒数上做平移，检验这条模型中没有要求的相位关系能否用于共同素数权。

[FlatSlope.lean](../lean/FlatSlope.lean) 的 `B33.flsp_lock`、`B33.flsp_variance`、`B33.flsp_window`、`B33.flsp_rotate`、`B33.flsp_size`、`B33.flsp_average`、`B33.flsp_gain`、`B33.flsp_exp` 核验斜率锁定、符号和的系数界、模长区间、两点取值与均值、平方下界及指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/FlatSlope.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
