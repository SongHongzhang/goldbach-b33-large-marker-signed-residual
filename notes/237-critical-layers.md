# 中盒的大值层与可用的导子约数

**第 237 轮，2026-12-16。** 对[第 94 轮](094-odd-projection.md)原权奇能量，固定 $0 < \rho < 1/18$。存在 $\delta,\sigma>0$，逐个充分大的整数有

```math
 \mathcal E(\mathcal H)\ll_\rho n^{1-\sigma},\quad
 \mathcal H=\{f\le n^{6/7+\delta}:\ \exists d\mid f,\quad
 f^\rho\le d\le f^{1/9-\rho}\}.
 \qquad (1)
```

这是纸面推导。与[第 235 轮](235-cubic-amplifier.md)的范围取并。例如 $f$ 为素数时，约数条件不成立。集合 $\mathcal H$ 未必对取约数封闭，不能由此把共同网格上的全部小分母一起扩大。

## 先找出必须同时取等的条件

沿用[第 228 轮](228-conductor-split.md)的乘积 $A_\chi V_\chi$，两端各自除以长度的平方根。令 $f=n^{6/7+o(1)}$，先不加约数条件。所有分离频率与系数的损失均为 $n^{o(1)}$。对本原特征按两端模长分倍比层，略去小于 $n^{-10}$ 的部分。沿子列取以 $f$ 为底的对数极限，记

```math
 X=f^{x+o(1)},\quad K=f^{k+o(1)},\quad
 |A_\chi|^2=f^{a+o(1)},\quad |V_\chi|^2=f^{w+o(1)},\quad
 \#\{\chi\text{ 在此层}\}=f^{s+o(1)}.
```

考察可能贡献至少 $n^{1-o(1)}$ 的一层。上界 $X\ll n^{35/48}$ 及 $XK\ll n$ 给出

```math
 x\le245/288,\qquad x+k\le7/6,\qquad s+a+w\ge7/6 .
```

由[第 100 轮](100-conductor-moments.md)的二、四、六次矩及逐点界，

```math
 \begin{aligned}
 s+a&\le1,\qquad s+2a\le\max(1,2x),\\[2pt]
 w&\le1/3,\qquad s+2w\le1,\qquad s+3w\le\max(1,3k).
 \end{aligned}
 \qquad (2)
```

前一个二次矩给 $w\ge1/6$，两个四次矩给 $x\ge2/3$。以上均只用上界，未假设 $XK$ 接近 $n$。

## 大值估计可以换辅助约数

设任一归一化多项式的长度指数为 $y\ge2/3$，模平方指数为 $u$。若 $d\mid f$ 且 $d=f^{b+o(1)}$，则

```math
 s+u\le y\quad\text{或}\quad
 s+2u\le B(y,b)
 =\max\left(\tfrac12+y+\tfrac b2,\tfrac43-\tfrac b3,1+\tfrac{2y}5\right).
 \qquad (3)
```

这是 [Chen、Gupta 与 Li 第二版定理 1.1](https://arxiv.org/pdf/2507.08296v2#page=2)，模数 $f$，辅助约数 $f/d$，高度一，每个不同的本原特征取一次，频率取零。系数须与特征无关并为 $f^{o(1)}$ 量级。按固定倍比段拆开，取能保留原层同一指数个特征的段，再按系数上界归一。卷积相乘时用约数界。

若 $y=2/3$，实际段 $(L,2L]$ 可能稍短于定理下限。把所有指标同时乘以单位整数 $h\ge f^{2/3}/L$，长度乘 $h$，仅在倍数处放原系数。可以使 $h=f^{o(1)}$，因为在所需下端之后长度为 $f^\epsilon$ 的区间里，容斥计得单位数为 $f^\epsilon\varphi(f)/f+O(\tau(f))>0$，这里任取固定 $\epsilon>0$，取最小可用单位即可。新模长只多归一化因子 $h^{-1/2}$。因此极限处 (3) 仍适用。

## 长乘积盒不能达到上限

对 $A$ 用 (3)，先取 $b=0$。第一支将要求 $x+w\ge7/6$，即 $x\ge5/6$。此时 $k\le1/3$，从而 $K\ll n^{2/7}$，由[第 236 轮](236-uniform-short-sum.md)取一个固定的 $6/7 < c < 13/14$ 得 $X|V_\chi|^2$ 有固定幂次节省，矛盾。

故 $s+2a\le B(x,0)=\max(4/3,1/2+x)$。若 $x\ge5/6$，有 $s+3w\le1$，于是

```math
 7/3\le 2(s+a+w)\le 1/2+245/288+1-1/6 < 7/3 .
```

余下 $x < 5/6$。将 $s+2a\le4/3$ 与 $s+2w\le1$ 相加只能取等。再用 (2) 中的六次矩，得到

```math
 \begin{aligned}
 s&=1-2w,\qquad a=w+1/6,\qquad 1/6\le w\le1/3,\\[2pt]
 (1+w)/3&\le k\le1/2,\qquad 2/3\le x\le5/6-w/3\le7/9 .
 \end{aligned}
 \qquad (4)
```

还可对 $V^2$ 用 (3)。把诱导的单位条件放进系数，长度指数 $2k$，模平方指数 $2w$。若 $k < 1/2$，则 $s+2w=1>2k$，故 $s+4w=2-s\le B(2k,0)$，即

```math
 s\ge\min(2/3,3/2-2k)>1/2.
```

例如 $k\le5/12$ 时必有 $s=2/3$。当 $k=1/2$，对角项允许取等，不能沿用这个推论。

## 导子有适当约数时

由 (4)， $x\le7/9$。若 $b\in[\rho,1/9-\rho]$，则 $B(x,b)$ 的三项都严格小于 $4/3$。再次对 $A$ 用 (3)，第一支仍被排除，第二支与 $s+2a=4/3$ 矛盾。

说明如何取得固定余量。若任意窄的固定邻域 $|\log_n f-6/7|\le\delta$ 内都无法给归一化乘积平方和取得固定幂次节省，即使把允许频率上限缩到 $3n^{2\eta}$、 $\eta$ 任意小，也可依次令邻域、所求节省和 $\eta$ 趋零，选出趋于无穷的反例序列。倍比层数为对数级，故能选出上述大值层。各指数有界，取收敛子列即产生矛盾。固定所获邻域和余量后，可继续缩小 $\eta$。按第 228 轮合并各层与频率，处理大公因子尾和平滑误差。邻域下方用第 235 轮，即得 (1)。

对没有这种约数的导子，还须利用标记的结构。下一步将标记分解后，对任一因子以外的乘积用 (3)，检验 (4) 还能留下哪些分组。

## 核验范围

[CriticalLayers.lean](../lean/CriticalLayers.lean) 核验层指数、长盒排除、取等条件、平方与约数预算，以及整数指标放大的下限。解析估计和完整命题未形式化。

按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/CriticalLayers.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。
