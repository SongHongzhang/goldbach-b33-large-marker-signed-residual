# 把小模数和一个乘积因子一起平均

**第 301 轮，2026-12-16。** [上轮](300-conductor-mean.md)的平均允许每个模数留下若干个例外。这里固定大素数 $q$，把小模数 $j$ 和一个整数变量 $l$ 一起留在平方内。只要 $l$ 的长度合适，每个 $j$ 都可取最坏的单位参数。以下为纸面推导。

## 混合平均

写 $B=n^{1/176}$， $q$ 是素数， $1\le J$， $2J < q$。令 $j$ 取 $(J,2J]$ 中任意一批平方自由数， $M,L\ge1$， $2L < q$，各参数均不超过 $n^2$。每个 $j$ 任选单位 $b_j\bmod qj$。取 $|\alpha_m|,|\beta_{jl}|\le n^{o(1)}$，记 $u\sim U$ 表示 $U\le u\le2U$，允许补零。用[第 298 轮](298-unit-boxes.md)的核，定义

```math
T=\sum_j\sum_{\substack{m\sim M,\ l\sim L\\(ml,qj)=1}}
\alpha_m\beta_{jl} K_{qj}(b_jml).
```

则

```math
\boxed{|T|^2\ll n^{o(1)}(MJL)^2
\left(\frac1{JL}+\frac1{\sqrt q}+\frac{\sqrt q J}{M}\right).}
\qquad (1)
```

$\alpha_m$ 要在所有 $j$ 之间共用，允许依赖 $q$。把每个 $j$ 的相位放入 $\beta$，可在最外层逐项取绝对值。若只用部分小模数，右端仍按整个区间的尺度 $J$ 计。

## 两个小模数可以有公因子

参照 [Maynard 引理 14.5](https://arxiv.org/pdf/2006.08250#page=74)，对 $m$ 用柯西，付 $M n^{o(1)}$，另一份平方和用非负光滑权放宽到固定倍比区间。取展开后的一对 $(j,l),(k,v)$，其中 $(l,qj)=(v,qk)=1$。令

```math
g=(j,k),\qquad D=qjk/g,\qquad
\Delta=b_j l k^3-b_k v j^3.
```

对 $m$ 作模 $D$ 的泊松求和。局部核的自变量在 $p\mid qj$ 处带有 $(qj/p)^{-3}$ 的单位缩放。记完整相关为

```math
C(h)=\sum_{m\bmod D}^{*} K_{qj}(b_jlm)
\overline{K_{qk}(b_kvm)} e_D(hm).
```

在只出现一次的素数处，用 [Polymath 命题 6.11 式 (6.11)](https://arxiv.org/pdf/1402.0811#page=69)，含零频的单位和均为 $O(\sqrt p)$。在共享的素数处，用 [Maynard 引理 14.1](https://arxiv.org/pdf/2006.08250#page=69) 的带共轭相关。仅当局部参数相同且 $p\mid h$ 时须用 $O(p)$。在 $q$ 处相同即 $q\mid\Delta$，在 $g$ 的素因子上只用频率条件。因此

```math
|C(h)|\ll n^{o(1)}\sqrt D\,
\sqrt{(h,g)}\sqrt{(h,q,\Delta)} .
```

对 $h\ne0$，把两个公因子根号的乘积放宽为 $\sum_{d\mid(h,qg)}\sqrt d$。对每个 $d$，频率权合计满足

```math
\frac MD\sum_{\substack{h\ne0\\d\mid h}}
(1+M|h|/D)^{-2}\ll 1/d .
```

于是非零频对每一对指标至多花 $n^{o(1)}\sqrt D\ll n^{o(1)}\sqrt q J$。

零频乘回 $M/D$ 后， $q\nmid\Delta$ 时至多花 $n^{o(1)}Mg/(J\sqrt q)$。当 $q\mid\Delta$ 时至多为 $n^{o(1)}Mg/J$。对每个固定 $j,k,l$，后一情形的 $v$ 只有一个可能的模 $q$ 剩余类，因此至多一个候选。由

```math
\sum_{j,k\sim J}(j,k)
\le\sum_{d\le2J}d\lfloor 2J/d\rfloor^2\ll J^2\log(2J)
```

得到这部分至多 $n^{o(1)}MJL$。另一部分至多 $n^{o(1)}M(JL)^2/\sqrt q$。把非零频也加上，再乘最初的 $M n^{o(1)}$ 即得 (1)。这一步没有要求不同模数上的单位参数相容。

## 因子应该多长

令 $Y=ML$。在临界中心 $q=B^{85},J=B^{11},Y=B^{112}$ 的指数尺度上，取 $L=B^u$。把 (1) 除以 $(qJ^2)^2$，三项的 $B$ 指数依次为

```math
21-u,\qquad -10.5,\qquad u-26.5.
```

故 $21 < u < 26.5$ 有余量。直接把最短边整个放在内侧给 $u=32$，第三项超出 $5.5$。下面固定第 298 轮的 $0 < \varepsilon\le10^{-7}$，仍允许那里的全部窗口。若

```math
q\ge B^{84.99},\qquad J\ge B^{10.99},\qquad
ML\le B^{112.02},\qquad B^{22}\le L\le B^{26},
```

三项指数分别至多为 $-0.9,-10,-0.4$。因此即使多付 $n^{o(1)}$ 的合计开销，仍有

```math
|T|\ll qJ^2 B^{-0.15} . \qquad (2)
```

第 298 轮中 $q,j$ 的指数下限及三边上端乘积的指数上限均有严格余量，因而可吸收固定倍数。

## 应用于三组光滑权

令 $S_j$ 为第 298 轮 (U) 左侧绝对值内的和，只保留 $t_1,t_2,t_3$ 中至少一个含素因子 $l\in[B^{22},B^{26}]$ 的项。固定 $q$，按 $j\sim J$ 分段， $j$ 即该轮的 $j_0$。则

```math
\sum_j\sup_{b_j,H_i,V_i}|S_j|\ll qJ^2 B^{-0.15}. \qquad (3)
```

上确界按第 298 轮的参数范围取，导数界的常数与对数次数预先固定。先逐模选择参数和相位。按第一个含该素因子的坐标分组，较早坐标不得含这种素因子。每边均短于 $B^{44}$，故该坐标内的素因子唯一。写该坐标为 $lw$。把 $w$ 与其他两边的乘积记为 $m$。对 $l$ 从 $B^{22}$ 起作倍比分段。对 $w$ 及其余坐标也取共同倍比段，无支集的组合去掉。把 $m$ 再分成固定个数的倍比段。于是 $M,L$ 均在上述预算内， $m$ 的表示数为约数级。

还需使 $m$ 权与 $j$ 无关。对各光滑权在对数坐标作傅里叶反演，尺度 $H_i$ 只贡献相位。每个变换可用共同的 $O((\log n)^C(1+|s|)^{-2})$ 包络控制。固定三个实频率， $(lw)^{\mathrm i s}=l^{\mathrm i s}w^{\mathrm i s}$，把三个变换系数及所有依赖 $j$ 的相位放入内权。外权只依赖固定频率和 $m$ 的表示。应用 (1) 再对包络积分，只有对数幂开销，由从 $0.2$ 到 $0.15$ 的余量吸收。由此得到 (3)。

这只处理了指定子和。它既未给出逐个 $j$ 的 (U)，也未处理三边都没有这类素因子的情况。下一步要把素因子换成跨越几条边的任意约数，并避免多次计入同一项。

## 核验范围

[MixedModuli.lean](../lean/MixedModuli.lean) 的 `B33.mixed_crt`、`B33.mixed_gcd`、`B33.mixed_diag`、`B33.mixed_budget`、`B33.mixed_cut`、`B33.mixed_window` 核验共享素数的缩放、公因子比例、对角项归一化、三项预算及窗口余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/MixedModuli.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。完整相关、泊松求和和原命题未形式化。
