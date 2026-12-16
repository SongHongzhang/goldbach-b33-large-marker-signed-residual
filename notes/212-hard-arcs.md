# 在原频率的公共整数倍上删去区间并

**第 212 轮，2026-12-16。** [上一轮](211-common-multiplier.md)的公共乘子可以取硬区间的指示。对平滑后的多项式和去平滑的误差，区间数都只以平方根出现。

## 结论

记 $\mathcal S$ 为上一轮的和， $\alpha=k/b$， $L=\log(2n)$。给所有参数共用一个正整数 $K\le n^{0.85}$ 和圆上 $J\ge1$ 个区间的并 $\Omega$，允许单点以及任意开闭端点。用 $|\Omega|$ 表示归一化长度。存在固定 $C,\epsilon>0$ 使

```math
 \boxed{\displaystyle
 |\mathcal S(\mathbf1_\Omega(K\alpha))|
 \ll nL^C\sqrt{|\Omega|} + n^{1-\epsilon}\sqrt J .}
 \qquad (1)
```

例如对任意固定 $A>0$， $J\le n^\epsilon$ 且 $|\Omega|\le L^{-2(A+C)}$ 时，这一部分为 $O_A(nL^{-A})$。这里没有改变原来的归约误差。与[第 209 轮](209-moving-arcs.md)相比，可以使用更多、更长的弧，但不能根据模数改变所选集合。即使每个 $Z$ 单独都在 $K$ 的范围内，也不能直接令 $K=Z$。

## 平移区间并

令 $f=\mathbf1_\Omega$， $H=\lfloor n^{0.15}\rfloor$，用积分为一的 Fejér 核

```math
 \Phi_H(x)=H^{-1}\left|\sum_{j=0}^{H-1}\mathrm e(jx)\right|^2
```

作卷积。其结果 $P$ 的系数为 $\kappa_h=(1-|h|/H)_+\widehat f(h)$。由 Parseval 有 $\Vert\kappa\Vert_2\le\sqrt{|\Omega|}$。对 $M\ge1$，令 $u=1/(4M)$，则当 $M\le |h| < 2M$ 时 $|\mathrm e(hu)-1|^2\ge2$。故

```math
 2\sum_{M\le |h| < 2M}|\widehat f(h)|^2
 \le\int_0^1|f(x+u)-f(x)|^2\,dx\le 2Ju .
```

最后一步按每个区间的两个端点估计对称差。每个倍比段由柯西只花 $O(\sqrt J)$ 的一范数，故 $\Vert\kappa\Vert_1\ll L\sqrt J$。代入 $K\alpha$ 后指标 $Kh$ 互不相同且绝对值不超过 $n$，由上一轮式 (4) 得到 (1) 对 $P$ 的版本。

## 频率采样与端点误差

仍按上一轮分离。每一项写成

```math
 \sum_\alpha a_\alpha\,g(\alpha)\,f(K\alpha),\qquad
 g(\alpha)=\sum_{0 < m < n} A(m)\mathrm e(m\alpha),
 \qquad \sum_m|A(m)|^2\ll nL^C .
```

$a_\alpha$ 吸收相位 $\mathrm e(-n\alpha)$。合并相同既约频率后，依[第 210 轮](210-right-shifts.md)有 $|a_\alpha|\le n^{o(1)}/d$，这里 $d$ 为既约分母， $n^{0.5644} < d\le n^{0.573976}$。

在 $D\le d < 2D$ 中，不同点的圆周距离至少 $1/(4D^2)$。给每个点取长度为此值的互不交叠小区间。用区间平均加总变差控制中心值，得到

```math
 \sum_\alpha |g(\alpha)|^2
 \le 4D^2\int_0^1 |g|^2 + 2\int_0^1|g g'|
 \ll (D^2+n)\sum_m |A(m)|^2
 \ll D^2 nL^C .
```

第二步用柯西和 Parseval。记 $E(x)=|f(x)-P(x)|$。若无边界则误差为零。否则令 $r$ 为 $x$ 到最近边界点的距离。因 $\Phi_H(y)\ll\min(H,1/(H\Vert y\Vert^2))$，积分时只须看 $\Vert y\Vert\ge r$，得 $E(x)\ll\min(1,1/(Hr))$，在边界处直接用一。

对任一端点 $w$，条件 $\Vert K\alpha-w\Vert\le t$ 在圆上的原像可用 $K$ 段覆盖，总长至多 $2t$。按间距至多有 $O(K+D^2t)$ 个点。对所有端点合计，在 $r\le1/H$ 用一，其余在 $2^j/H < r\le 2^{j+1}/H$ 用 $O(2^{-2j})$ 控制误差平方，得

```math
 \sum_\alpha E(K\alpha)^2\ll J(K+D^2/H).
```

两项平方和配合 $|a_\alpha|$ 的上界，给出每段误差

```math
 n^{1/2+o(1)}\sqrt J\left(\sqrt K+D/\sqrt H\right)
 \ll n^{0.998976+o(1)}\sqrt J .
```

倍比段与分离的对数损失均可吸收，减小 $\epsilon$ 即得 (1)。

这项估计允许按实际和选择一组公共区间。取整圆时仍无节省，也未证明能与逐模任意选弧同时使用。下一步检验两类区间的交集，另查变动目标整数时的例外集。 $S_0$ 与其它区域仍在。

## 核验范围

[HardArcs.lean](../lean/HardArcs.lean) 核验倍比段相位范围、一范数估计、指标单射、点数、分层预算、采样合并及端点指数。

按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/HardArcs.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化，完整冻结命题未证。
