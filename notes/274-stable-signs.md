# 真实移位方程中四种符号的匹配下界

**第 274 轮，2026-12-16。** [第 271 轮](271-band-obstruction.md)的下界没有要求标记和商满足移位方程。这次在真正的 $pa+qv=n$ 上计数，并允许标记窗口缩到相对长度为负对数幂。

## 三种商权

记 $L=\log(2N)$， $U_n=\lfloor n^{1/16}\rfloor$，用[上轮](273-marker-area.md)的 $\eta$。取

```math
f_{\pm,n}(a)=\max(\pm C_{U_n}(a),0),\quad
f_{0,n}(a)=\mathbf1_{P^-(a)>U_n},\qquad
e_+=e_-=\eta,\quad e_0=1 .
```

固定 $\epsilon,A,K>0$。取任意两个区间 $I,J$，都在 $[N^{7/16+\epsilon},N^{2/3-\epsilon}]$ 内，对数长度 $w(I)=\int_I dt/t$ 和 $w(J)$ 均至少 $L^{-K}$。在 $[N,2N]$ 内，除去至多 $O_{\epsilon,A,K}(NL^{-A})$ 个整数，所有其余偶数同时对所有这些区间和 $i,j\in\lbrace +,-,0\rbrace$ 满足

```math
\boxed{\sum_{\substack{pa+qv=n\\p\in I,\ q\in J\\ a,v>\lfloor n^{1/3}\rfloor}}
(\log p)(\log q) f_{i,n}(a) f_{j,n}(v)
=n\,w(I)w(J)L^{-e_i-e_j+o(1)} .}
\qquad (1)
```

两枚标记都是素数。上界是上轮的双商分解。每当一侧本身就是粗数，短权只取一，其他步骤不变。这里没有用带符号的换权，所以即使两枚标记都超过 $n^{0.507}$，这个上界仍成立。

下界的关键是让商权不再随 $n$ 变化，再使用[第 34 轮](034-box-energy.md)的主弧与弧外估计。下文重新核对所需的区间和模数。

## 在整个倍比段内保持同一符号

记 $U=U_N,\ U'=U_{2N}$。只在 $N^{1/3+\epsilon/2}\le a\le N^{9/16}$ 上构造三种固定权 $0\le u_i(a)\le f_{i,n}(a)$，其余处取零。要求所有素因子都大于 $\exp((\log L)^4)$，且 $u_i(a)\le\tau(a)$。对上述范围内任意 $H$ 与 $H'<2.1H$，若 $\log(H'/H)\ge L^{-K-2}$，证明

```math
\sum_{H < a\le H'}\frac{u_i(a)}a
\ge \log(H'/H)L^{-e_i-o(1)}.
\qquad (2)
```

对 $i=0$ 取素数指示即可，由[第 9 轮式 (7)](009-balanced-cutoff.md)直接求和。其余两种取[第 182 轮](182-isolated-cut.md)的平方自由 $s$ 和素数 $N^{0.057525}< W\le U$。写 $a=sWP$，末端 $P$ 为大于 $U'$ 的素数。各部分由大小唯一确定。由于 $1 < s < U$，

```math
C_{U_n}(a)=-C_{U_n/W}(s).
```

定义 $J_W(s)$ 为满足 $U/W < d\le U'/W$ 的 $s$ 的约数个数。取

```math
u_\pm(sWP)=\max\big(\max(\mp C_{U/W}(s),0)-J_W(s),0\big).
```

任何截点变化至多跨过 $J_W(s)$ 个跳点，故这确实是全段通用的下界。

核对扣掉的量。记 $k$ 为该轮 $s$ 中的素因子数，计量单位取 $D_s=2^k/\log U$。对每个与其他约数的对数距离都大于二的 $d>1$，在 $\log d$ 两侧各取长 $0.8$ 的开区间，让 $\log(U/W)$ 落入其中。两段的值相差一的绝对值，各段的素数倒数和为 $(0.8+o(1))/\log U$，因为 $\log s=o(\log U)$。不同 $d$ 所用的区间互不相交，且这样的 $d$ 至少有 $2^{k-1}-1$ 个。故扣除前两个符号的倒数质量之和至少 $0.37D_s$。按第 182 轮末节的有限差分，两者之差的绝对值是 $o(D_s)$，至多 $0.01D_s$。

另一方面，按 $d$ 合计，由素数倒数和估计，

```math
\sum_W\frac{J_W(s)}W\le
\sum_{d\mid s}\sum_{U/d < W\le U'/d}\frac1W
\le\big((\log2)/16+o(1)\big)D_s\le0.05D_s .
```

因此每个符号扣除后仍有至少 $0.13D_s$。给定 $s,W$，末端素数 $P$ 的区间为 $(H/(sW),H'/(sW)]$，下端超过 $N^{1/4}$。第 9 轮式 (7) 可取任意固定次对数精度，故这些素数的倒数和 $\gg\log(H'/H)/L$。最后用第 182 轮式 (2) 和该轮的斯特林计算， $\sum_s D_s/s\ge L^{1-\eta-o(1)}$，得到 (2)。

## 同一个小模系数

先处理 $I=(P,P']$， $P'\le2P$，对数长度至少 $L^{-K-2}$，另一边同样。把左商限制到 $[0.2N/P,1.2N/P]$，右商用对应区间。充分大时都落在 (2) 的构造范围内且超过原商下限。记

```math
S_i(\alpha)=\sum_a u_i(a)\sum_{p\in I}(\log p)e(ap\alpha),\qquad
F_i(x)=\sum_a\frac{u_i(a)}a\mathbf1_{aI}(x).
```

右侧用 $S_j,F_j$，下文的两个函数各对应自己的区间。对 $0.45n\le x\le0.55n$，有 $x/P'\ge0.225N/P$， $x/P\le1.1N/P$，且 $n-x$ 同样在中心段。由 (2) 得到

```math
\int_{\mathbb R}F_i(x)F_j(n-x)\,dx
\gg N w(I) w(J) L^{-e_i-e_j-o(1)} .
\qquad (3)
```

端点的取舍不改变积分。令 $R=L^D$，其中 $D$ 充分大。在分母 $r\le R$ 的既约中心 $c/r$ 附近， $|\gamma|\le R/N$。所有保留的商与 $r$ 互素。按[第 13 轮](013-both-signs.md)的小模素数估计及分部求和，对任意固定 $G$ 有

```math
S_i(c/r+\gamma)=\frac{\mu(r)}{\varphi(r)}
\int_{\mathbb R}F_i(x)e(x\gamma)\,dx+O_{D,G}(NL^{-G}).
```

事实上每个商的主系数都是同一个单位平均，变量代换为 $x=ap$。分部求和至多花 $O(1+R)$，商的倒数权至多 $L^{O(1)}$。与右式相乘提取第 $n$ 个系数，主项是 (3) 的积分乘

```math
\sum_{r\le R}\frac{\mu(r)^2 c_r(n)}{\varphi(r)^2}.
```

延长傅里叶积分时两端都可用 $O(L^{O(1)}/|\gamma|)$，乘上级数的绝对和 $O(\sum_{r\le R}1/\varphi(r))$，总损失 $O(N L^{O(1)}(1+\log R)^2/R)$，其中 $L$ 的固定幂与 $D$ 无关。近似误差由总弧长 $O(R^3/N)$ 和最后选择的 $G$ 控制。

截断级数本身就至少为 $1/4$。写平方自由 $r=dh$，其中 $d\mid n,\ (h,n)=1$，则 $d$ 的系数是 $1/\varphi(d)$。对每个 $d$，内和的 $h=1$ 给一。其余项因 $n$ 偶而只用奇素数，绝对值之和至多

```math
\prod_{\ell>2,\ \ell\ {\rm prime}}\left(1+\frac1{(\ell-1)^2}\right)-1
\le\exp\left(\sum_{j\ge1}(2j)^{-2}\right)-1
\le e^{1/2}-1 < 3/4 .
```

所以仅 $d=1$ 已足够，其余组都为正。这一步对每个偶数成立。

## 共同例外集

弧外按第 34 轮式 (5) 先对商作柯西。商的尺度为 $X=N/P$，素数尺度为 $P$。第二个平方展开后商的求和区间固定，故有

```math
\sup_{\rm minor}|S_i|^2\ll N^2 L^{O(1)}
\left(X^{-1}+P^{-1}+R^{-1}\right),\qquad
\int_0^1 |S_j|^2\ll N L^{O(1)}.
```

第一式取 Dirichlet 逼近 $R < r\le N/R$，两种长度都超过 $N^{1/3}$，系数平方和用约数矩。第二式直接用正交性。由贝塞尔不等式，弧外系数的平方和至多 $N^3L^{O(1)}/R$。取门槛 $NL^{-2K-8}$，则例外数至多 $N L^{4K+16+O(1)}/R$，其余点由 (3) 得到下界。

最后在对数坐标上取步长 $L^{-K-1}$ 的固定网格，只用完整落入目标范围的小格。两侧格子数均为 $O(L^{K+2})$，对全部格子对与九种选择合计例外数，先取足够大的 $D$，再取 $G$。每个允许区间都含有总对数长至少为其一半的完整格子，按非负性相加即可。至此得到 (1)。

## 结论的边界

在固定内部指数矩形中，每种原符号的总质量对几乎所有偶数都为 $nL^{2-2\eta+o(1)}$。令一侧为粗数、另侧仅取平方根带 $|\log(q/\sqrt n)|\le L^\delta$，固定 $0 < \delta < 1$。若左标记走过一个固定正宽度的内部指数区间，则右商的两个符号各为 $nL^{\delta-\eta+o(1)}$。所以第 272 轮在粗数替换后只对右商取绝对值，不能把整带上限再推进一个固定量。临界点的低阶因子未定。

这没有给带符号差的下界，也未排除指定偶数是例外。下一步保留右商符号，检验真实的左商正负选择能否在逐偶数的短变量估计中分开。

## 严格核验范围

[StableSigns.lean](../lean/StableSigns.lean) 中 `B33.stable_sign_weight`、`B33.stable_jump`、`B33.stable_margin`、`B33.stable_series_piece`、`B33.central_support` 核验移动跳点、两侧质量、扣除后的余量、单组级数下界和中心段。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/StableSigns.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计和原命题尚未形式化。
