# 双尾中只剩两个大素因子和两个短余因子

**第 67 轮，2026-12-14。** 对[第 66 轮](066-product-spectrum.md)的双尾，在两个素数标记都略大于平方根时，可以分别从两侧移出因子。较长的一段要在前缀和它的互补因子之间选择。下面给出逐整数的纸面归约。

## 剩余的带符号和

只讨论素数标记在以下范围的部分，

```math
n^{0.5039} < q < p\le n^{0.5098}.
```

可以与行截面和列截面均为区间的任意区域相交。记 $U=\lfloor n^{1/16}\rfloor$， $L=\log(2n)$。对正整数 $d,j\le U$ 写

```math
\mathcal E(p,d;q,j)=
\sum_{\substack{h,k\ge1\\pdh+qjk=n}}1-
\mathbf1_{(d,j)\mid n}\frac{n(d,j)}{pqdj}.
```

取 $\xi=\log_n d,\ i=\log_n j$，定义

```math
B(t)=
\begin{cases}
0.0387,&t\le0.0614,\\ 0.0417,&t>0.0614.
\end{cases}
```

设 $\mathcal T$ 是以下除数对的集合，

```math
\begin{aligned}
&0.0585 < \xi,i\le 1/16,\qquad d,j\ {\rm squarefree},\\ &d=\ell a,\quad j=r b,\qquad
\ell>n^{B(i)},\quad r>n^{B(\xi)},\quad
\ell,r\ {\rm prime}.
\end{aligned}
```

两个大素因子在各自的整数中唯一， $a,b < n^{0.0238}$。若 $\xi,i>0.0614$，则 $a,b < n^{0.0208}$。沿用[第 65 轮](065-row-spectrum.md)的 $Z_{pq}$，在上述标记范围内，对任意固定 $A>0$ 有

```math
\sum_{p,q} Z_{pq} =
\sum_{p,q}(\log p)(\log q)
\sum_{(d,j)\in\mathcal T}\mu(a)\mu(b)\mathcal E(p,d;q,j)
+O_A(nL^{-A}).
\qquad (1)
```

右端必须保留比较项。余因子的莫比乌斯权仍可异号，此式没有给出所需下界。

## 先扣除共同的平均

由第 66 轮，可先把两个除数都限制到 $(n^{0.0255},U]$。去掉两个商下截点只花 $O(n^{0.5098+1/3+o(1)})$。在整个双尾中减去上面的密度，合计误差有任意次对数节省。一个直接验证是固定 $d$，写 $s=(d,j)$。对每个 $s\mid(d,n)$，密度中右除数和为

```math
\mu(s)\sum_{\substack{n^{0.0255}/s < v\le U/s\\(v,d)=1}}\mu(v)/v .
```

这里 $d$ 平方自由，条件恰好使 $j=sv$ 的权正确。对 $s\le n^\eta$ 用[第 47 轮](047-row-intervals.md)的受限莫比乌斯和， $\eta>0$ 充分小。对 $s>n^\eta$ 先合计 $s\mid d$ 的 $1/d$，再合计 $s\mid n$ 的 $1/s$，有幂次节省。

之后任何除数子集均可单独换向。[第 60 轮](060-swap-means.md)的两个平均在这里满足

```math
\mathcal E(p,d;q,j)=
\sum_{\substack{pdh < n\\ j\mid n-pdh}}
\left(\mathbf1_{q\mid n-pdh}-1/q\right)+O(1/q)
```

以及交换 $(p,d),(q,j)$ 的同一公式。因 $p,q$ 不同且都超过 $U$，用到的公因子都是 $(d,j)$。两种误差合计至多 $n^{0.5098+1/8+o(1)}$。下面只估计已经中心化的和，故不再要求每一小段本身的莫比乌斯平均很小。

## 移出哪一个因子

先用正向消去 $i\le0.0585$，再反向消去 $\xi\le0.0585$。这两步均不用移出因子。余下切开 $\xi,i$ 在 $0.0614$ 两侧的区间。正向消去 $P^+(j)\le n^{B(\xi)}$ 的部分，再反向消去 $P^+(d)\le n^{B(i)}$ 的部分， $P^+$ 表示最大素因子。反向时已对 $j$ 的限制可放在短变量的权中，因为两条阈值在各块上都是常数。标记区间在每个方向都按第 47 轮分离。

沿用[第 58 轮](058-split-modulus.md)的中心化、删项与第一次平方。用 $t=d$、 $m=ph$，抽取公因子后目标为 $z$，短变量尺度为 $T$。右素数模尺度为 $Q$，右除数在平方前切到同一倍比段。两份除数去除公共部分 $g$ 后记为 $u,v$，尺度同为 $J$。 $g$ 与之前从目标抽出的因子均至多 $n^\kappa$，故 $\log_n J=i+O(\kappa+1/L)$， $\log_n T=\xi+O(\kappa+1/L)$。在需要移出因子的两步中， $u$ 平方自由， $\log_n u>0.05849$， $P^+(u)\le n^{B(\xi)}$。选 $u=b_1u'$，使 $l=\log_n b_1$ 在下列范围。

| 短变量指数 | 移出因子指数 |
| --- | --- |
| $0.0585 < \xi\le0.0614$ | $0.0193\le l\le0.0387$ |
| $0.0614 < \xi\le1/16$ | $0.0237\le l\le0.0417$ |

第一行若最大素因子超过 $n^{0.0193}$ 就取它。否则按素因子升序取乘积首次超过 $n^{0.0193}$ 的前缀，其指数至多 $0.0386$。

第二行先用完全相同的规则把初选门槛改成 $n^{0.02084}$，得到候选 $b_2$。它的指数超过 $0.02084$ 且至多 $0.0417$，因为前缀情形至多 $0.04168$。若指数至少为 $0.0237$ 就取 $b_1=b_2$，否则取 $b_1=u/b_2$。后一情形的指数在 $0.05849-0.0237$ 与 $1/16-0.02084$ 之间，满足第二行。

两种选择的恢复条件均可分离。若初选为最大素因子，则要求初选者为超过门槛的素数，且大于余部所有素因子。若为前缀，则全部素因子不超过门槛，初选者除去它的最大素因子后不超过门槛，初选者本身超过门槛，且其最大素因子小于余部最小素因子。约定余部为一时最小素因子为无穷大、最大素因子为一。互补选择时对调两份因子的角色即可。两份都要求平方自由，严格的素因子比较保证互素，所以莫比乌斯权可分。其余乘积区间及素因子比较用第 60 轮或第 58 轮的傅里叶分离。每个分支的表示唯一，第二次平方时 $x=q_1 b_1$ 在原支集上也唯一确定两因子。

## 非零差值的谱估计

在不移出因子的步骤令 $b_1=1,\ l=0$。以下写 $B_1$ 为 $b_1$ 的倍比尺度， $\rho=\log_n Q$。用 $\ll_\circ$ 允许 $n^{O(\kappa+\eta)+\epsilon}$ 损失， $\kappa,\eta,\epsilon$ 均充分小。第一轮平方里一条素数同余的模数至多 $QU^2$，长变量尺度至少 $n^{1-1/16-O(\kappa)}$。零差补回代价至多 $QUT n^{o(1)}$，同一素数模不能整除两个不同短变量的差。故第 58 轮的零频、删项及截频均适用。和该轮一样，删去与短变量差有大公因子的是 $u',v$，保留这两个限制在内和中。

按该轮记号，第二次用柯西时两个外变量 $x,w$ 的尺度是 $P=QB_1,Q$。内部两个除数尺度为 $J/B_1,J$。忽略可吸收的小因子，取

```math
\begin{aligned}
H&\asymp_\circ Q^2 J^2T/n,\qquad
R=(TJ/B_1)^2,\quad S=(TJ)^2,\\ Y&=T^2J^2/B_1,\qquad N_\ast=HYT .
\end{aligned}
```

内和的模平方合计要比 $PQY^2$ 小固定幂次。分色和放宽单位类后，差值相位为 $e_{sw}(z\Delta\overline{rx})$， $(rx,sw)=1$， $r\asymp_\circ R,\ s\asymp_\circ S$， $(rs,z)\ll_\circ1$。后者因 $u',v$ 与 $z$ 互素，且短变量中只含 $z$ 的素因子的部分已受限制。由第 58 轮的碰撞与范数估计取 $m_0=1$，完全碰撞的相对代价 $\ll_\circ H/Y$，对非零差值合并权有

```math
\sum_{\nu,r,s}|b'_{\nu,r,s}|^2\ll_\circ H^2(Y^2+HY),
\qquad \nu=|\Delta|\ll_\circ N_\ast .
```

原来的 $b_1$ 选择规则只用于保证内外权可以分离，故改变前缀法不影响这个重数估计。下面还需为短差值改进范数。

按[第 62 轮](062-close-frequencies.md)在 $x$ 上泊松。零频代价 $\ll_\circ H^2/Q$。非零频 $|m|\sim M,\ \nu\sim N$，有

```math
M\ll_\circ M_\ast=SQ/P,\qquad
M_\ast^2=RS=Y^2,\qquad
N_\ast\asymp_\circ RS\, PQ/n .
```

取[第 61 轮](061-spectral-average.md)式 (1) 中的 $X=4\pi\sqrt{MzN}/(sQ\sqrt r)$，则 $X^2\asymp_\circ MN/(M_\ast N_\ast)$。傅里叶分离中使用 $x/P,w/Q$ 两个坐标，变换仍由 $w/Q=\sqrt{(m/M)(\nu/N)}/y$ 表示，其中 $y$ 为贝塞尔自变量除以 $X$。提出 $P\sqrt r$，对 $r,s$ 用柯西并代入上式的范数。在 $H\le Y$ 时，除以 $PQY^2$ 后的比值平方至多

```math
\ll_\circ
\frac{H^2Y^2}{PQ}\,
n^{7/64}
\left(1+\frac{\sqrt n}{RS}\right)^{1/2}
\left(1+\frac{N_\ast}{RS}\right)
N_\ast^{7/32}.
```

这里若只用全差值范数，最后的 $N_\ast^{7/32}$ 不能直接略去。改用第 58 轮的重数证明，像第 62 轮一样带上短差值权，可将最后一项换成 $1+N_\ast^{7/32}/H$。具体如下。

按第 58 轮写 $A_1=|a_1|F_2,\ A_2=|a_2|F_1$，有 $A_i\ll_\circ B_0=T^2J$， $D_i\asymp_\circ TJ/B_1$。固定 $h_2$ 后， $h_1$ 的区间长度至多 $2N/(A_1D_2)$。因为 $N_\ast=HB_0 TJ/B_1$，频率对数至多

```math
\ll_\circ H^2(1/H+(N/N_\ast)B_0/A_1).
```

对固定 $A_1,A_2$，分出 $a_i,F_i$ 后只余两份 $u'$。第 58 轮沿用的重数上界在这两份上合计至多

```math
\ll_\circ (J/B_1)^2+
H(J/B_1)\frac{(A_1,A_2)}{\max(A_1,A_2)}.
```

这是因固定第一份时 $\sum_{u_{2}'}(D_1,d_2u_{2}')\ll_\circ TJ/B_1$。按第 62 轮，先对 $A_2$ 用公因子调和和，再对 $A_1$ 合计 $B_0/A_1$。即使附带这个权，重数和仍至多 $\ll_\circ Y^2+HY$。因此谱估计中最后的损失可用

```math
\frac M{M_\ast}\left(\frac{M_\ast N_\ast}{MN}\right)^{7/32}
\left(\frac1H+\frac N{N_\ast}\right)
\ll_\circ 1+N_\ast^{7/32}/H.
```

## 最紧的两个余量

写 $h=2\rho+2i+\xi-1,\ y=2\xi+2i-l,\ v=h+y+\xi$。在实际使用的三个范围内，

```math
h-y\le-0.00009,\qquad 2h-\rho\le-0.09,\qquad
7v/32-h\le-0.005 .
```

由于 $2y\le1/2$ 且 $v-2y=2\rho+l-1>0$，代回谱平方得到指数

```math
2(h+y-\rho)-l+\frac7{64}+\frac{1/2-2y}2+v-2y
=4\rho+6i+4\xi-l-2.640625
\le-0.00012.
```

第一步 $i\le0.0585$ 时 $l=0$ 即可。两个移出范围的上端由碰撞控制，下端由最后这个谱指数控制。各项小损失按固定余量吸收。反向有相同参数界，遂只剩 $\mathcal T$。由平方自由性， $\mu(d)\mu(j)=\mu(a)\mu(b)$，得到 (1)。

## 核验范围

[DoubleTail.lean](../lean/DoubleTail.lean) 的 `B33.first_above` 和 `B33.tail_complement` 核验前缀与互补选择，`B33.split_scales` 核验长度关系，`B33.tail_spectrum` 核验三个指数区域，`B33.tail_cofactor` 核验短余因子边界。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/DoubleTail.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析步骤和完整冻结命题未形式化。
