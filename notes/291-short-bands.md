# 短等差段内逐除数选两个区间

**第 291 轮，2026-12-16。** [上轮](290-split-shift.md)用最大素因子划出一块。现在将两个完整短除数一起放入内和，改用[第 218 轮](218-sparse-pairs.md)的稀疏频率对。在短等差段上，最大素因子的限制可以全部去掉。这里补算跨过平方根时稀疏频率数较少的情形。以下为纸面推导。

## 结论

用[第 289 轮](289-shift-bands.md)的 $N,L,U,F_n(m),\gamma_n(q)$，标记仍为 $N^{7/16}< q\le (2N)^s$ 的素数。定义

```math
D_j(n,I,J)=\sum_{\substack{1\le m < n\\m\in I}}F_n(m)
 \sum_{q\in J}\gamma_n(q)
 \left(\mathbf1_{qj\mid n-m}-q^{-1}\mathbf1_{j\mid n-m}\right).
```

设

```math
1/2\le s < 93/169,\quad e_s=2s-1,\qquad
r_s=\min\left(\frac{73-128s}{25},\frac{145-256s}{41}\right).
```

任给正整数公差、项数至多 $N^{r_s}$ 的等差段 $\mathcal A\subset[N,2N]$。对任意固定 $A,\epsilon>0$，

```math
\boxed{\#\left\{n\in\mathcal A:
 \sum_{j\le U}\sup_{I,J}|D_j(n,I,J)|>NL^{-A}\right\}
 \ll N^{e_s+\epsilon}.}
\qquad (1)
```

两个区间可以随 $n,j$ 分别选定。举例而言， $s=0.510$ 时，任意至多 $N^{0.3088}$ 项的段内至多有 $O(N^{0.020+\epsilon})$ 个例外。 $s=1/2$ 时两个指数为 $0.36$ 和 $\epsilon$。取[第 288 轮](288-band-circle.md)的两种真实右权和相应的分离左权，该轮式 (1) 也有这里的逐段例外数。这里没有给真实计数逐除数取绝对值。

## 允许的区间

先逐目标、逐除数选定两个区间和一个相位。在长度 $4N$ 的循环群上展开两个区间，取最短频率代表 $i,l$。各项有共同包络 $O((1+|i|)^{-1}(1+|l|)^{-1})$。提出包络后，左右只各多一个固定相位 $e(im/(4N)),e(lq/(4N))$，区间的系数全归入 $c_n(j)$。按第 289 轮在同一例外集合计这些频率。因此该轮的全段结论也允许这里的双区间选择。

对真实权先如第 288 轮消去完整平均。预给的行区间与标记区间按第 289 轮分离，仍在同一例外集合计。下文只需处理两份中心化的右列， $c_n(j)$ 任意有界，标记权固定。

## 移位与内组

取例外集的一行，写其余 $R=N^\omega$ 个目标与本行的差为 $Ml$， $M$ 是公差。只需考虑 $\omega\ge e_s+\sigma$， $\sigma>0$ 固定。记实际段长为 $N^r$，则 $\omega\le r\le r_s$， $m_0=\log_N M$ 满足 $0\le m_0\le1-r+O(1/L)$。

第 289 轮先消去同余密度与含平均的交叉项。对双实际模数的计数减密度，沿用第 218 轮，先删去模数与 $M$ 的大公因子，再固定两模的小公因子 $g\mid Ml$。平滑端部、删项、泊松截尾均按该轮允许 $N^{O(\eta)+o(1)}$ 的损失，记作 $\ll_\circ$， $\eta$ 稍后取小。两标记大于 $N^{7/16}$，故所留 $g\le N^\eta$ 只来自短除数。约化后的两枚标记外置，尺度为 $P,W$，两个完整约化短除数内置，尺度为 $A_0,B_0$。内组可带 $l$ 及两短除数的有界联合系数，外组系数仍固定。记

```math
U_0=A_0 B_0,\quad H=\frac{P W U_0}{N/g},\quad
K=HR,\qquad T=HN^r .
```

合并移位和泊松频率为 $t=(l/g_2)k$，其中 $g_2=g/(g,M)$，共同因子为 $M/(g,M)$。只有 $\ll_\circ K$ 个不同非零整数，绝对值 $\ll_\circ T$，约数级重数。若截频后为空直接略去。尺度小于一但有频率时，补到一只付允许的小损失。第 218 轮的计数式 (2) 可用实际频率集合的大小，再放大到常数和小损失倍的 $K$，因为其右端随基数上界单调。

设 $x,y,u$ 分别为 $PA_0,WB_0,U_0$ 的指数， $h=x+y-1$。仍有

```math
x,y\le s+1/16,\qquad u\le1/8,\qquad h-u\le e_s ,
```

略去小损失。完全碰撞与第二零频的相对指数仍至多 $h-u-\omega\le-\sigma$ 和 $2h-y+1/16 < -0.099$。但这里允许 $h-u < 0$，故不能直接假设 $K\ge U_0$。

## 当频率集合比两个短除数的乘积更短

沿用第 218 轮第二次完成的符号，内公因子为 $c,d$， $D=U_0/(cd)$，水平与 $U_0 D$ 同阶。令 $w=V/(TD)$， $V$ 是非零差的实际段长尺度， $k_0=K/U_0,\ t_0=T/U_0$。稀疏频率对的平方和带有 $1+K/D$ 和短差因子 $\min(1,wt_0/k_0)$，谱大筛末因子的平方为 $1+wt_0$ 的量级或更小，均允许小损失。对任意 $k_0>0$，

```math
\begin{aligned}
\min(1,wt_0/k_0)(1+wt_0)&\le wt_0(1+1/k_0),\\ (1+cd k_0)t_0(1+1/k_0)&\le 4cd k_0 t_0\max(1,1/k_0)^2 .
\end{aligned}
```

首行对常数项用第二个上界，对 $wt_0$ 用一。开平方后的 $w^{1/2}$ 足以吸收小差代价 $w^{-7/64}$。因此相对于该轮 $\sqrt{cd}\sqrt{KT}/U_0$ 只多付一个 $\max(1,U_0/K)$，公因子合计仍由 $(cd)^{-3/2}$ 控制。其余谱参数、平滑变换和外组归一化未变，非零频相对预算上界为

```math
\frac{K U_0}{\sqrt{PW}R^2}\frac{\sqrt{KT}}{U_0}\max(1,U_0/K)
\left(1+\left(\frac{WB_0}{PA_0}\right)^2\right)^{1/4}
M^{7/128}\left(1+\frac{\sqrt M}{U_0^2}\right)^{1/4}
\left(\frac N{MN^r}\right)^{7/64}
```

乘可任意小的幂次。用 $h-u+(u-h-\omega)_+=\max(h-u,-\omega)$，其指数为

```math
\frac{\max(x,y)+y}{2}+\frac32u-1+\max(h-u,-\omega)+\frac{r-\omega}{2}
+\frac{7m_0}{128}+\frac{(m_0/2-2u)_+}4+\frac{7(1-m_0-r)}{64}.
```

新增的最大值仍至多 $e_s$，因为 $s\ge1/2$。代入 $\omega\ge e_s+\sigma$，对正部的两支分别在 $m_0=0,1-r$ 取上界，得到

```math
\max\left(2s-\frac{73}{64}+\frac{25r}{64},
          2s-\frac{145}{128}+\frac{41r}{128}\right)-\sigma/2
\le-\sigma/2 .
```

先选小损失，再用第 289 轮的行和论证，取 $0 < \sigma < \epsilon$，即证 (1)。这个结果适用于每个段，不能将每段的例外数直接当作整个倍比段的界。

## 核验范围

[ShortBands.lean](../lean/ShortBands.lean) 的 `B33.short_product`、`B33.short_factor`、`B33.short_saturation`、`B33.short_estimate`、`B33.short_intervals` 核验小频率集的两个不等式、指数恒等式、谱预算和两个端点。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ShortBands.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。未形式化解析估计。下一步回到平方根以下的逐移位相关，检验同时放宽两侧系数的代价。完整逐偶数下界未证。
