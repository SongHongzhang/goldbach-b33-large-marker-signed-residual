# 连续频率窗以外仍须保留符号

**第 446 轮，2026-12-17。** [上轮](445-continuous-arcs.md)已经扣去分母不超过 $B^{53}$ 的连续频带。更大的分母在乘小模数核后会有重叠。用四次矩代替峰值上界，可以在真实网格上保留幂次下界。本轮只否定一种统一上界。

## 固定一组共同尺度

取 $B=N^{1/176}$，在 $N\le n\le 2N$ 的偶数上使用同一组 $T=B^{112},Q=B^{85},J=B^{11}/2$ 和上轮同一 $M$。三条边取[第 444 轮](444-beyond-band.md)的未筛选非负权。令 $v$ 的变换为 $(1-M)C$，并记

```math
 P_e(\alpha)=\sum_t v(t)K_j^*(nt/e^3)\mathrm e(t\alpha),\qquad e=q\bmod j .
```

对除 $o(N)$ 个外的偶数 $n$，以及其中每个 $n$ 的除 $o(J/\log B)$ 个外的素数 $J < j\le 2J$，有

```math
 \boxed{\frac1{Q^2j}\sum_q\frac1{\sqrt q}
 \sum_{h=1}^{q-1}|\mathcal K_q(n/(j^3h))P_e(h/q)|
 \gg B^{0.16}.} \qquad (1)
```

这里 $q\sim Q$ 为素数， $q,j$ 均要求不整除 $n$。固定尺度使 $v$ 不依赖 $n$，在[第 303 轮](303-rational-residue.md)的长度窗口中有固定倍数的自由度。不把多数偶数的结论用作原题逐个偶数的上界。

## 用稍大的素数测试

取 $L=B^{53}$， $p\in[2L,3L]$ 为素数，令 $Y(t)=L^{-1}w_1(t/T)\sum_p R_p(t)$， $w_1$ 如第 444 轮。 $Y$ 的变换支于这些分母的既约分数旁，半宽 $6/(1000T)$。与 $M$ 的支集不交，因为 $B^{106+0.04}=o(T)$。因而

```math
 -\langle Y,v\rangle=-\langle Y,c\rangle\gg T/\log B.
```

$Y$ 一致有界， $\Vert v\Vert_2^2\ll T(\log B)^8$，两者在 $|t|>T'=TB^{0.01}$ 的尾巴可忽略。由第 444 轮的分段加法大筛，除至多 $O((\log B)^{12})$ 个 $j$ 外，对所有 $n\bmod j$ 单位与 $e$ 同时有

```math
 -\Re\int_0^1\overline{G_e}P_e\gg\sqrt T/\log B,\qquad
 G_e(\alpha)=T^{-1/2}\sum_t Y(t)K_j^*(nt/e^3)\mathrm e(t\alpha).
```

因为在该大筛中可以逐模取任意单位缩放。下文先固定这样一个 $j$ 和一个单位类 $n\bmod j$。

## 测试的四次矩

在任意 $\alpha$，将小模数核按加性频率 $k\bmod j$ 展开。每个 $k$ 至多命中一个 $p$ 及一个分子，因为固定 $k$ 时不同中心间距至少 $1/(9L^2)$。所有中心之间的间距至少为 $1/(9jL^2)$。故命中的 $k$ 至多 $O(jL^2/T)=O(B^5)$ 个。由[第 437 轮的局部变换](437-signed-window.md)，有

```math
 G_e(\alpha)=\sum_{k\ne 0} z_k(\alpha)
 \mathcal K_j(-n/(e^3 k))+O(B^{2.5}j^{-3/2}),\qquad
 |z_k|\ll \frac{\sqrt T}{L\sqrt j}\ll B^{-2.5}.
```

这里取小核的系数用正号频率，重构时取负号。修正包括 $k=0$， $z_k$ 不依赖 $e$。所以 $\Vert G_e\Vert_\infty\ll B^{2.5}$，且

```math
 \frac1j\sum_e^* |G_e(\alpha)|^4\ll 1+B^{4.5}. \qquad (2)
```

确实，立方映射重数至多三，将四次幂非负和放宽到全部单位参数 $x$。展开后，四个 $k$ 能两两配对的部分由 Weil 界给出 $O(1)$。其余每个四元组有某个 $k$ 出现奇数次。用 [Fouvry、Kowalski、Michel 推论 3.3](https://arxiv.org/pdf/1405.2293#page=18)，秩二，四个变换为 $x\mapsto x/k$，额外加性频率为零，完整平均至多 $O(j^{-1/2})$。删零点只花 $O(1/j)$。于是其余部分至多 $O(B^{20-10}/\sqrt j)$，得到 (2)。

## 网格上的大值

先用全部 $q$，暂不看 $q\mid n$。第 444 轮的网格转移给出

```math
 \sum_{q,h}|G_e(h/q)P_e(h/q)|\gg Q^2\sqrt T/(\log B)^2,\qquad
 \sum_{q,h}|G_e(h/q)|^4\ll Q^2B^{4.5}. \qquad (3)
```

两式均取 $1\le h < q$。具体地，截断后对任一族次数 $O(T')$ 的多项式 $F_e$，全部网格和减去 $\sum_q q\int F_e$ 的误差为

```math
 \ll Q\sqrt{T'}\left(\sum_e\Vert F_e\Vert_2^2\right)^{1/2}.
```

这是不同素数的非零倍数频率互不相交所致。对 $F_e=-\overline{G_e}P_e$，最后一因子至多 $O(B^{2.5}\sqrt{jT}(\log B)^4)$，由小模数二阶均值和立方重数即可。删去 $h=0$ 也可用各点的次数界 $|F_e(0)|\ll\sqrt{T'}\Vert F_e\Vert_2$。对 $F_e=|G_e|^4$，最后一因子至多 $O(B^{10}\sqrt j)$，主项用各类至多 $O(Q/j)$ 个素数和 (2)，不必删零点。

按 $|G_e(h/q)|\asymp A>B^{2.30}$ 切分大值，令这一段点数为 $s$。由 (3) 知 $s/Q^2\ll B^{4.5}/A^4$。[第 434 轮式 (1) 和末段](434-sparse-class.md)给出

```math
 \frac1{Q^2\sqrt T}\sum_{\rm 段}|G_e P_e|
 \ll B^{o(1)} A\sqrt{jT'/Q^2+s/Q^2}.
```

这里每个 $q$ 取对应的频率集合，在变换系数中吸收 $P_e$ 的相位。对集合大小按倍比分组，再用 $\sum_e\Vert v K_e\Vert_2^2\ll jT(\log B)^8$ 和各类的列估计。截断长度 $T'$ 在平方根外由两份范数抵消。由于 $A\ll B^{2.5}$ 且 $B^{2.25}/A\ll B^{-0.05}$，这些段的合计在 (3) 第一式中可以忽略。从而

```math
 \sum_{q,h}|P_e(h/q)|\gg Q^2\sqrt T\, B^{-2.30}(\log B)^{-2}.
```

## 大素数处的小值

固定 $n\bmod j$ 后，最后一式的每个权都已定。让 $n$ 在该类的偶数中均匀变化。因 $qj=o(N)$，每个模 $q$ 的类被取到的概率至多 $2/q$。按[第 436 轮的定量分布](436-window-resonance.md)，每个 $q,h$ 上，出现 $q\mid n$ 或 $|\mathcal K_q(n/(j^3h))|\le B^{-0.03}$ 的概率为 $O(B^{-0.03})$。故按权相加再用 Markov 不等式，除 $O(B^{-0.03})$ 比例外，损失不超过总权的一半。保留部分乘回二阶和的下界，归一化指数为 $2.5-2.30-0.03=0.17$，吸收对数后得到 (1)。

对各单位类合计，另加 $j\mid n$ 的情形，最后交换 $n,j$ 计数再用一次 Markov 不等式，即得所述例外量词。没有逐个 $n$ 证明 (1)，也没有对带符号原和作下界。

[ArcRemainder.lean](../lean/ArcRemainder.lean) 的 `B33.barez_peak`、`B33.barez_trunc`、`B33.barez_mark`、`B33.barez_keep`、`B33.barez_end` 核验峰值与四次矩指数、截断换算、例外和保留量、共同尺度余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ArcRemainder.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
