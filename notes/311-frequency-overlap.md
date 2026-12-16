# 不同乘积分解的频率权仍有多大重合

**第 311 轮，2026-12-16。** [上轮](310-product-frequency.md)允许为非零频安排几个独立因子。这里计算两种安排产生的权的内积。即使去掉单侧局部零频，在同一个宽窗下，这些向量的归一化内积也不会按固定正幂趋于零。以下是纸面推导。

## 先说明要比较的范围

沿用上轮的 $q,M,N,J,B$，对 $j\ne k$ 写

```math
g=(j,k),\quad D=q[j,k],\quad S=D/M,\quad R=jk/g^2.
```

可先去掉 $g\ge B^4$ 的对。这一次直接对上轮式 (1) 做绝对估计。对每对短变量，完整相关在 $0 < |Ph| < q$ 时至多为

```math
n^{o(1)}\sqrt D\sqrt{(h,g)}
```

其中 $(P,jk)=1$。在共享素数用[第 307 轮](307-clean-kernel.md)式 (3) 的局部估计，单侧用该轮式 (1)。频率 $|Ph|\ge q$ 由快速衰减处理，因为 $S\ll B^{27.02}$。按 $a\mid g$ 对 $a\mid h$ 计数，含 $1/H_{jk}$ 的频率权绝对和至多为常数乘 $1/a$，故根号公因子平均只花约数级。每个 $g\asymp G$ 的模数对至多有 $O(J^2/G)$ 个， $\sqrt D\ll\sqrt q J/\sqrt G$。相对于上轮的 $Y$，总费用至多

```math
n^{o(1)}\frac{J^2N^2\sqrt q J}{Y} B^{-6}\ll B^{-0.47}.
```

下文固定 $g < B^4$。因此 $S\ge B^{22.99}$。单侧局部零频已消去，考虑 $s\ne0,\ (s,R)=1$。也可把 $R$ 换成 $[j,k]$，检验只保留全体小模数单位频率时的重合。

## 一个共同的主项

取两种允许的分解，乘积分别为 $P,Q$，总尺度为 $T,U$。两次取样独立，允许分解相同。因子数均不超过固定的 $r_0$，最小因子尺度统一至少为 $B^\kappa$。用同一个非负光滑紧支权 $\Psi$，在 $[-2^{r_0}C,2^{r_0}C]$ 上至少为一， $C\ge1$ 界住原外权的支集。写 $I_P=\mathbf1_{(P,jk)=1}$，

```math
\lambda_1(s)=\frac TS\,
\mathbb E_P I_P\mathbf1_{P\mid s}\widehat\Psi\left(\frac{Ts}{PS}\right),
```

第二个权 $\lambda_2$ 对应 $Q,U$。则

```math
\begin{aligned}
&\sum_{\substack{s\ne0\\(s,R)=1}}\lambda_1(s)\overline{\lambda_2(s)}\\ &=\frac{\varphi(R)}{RS}\,
\mathbb E_{P,Q}\left[I_P I_Q (P,Q)
\int_{\mathbb R}\Psi((P/T)x)\Psi((Q/U)x)\,dx\right]
+O(S^{-1}B^{-1.1}).
\end{aligned} \qquad (1)
```

这里 $(P,Q)$ 是最大公因子。尤其内积实部介于 $S^{-1}n^{-o(1)}$ 与 $S^{-1}n^{o(1)}$ 之间。

## 计算公共倍数格上的和

固定 $I_P I_Q=1$ 的一对。写 $d=[P,Q], \alpha=P/T,\beta=Q/U$，于是 $(d,R)=1$。两整除条件同时成立等价于 $s=dz$。取

```math
f(x)=\widehat\Psi(x/\alpha)\overline{\widehat\Psi(x/\beta)} .
```

其总变差一致有界。对任意步长 $a>0$，用相邻采样点间的变差估计积分误差，得到 $\sum_{z\ne0} f(az)=a^{-1}\int f+O(1)$。因此容斥给出

```math
\sum_{\substack{z\ne0\\(z,R)=1}}f(dz/S)
=\frac{\varphi(R)}R\frac Sd\int f+O(\tau(R)).
```

即使容斥后步长超过一，这个绝对误差也适用。由 Parseval，

```math
\int f=\alpha\beta\int\Psi(\alpha x)\Psi(\beta x)\,dx,\qquad
\frac{TU}{S^2}\frac Sd\,\alpha\beta=\frac{(P,Q)}S.
```

而 $TU/S\le B^{-1.18}$。乘回系数再取平均就得到 (1)。

## 为什么不会靠混合这些权省幂

主项中的积分以两个固定正常数为上下界，下界仅需在 $[-1,1]$ 上积分。按上轮的互素密度， $\mathbb E I_P I_Q\ge n^{-o(1)}$。另一方面，固定 $P$，对 $a\mid P$，

```math
\mathbb P(a\mid Q)\ll n^{o(1)}/a .
```

确实 $Q\ll U$，每个整数的表示数为约数级，总元组数为 $\asymp U$，可取的正倍数只有 $O(U/a)$ 个。由 $(P,Q)\le\sum_{a\mid P,\ a\mid Q}a$ 得到所需上界。

令两种分解相同，取样仍然独立，得每个权的平方范数也是 $S^{-1}n^{o(1)}$ 量级，允许上下约数级损失。一般情况下，归一化内积实部至少为 $n^{-o(1)}$。对任意有限凸组合展开平方，所有系数乘积非负且之和为一，所以仍有

```math
\left\|\sum_i w_i\lambda_i\right\|_2^2\ge S^{-1} n^{-o(1)}
\qquad(w_i\ge0,\ \sum_i w_i=1).
```

常数统一于固定的 $\Psi,r_0,\kappa$。这排除了只依靠这些乘积权之间的低重合，再对任意频率系数用柯西来节省固定正幂的方案。没有排除改变上界窗、使用有符号组合或利用 $C_{jk}(s)$ 实际相位的路线。下一步须把核与某个乘积因子留在一起，先检验乘法特征分解中哪些部分可以独立省幂。

[FrequencyOverlap.lean](../lean/FrequencyOverlap.lean) 的 `B33.overlap_lattice`、`B33.overlap_mix`、`B33.overlap_variation`、`B33.overlap_budget` 核验格点主项系数、凸组合下界、误差吸收及指数预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/FrequencyOverlap.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，带符号乘积平均与原命题仍未证。
