# 无窗口约数的支集迫使加性频率绝对和很大

**第 436 轮，2026-12-17。** 这次不加投影，使用真实的大、小模数核。对[第 303 轮](303-rational-residue.md)中无窗口约数的部分，若在[第 337 轮式 (1)](337-prime-gap-trace.md)逐频率取绝对值，则中心损失的 $B^{2.5}$ 确实会出现，至多差对数。这给出方法的限制。带符号和仍可能小得多。

## 结论

取[第 433 轮](433-critical-rows.md)的中心参数和非负固定光滑权。 $B=n^{1/176}$， $\mathcal L=\log B$， $Q=B^{85}$， $T=B^{112}$， $b=n$， $w=1$。取该轮正比例好素数中的任一 $j\asymp B^{11}$， $q\in(Q,2Q]$ 遍历不整除 $n$ 的素数。设 $c_t$ 是三个权在乘积 $t$ 上的合计，已去掉有 $[B^{22},B^{26}]$ 内约数的项。记

```math
 K_e(t)=K_j^*(bt/e^3),\qquad
 P_e(\alpha)=\sum_t c_t K_e(t)\exp(2\pi i t\alpha),
 \qquad A_q=b/j^3\bmod q .
```

下文 $e=e(q)$ 表示 $q\bmod j$，而 $\mathrm e(x)=\exp(2\pi i x)$。普通二阶和 $\mathcal K_q$ 已除以 $\sqrt q$。有

```math
 \boxed{
 \frac1{Q^2j}\sum_q\frac1{\sqrt q}\sum_{h=1}^{q-1}
 \left|\mathcal K_q(A_q/h)P_{e(q)}(h/q)\right|
 \gg B^{2.5}\mathcal L^{-30}.} \qquad (1)
```

取 $Q/q$ 权也仅差常数。好 $j$ 在本段素数中占正比例，按第 303 轮的权合计只再损失一个对数。以下为纸面证明。

## 连续圆上的有界测试

置 $D=\sqrt{T/j}$。取 $d$ 为两个不同素数的乘积，两个因子都在 $[\sqrt D,2\sqrt D]$ 内，每个 $d$ 只取一次，得到集合 $\mathcal D$。有 $|\mathcal D|\gg D/\mathcal L^2$。两个因子的指数趋于 $25.25$，均落在窗口内。因此在 $c_t$ 的支集上

```math
 \sum_{a\bmod d}^*\mathrm e(at/d)=1 ,
```

因为 $(d,t)=1$，两处拉马努金和都是 $-1$。再定义

```math
 v_{ek}=\frac1j\sum_{z\bmod j}\overline{K_e(z)}\mathrm e(-kz/j),
 \qquad
 \Delta(x)=\frac1T\sum_{l\in\mathbb Z}\psi(l/T)\mathrm e(-lx).
```

取固定实光滑紧支 $\psi$ 在全部乘积尺度上为一。[第 328 轮的局部变换](328-dual-slope.md)和素模 Weil 界给出 $|v_{ek}|\ll j^{-1/2}$，包括 $k=0$。泊松给出 $\Delta(x)\ll(1+T\Vert x\Vert_{\mathbb R/\mathbb Z})^{-2}$。令

```math
 G_e(\alpha)=\sqrt j\sum_{d\in\mathcal D}\sum_{a\bmod d}^*
 \sum_{k\bmod j} v_{ek}\Delta(\alpha-a/d-k/j).
```

各中心互异。相等时先乘 $j$，两个既约分数的分母必须相同，继而 $a,k$ 依次相同。两不同中心的圆距离至少为 $1/(jdd')\ge1/(16T)$。故 $\Vert G_e\Vert_\infty\ll1$。正交及上面的恒等式给出

```math
 \int_0^1 P_e G_e\,d\alpha
 =\frac{\sqrt j\,|\mathcal D|}{T}\sum_t c_t |K_e(t)|^2
 \gg \sqrt T\,\mathcal L^{-5}. \qquad (2)
```

这里用的是 $c_t$ 的一次权。第 433 轮式 (1) 的下界证明逐个单位类数三素数的内段表示，直接给出 $\sum_{t\equiv a\bmod j} c_t\gg T/(j\mathcal L^3)$。再用[第 299 轮](299-merged-weights.md)的素模二阶均值。

## 转移到真实素数网格

令 $R_e=P_eG_e$，次数为 $O(T)$。因 $\sum |c_t|^2\ll T\mathcal L^8$ 且对每个 $t$ 有 $\sum_e^* |K_e(t)|^2\le3j$，得到

```math
 \sum_e^*\Vert R_e\Vert_2^2\ll jT\mathcal L^8 .
```

在模 $q$ 的全部网格点求和，得到 $q$ 倍零频加 $q$ 倍非零且被 $q$ 整除的傅里叶系数之和。这些非零频率在不同 $q$ 间互不相交，因为 $O(T)< Q^2$。每个素数至多对应 $O(T/Q)$ 项。按所有出现的 $(e,\text{频率})$ 用柯西和 Parseval，总误差至多

```math
 O\left(Q\sqrt T\sqrt{jT}\,\mathcal L^4\right).
```

删掉每个网格的 $h=0$ 至多再花 $O(QT\sqrt j\mathcal L^4)$，由 $|K_e|\le\sqrt j$ 和柯西即可。两误差相对 $Q^2\sqrt T$ 均只到 $O(B^{-23.5}\mathcal L^4)$。由 (2) 的正下界与 $G_e$ 的一致上界，

```math
 \sum_q\sum_{h=1}^{q-1}|P_{e(q)}(h/q)|
 \gg Q^2\sqrt T\,\mathcal L^{-6}. \qquad (3)
```

## 保留真实二阶和的模长

给每个 $q$ 任意选至多 $s$ 个频率。对所选项有

```math
 \sum_q\sum_{h\in S_q}|P_{e(q)}(h/q)|
 \ll Q^2\sqrt T\,\mathcal L^4\sqrt{jT/Q^2+s/Q}. \qquad (4)
```

取[第 434 轮](434-sparse-class.md)的 $g_{qh}$ 抵消 $P_{e(q)}$ 的相位，取全部方向。该轮 (1) 无对数损失， $\Vert Z'\Vert_{\rm F}^2\ll j(jT/Q^2+s/Q)$，这里用 $\Vert U\Vert_{\rm F}^2\ll j\mathcal L^8$。按[第 432 轮](432-shared-projection.md)式 (1) 换算，并用 $\sqrt q\asymp\sqrt Q$，即得 (4)。

令 $\eta=\mathcal L^{-24}$。由 [Shparlinski 第 2 页式 (1) 所列 Niederreiter 定量界](https://arxiv.org/pdf/math/0608595#page=2)，固定素数 $q$，当参数走遍全部单位时，满足 $|\mathcal K_q|\le\eta$ 的参数至多 $O(q\eta+q^{3/4})$ 个。确实该文的未归一化和除以 $\sqrt q$ 后为 $2\cos\theta$，所取角区间长 $O(\eta)$，密度有界，误差对区间一致。这里 $h\mapsto A_q/h$ 正好是单位群的置换。

在 (4) 取这批频率，代价为 $O(Q^2\sqrt T\mathcal L^{-8})$。故 (3) 的下界至少保留一半，其余频率乘上真实二阶和的模长后至少保留因子 $\eta$。除以 $Q^2j\sqrt{2Q}$ 即得 (1)，因为 $\sqrt{T/Q}/j\asymp B^{2.5}$。

该限制针对先切出无窗口约数部分再按加性频率取绝对值的做法。下一步保留符号，计算有理点测试本身与实际二阶和的配对。

[WindowResonance.lean](../lean/WindowResonance.lean) 的 `B33.bcmp_unit`、`B33.bcmp_spacing`、`B33.bcmp_single`、`B33.bcmp_grid`、`B33.bcmp_keep`、`B33.bcmp_scale` 核验两个素数处的乘积、分数间距的分子、频率的唯一大素因子、采样误差归一化、保留下界和指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/WindowResonance.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
