# 算完实频率积分并取出原来的素数比值

**第 389 轮，2026-12-17。** [上轮](388-radial-match.md)保留匹配的两个次序。本轮消去辅助频率积分。所得角度精确等于[第 371 轮](371-polar-slice.md)的 $2\log q$。以下均用上轮的输入 $g_j=D P(D)f_j$，两个 $f_j$ 的足够高阶光滑范数先定为一。

## 新的谱表达式

定义 $\Omega$ 为原谱参数可写成

```math
(-iT/3+x,-iT/3-x,2iT/3),\quad L\le T\le2L,\qquad
B^{-\delta/2}\le |x|\le B^{\delta/4}
```

及其置换的区域。每个谱向量只计一次，内部求和取 $x$ 的两个符号。设 $W(z)=z g_m(z)$， $d_{up}=3\log(u/p)$，令

```math
K_J(x,d)=\int_{\mathbb R} J(t+d/2,t-d/2)e^{2xt}\,dt.
```

用上轮 $C_T(x),X_{u,j},J$，记

```math
\begin{aligned}
\mathcal R={}&\int_\Omega W(T/L)
 \sum_x (-4x^2)^{2k} C_T(x)^2 (\pi\sqrt Y)^{4x}\\[2pt]
&\quad\times\sum_{u,p}\alpha_u\beta_p(p/u)^{iT}
 X_{u,j}(x,T)\overline{X_{p,i}(\bar x,T)}
 K_J(x,d_{up})\,d\varpi .
\end{aligned}
```

则

```math
\boxed{3(L/R_1)^m\mathcal R
=\mathfrak P_\chi(F_{k,1},F_{k,2})+O(B^{-50}QH/X).}\qquad (1)
```

此处右边是[第 387 轮](387-mellin-inverse.md)右边的极化形式，使用上轮 $g_1,g_2$。因此只需

```math
|\mathcal R|\ll B^{0.14}(R_1/L)^m QH/X .\qquad (2)
```

这是异端平均的目标，尚未得到。没有在和式内取绝对值。

## 一个消去规则

先保留上轮的频率积分和 $\mathcal S_\tau$。在其匹配表达式中，若额外乘 $\tau^{-b}$， $1\le b\le4$，并将窗 $W(z)$ 换成

```math
z^\ell W^{(\ell)}(z),\qquad 0\le\ell\le4,
```

则放大后的整体为 $O(B^{-50}QH/X)$。这也适用于输入任意固定阶的常系数导数。验证时把[第 384 轮](384-disc-power.md)至第 387 轮的频率矩条件预先多取四阶。分部得

```math
\int z^{-h-1} z^\ell W^{(\ell)}(z)\,dz
=\left(\prod_{j=0}^{\ell-1}(h-j)\right)\int z^{-h}g_m(z)\,dz .
```

故能存活的总逆幂次数仍只有 $h=m$。回到第 387 轮的有限求逆和判别式展开，所有修正再加非负次数，而非零横向项本身已至少 $m$ 次。多出 $b$ 次后无项可留。上轮取两个微分分配的平均仍可照作，因为微分与 $D,P(D)$ 可交换。各项截尾界也仍足够。

## 把窗从实频率移到谱中心

令 $z=\tau/L$， $u_0=(T-\tau)/\tau$， $v_0=x/\tau$。现在要把 $W(z)\Delta^{2k}$ 换成 $W(T/L)(-4x^2)^{2k}$。由上轮判别式，后者恰为

```math
\Delta^{2k}W(z(1+u_0))\big((1+u_0)^2+v_0^2\big)^{-4k}.
```

在 $\mathcal S_\tau$ 内两小量均为 $O(B^{-27+\delta})$。对括号及窗的乘积按总次数展开到四。常数项即原窗，其余每项都是上节的导数窗乘一个常数及

```math
\tau^{-b}(T-\tau)^{b-j}x^j,\qquad 1\le b\le4,\quad 0\le j\le b .
```

在第一端的零阶变换上， $D$ 给出 $-x$， $(\partial_1-\partial_2)/2$ 给出 $-is$， $s=(\tau-T)/3$。所以分子可以全部放在第一输入上，且同时适用两个次序。由消去规则，每一项都在误差内。余项则用[第 386 轮式 (2)](386-root-modes.md)对两端各取一次，损失至多为常数乘 $B^{-5(27-\delta)}QH/N$，足以放大。这里 $g_m$ 的支集紧含在 $(1,2)$，移窗不会触及频率端点。

## 固定谱区与反演

在 $\mathcal S_\tau$ 上， $|\Delta|\asymp |x|^2$。当 $|x| < B^{-\delta/2}$ 时，用第 386 轮 $k=1$ 的估计各保留一份判别式幂，余下得到 $O_k(B^{-2(k-1)\delta})$，指数节省大于 $128$。当 $|x|>B^{\delta/4}$ 或 $|s|>B^{\delta/3}$ 时，该轮插值允许任意固定次的根多项式，故可取任意次幂衰减。放大相对 $QH/X$ 至多花

```math
B^{27+2(27-1.9)-1.9-0.07}=B^{75.23}.
```

反过来，在 $\Omega$ 且 $|s|\le B^{\delta/3}$，当 $W(T/L)$ 非零时必有 $L\le\tau\le2L$，两近根与远根偏差均至多 $B^\delta$。此时 $|\Delta|=(4+o(1))|x|^2$，也满足原上下限。因此可用这个固定谱区和短 $s$ 区间代替原来的区域。

再把 $s$ 积分延长到实线。为避免在谱和上未经控制地使用逐点衰减，把 $[L,2L]$ 按 $T$ 分成单位段，每段选一个段内频率。段内 $\Omega$ 均在此频率的 $\mathcal S_\tau$ 内。由第 386 轮式 (1)，未归一化系数的谱平方总量至多为 $B$ 的固定次幂。第 385 轮的振幅界同样给出 Gamma 因子及其余幂的多项式上界。求和长度和权也都只花固定幂。对 $\mathcal J(x,s)$ 沿差方向分部， $x$ 的指数完全不受微分影响，实部有界，故可用足够高的固定阶导数吸收所有这些代价。这也保证反演和求和的交换。

最后 $L dz/(2\pi)=3 ds/(2\pi)$。用 $b_1=t+d/2,b_2=t-d/2$，绝对雅可比为一。上轮式 (1) 中角相位合为 $\exp(is(d-d_{up}))$。傅里叶反演便得 $3K_J(x,d_{up})$，证明 (1)。留下的素数相位是 $(p/u)^{iT}$。下一步检验远根 Gamma 因子的低阶 Stirling 修正是否也服从上述消去规则，再辨认平移和的算术结构。

[AngleSlice.lean](../lean/AngleSlice.lean) 的 `B33.ans_degree`、`B33.ans_moments`、`B33.ans_diff`、`B33.ans_ratio`、`B33.ans_taylor`、`B33.ans_angle`、`B33.ans_jac`、`B33.ans_margin` 核验逆幂次数、消失矩递推、两个微分符号、判别式替换、角坐标、雅可比与误差余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/AngleSlice.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
