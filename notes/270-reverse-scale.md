# 从补除数的实际截点扩大平方根窄带

**第 270 轮，2026-12-16。** 在[第 53 轮](053-root-band.md)的最后一个筛上界中，右商和左侧残段都带同一个截断莫比乌斯和。右商可直接用[第 181 轮](181-tilted-moment.md)。左侧残段很短，先取补除数，再按实际截点积分。

## 新宽度

取固定 $0 < \delta < 1$，令 $L=\log(2n)$， $U=\lfloor n^{1/16}\rfloor$， $B=\lfloor n^{1/3}\rfloor$， $J=[\sqrt n\exp(-L^\delta),\sqrt n\exp(L^\delta)]$。对素数 $p,q$ 记

```math
Z_{pq}=(\log p)(\log q)\sum_{\substack{pa+qv=n\\a,v>B}}C_U(a)C_U(v).
```

和第 53 轮一样， $I$ 可逐行选取任意区间。对每个充分大的整数，

```math
\sum_{p>n^{7/16}}\max_I\left|\sum_{q\in I\cap J}Z_{pq}\right|
\ll n L^{(2-\eta)\delta-\eta+o(1)}.
\qquad (1)
```

其中 $\eta=1-\beta+\beta\log\beta$， $\beta=1/\log2$。故 $\delta < \eta/(2-\eta)$ 时有 $o(n)$，原来[第 54 轮](054-rough-support.md)只取 $\delta < \eta/4$。新上限约为 $0.04497$。

## 公因子权下的移动积分

先取 $2\le Z\le X\le n$，记 $C_{< t}(a)=\sum_{d\mid a,\ d < t}\mu(d)$。对任意固定正整数 $K$，

```math
\sum_{a\le X}\frac{\tau((a,n))^K}{a}
\int_1^Z |C_{< t}(a)|\frac{dt}t
\ll_K (\log L)^{O_K(1)}\log(2X)(\log(2Z))^{1-\eta}.
\qquad (2)
```

确实端点在积分中无影响。先用 $\sum_{g\mid(a,n)}\tau(g)^K$ 放大，再用[上轮式 (2)](269-harmonic-tilt.md)，其中上限取 $\lfloor X\rfloor$，截点若稍超过该整数可用其整数部分。对 $d\le t$ 有

```math
\log(2t)\le(1+2\log d)\log(2t/d).
```

故固定 $t$ 的上界为常数倍的

```math
\log(2X)(\log(2t))^{-\eta}
\sum_{g\mid n}\frac{\tau(g)^{K+2}(1+2\log g)^\eta}g.
```

取 $\alpha=1/\log L$，用 $(1+2\log g)^\eta\ll(\log L)^\eta g^\alpha$。由[第 249 轮](249-short-interpolation.md)末节的欧拉乘积，整项约数和只费固定次 $\log L$。对 $t$ 积分得 (2)。

## 左侧残段

取 $Z=\exp(3L^\delta)$， $V=UZ$， $X=\exp((\log Z)(\log L)^2)$。现在证明

```math
\sum_{U < E\le V}\frac{|C_U(E)|\tau((E,n))^K}{E}
\ll L^{(1-\eta)\delta+o(1)} .
\qquad (3)
```

写 $E=aM$， $a$ 是整个 $Z$ 光滑部分。可限制 $a\le X$、 $M$ 平方自由、 $(M,n)=1$。第一条用[第 260 轮](260-smooth-cut.md)的幂次估计，对每个倍比段取上端作计数上限。后两条例外每段的比例至多常数倍的

```math
\sum_{p>Z}p^{-2}+\sum_{p\mid n,\ p>Z}p^{-1}\ll L/Z .
```

乘上固定阶约数权后由柯西仍有任意次对数节省。总共只需 $O(L^\delta)$ 个倍比段。

令 $r=\mathrm{rad}(a)$。由第 53 轮式 (4) 的补除数恒等式，

```math
C_U(E)=-\mu(rM) C_{< rM/U}(a).
\qquad (4)
```

因为 $rM=\mathrm{rad}(E)>1$ 且 $rM/U\le Z$，所有小于截点的约数只来自 $r$。这里端点严格， $rM/U\le1$ 时右侧为零。

固定 $a$。在 $U/a < M\le V/a$ 上，按 $M$ 的倍比段和 $rM/U$ 越过整数的位置细分。每段 $(s,t]$ 上的截断和恒定，按严格端点选择相应的归属。长度为 $\Delta$ 的区间内， $P^-(M)>Z$ 的个数至多

```math
\ll\Delta/\log Z+n^{o(1)}.
```

这是[第 29 轮](029-narrow-band.md)的偶数阶容斥，仅筛一类，取不小于 $60\log L$ 的最小偶数。因 $Z^{O(\log L)}=n^{o(1)}$，总取整误差满足所写的界。这里不要求每段都很长。

按 $1/M$ 加权，主项以 $\Delta/s\le2\log(t/s)$ 合计，单点只产生误差。所有 $a$、子段及权均为 $n^{o(1)}$，且 $1/(aM)\le1/U$，故取整总误差为 $n^{-1/16+o(1)}$。换元 $t'=rM/U$，有 $dM/M=dt'/t'$。由 (2)，主项至多

```math
\frac{1}{\log Z}
\sum_{a\le X}\frac{\tau((a,n))^K}{a}
\int_1^Z |C_{< t'}(a)|\frac{dt'}{t'}
\ll (\log Z)^{1-\eta}(\log L)^{O_K(1)} .
```

这就得到 (3)。原来按每个倍比段使用二阶矩时，右端是 $L^{\delta+o(1)}$。

## 右商与合并

第 53 轮式 (5) 中 $n^{0.48}\le x\le n^{0.52}$， $s\le n^{0.01}$。沿该式证明，提出 $h\mid s$ 以及只由 $s$ 的素因子生成的 $k$。当 $k\le n^{0.01}$ 时， $x/(sk)\ge n^{0.46}$， $n^{0.04}\le U/(hk)\le n^{1/16}$。因此第 181 轮式 (1) 中长度超过 $n^{0.42}$，截点对数与 $L$ 同阶。较大 $k$ 用原来的幂次尾界，得到

```math
\sum_{\substack{v\le x\\s\mid v}} |C_U(v)|
\ll \frac{x}{s}\tau(s)^3 L^{-\eta+o(1)} .
\qquad (5)
```

第 53 轮前缀分解仍然适用，因为 $\delta < 1$ 固定，故 $V < n^{0.086}$、 $Vn^{0.043}< n^{0.109}$，且对任意固定 $A$ 有 $V>(\sup J)^2UL^A/n$，满足[第 52 轮](052-log-window.md)所需条件。其余筛余项仍有幂次节省。对每个 $q$ 的倍比段，在第 53 轮式 (6) 代入 (5)，再用 (3) 取 $K=4$，另加 $E=1$ 的常数。按 $O(L^\delta)$ 个段合计，得到 (1)。

因此[第 259 轮](259-edge-removal.md)与第 260 轮的反演恒等式均可取 $0 < \xi < \delta < \eta/(2-\eta)$。原上限只用于更动近根标记。其余步骤要求的 $X_0=\exp(L^\xi(\log L)^2)$ 满足 $DX_0\le\sqrt n\exp(-L^\delta/8)$，小分母仍可在 $\xi,\delta$ 间取两个严格中间指数。各项额外的删点条件仍须分别满足。

下一步检验 (3) 和 (5) 在第 53 轮式 (6) 的非负和中是否同时达到这一指数。若成立，继续扩大窄带要利用未取绝对值的结构。整题仍缺余权反射下界。

## 严格核验范围

[ReverseScale.lean](../lean/ReverseScale.lean) 中 `B33.short_divisors`、`B33.strict_scale`、`B33.reverse_log_ratio`、`B33.shift_log_loss`、`B33.band_limit` 核验短除数归属、严格端点、对数长度换元、对数比较和宽度条件。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ReverseScale.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。完整的解析论证和原命题尚未形式化。
