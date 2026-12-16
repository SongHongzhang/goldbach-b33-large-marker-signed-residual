# 较小标记低于平方根时的两条斜边

**第 297 轮，2026-12-16。** [第 102 轮](102-box-lengths.md)对标记乘积给出统一上限。把三变量估计保留到最后，并允许两次完成交换方向，可以根据较小标记的位置提高这个上限。下文为纸面推导，回到两侧合计的原权。

## 估计范围

令 $L=\log(2n),\ B=\lfloor n^{1/3}\rfloor,\ U=\lfloor n^{1/16}\rfloor$。对素数 $p,q$ 写 $\alpha=\log_n p,\ \rho=\log_n q,\ S=\alpha+\rho$，记

```math
C(a)=\sum_{\substack{d\mid a\\d\le U}}\mu(d),\qquad
Z_{pq}=(\log p)(\log q)
\sum_{\substack{pa+qv=n\\ a,v>B}}C(a)C(v).
```

设 $\Omega$ 是由固定有限个有理幂乘积比较的布尔组合给出的区域。给定固定 $\delta>0$，若区域位于

```math
0.4618 < \rho\le 1/2,\qquad \rho < \alpha,\qquad
S\le F(\rho)-\delta,\qquad
\boxed{F(\rho)=\max\left(\frac{151}{128}-\frac{\rho}{8},\frac{23/8+\rho}{3}\right)},
\qquad (1)
```

则对任意固定 $A>0$，逐个充分大的整数有

```math
\left|\sum_{(p,q)\in\Omega}Z_{pq}\right|\ll_{A,\delta,\Omega}nL^{-A}.
```

两条线交于 $\rho=85/176,\ S=197/176$，这是 $F$ 的最小值。表中数值为允许逼近的边界，仍须留固定余量。

| $\rho$ | $F(\rho)$ |
| --- | --- |
| $0.462$ | $1.1219375$ |
| $0.475$ | $1.1203125$ |
| $85/176$ | $197/176$ |
| $0.49$ | $1.121666\ldots$ |
| $0.5$ | $1.125$ |

[上轮](296-least-factor.md)逐右标记取绝对值。若仅在[第 294 轮](294-split-lattice.md)将右除数再拆开，等积计数中的可变内组长度与频率尺度中的同一长度仍相消，碰撞项保留 $Q\sqrt{n/T}$，未解除 $Q^2T$ 的限制。这里改用共同的标记权，未保留逐行绝对值。

## 两次完成可以任选方向

在[第 85 轮](085-double-completion.md)及[第 87 轮式 (3)](087-rough-markers.md)的计数减密度中，设两个完整模数的指数是 $a,y$，各自有一个自由整数，指数为 $\omega,\nu$。令

```math
s=a-\omega,\qquad t=y-\nu,\qquad \kappa=s+t,\qquad h=a+y-1 .
```

这里只处理下文的参数，两个自由整数均长于 $n^{0.25}$， $a,y<0.664$， $0 < h\le3/16$， $\kappa < 1/2$。其余因子的表示数和权为约数级，固定它们后，两个自由整数上只有对数多项式、光滑权和乘积比较。

按原方向，先对右侧的自由商泊松，再完成右模数中的自由整数，第一频率和第二频率指数为 $h$ 和 $m=a-\nu$。第二次非零频相对 $n$ 的指数除去小损失至多为

```math
\frac12\left(\max(\kappa,2a+t-1)-\frac12\right).
```

这里用 $m+h-\kappa=a+\omega-1$，保留[第 84 轮](084-split-spectrum.md)的两个平方根。若第二频率范围为空，只剩第二次零频，该项合计为 $O(n^{y+o(1)+O(\eta)})$， $\eta$ 为平滑及删项参数。对称光滑窗与密度允许把两端从头对调，公因子也按新方向重新分配。这使 $2a+t-1$ 变为 $2y+s-1$，第二次零频的 $y$ 换成 $a$，而 $\kappa$ 不变。由于

```math
\min(2a+t-1,2y+s-1)\le h+\kappa/2\le7/16 ,
```

只要 $\kappa$ 离 $1/2$ 有固定余量，两项中至少一个方向可用。选择方向只增加一条有理幂乘积比较。两边光滑化及边带按第 85 轮处理，边带也保留所选方向的余量。

## 选择短因子

$S\le1.119$ 用第 102 轮。余下取有理 $0 < \varepsilon\le0.00001$，使 $20\varepsilon\le\delta$。有 $S\le9/8-20\varepsilon$。按[第 99 轮](099-joint-short.md)，用[第 62 轮式 (1)](062-close-frequencies.md)取标记上限指数 $1/2$，去左除数 $d\ge n^\varepsilon$。余下左、右除数 $d,j$ 的指数为 $\xi,i$。令

```math
a=\alpha+\xi,\quad y=\rho+i,\quad h=a+y-1,\quad v=a-y,
\qquad T=S-1+2\varepsilon,\qquad \lambda_0=7/16-T-2\varepsilon .
```

有 $\alpha+1/3<0.997$，去商下端仍省幂。对原素数先在完整右除数上合计密度，再用[第 101 轮](101-staged-markers.md)的顺序，只给左标记补高次幂，作[八阶展开](018-marker-power.md)，短端 $n^{0.083}$，因 $\alpha < 8(0.083)$。以下处理计数减密度。两侧标记也都展开后，使用同一规则。

在当前已经展开的标记因子中，选第一个指数 $l\in[T,0.2501]$ 的子积。若 $l\le T+1/16$，把 $j$ 也放进内组，否则只用子积本身。内组的平方部分转移允许总指数下降 $\varepsilon/2$。所得总指数 $u$ 满足

```math
h+\varepsilon/2\le u\le0.2501,\qquad 2T < 0.2501 .
```

所有条件都是有理幂比较，包括依赖于 $p,q$ 的 $T$。按第 99 轮先选子积再分离。两外组指数均超过 $0.21$，另有

```math
0 < h\le3/16,\qquad v\ge0.0565,\qquad 2h-y < -0.086 .
```

用[第 97 轮](097-signed-transform.md)经第 99 轮核对的范围扩展。这里仍有 $M_\ast/F_{\rm lev}\ll_\circ c/(AB')$， $N_\ast/F_{\rm lev}\ll_\circ n^{h-u}$， $M_\ast^2/F_{\rm lev}\ll_\circ n^{-2v}c/d_0$，记 $F_{\rm lev}$ 为谱水平， $A,B'$ 为内组长度， $c,d_0$ 为两份内组的公因子。前两模数的单独上限只用于确保外组长度、这几处比例和零频节省。大公因子、补零和短段的损失仍用 $h\le3/16,\ u\le17/64$ 及碰撞余量控制。第二零频由[第 86 轮](086-asymmetric-markers.md)用 $2h-y$，其余谱项的相对指数满足

```math
\max\big((h-1)/2+1.5u,\ 2u-0.5-v/2\big)+(1/4-u)_+\le-0.028 .
```

因此命中时可去掉。若没有命中，所有小于 $T$ 的因子指数之和也小于 $T$，由首次过界与 $2T<0.2501$ 即得。

## 哪些三变量盒需要保留右标记的素性

先看只展开左标记时的未命中项。令 $b$ 为左标记短因子的总指数。其余只能是一个或两个自由整数。若有两个，令较小的指数为 $\lambda$。恰在有两个且 $\lambda>\lambda_0$ 时先用逐模三变量估计。此时

```math
0\le b < \alpha-2\lambda_0=3S-\rho-23/8+8\varepsilon .
\qquad (2)
```

所以 $S\le(23/8+\rho)/3-20\varepsilon$ 时根本没有此分支。这解释了 (1) 中上升的一条边。若此分支存在，必有

```math
\rho < 85/176,\qquad S\le151/128-\rho/8-20\varepsilon .
```

按第 101 轮的平方自由模数分配和小盒处理，取第 102 轮式 (1) 中的指定边为左侧自由商。模数指数上界、自由商指数和三边乘积指数分别为

```math
d_{\ast}=\rho+i,\qquad k_{\ast}=1-\alpha-\xi,\qquad c_{\ast}=1-b-\xi
```

后两项允许 $O(\eta+1/L)$ 的偏差。用 (2)，在这些小损失之前得到

```math
\begin{aligned}
3d_{\ast}+k_{\ast}-2c_{\ast} &\le 5S+2\rho-105/16+17\varepsilon \le-80\varepsilon,\\ 2.5d_{\ast}-c_{\ast}-k_{\ast} &\le 4S+\rho/2-151/32+10\varepsilon \le-60\varepsilon,\\ 1.75d_{\ast}-c_{\ast} &< -0.035 .
\end{aligned}
```

第一行代入 $S$ 的上限后，最大值由 $\rho$ 逼近 $85/176$ 给出。第二行恰好给出下降的一条边。三边指数都超过 $0.24$，所以仍满足三变量长度要求。取 $\eta$ 比 $\varepsilon$ 足够小，逐模比较、单位密度还原及相对宽度为负对数幂的边带都由第 101 轮原证明处理。

## 最后展开右标记

其余才展开 $q$。合选后仍未命中时，右标记只有一个长自由因子，因为 $2(0.2501)>1/2$。写右短因子总指数为 $\ell$，左侧最长自由因子指数为 $\omega$。则

```math
b+\ell < T,\qquad \nu=\rho-\ell>0.336,\qquad
\alpha-\omega-b\le\lambda_0 .
```

末式在左侧只有一个长因子时左边为零，有两个时用先前的分支选择。因此

```math
\kappa=a-\omega+\ell+i < \lambda_0+T+\varepsilon+1/16=1/2-\varepsilon .
```

按前面的双向完成即可消去。这证明 (1) 的估计。交点处第 102 轮的临界盒仍有 $d_{\ast}=6/11,\ k_{\ast}=4/11,\ c_{\ast}=1$，两条三变量限制同时取等。新区域没有跨过这个点。

## 核验范围

[SlopedGate.lean](../lean/SlopedGate.lean) 的 `B33.slope_corner`、`B33.slope_switch`、`B33.slope_ranges`、`B33.slope_spectrum`、`B33.slope_triple`、`B33.slope_last` 核验交点、完成方向、两模数范围、谱预算、三变量条件和最后的水平。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SlopedGate.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计及原题未形式化。下一步在临界盒中保留右除数和标记的分解，检查哪些限制只来自先逐模取绝对值。
