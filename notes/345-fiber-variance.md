# 比值交集的方差与两端同时减去平均值

**第 345 轮，2026-12-16。** [上轮](344-ratio-fibers.md)允许对固定的频率和剩余类删去任意 $B^{32.3}$ 个乘法特征。本轮把数量提高到

```math
K\le B^{38.3}|d|/D. \qquad (1)
```

右侧始终至少为 $B^{33.1}$。若所选特征在下述阶为 $j$ 的子群上限制得足够均匀，则可取 $K\le B^{40.8}\sqrt{|d|/D}$。所选集合仍可依赖 $d,e$，在不同的比值 $s$ 上共用。下面是纸面估计。

## 比值交集有一批大的偏差

用上轮的 $M=jN,\ G,\ g,\ A,\ X_s,\ E_s$。令
$L=\lbrace 1+Nr:r\bmod j\rbrace$。因 $j\mid N$，它是 $G$ 的子群，同构于模 $j$ 加法群。对任意 $\Omega\subset\widehat G$ 写 $W(s)=|\sum_{\chi\in\Omega}\chi(s)|^2$， $K=|\Omega|$。设

```math
E'_s=E_s-|A|^2/g,\qquad
V=\sum_s |E'_s|^2.
```

先看为什么 $V\ll H^2B^{o(1)}$ 不成立。在 $s=1+Nr$ 处，所有 $u\equiv e\bmod j$ 满足 $su\equiv u+Nre\bmod M$。当 $re$ 模 $j$ 的居中代表绝对值不超过 $Q/(2N)$ 时，两个区间重叠至少 $Q/2$。在重叠中只要求 $u$ 为该类的单位，因为 $su$ 自动为单位。对 $M$ 中与 $j$ 互素的素因子容斥，计数至少为 $H\varphi(M)/(2M)-O(\tau(M))$。而 $|A|^2/g\ll H^2/g$ 比 $H$ 小固定幂。这样的 $s$ 有 $\gg Q/N$ 个，故

```math
V\gg B^{-o(1)}H^2Q/N .
```

这里 $Q/N$ 的中心指数为 $5$，当 $|d|$ 变小时还会增大。下面证明

```math
V\ll B^{o(1)}H^2Q/N,\qquad
\sum_s W(s)|E'_s|^2\ll B^{o(1)}K^2H^2
\quad\text{若 }\sum_{\ell\in L}W(\ell)\ll B^{o(1)}K^2 .
\qquad (2)
```

后一条件等价于限制到 $L$ 的各个特征的出现次数 $m_\nu$ 满足 $j\sum_\nu m_\nu^2\ll B^{o(1)}K^2$。对任何陪集 $tL$，正交性与三角不等式也给 $\sum_{\ell\in L}W(t\ell)\le j\sum_\nu m_\nu^2$。

## 仿射格及非对角短向量

先以一个不依赖 $s$ 的几何主项代替平均值。 $E_s$ 数 $Q < u,p\le 2Q$ 中满足 $p\equiv su\bmod M$ 且在这个单位类的整数对。只需对 $(u,M)=1$ 容斥，因为 $s$ 是单位。取 $l\mid M$， $(l,j)=1$，限定 $l\mid u$ 后也有 $l\mid p$。写

```math
u=l(c+jx),\qquad p=l(c+jy),\qquad
c\equiv e/l\bmod j,\quad m=N/l .
```

令 $s=1+jr$，则 $y-sx\equiv rc\bmod m$，两坐标区间实长均为 $H/l$。格 $\Lambda_s$ 由 $y\equiv sx\bmod m$ 定义，行列式为 $m$。记最短非零向量的欧氏长度为 $\lambda_s$，此处省略 $l$ 下标。上述陪集中的点数为

```math
\frac{(H/l)^2}{m}
 +O\left(1+\frac H{l\lambda_s}\right).
```

沿最短向量分直线。最短向量在格中本原，相邻直线距离为 $m/\lambda_s$。每条线上点数为弦长除以 $\lambda_s$ 加 $O(1)$，穿过方框的直线数为 $O(1+H\lambda_s/(lm))$。弦长作为垂直坐标的函数，总变差为 $O(H/l)$，故用弦长求和近似面积再除以行列式的误差为 $O(H/(l\lambda_s))$。由抽屉原理 $\lambda_s\ll\sqrt m$，足以吸收直线数。

把主项按容斥合计，记为 $C$。它与 $s$ 无关。先估计 $E_s-C$。只须逐个 $l$ 作平方和估计，因子数只花 $B^{o(1)}$。

对 $R\ge j/2$ 有

```math
\#\{s\in G:\lambda_s\le R\}\ll B^{o(1)}lR^2 .
```

当 $R\ge m$ 直接计数即可。否则短向量 $(x,y)$ 必有 $x\ne0$，且 $y-x\equiv jrx\bmod m$。注意 $j\mid m$。令 $b=(x,m/j)$，每个 $x$ 只有 $O(1+R/(jb))$ 个可能的 $y$，每个给至多 $jlb$ 个 $r\bmod N$。用 $\sum_{1\le x\le R}(x,m/j)\le R\tau(m/j)$，得 $O(lR^2+jlR\tau(m/j))$，如所需。分倍比段后，对 $\lambda_s\ge j/2$ 的平方误差总和至多

```math
B^{o(1)}(N+H^2/l)\ll B^{o(1)}H^2 .
```

带权时直接乘 $K^2$ 即可。

## 对角短向量必须检验陪集

最短向量的两坐标之差被 $j$ 整除。余下 $\lambda_s < j/2$ 时两坐标相同。令

```math
b=m/(m,s-1),\qquad U=H/l,\qquad
s=1+(m/b)h,\quad h\bmod jlb,\quad (h,b)=1 .
```

则最短向量可取 $(b,b)$，有 $b < j$，且 $j\mid m/b$。这里 $U\gg j$，因为 $l\mid w|d|$。点数误差至多为 $O(U/b)$。固定 $b$ 时这些 $s$ 落在至多 $lb$ 个 $L$ 的陪集中，因为 $h$ 增加 $lb$ 对应 $s$ 增加 $N$。故在 (2) 的权条件下，平方误差至多为 $B^{o(1)}lb K^2(U/b)^2$。合计 $b\mid m$ 足够。

不带权时令 $\theta=Ub/m=Hb/N$。若 $\theta\ge1$，直接取全部 $jlb$ 个选择，平方误差至多为常数倍的

```math
jlb(U/b)^2\le (H^2/l)jH/N .
```

若 $\theta < 1$，陪集中有点的必要条件是

```math
\lVert hc/j\rVert_{\mathbb R/\mathbb Z}\le\theta ,
```

因为 $y-x\equiv (m/b)hc/j\bmod (m/b)$，且 $|y-x|\le U$。由 $(c,j)=1$，这样的 $h$ 至多为 $O(lb(1+j\theta))$ 个。对其余选择，误差恰为主项 $U^2/m=(U/b)\theta$ 的绝对值。两组合计至多为常数倍的

```math
lb(1+j\theta)(U/b)^2+jlb(U/b)^2\theta^2
\ll (H^2/l)(1/b+jH/N).
```

这证明了以 $C$ 为中心的两条界。换回平均值时，不带权的方差只会变小。带权时要单独检查常数差。容斥主项为

```math
C=\frac{H^2}N\prod_{\substack{p\mid M\\p\nmid j}}(1-1/p)
=\frac{H^2 g}{N^2},\qquad |A|=Hg/N+O(\tau(M)).
```

故 $g(C-|A|^2/g)^2\ll B^{o(1)}(1+H^2/N)$，乘 $K^2$ 仍够。式 (2) 得证。

## 同时减去两个平均值

写 $\mu=|A|/g$， $a(x)=1_A(x)-\mu$。上轮行 Gram 矩阵的权为

```math
1_A(x)1_A(sx)=a(x)a(sx)+\mu 1_A(x)+\mu 1_A(sx)-\mu^2 .
```

完整特征矩阵的算子范数为 $\sqrt g$。因此后三项对最大特征值的贡献至多为 $2\mu g$。第一项形成的矩阵记为 $T_s$，直接展开 Frobenius 范数得到

```math
\sum_s\|T_s\|_F^2
=\sum_{x,y} a(x)a(y)W(y/x)\sum_s a(sx)a(sy)
=\sum_t W(t)|E'_t|^2.
```

这里 $t=y/x$ 且 $\sum_x a(x)a(tx)=E'_t$。这一步保留了每对特征的共同常数项在矩阵中的位置。

按上轮的投影公式，对 $f$ 及 $h$ 均有

```math
\frac1{H^2}\sum_{\chi\in\Omega}\sum_s|f_\chi(s)|^2
\ll\frac{B^{o(1)}}{gH^2}
 \sum_s E_s(2\mu g+\|T_s\|_F)
\ll B^{o(1)}\left(\frac HN+
\frac{KH}{N^{3/2}}\,P\right).
```

这里一般可取 $P=\sqrt{Q/N}$，若满足 (2) 的权条件可取 $P=1$。确实 $\sum_s E_s=|A|^2$，且由 (2) 有 $\sum_s E_s^2\ll B^{o(1)}H^4/N$，再用柯西即可。

一段 $|d|\asymp DB^z$ 还要乘 $B^z$。第一项的中心指数为 $-6$。第二项对任意集合用 (1)，对满足权条件的集合用 $K\le B^{40.8+z/2}$，两种情况下中心指数均为 $-5.2$。故两种投影的内积代价合计分别为 $O(B^{-5.18})$，归一化如上轮。仍须证明上轮末尾的剩余内积界，可以任选符合条件的一组特征删除。

交集的大偏差只否定了未经加权的较小方差上界。下一步直接按比值不变的平移把特征分组，检查删去整组限制相同的特征会花多少，以及还能否对每个比值分别选择。

[FiberVariance.lean](../lean/FiberVariance.lean) 的 `B33.fv_coset`、`B33.fv_variance`、`B33.fv_center`、`B33.fv_shift`、`B33.fv_cost` 核验陪集整式、改用均值、减去平均值的恒等式、等二阶矩的相关上界及指数预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/FiberVariance.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。格点、群上投影与解析归约未形式化，完整命题未证。
