# 配对两种分母后，偶数支有多大

**第 96 轮，2026-12-16。** 沿用[第 94 轮](094-odd-projection.md)的 $P,B,U,J,G$。取 $n=2p$， $p$ 为大奇素数， $L=\log(2n)$。以下是纸面估计。

## 一次配对

写 $S(k)=\sum_{1\le m < n}P(m)e^{2\pi\mathrm i km/n}$，按 $m$ 的奇偶拆成 $O(k)+E(k)$。对 $1\le k < p$，频率 $k,k+p$ 的约化分母一个为 $p$，另一个为 $2p$。由于 $S(k+p)=E(k)-O(k)$，有

```math
S(k)^2+S(k+p)^2=2E(k)^2+2O(k)^2.
```

令 $A$ 代表 $E$ 或 $O$， $D_A$ 表示对应那一支上 $P(m)^2$ 的和。由[第 95 轮](095-frequency-layers.md)对分母 $1,2$ 的估计，对每个固定 $R>0$ 有

```math
G=\frac1p\sum_{1\le k < p}\big(E(k)^2+O(k)^2\big)+O_R(nL^{-R}),\qquad
\frac1p\sum_{1\le k < p}|A(k)|^2=D_A+O_R(nL^{-R}).
```

第二式用到每支上 $m\bmod p$ 不重复。第一式中的复平方在各支上分别对应 $m+m'=n$，因为同奇偶的和被 $p$ 整除时也被 $2p$ 整除。偶支中恰有一边被 $4$ 整除，另一边只含一个因子 $2$。

## 偶数商只取半段除数

写 $m=\ell a$，其中 $\ell$ 是标记素数。它是奇数，故 $a=2^j b$， $b$ 奇， $j=v_2(m)$。写 $C(a)=\sum_{d\mid a,\ d\le U}\mu(d)$。因 $\mu(2d)=-\mu(d)$ 对奇数 $d$ 成立且 $4$ 的倍数没有贡献，

```math
C(2^jb)=
\begin{cases}
\sum_{d\mid b,\ d\le U}\mu(d),&j=0,\\ \sum_{d\mid b,\ U/2 < d\le U}\mu(d),&j\ge1.
\end{cases}
```

尽管区间缩短，仍有

```math
\boxed{\quad D_E\asymp D_O\asymp nL^2 .\quad}
```

上界用每个 $m$ 至多两个标记、[第 29 轮](029-narrow-band.md)的商权二阶矩和 $\sum_{\ell\in J,\ \ell\ {\rm prime}}(\log\ell)^2/\ell\ll L^2$。下面证明下界。

## 公因子展开给出共同的正项

取 $j=0$ 或 $1$， $s$ 为相应除数区间内全部奇正整数。在任意长度为 $x$ 的正半轴区间上求和于奇数 $b$。两除数的最小公倍数是奇数，故

```math
\sum_b C(2^jb)^2
=\frac{x}{2}\sum_{r\le U}\varphi(r)
\left(\sum_{\substack{d\in s\\r\mid d}}\frac{\mu(d)}d\right)^2+O(U^2).
```

这里先计奇倍数，再用 $\sum_{r\mid(d,e)}\varphi(r)=(d,e)$。仅留 $U/2 < r\le U$ 的奇数，内和只有 $d=r$。系数至少为

```math
\sum_{\substack{U/2 < r\le U\\2\nmid r}}\frac{\mu(r)^2\varphi(r)}{r^2}\gg 1.
```

事实上 $\mu(r)^2\varphi(r)/r\ge1-\sum_{q^2\mid r}1-\sum_{q\mid r}1/q$，此处 $q$ 遍历奇素数。该区间有 $U/4+O(1)$ 个奇数，两项扣除之和至多

```math
\frac U4\cdot 2\sum_{q\ge3,\ q\ {\rm prime}}q^{-2}+O(\sqrt U+\log U).
```

用 $\sum_{k\ge3} k^{-2}<\sum_{k\ge3}1/(k(k-1))=1/2$ 即有严格余量。

最后只取 $n^{0.55}<\ell\le n^{0.56}$ 的素数及 $n/2 < m < n$。此时 $B < a < n^{0.45}$，没有第二个标记，所以 $P(m)^2=(\log\ell)^2 C(a)^2$。对每个 $\ell$ 及上述每个 $j$， $b$ 的区间长度 $\asymp n/\ell$ 远大于 $U^2$。两支各自至少贡献常数倍的 $n\sum_\ell(\log\ell)^2/\ell\gg nL^2$，末步用素数定理。

因此配对后分别取两个平方的绝对值，再求和，仍超过所需预算。这个下界没有估计 $|E(k)^2+O(k)^2|$ 的和，也没有限制两支之间的带符号抵消。

## 核验范围

[ParityMass.lean](../lean/ParityMass.lean) 核验复平方与范数配对、两个截点之差、公因子二次型的欧拉函数分解及半段下界。莫比乌斯拆分和渐近合计见上文。

按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ParityMass.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计尚未形式化，完整命题未证。
