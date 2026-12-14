# 两侧都只留平方根以上的分母

**第 38 轮，2026-12-14。** [第 37 轮](037-bilateral-projection.md)可以消去到 $\sqrt n$ 除以对数幂为止的分母。现在先删去一个很窄的标记区间，再对短因子作一致估计。剩下的分母都超过 $\sqrt n$ 乘以一个超出任何固定对数幂的因子。

## 一项逐点的系数界

沿用 $L=\log(2n)$， $U=\lfloor n^{1/16}\rfloor$， $X=n^{7/16}$， $B=\lfloor n^{1/3}\rfloor$，取 $0<\delta<0.01$， $Y=\exp(L^\delta)$。对任意固定 $A>0$，有

```math
\max_{1\le v\le U/Y}v|S_v|\ll_{A,\delta} L^{-A},\qquad
S_v=\sum_{v\mid d,\ d\le U}\frac{\mu(d)}d .
\qquad (1)
```

含平方因子时 $S_v=0$。其余情形按[第 5 轮](005-kernel-decay.md)写 $V=U/v$，记 $\mathcal D(v)$ 为素因子都整除 $v$ 的正整数集，包含一。令 $M(x)=\sum_{a\le x}\mu(a)/a$，则

```math
vS_v=\mu(v)\sum_{\substack{k\in\mathcal D(v)\\ k\le V}}
\frac{M(V/k)}k.
```

当 $k\le\sqrt V$ 时， $M(V/k)\ll_J(\log V)^{-J}\le L^{-\delta J}$，对 $k$ 的调和和为 $O(L)$。取 $\delta J>A+2$ 即可。其余部分若直接使用带 $\tau(v)$ 的界，在 $V$ 只有 $Y$ 大时未必足够。改取 $\sigma=1/\log L$，对充分大的 $n$ 有

```math
\sum_{\substack{k\in\mathcal D(v)\\k>\sqrt V}}\frac1k
\le V^{-\sigma/2}
\prod_{\ell\mid v,\ \ell\ {\rm prime}}(1-\ell^{-1+\sigma})^{-1}.
```

乘积的对数至多为常数乘 $\sum_{\ell\mid v}\ell^{-1+\sigma}$，这里只计不同素数。对 $\ell\le L$ 用 $\ell^\sigma\le e$，以整数调和和控制。其余至多 $L/\log L$ 个，单项至多 $e/L$。故整个乘积是 $L^{O(1)}$，而

```math
V^{-\sigma/2}\le\exp\left(-\frac{L^\delta}{2\log L}\right)\ll_{A,\delta}L^{-A}.
```

结合 $M(x)\ll1$ 并在最后一式增加所需的对数次数，得到 (1)。这也给出 $\sum_{v\le U/Y}\varphi(v) S_v^2\ll_{A,\delta} L^{-A}$。

## 不要求权的变差

对任意 $1\le m < n$，由 $c_v(m)=\sum_{d\mid(v,m)}d\mu(v/d)$ 有

```math
\sum_{v\le U}\frac{|c_v(m)|}v
\le\sum_{d\mid m}\sum_{k\le U/d}\frac1k
\le(1+\log U)\tau(m).
\qquad (2)
```

因此即使给每个 $m,p,v$ 任取绝对值至多 $L^K$ 的实权 $b_{m,p,v}$，也有

```math
\left|\sum_{v\le U/Y} b_{m,p,v} S_v c_v(m)\right|
\ll_{A,K,\delta} L^{-A}\tau(m).
\qquad (3)
```

这里先对 (1) 多取 $K+2$ 次对数节省。对所有 $p>X$ 的中心化标记，满足 $p\mid m$ 的至多两个，且 $\sum_{p\le n}(\log p)/p\ll L^2$。所以再乘以 $(\log p)(\mathbf1_{p\mid m}-1/p)$ 对任意标记子集求和，仍有 (3) 的界，只要预留两次对数。它与任何受固定次对数和约数幂控制的另一侧相关，均为 $O_A(nL^{-A})$，这由柯西和[第 8 轮的约数矩界](008-one-small-modulus.md)即得。此处的任意权只施于低 $v$ 的误差。

## 分母的下端

令 $Z=XY^3$， $I=(Z,n/(B+1)]$，置

```math
T(m)=
\left(\sum_{U/Y < v\le U} S_v c_v(m)\right)
\sum_{\substack{p\in I,\ pB < m\\ p\ {\rm prime}}}
(\log p)\left(\mathbf1_{p\mid m}-\frac1p\right).
```

则原题的纸面归约为

```math
\Re F(n)=(T\ast T)(n)+o(n),\qquad
pv>\sqrt n\,Y
\quad\text{对每个保留的分母成立}.
\qquad (4)
```

事实上，[第 11 轮](011-inverse-fourth-moment.md)给出全段 $P_X\ast P_X$ 加 $o(n)$。取 $J=(X,Z]$，则 $Z\le n^{0.455}$ 且 $\log(Z/X)=3L^\delta\le L^{0.01}$ 对充分大的 $n$ 成立。由[第 29 轮式 (1)](029-narrow-band.md)， $P_J\ast(P_X+P_I)=o(n)$。故可先换成 $P_I\ast P_I$。

再用第 37 轮式 (1)、(2) 在两侧同时中心化。由 (3)，两侧分别删去 $v\le U/Y$ 的误差有任意次对数节省。这里 $C(m)$ 与其删项版本均受固定次对数乘 $\tau(m)$ 控制。因 $XU\ge\sqrt n/2$，保留的分母满足 $pv> XUY^2>\sqrt n Y$。每一项的算术因子正是 $c_{pv}(m)/p$，外面的商截点仍然依赖于 $m$。超过平方根的断言指 Ramanujan 展开中的分母，不意味着带截点的有限傅里叶和在其余频率为零。

## 严格核验范围

[Concentrated.lean](../lean/Concentrated.lean) 的 `B33.ram_mass_bound`、`B33.harmonic_multiples`、`B33.ram_harmonic` 和 `B33.weighted_low_part` 核验 (2) 与由逐项上界推出加权和上界的有限不等式。按[第 1 轮环境](001-signed-overlap.md)执行

```powershell
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -R lean -o lean/RamSquare.olean lean/RamSquare.lean
Set-Item -Path Env:LEAN_PATH -Value ((Resolve-Path lean).Path + [IO.Path]::PathSeparator + [Environment]::GetEnvironmentVariable('LEAN_PATH'))
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -R lean lean/Concentrated.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。欧拉乘积、解析衰减和归约仍属纸面推导。窄标记段只获得 $o(n)$，不能由 (3) 推出 (4) 的总误差有任意次对数节省。剩余的反射相关仍需逐个大偶数给出单边下界。
