# 逐个整数构造两种符号

**第 39 轮，2026-12-14。** [上轮](038-concentrated.md)把两个分母都推过了平方根。本轮证明，剩下的反射相关仍然有很大的正部和负部。构造选取两个都没有大素数标记的整数，因而专门检验中心化后留下的负权。

## 结论

记 $L=\log(2n)$， $W=\log L$， $X=n^{7/16}$， $B=\lfloor n^{1/3}\rfloor$， $U=\lfloor n^{1/16}\rfloor$。令 $T$ 为上轮式 (4) 的函数，固定 $0<\delta<0.01$。也可以取[第 37 轮式 (2)](037-bilateral-projection.md)的全区间函数 $R_{I,0}$。记 $x_+=\max(x,0)$。对充分大的每一个整数 $n$ 和每个 $\sigma=\pm1$，有纸面下界

```math
\sum_{n/3\le m\le 2n/3}
\big(\sigma T(m)T(n-m)\big)_+
\gg n L^{0.012}.
\qquad (1)
```

下界只用两侧都没有 $(X,n/(B+1)]$ 内素因子的项。对原来的未中心化权 $P_I$，这些项全部为零。特别地，(1) 不表明原题的带符号和有哪个方向的偏差。

## 一个等差数列计数

设 $z=\exp(L^{0.6})$， $y=\exp(L^{0.8})$， $R=\exp(L^{0.01})$。令 $k$ 遍历正整数中的一段等差数列，项数 $M\ge n^{0.86}$，步长 $b$ 与首项互素，且 $b$ 的素因子都大于 $y$。下文概率指这段上的均匀计数。对任意 $y\le V\le U$，

```math
\mathbb P(\exists j\mid k,\ V/R < j\le V)\ll L^{-0.02},\qquad
\mathbb P(\text{没有素数 }r\le R\text{ 整除 }k)\ll L^{-0.01}.
\qquad (2)
```

以下 $\ell$ 都是素数。先给出所用的截断容斥。对任意 $\mathcal P\subseteq\lbrace\ell\le z\rbrace$ 和 $0\le t\le1$，在步长与这些素数互素的任意连续 $M'$ 项上，

```math
\sum_{k}\prod_{\ell\in\mathcal P}
(1-t\mathbf1_{\ell\mid k})
\le M'\left(\exp\left(-t\sum_{\ell\in\mathcal P}1/\ell\right)+L^{-20}\right)+n^{o(1)} .
\qquad (3)
```

取不小于 $100W$ 的最小偶数 $H$，在乘积中保留到 $H$ 阶。它给出上界，可把每个命中条件以概率 $t$ 独立留下，对[第 29 轮](029-narrow-band.md)的偶阶容斥取期望。每个子集的计数误差至多一，总计 $\ll (1+z)^H=n^{o(1)}$。主项补到完整乘积的尾部至多 $\sum_{i>H}(2W)^i/i!\le L^{-20}$，这里用该轮的素数倒数和。取 $\mathcal P=\lbrace\ell\le R\rbrace$、 $t=1$ 即得 (2) 的第二式。

令 $\omega(k)=\sum_{\ell\le z}\mathbf1_{\ell\mid k}$， $h=\sum_{\ell\le z}1/\ell=0.6W+O(1)$。先排除 $\omega(k)\ge1.5h$。取 $j_0=\lfloor h/4\rfloor$，计数 $j_0$ 个互异有序小素因子，平均数至多 $h^{j_0}+z^{j_0}/M$，而上述事件中至少为 $(1.25h)^{j_0}$。故概率 $\ll L^{-0.03}$，因为 $0.15\log(1.25)>0.03$。

余下取 $u=3/4$。固定 $V/R < j\le V$，若 $(j,b)>1$ 则没有贡献，否则在 $j\mid k$ 的子列中 $k/j$ 仍是步长 $b$ 的数列。令 (3) 中 $t=1-u$，只用不整除 $j$ 的素数。由 $\omega(k)$ 中已经计入 $j$ 的全部小素因子，得到

```math
\mathbb E\big[\mathbf1_{j\mid k}u^{\omega(k)}\big]
\le \frac{u^{\omega(j)}}j\exp(-h/4+O(\log W))
+\frac{n^{o(1)}}M .
```

这里 $\sum_{\ell\mid j}1/\ell\ll\log W$，可按 $\ell\le L$ 与 $\ell>L$ 分开，用素数倒数和及 $j\le n$。又因 $V/R\ge y/R$，将 $(V/R,V]$ 分成 $O(L^{0.01})$ 个倍比区间，对所有 $\ell\le z$ 用 (3)，得到

```math
\sum_{V/R < j\le V}\frac{u^{\omega(j)}}j\ll L^{0.01}e^{-h/4}.
```

此处端点总误差可忽略，因为 $(1+z)^H R/y$ 比任意固定次负对数都小。最后对 $\omega(k)<1.5h$ 用 $1\le u^{-1.5h}u^{\omega(k)}$。合计概率至多

```math
L^{0.01}\exp\big(-(1/2-1.5\log(4/3))h+O(\log W)\big)
+n^{-0.79+o(1)}\ll L^{-0.02}.
```

这就证明了 (2)。

## 在截点附近指定符号

对任一符号 $\epsilon$，选 $s$ 为 $j$ 个互异素数的乘积，其中

```math
j\in\{\lfloor0.002W\rfloor,\lfloor0.002W\rfloor+1\},
\qquad (-1)^{j+1}=\epsilon,\qquad
y < \ell\le\exp(L^{0.9})\quad(\ell\mid s).
```

选素数 $p$ 使 $a=ps\in(U/2,U]$，则 $\mu(a)=\epsilon$。还可要求 $a$ 与任意指定的正整数 $f\le n^2$ 互素。记这些 $a$ 构成的集合为 $\mathcal A_\epsilon(f)$。有

```math
\sum_{a\in\mathcal A_\epsilon(f)}\frac1a\gg L^{-1+0.006}.
\qquad (4)
```

事实上， $s\le\exp(O(WL^{0.9}))=n^{o(1)}$，故 $p$ 是唯一最大的素因子。按[第 9 轮式 (7)](009-balanced-cutoff.md)，可用 $p$ 的倒数和 $\gg1/L$。可用 $\ell$ 的倒数和为 $0.1W+O(1)$。去掉 $f$ 的素因子及已选素数损失 $O(L/y)$。逐个有序选取再除以 $j!$，给出 $s$ 的倒数和至少 $(0.08W)^j/j!\ge L^{0.006}$，因为 $0.002\log 40>0.006$。同时 $\tau(a)=2^{j+1}\ll L^{0.002}$。

固定 $a\in\mathcal A_{+1}(n)$， $b\in\mathcal A_\sigma(na)$。取

```math
n/3\le m\le 2n/3,\qquad m=ak,\qquad n-m=bl.
```

共有 $M=n/(3ab)+O(1)\ge n^{0.86}$ 项。 $k$ 按步长 $b$ 排列， $l$ 逆向按步长 $a$ 排列，两者分别满足 (2) 的互素条件。

对每个真因子 $d\mid a$，有 $V=U/d\ge a/d>y$。用 (2) 同时排除 $k$ 在这些区间的除数，并要求有素数 $r\le R$ 整除 $k$，总损失比例 $O(L^{-0.01}+\tau(a)L^{-0.02})=o(1)$。此时 $m$ 在 $(U/R,U]$ 内唯一的除数是 $a$。确实，任意这样的除数可写为 $dj$，其中 $d\mid a$ 且 $j\mid k$，无需假设 $(a,k)=1$。真因子情形已经排除， $d=a$ 时因 $2a>U$ 只能有 $j=1$。

由[第 28 轮式 (3)](028-prime-boundary.md)，对 $r$ 配对后， $C(m)$ 仅保留 $(U/r,U]$ 中不被 $r$ 整除的除数。 $a>U/2$ 且 $r\nmid a$，所以 $C(m)=\mu(a)=1$。对 $b,l$ 同理，除去 $o(1)$ 比例后 $C(n-m)=\sigma$，且 $b$ 同样唯一。

## 同时避开两边的大标记

对固定素数 $X < q\le n/(B+1)$，有 $(q,ab)=1$。条件 $q\mid m$ 至多命中 $M/q+1$ 次， $q\mid n-m$ 也一样。并集所占比例至多

```math
2\sum_{X < q\le n/(B+1)}\frac1q+O(n^{2/3}/M)
=2\log(32/21)+o(1)<0.85 .
```

这里的渐近等式由第 9 轮式 (7) 分部求和，求和只取素数。故至少十分之一的项满足全部条件。因 $a,b$ 已由两个唯一除数确定，跨不同的 $(a,b)$ 没有重复。由 (4)，这样的 $m$ 至少有常数倍的 $nL^{-2+0.012}$ 个。

在中间三分之一上，两侧的中心化标记和都为负，绝对值均为 $(2/3-7/16)L+o(L)$。例如在上轮的下端 $Z=X\exp(3L^\delta)$，它的绝对值是

```math
\sum_{\substack{Z < q\le n/(B+1)\\ qB < m,\ q\ {\rm prime}}}
\frac{\log q}q .
```

上端在常数倍的 $n^{2/3}$ 处，仍用第 9 轮式 (7)。这已对未删低 $v$ 的中心化权证明 (1)。由上轮式 (3) 和约数的一阶矩，将 $C$ 换成上轮的窄段和，两侧变化超过 $1/2$ 的项数合计 $\ll nL^{-4}$。去掉它们后两侧的商权符号保留，绝对值都至少 $1/2$，从而得到 (1)。

## 严格核验范围

[IsolatedSigns.lean](../lean/IsolatedSigns.lean) 的 `B33.isolate_strip`、`B33.isolated_sign` 核验唯一除数和截断莫比乌斯和的符号，`B33.both_avoid` 核验两个坏集合的计数不等式。按[第 1 轮环境](001-signed-overlap.md)执行

```powershell
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -R lean -o lean/PrimeBoundary.olean lean/PrimeBoundary.lean
Set-Item -Path Env:LEAN_PATH -Value ((Resolve-Path lean).Path + [IO.Path]::PathSeparator + [Environment]::GetEnvironmentVariable('LEAN_PATH'))
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -R lean lean/IsolatedSigns.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。概率估计和渐近下界仍属纸面推导。构造表明只丢弃中心化相关中的正项会损失超过线性尺度的量。正负相抵后的逐点下界仍未解决。
