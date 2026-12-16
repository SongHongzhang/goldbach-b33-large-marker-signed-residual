# 逐个偶数扩大可删去的奇特征导子范围

**第 228 轮，2026-12-16。** 这次从等差段的平均估计回到[第 94 轮的奇特征投影](094-odd-projection.md)。目标是控制每个整数上的能量。以下为无条件的纸面估计。

## 结果与范围

对正整数 $f$ 定义

```math
 g(f)=\prod_{\substack{p^\nu\parallel f\\\nu\ge3}} p^\nu .
```

这里取出现至少三次的每个素数的**整个素数幂**。因此 $f/g(f)$ 无立方因子且与 $g(f)$ 互素。固定

```math
 0 < c < 6/7,\qquad b\ge0,\qquad c+3b < 13/12 .
 \qquad (1)
```

置 $\mathcal F=\lbrace f\le n^c:g(f)\le n^b\rbrace$。对原权 $P(m)$、对角量 $D$ 及奇特征能量 $\mathcal E$，均按第 94 轮定义。有某个 $\delta>0$ 使

```math
 \boxed{\displaystyle \mathcal E(\mathcal F)\ll_{b,c} n^{1-\delta}.}
 \qquad (2)
```

结论逐个充分大的 $n$ 成立。特别可取 $b=19/252$ 和任意固定 $0 < c < 6/7$，或取 $b=0$ 只看无立方因子的导子。若 $g(n)\le n^{19/252}$，因 $f\mid n$，就能保留全部 $f\le n^c$ 在 (2) 内。对任意 $n$，[第 100 轮](100-conductor-moments.md)已有的全部 $f\le n^{c_0}$、固定 $c_0 < 13/16$ 的结论照旧，可与 $\mathcal F$ 取并。

记这个并集为 $\mathcal D$。由第 94 轮的能量恒等式，原题还需证明对每个充分大的偶数

```math
 \mathcal E(\mathbb N\setminus\mathcal D)\le D+o(n).
```

比如 $n=2p$ 且 $p$ 为大素数时，导子 $p$ 依然在外。因此 (2) 没有解决剩余能量与对角量之间的比较。

## 每个导子的同一估计

使用[第 95 轮](095-frequency-layers.md)允许前缀和任意共同倍数 $n\le N\le4n$ 的版本。固定 $e\mid N$， $Q=N/e$， $1 < f\mid Q$。按第 94 轮式 (3) 后的光滑化、截点分离和第 100 轮的归一化，设

```math
 A_\chi=X^{-1/2}\sum_{m\asymp X}u_m\chi(m),\qquad
 V_\chi=K^{-1/2}\sum_k V(k/K)k^{it}\widetilde\chi(k).
```

特征 $\chi$ 为模 $f$ 的本原特征， $\widetilde\chi$ 为模 $Q$ 的诱导。标记素数与约化短除数合并在 $m$ 中。 $u_m$ 包含模 $Q$ 的单位限制且与 $\chi$ 无关， $|u_m|\le n^{o(1)}$。 $V$ 是固定正紧区间上的光滑截断。参数满足

```math
 X\ll n^{35/48},\qquad XK\ll n/e\le Q,\qquad |t|\le 3n^{2\eta}.
```

用 $\lesssim$ 允许 $n^{O(\eta)+\epsilon}$ 的损失，另含约数界，最后按严格余量选 $\eta,\epsilon$。下文证明对 $\mathcal F$ 中每个非主导子，存在 $\sigma>0$ 使

```math
 \sum_{\chi\bmod f}^{*}|A_\chi V_\chi|^2\lesssim n^{1-\sigma}.
 \qquad (3)
```

由第 100 轮式 (2)、(3)，有 $\sum|A_\chi|^2\lesssim f+X$， $|V_\chi|^2\lesssim f^{1/3}$， $\sum|V_\chi|^4\lesssim f$。前两种长度范围不需要限制 $g(f)$。

## 标记乘约化短除数不超过五分之七次幂

先设 $X < f^{2/3}$。合并两个 $m$ 的乘积再作特征正交，得 $\sum|A_\chi|^4\lesssim f+X^2$。用柯西，(3) 左侧 $\lesssim f+X\sqrt f\ll n^{7c/6}$。

再设 $f^{2/3}\le X\le n^{5/7}$。对 $|A_\chi|\asymp P$， $|V_\chi|\asymp Z$ 的一层，记特征数为 $S$。小于 $n^{-10}$ 的部分平凡略去。由 [Chen、Gupta 与 Li 第二版定理 1.1](https://arxiv.org/pdf/2507.08296v2#page=2)，取模数与辅助约数均为 $f$，高度参数一，采样点为 $(0,\chi)$。按实际倍比段应用，以 $P\sqrt X$ 除以系数上界作为门槛。若支集跨多个固定倍比段，可逐段处理，长度以各自的下端为准。得到

```math
 S\lesssim X/P^2+B/P^4,\qquad
 B=f^{1/2}X+f^{4/3}+fX^{2/5}.
```

由 $SZ^4\lesssim f$，如[第 226 轮](226-fourth-balance.md)的分层乘法，

```math
 SP^2Z^2\lesssim X Z^2+\sqrt{B f}
 \lesssim X f^{1/3}+X^{1/2}f^{3/4}+f^{7/6}+X^{1/5}f .
```

确实第一项不够时， $SP^2 Z^2\lesssim B Z^2/P^2$，再与 $SP^2 Z^2\lesssim fP^2/Z^2$ 相乘。四项恰在 $X=n^{5/7}$、 $f=n^{6/7}$ 时一起触及 $n$，故固定 $c < 6/7$ 时都有余量。

## 更长的乘积，先扣出对角项

取 $X>n^{5/7}$，于是 $K\ll n^{2/7}$。若 $|V_\chi|^2\le n^{1/7}$，代入 $A_\chi$ 的二次矩即得 $(f+X)n^{1/7}\lesssim n^{1-\sigma}$。其余按 $W < |V_\chi|^2\le2W$ 分层， $W\ge n^{1/7}$。每层有 $R$ 个特征。由第 100 轮的六次矩及其式 (4)、(5) 的 Gram 矩阵行和估计，

```math
 RW^3\lesssim f+K^3\ll n^{6/7},\qquad
 \sum_{\chi\ {\rm in\ layer}} |A_\chi|^2\lesssim X+R\sqrt f.
```

后一式源于两特征的商在非对角处非主，对长度 $X$ 的光滑和用泊松求和，按商的实际导子估计。乘回 $W$ 后，非对角项至多

```math
 \lesssim n^{6/7}\sqrt f/W^2\ll n^{4/7+c/2}.
```

指数严格小于一。剩下的是 $XW$。这项若直接用 $W\lesssim f^{1/3}$，就会在 $c=13/16$ 时遇到第 100 轮的限制。

## 只在最后一项使用导子的分解

写 $g=g(f)$， $q=f/g$。估计 (4) 时假设 $q>1$。先对 $\widetilde\chi$ 附加的互素条件作容斥。对 $d\mid Q$、 $(d,f)=1$ 的每个实际容斥项，商变量为 $d$ 的倍数。换元后自由变量的尺度为 $L=K/d$。对任意固定整数 $l\ge4$，有

```math
 \left|\sum_{v} V(v/L)v^{it}\chi(v)\right|
 \lesssim L^{1-1/l}g^{1/l}q^{(l+1)/(4l^2)} .
 \qquad (4)
```

当 $L\le g$，非空的和由长度界即可。若 $L>g$，按模 $g$ 分组，导子在这个因子上的特征值固定。 $q>1$ 时，模 $q$ 的分量为本原特征。等差数列 $v=u+gj$ 上，将模 $q$ 的分量写成在 $g$ 的特征值乘以在 $j+\bar g u$ 的特征值，其中 $\bar g$ 为模 $q$ 的逆元。每组长度 $O(L/g)$，用[无立方因子模数的 Burgess 界，见式 (1)](https://arxiv.org/pdf/2511.17778#page=1)，再分部求和，光滑权与虚幂的总变差 $\ll 1+|t|$。合计至多 $g$ 组即得 (4)。

若 $q=1$，不能对主特征套用该短和界。此时 $f=g\le n^b$，在 (1) 下 $b < 13/36$，整个导子直接由 $(f+X)f^{1/3}$ 控制。以下在 (4) 及其应用中只需 $q>1$。

由 $d$ 只有约数种，归一化后得到

```math
 XW\lesssim X K^{1-2/l}g^{2/l}(f/g)^{(l+1)/(2l^2)}.
```

按 $XK\ll n$ 和 $X\ll n^{35/48}$ 估计。因合并后的 $g$ 指数为 $(3l-1)/(2l^2)>0$，总指数至多

```math
 \frac{35}{48}+\frac{13}{48}(1-2/l)+\frac{2b}l
 +\frac{(c-b)(l+1)}{2l^2}
 =1-\frac{(13/12-c-3b)l-(c-b)}{2l^2}.
```

由 (1)，取充分大的固定 $l$ 即可严格小于一。 $b=0$ 时 $l=4$ 就够。至此 (3) 得证。当 $l$ 很大时，所获节省可以很小。

## 还原与可复用的部分

还原 (3) 时，因 $XK/\varphi(Q)\lesssim1$，截点分离的积分在二范数上用三角不等式。先按各处余量选充分小的 $\eta,\epsilon$。层数和导子数均为约数级，倍比段数及分离质量至多为对数幂。第 94 轮中 $e>n^\eta$ 的尾与相对宽度 $n^{-\eta}$ 的端点平滑误差也有固定幂次节省。取 $N=n$，只保留奇特征即得 (2)。

第 95 轮的全特征投影也可使用 $\mathcal D$，主特征单独沿用该轮的对数节省。因为 $f_1\mid f_2$ 时 $g(f_1)\mid g(f_2)$，集合 $\mathcal D$ 对取约数封闭。因此共同网格的所有约化分母属于 $\mathcal D$ 的频率仍能一次投影处理，前缀结论不变。

对任意导子，已把 $13/16$ 到 $6/7$ 之间的障碍缩到长乘积盒的 $XW$。其余三处都不需要 (1) 中的第二个指数限制。还需检查能否绕开对每个特征分别估计自由商的要求，特别是在大立方部分与大无立方因子部分并存时。

## 核验范围

[ConductorSplit.lean](../lean/ConductorSplit.lean) 核验短、中、长区间的指数，非对角项的消元，分组后对角预算及参数端点。特征估计、投影和完整命题未形式化。

按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ConductorSplit.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。
