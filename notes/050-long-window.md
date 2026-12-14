# 长段的模数平均与最小素因子

**第 50 轮，2026-12-14。** 将[第 48 轮](048-moving-short.md)中两份短变量同时移动的办法用于[第 27 轮](027-pooled-energy.md)的逐模平方。右除数现在同时决定两份短变量的间距。把这个间距的变化计入重数，左侧可以使用更长的因子。

## 对原题的结果

沿用第 48 轮的 $X,U,B,L,P_I$，允许右素数权 $|\gamma_q|\le L^C$。对 $I\subseteq(X,n^{0.496}]$，任意分别受 $L^C\tau(m)^C$ 和 $L^C\tau(t)^C$ 控制的复系数，有纸面估计

```math
\left|\sum_{\substack{mt < n\\ n^{0.055}\le t\le n^{0.1105}}}
\alpha_m\beta_t P_I(n-mt)\right|\ll_{A,C} nL^{-A}.
\qquad (1)
```

这里和下文均取任意固定 $A,C>0$，估计对每个充分大的整数成立。令 $C_U(a)=\sum_{d\mid a,\ d\le U}\mu(d)$。对正整数 $p$ 上的任意 $|\lambda_p|\le L^C\tau(p)^C$，有

```math
\left|\sum_{\substack{pa < n\\a>B}}\lambda_p
\left(C_U(a)-\mathbf1_{P^-(a)>n^{0.1105}}\right)P_I(n-pa)\right|
\ll_{A,C} n L^{-A}.
\qquad (2)
```

其中 $P^-(a)$ 是最小素因子，约定 $P^-(1)=+\infty$。所以在[第 44 轮](044-mixed-diagonal.md)保留的 $p>q>X,\ pq>n/L^{51}$ 中，只要 $q\le n^{0.496}$，可以把左边的商权换成非负权。这时 $p>\sqrt n$，保留的左商至多有四个素因子，计入重数。右商仍有符号。

## 先逐个固定右除数

更一般地，取固定 $7/16 < \sigma\le0.518$ 及 $1/16 < \ell\le b\le0.126$ 满足

```math
2\sigma+1/16 < 1+\ell,\qquad
4\sigma+6b < 85/32,\qquad 2\sigma+6b < 53/32 .
\qquad (3)
```

则 (1) 对 $I\subseteq(X,n^\sigma]$ 和 $n^\ell\le t\le n^b$ 仍成立。例如取 $(\sigma,\ell,b)=(0.496,0.0626,0.1105)$，与第 48 轮的 $(0.496,0.055,0.063)$ 衔接即可得到 (1)。另一个独立例子为 $(0.517,0.097,0.098)$，此时右标记可以超过平方根，但左短变量只能取所述区间。

按第 48 轮开头的归约，取很小的 $\kappa>0$，保留 $n^{1-\kappa}\le z\le n$，平方自由 $t\sim T$， $n^{\ell-3\kappa}\le T\le n^b$， $M=z/T$。右侧 $q\sim Q$ 为不整除 $z$ 的素数， $X\le Q\le n^\sigma$。分离 $mt < z$ 后，把 $j$ 取在 $j\le V\le U,\ (j,b_0z)=1$ 的平方自由数中， $V\ge n^{0.06}$。令

```math
D_j(m)=\sum_q\gamma_q\sum_{\substack{t\sim T\\mt\equiv z\bmod j\\mt\ne z}}
\beta_t\left(\mathbf1_{mt\equiv z\bmod q}-\frac1q\right).
```

对每个 $j\sim J$ 的倍比段，证明存在固定 $\delta>0$ 使

```math
\sum_j\sum_{m\in\mathbb Z}\Psi(m/M)|D_j(m)|^2
\ll (MT^2/J)n^{-\delta}.
\qquad (4)
```

外层可只取其中任意一部分 $j$。先用柯西合计 $j$，再在 $m$ 上用柯西，可知减过平均的部分有幂次节省。加回的平均同[第 19 轮式 (4)](019-fixed-divisor.md)，此时合并全部 $j$ 后再平方。去掉或补回 $mt=z$ 仅有 $\tau(z)$ 对，按约数和对数界可忽略。因 $U^2/M\le n^{1/8+0.126-1+\kappa}$，非零频有任意次节省，零频仍用该轮的受限莫比乌斯和。还原公因子和平方部分如第 48 轮。故只需证明 (4)。

## 从实际解删去大公因子

始终先排除 $mt=z$。给定 $m,t$，只有 $n^{o(1)}$ 个 $j\mid mt-z$，两种素数权取绝对值的和也是 $n^{o(1)}$。故相等短变量的贡献为 $O(MT n^{o(1)})$，由 $J/T$ 有幂次节省。不同短变量满足 $t'\equiv t\bmod j$， $(j,tt'z)=1$。

照第 48 轮记 $D_z(l)$ 为 $|l|$ 中只含 $z$ 的素因子的最大因子。去掉 $c=(t,t')$ 及 $D_z(t),D_z(t'),D_z(t-t')$ 中有一项超过 $n^\kappa$ 的情况，代价至多

```math
(MT^2/J)n^{-\kappa+o(1)} .
```

确实，固定 $m,t,j$，若 $c$ 大，则 $jc\mid t-t'$，每个 $c\mid t$ 至多对应 $O(T/(Jc))$ 个 $t'$。若 $D_z(t-t')$ 大，则对只含 $z$ 的素因子的数使用同一论证，其可能值只有 $n^{o(1)}$ 个。若 $D_z(t)$ 大，先对稀疏的 $t$ 计数，对每个 $m,t,j$ 只剩 $O(T/J)$ 个 $t'$。另一端对称。

非对角可以补回等号。以 $mt=z$ 为例，该侧至多损失 $Q n^{o(1)}$，另一侧没有零差， $t'$ 有 $O(T/J)$ 种，按 $j$ 合计总误差为 $QT n^{o(1)}$。相对于 (4) 的尺度只花 $QJ/z$。随后如[上轮式 (3)](049-product-wedge.md)，两个不同素数下的四个零频精确抵消。相同素数下至多保留一条素数同余，合计 $\ll MT^2 n^{o(1)}/(JQ)$。至多一条素数同余时 $JQ/M$ 有幂次节省，非零频可略去。

## 在第二次平方里合计间距

设两素数为 $x,w$，取 $H_0=JQ^2/M$， $H=H_0n^\eta$。只需处理泊松频率 $0 < |h|\le H$。固定 $c\le n^\kappa$，写

```math
t=cf,\quad t'=cd,\quad t-t'=jca,\quad d=f-ja .
```

这里 $a\ne0$， $(a,fd)=1$。取第 48 轮式 (3) 中的 $g=j,v=1$，提出 $1/H_0$，得到光滑振幅和

```math
e_c(-hz\overline{jwfx})\, e_{wf}(hza\overline{cdx}).
```

振幅是 $\frac{JQ^2}{jxw}\widehat\Psi(hM/(jxw))e(hz/(jxwt))$。先把 $d$ 与 $f$ 的素因子分色。对 $x,w$ 用柯西，内层保留 $t,j,a,h$。此处必须使 $\gamma_x,\gamma_w$ 不随 $j$ 改变。照第 48 轮放宽 $\overline{xw}\bmod c$，再以非负光滑权把两个外变量放宽到整数，保留 $(cdx,wf)=1$。记内和模平方合计为 $\mathcal B$。非零频界为 $n^{o(1)}Q\sqrt{\mathcal B}/H_0$。因 $Q^2 T^2/H_0=MT^2/J$，只需 $\mathcal B$ 比 $Q^2T^4$ 小一个固定幂次，且这个节省足以吸收 $c$ 和单位类的合计。

展开两份内项，有 $(rx,sw)=1$，相位差为 $e_{ws}(z\Delta\overline{rx})$，其中

```math
r=cd_1d_2,\qquad s=f_1f_2,\qquad
\Delta=h_1a_1f_2d_2-h_2a_2f_1d_1 .
```

碰撞时 $ha/(fd)$ 相等。固定第一份，另一分母有 $O((h,fd))$ 种选择，因为 $(a,fd)=1$。给定分母，有 $n^{o(1)}$ 种分解，且 $ja=f-d\ne0$，再分出 $j,a$ 后 $h$ 确定。先对 $h$ 用公因子和，再按 $f,j,a$ 计数，得至多 $n^{o(1)} H T^2/c^2$ 对。故只需 $H/T^2$ 有幂次节省。

## 重数中的第二个公因子

非零差按第 48 轮用 $Q^2/(xw)$ 分离光滑因子。设 $Y=T^2/(Jc^2)$，以 $N\asymp HY T/c$ 覆盖差值。固定差值符号，按 $(|\Delta|,r,s)$ 合并为 $b'_{\nu,r,s}$。对 $m_0\mid z^\infty$，证明

```math
\sum_{\nu,r,s}|b'_{m_0\nu,r,s}|^2
\ll n^{3\kappa+o(1)} H^2 J^2
\left(Y^2+\frac{HY}{J}\right)
\left(\frac1{m_0}+\frac1H\right).
\qquad (5)
```

固定 $r,s$ 仍只有 $n^{o(1)}$ 种分解，因为 $j_i a_i=f_i-d_i\ne0$。对这些分解先用柯西。对于一种分解记 $A_1=|a_1|f_2,A_2=|a_2|f_1$。先用 $m_0\mid\Delta$ 限制频率对数，正如上轮，由 $(A_1d_2,m_0)\le n^{3\kappa}$ 至多有 $O(H+H^2 n^{3\kappa}/m_0)$ 对。

还要乘同一差值的最大重数。由分色、 $(a_i,d_i)=1$ 及[第 46 轮](046-second-spectrum.md)的公因子整除，重数至多

```math
\ll 1+ H
\frac{(A_1,A_2)}{\max(A_1,A_2)}
\frac{(d_1,d_2)}{T/c}.
```

这次保留最后的分数。给定 $A_1,A_2\ll Y$，先分出带符号的 $a_i$ 和 $f_i$，只有 $n^{o(1)}$ 种选择。对每个允许的 $j_1$， $d_1$ 确定。对每个 $l\mid d_1$，若 $l\mid f_2-j_2a_2$，则 $(a_2,f_2)=1$ 迫使 $(a_2,l)=1$，故 $j_2$ 只能在一个剩余类里。因此

```math
\sum_{j_2\ {\rm allowed}}(d_1,d_2)
\ll \sum_{l\mid d_1}l(1+J/l)
\ll (T/c)n^{o(1)}.
```

最后用 $J\le T/c$，这由 $\ell>1/16$ 和 $\kappa$ 充分小保证。按 $j_1,j_2$ 合计，常数项花 $O(J^2)$，含 $H$ 的项只花 $J n^{o(1)}$。再按第 48 轮合计 $A_1,A_2$，得到 (5)。若把 $(d_1,d_2)/(T/c)$ 直接换成一，则须在这一步额外付出一个 $J$。

## 归一化

将 (5) 代入 [Lichtman 定理 1.8](https://arxiv.org/pdf/2309.08522#page=5)，同第 48 轮用模一和两个光滑外变量，此时尺度都是 $Q$。 $f_i,d_i$ 与 $T/c$ 同阶，故 $r,s$ 的倍比段均可取下界至少一。记 $\rho,\iota,\xi$ 为 $Q,J,T$ 的指数，仍先忽略 $O(\kappa+\eta)$。令

```math
\begin{aligned}
\theta&=7/32,\qquad h_\star=2\rho+\iota+\xi-1,\qquad
r_\star=s_\star=2\xi,\\ v_\star&=h_\star+3\xi-\iota,\qquad m_\star=\max(v_\star,2r_\star).
\end{aligned}
```

这里 $h_\star,v_\star$ 分别是 $H,N$ 的指数。由 (3)， $h_\star < 2\xi$，故碰撞和 (5) 中的 $H/(JY)$ 均有固定幂次节省。把谱估计的平方与 $(Q^2T^4)^2$ 比较，取

```math
E=2(h_\star+2\xi)-2(2\rho+4\xi),\qquad
F=E+\theta+\max(0,\theta v_\star-h_\star).
```

第 48 轮的四个指数化为

```math
\begin{aligned}
&F+2\rho+2r_\star+m_\star,\qquad F+1+v_\star+2r_\star,\\ &E+\rho+r_\star+2\theta(2\rho+r_\star/2)
 +(1-\theta)m_\star+(1-2\theta)(\rho+r_\star),\\ &E+2\rho+v_\star+r_\star .
\end{aligned}
```

各项均严格负。第一项为

```math
2\iota-2+2\rho+6\xi+\theta+
\max(0,2\rho-1)+\max(0,\theta v_\star-h_\star).
```

最后的最大值为零时用 (3) 中两个含 $b$ 的不等式。取另一个分支时还用到 $b\le0.126$。第二项因 $1+v_\star=2\rho+2r_\star$ 不超过第一项。第三项里 $\theta$ 的系数仍为正。全部线性比较见下方核验。照第 48 轮按统一余量依次选取 $\kappa$、定理损失参数和 $\eta$，即可得到 (4)。

## 配对时的两种长度

令 $V_0=\lceil n^{0.055}\rceil-1$， $Z=n^{0.1105}$。由 (1) 先把 $C_U$ 换成 $C_{V_0}$，每个去掉的除数都能直接作 $t$。若 $P^-(a)>Z$，后者为一。其余按[第 28 轮式 (3)](028-prime-boundary.md)选 $r=P^-(a)\le Z$，写成

```math
C_{V_0}(a)=\sum_{\substack{e\mid a,\ r\nmid e\\ e\le V_0 < re}}\mu(e).
```

取 $t=re$。当 $e=1$ 时有 $t\le Z$。当 $e>1$ 时， $e$ 的每个素因子都至少为 $r$，故 $t\le e^2\le V_0^2 < Z$。同时 $t>V_0$，正好可以再用 (1)。取 $k=a/t,m=pk$，按第 28 轮用 $r=P^-(t)$ 唯一恢复 $e$，再分离 $P^-(k)\ge r$ 和 $tk>B$，得到 (2)。原来以 $V_0Z$ 控制 $t$ 会漏掉本轮可用的范围。

对原题的 $p,q$ 限制可沿用第 47 轮的区间分离，故 (2) 适用于开头所述的高乘积区域。那里 $p>n^{0.504}/L^{51}$，故左商 $a < n^{1/2}$。五个都超过 $Z$ 的素因子的乘积已超过这一界。

## 严格核验范围

[LongWindow.lean](../lean/LongWindow.lean) 的 `B33.progression_spacing` 核验间距的剩余类， `B33.long_budget` 核验碰撞和谱指数， `B33.smallest_pair` 核验最小素因子配对的长度界， `B33.long_examples`、`B33.join_short` 核验两组参数及短段衔接。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/LongWindow.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计和 (2) 的完整推导未形式化。下一步检查右标记再大时，配对越过长度上端的项究竟有哪些因子分解。
