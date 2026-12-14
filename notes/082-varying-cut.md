# 同一加法分拆的负权可以任意大

**第 82 轮，2026-12-15。** 把同一有序分拆 $m+m'=n$ 的全部表示相加，再改变自由因子的下端。即使两侧可独立选截点，仍有一族分拆，其总权除以两个标记的对数之积后恒为 $-k$，其中 $k$ 可以是任意给定的正整数。原素数标记的整数配对也有这样的例子。两族例子不同，都只涉及一个分拆，不能据此判断全部分拆的下界。

## 可以移动哪些截点

在[第 80 轮](080-free-lengths.md)式 (1) 中取整个三角区域 $n^{0.507} < q < p\le n^{0.51}$。每侧独立选定

```math
3/64\le\beta\le0.06025,\qquad 0.23436\le t\le0.2478 .
```

用 $x>n^\beta,\ u,v>n^t$ 替换原下端，仍有该式的误差。具体地，取 $\tau=1/16-\beta$。第 80 轮的短莫比乌斯截点取 $n^\tau$，有 $0.00225\le\tau\le1/64$，故 $2\tau\le1/32$。在 $d>n^{0.061}$ 中要消去的部分仍有因子指数 $r\in(\tau,1/32]$。若 $r\ge0.03$ 就用它，否则用互补因子，其指数在 $(0.031,\beta)$。已合并的部分 $d=sx,\ s\le n^\tau$ 满足 $x>n^{0.061-\tau}>n^{0.03}$，可按该轮式 (2) 去掉 $x\le n^\beta$ 并补回 $sx\le n^{0.061}$ 中的相应项。另一侧交换时第一次换过的除数也超过 $n^{0.03}$。完整密度中的双曲线分界只会增大。标记截点从 $0.23436$ 增大至 $t$ 时，删项的最小长因子指数至多 $0.2478$，故同样适用该轮的估计。

若另加[第 81 轮](081-marker-slice.md)的 $S>0.820305$，本文只讨论计数本身的符号。较小的 $\beta$ 可能改变此时的密度，不能照搬第 81 轮式 (2)。

## 构造两族偶数

固定 $k\ge1$，取充分大的常数 $P$，在 $(P,1.1P)$ 内选 $k$ 个不同素数构成集合 $\mathcal P$。令

```math
D=2\prod_{\ell\in\mathcal P}\ell .
```

令实数 $Y$ 趋于无穷。按素数定理，能选取四个不同素数满足

```math
e\sim\frac{2Y^{1/16}}{3P},\quad
H\sim\frac{3P}{8D}Y^{0.4295},\quad
f\sim\frac34Y^{1/16},\quad
G\sim\frac13 Y^{0.4295}.
```

要求标记 $p\sim2Y^{0.508},\ q\sim Y^{0.508}$。第一族用两个素数，第二族用 $p=r_1r_2,\ q=r_3r_4$，四个 $r_i$ 为不同素数，前两个各渐近于 $\sqrt2Y^{0.254}$，后两个各渐近于 $Y^{0.254}$。每次构造中上述大素数均取互异。写

```math
A=DeH,\quad B=2fG,\quad m=pA,\quad m'=qB,\quad n=m+m'.
```

两项均为偶数，且 $m,m'\sim Y/2$，所以 $n\sim Y$。令 $U=\lfloor n^{1/16}\rfloor$。则 $U/e\to1.5P,\ U/f\to4/3$。充分大时 $D$ 的不超过 $U/e$ 的除数恰为 $1,2$ 及 $\mathcal P$ 中的各素数，因为含两个不同素因子的除数至少为 $2P$。因此

```math
C_{U/e}(D)=-k,\qquad C_{U/f}(2)=1,\qquad
C_Z(h)=\sum_{\substack{a\mid h\\a\le Z}}\mu(a).
\qquad (1)
```

## 原来的素数配对

第一族中 $H,G$ 的指数趋于 $0.4295 < 7/16$，所以在[第 6 轮](006-large-denominators.md)的整数配对内只有 $p,q$ 这两个素数标记。两商指数趋于 $0.492$，符合题面。 $D,2$ 的所有除数都在 $U$ 以内， $H,G>U$，故

```math
C_U(A)=C_U(D)-C_{U/e}(D)=k,\qquad
C_U(B)=C_U(2)-C_{U/f}(2)=-1 .
```

这个有序分拆的总权为 $-k(\log p)(\log q)$。

## 换权后合计全部表示

第二族改看四自由整数计数。先固定标记 $p,q$。合计商的表示得到

```math
F_\beta(A)=\sum_{\substack{sxz=A\\ sx\le U,\ x>n^\beta}}\mu_2(s)
=\sum_{\substack{a\mid D\\a\le U/e}}\ \sum_{s\mid a}\mu_2(s)=-k .
```

确实， $sx$ 必须含 $e$，不能含 $H$。且 $e$ 只能在 $x$ 中，因为 $D < n^\beta$。反过来每个 $s\mid a$ 都有 $x=ea/s\ge e>n^\beta$。最后用 $\mu_2\star\mathbf1=\mu$ 及 (1)。同理 $F_{\beta'}(B)=1$。这些不等式在上述整个截点区间上一致。

还要检查所有其他标记。左侧一个除数的极限指数来自

```math
\{0,0.254,0.508\}+\{0,0.0625\}+\{0,0.4295\}.
```

落在 $[0.507,0.51]$ 的唯一选择是 $0.508+0+0$，故标记只能是 $hp,\ h\mid D$，右侧同理只能是 $h'q,\ h'\mid2$。在 $cuv=hp$ 中， $u,v>n^t$ 迫使两者各取一个大素数。其余小因子任意分配，合计为

```math
\sum_{\substack{cuv=hp\\u,v>n^t}}\mu_2(c)
=2(\mu_2\star\mathbf1\star\mathbf1)(h)
=2\mathbf1_{h=1}.
```

右侧同样。某些标记因次序被排除时，该整组本来就不贡献。若再裁剪，所有合格表示的 $d,j$ 分别含 $e,f$，长因子各含一个 $r_i$，所以一致有 $S\to0.508+0.0625+0.254+0.002=0.8265$，裁剪没有拆散任何组。两侧合计的系数 $2\cdot2$ 抵消外面的 $1/4$，结果仍为

```math
-k(\log p)(\log q).
```

因此，在这些截点上取总系数为一的有限线性组合或概率平均，都会保留同一个负值。总系数为零的有限差在这里为零。两族结论均未给出负分拆的总数量，尤其不能推出线性规模的负偏差。下一步要处理跨分拆的抵消及联合限制带来的密度项。

## 核验范围

[VaryingCut.lean](../lean/VaryingCut.lean) 中 `B33.varying_cut`、`B33.varying_switch` 检查换权参数，`B33.varying_mu`、`B33.varying_small_primes` 检查两次卷积和指定素数集合的符号，`B33.varying_separation`、`B33.varying_margin` 检查极限指数的分离与余量，`B33.varying_average` 检查有限平均。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/VaryingCut.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。两族整数的构造、表示的完备性与解析估计仍是纸面推导。
