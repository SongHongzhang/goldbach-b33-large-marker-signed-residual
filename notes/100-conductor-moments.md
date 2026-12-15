# 用混合矩扩大可去掉的导子范围

**第 100 轮，2026-12-16。** [第 94 轮](094-odd-projection.md)对所有自由整数和使用同一个逐点上界。现在只对少数大值的对角项保留这个上界。以下是纸面推导。

## 结果

在第 94 轮的奇特征投影和[第 95 轮](095-frequency-layers.md)的全特征投影、共同网格加性频率及前缀推论中，无条件门槛均可改为

```math
Y=n^c,\qquad 0 < c < 13/16\quad\text{固定}.
```

非主特征部分仍有固定幂次节省，加入主特征后仍有任意次对数节省。分母仍须整除同一个 $N$，其中 $n\le N\le4n$。这个结果没有使用 Dirichlet GRH。

## 归一化的乘积

固定第 95 轮的层 $e\mid N,\ Q=N/e$ 和非主导子 $1 < f\mid Q$。对模 $f$ 的本原特征 $\chi$，令 $\widetilde\chi$ 为诱导到模 $Q$ 的特征。照第 94 轮的光滑化、倍比分割与频率分离，取

```math
A_\chi=X^{-1/2}\sum_{m\asymp X}u_m\chi(m),\qquad
V_\chi=K^{-1/2}\sum_k V(k/K) k^{it}\widetilde\chi(k).
```

这里 $m$ 来自标记乘约化除数， $u_m$ 已吸收 $(m,Q)=1$， $|u_m|\le n^{o(1)}$， $V$ 光滑且支在固定正紧区间， $|t|\le 3n^{2\eta}$。有

```math
1\ll X\ll n^{35/48},\qquad 1\ll K,\qquad XK\ll n/e\le Q .
```

下文 $\ll_\circ$ 允许 $n^{O(\eta)+\epsilon}$，先留出依赖 $c$ 的严格余量，再选两参数。因 $XK/\varphi(Q)\ll_\circ1$，只需一致地证明

```math
\sum_{\chi\bmod f}^{*}|A_\chi V_\chi|^2\ll_c n^{1-\delta}
\qquad (1)
```

其中 $\delta>0$。由正交和[第 94 轮的临界线估计](094-odd-projection.md)，用 [Petrow–Young 定理 1.1](https://arxiv.org/pdf/1908.10346#page=1)，有

```math
\sum_\chi^* |A_\chi|^2\ll_\circ f+X,\qquad
|V_\chi|^2\ll_\circ f^{1/3}.
\qquad (2)
```

## 自由整数端的两个矩

对模 $f$ 的全部特征，长度为 $L$、系数至多 $n^{o(1)}$ 的和，除以 $\sqrt L$ 后的 $2r$ 次矩至多 $\ll_\circ f+L^r$。这里 $r$ 为固定正整数。将和取 $r$ 次方，约数界控制每个乘积的系数，再按模 $f$ 的剩余类使用柯西与正交即可。直接取 $r=3$ 有

```math
\sum_\chi^* |V_\chi|^6\ll_\circ f+K^3 .
```

还需要

```math
\sum_\chi^* |V_\chi|^4\ll_\circ f .
\qquad (3)
```

先对 $Q$ 中不除 $f$ 的素因子用容斥，固定约数 $d$。剩下的本原和长度为 $L=K/d$，归一化后另有 $d^{-1/2}$。当 $L\le\sqrt f$ 时直接用上面的四次矩。否则对本原和作泊松求和。非主性排除零频，由本原 Gauss 和公式，除去模长一的因子后得到

```math
\frac1{\sqrt{f/L}}\sum_{\nu\ne0}\overline{\chi(\nu)}
\widehat V_t\big(\nu/(f/L)\big),\qquad V_t(x)=V(x)x^{it}.
```

取 $\widehat V_t(y)=\int V_t(x)\exp(-2\pi\mathrm i xy) dx$。由分部积分截到 $|\nu|\le n^{3\eta}f/L$，尾部可取任意次幂小，权一致有界。截后不足一个整数即为空，否则按正负分开，仍由四次矩得到 $\ll_\circ f$。所有容斥项按四范数三角不等式合并，约数个数可吸收。

## 在大值集上控制另一端

取固定非负光滑紧支函数 $w$，在 $u_m$ 的尺度支集上等于一，支集远离零。对模 $f$ 的任意特征 $\psi$ 置

```math
C(\psi)=\sum_m w(m/X)\psi(m).
```

对任意一组 $R$ 个本原特征 $\mathcal R$，有

```math
\sum_{\chi\in\mathcal R}|A_\chi|^2\ll_\circ
X+\max_{\chi\in\mathcal R}\sum_{\substack{\chi'\in\mathcal R\\\chi'\ne\chi}}
|C(\chi\overline{\chi'})|.
\qquad (4)
```

事实上，向量 $\sqrt{w(m/X)}\chi(m)$ 的 Gram 矩阵正是这些相关。其算子范数至多为最大绝对行和，由 $2|ab|\le |a|^2+|b|^2$ 即得。用对偶性及 $\sum|u_m|^2/X\ll_\circ1$，对角项至多 $O(X)$。每行的特征商互不相同，非对角项都非主。

对非主特征有两条界

```math
|C(\psi)|\ll_\circ\sqrt f,\qquad
\sum_{\substack{\psi\bmod f\\\psi\ne\psi_0}} |C(\psi)|^{12}
\ll_\circ fX^6+f^6 .
\qquad (5)
```

按实际导子 $h\mid f,\ h>1$ 分组，仍作容斥，固定 $d\mid f/h$ 且 $(d,h)=1$。长度 $L=X/d$ 的本原和作泊松求和，变成 $L/\sqrt h$ 乘长度 $h/L$ 的对偶和，零频消失。截至 $n^\eta h/L$，权有界。平凡求和给出第一条。对第二条，若截后非空，对该组本原特征应用上面的 $r=6$ 矩界，模数换为 $h$，并还原系数。所得至多

```math
\ll_\circ (L/\sqrt h)^{12}(h/L)^6\big(h+(h/L)^6\big)
=L^6\big(h+(h/L)^6\big).
```

由 $hd\le f$ 有 $h/L\le f/X$。合并各 $h,d$，得到 (5)。这里要对特征商重新按导子分组，即使原来两条特征都本原。

## 两个长度范围

若 $|V_\chi|^2\le n^{3/16}$，由 (2) 得到 $\ll_\circ (f+X)n^{3/16}$，指数严格小于一。余下分成 $W < |V_\chi|^2\le 2W$， $W\ge n^{3/16}$，每段有 $R$ 个特征。用 (4) 后，所有段的对角项只需

```math
\ll_\circ X f^{1/3}\ll n^{35/48+c/3+O(\eta)+\epsilon}.
```

以下分别控制非对角项。

**当 $X\le n^{65/96}$。** 由 (5) 得十二范数至多 $\ll_\circ n^{13/32}$，因为 $13/16+6(65/96)=6(13/16)$。对一行用 Hölder 和 (3) 的 $R\ll_\circ f/W^2$，乘回 $W$ 后得到

```math
\ll_\circ W R^{11/12}n^{13/32}
\ll_\circ f^{11/12} W^{-5/6}n^{13/32}
\ll_\circ n^{191/192} .
```

**当 $X>n^{65/96}$。** 此时 $K\ll n^{31/96}$。改用 (5) 第一条和六次矩，得到

```math
\ll_\circ W R\sqrt f
\ll_\circ (f+K^3)\sqrt f/W^2
\ll_\circ n^{31/32+c/2-3/8}.
```

对每个固定 $c < 13/16$，最后的指数严格小于一。以上各段合计只有对数代价，得到 (1)。原来的大公因子尾部与光滑误差均有固定幂次节省，合计 $e,f$ 只用约数界。主特征仍按第 95 轮单独求和。因此相同的正交投影给出开头的结论。 $c=13/16$ 时，对角项和长段的预算都达到一。特别是 $n=2p$ 时，分母 $p,2p$ 的符号问题仍未触及。

## 核验范围

[ConductorMoments.lean](../lean/ConductorMoments.lean) 核验对称非负矩阵的行和界、对偶长度及两种矩估计所需的指数不等式。特征和变换、临界线输入和完整投影估计为纸面推导。

按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ConductorMoments.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计尚未形式化，完整命题未证。
