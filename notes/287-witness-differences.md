# 共同见证上的带符号抵消

**第 287 轮，2026-12-16。** [上轮](286-band-signs.md)中无法通过组合改变的三因子见证，保留真实符号后却能任意省对数，暂时须排除少数目标整数。以下是逐个小分母上的有限差分和几乎所有整数上的纸面估计。

## 见证与结论

令 $N\le n\le2N,\ L=\log(2N),\ u=1/16$。固定 $c>0$ 和趋于零的正数 $\xi=\xi(N)$。取任意预先指定的整数族

```math
\mathcal D\subseteq\{s\le N^\xi:\ \omega(s)\ge c\log L\}.
```

$\omega$ 计不同素因子。对 $N^u\le X\le(2N)^u$ 和区间 $H$，定义

```math
B_{X,H}(v)=-\sum_{\substack{v=sWP,\ s\in\mathcal D\cap H\\  N^{0.061} < W\le X,\ P>N^{1/4}\\ W,P\ {\rm prime}}}
b_s C_{X/W}(s),\qquad |b_s|\le1 .
```

分解若存在则唯一。只取 $v$ 在 $[N^{1/3},N^{9/16}]$ 中， $q$ 为 $[N^{7/16},2N^{2/3}]$ 中的素数。给定左侧整数权 $f_n(m)$ 和右标记权 $\gamma_n(q)$。对序列 $z_n$ 定义 $\mathcal V(z)=|z_N|+\sum_{N < n\le2N}|z_n-z_{n-1}|$，要求固定 $K$ 下

```math
\mathcal V(f_\bullet(m))\le L^K\tau(m)^K,\qquad
\mathcal V(\gamma_\bullet(q))\le L^K .
```

对任意固定 $A>0$，除至多 $O(NL^{-A})$ 个整数 $n$ 外，其余目标同时对所有 $X,H$ 和三个独立区间 $I,J,V$ 满足

```math
\boxed{\left|\sum_{\substack{m+qv=n\\m\in I,\ q\in J,\ v\in V}}
 f_n(m)\gamma_n(q)(\log q) B_{X,H}(v)\right|
\le NL^{-A}.}
\qquad (1)
```

取 $m\ge1$， $J,V$ 自动与上述范围相交。例外集允许依赖预给的整组权与整数族。特别地，可以预给 $b_s=1$，取[第 274 轮](274-stable-signs.md)的短因子族， $X=n^u$。在所选三因子商上 $C(v)=-C_{X/W}(s)$。每个第 284 轮的 $T_{\lambda,k}(v)$ 都等于 $C(v)$，因为每个 $b\mid s$ 都自动满足短因子上界及幂区间下端。这里的固定下端 $N^{0.061}$ 保留了第 286 轮全部非零共同见证，后者有 $W=N^{1/16+o(1)}$。

## 小分母处保留最后一枚素数

置 $R=L^D$，在圆周上取既约 $a/r$， $r\le R,\ |\theta-a/r|\le R/N$。写 $\theta=a/r+\beta$。先估右侧和

```math
S(\theta)=\sum_{\substack{q\in J,\ v\in V\\qv\le2N}}
\gamma_n(q)(\log q) B_{X,H}(v)e(qv\theta).
```

我们证明在上述弧上一致有 $S(\theta)\ll_{D,G} NL^{-G}$，任意 $G>0$。将定理的 $W$ 下端记为 $W_0$。固定 $q,s,W$，在 $v\in V,\ qv\le2N$ 上令 $v=sWP$。非空时 $P>N^{1/4}$ 自动成立，因 $1/3-1/16-\xi>1/4$。对 $P$ 用[第 13 轮的小模素数估计](013-both-signs.md)与分部求和。单位平均为

```math
h_r(s)=\frac1{\varphi(r)}
\sum_{\substack{a'\bmod r\\(a',r)=1}} e(sa'/r),
```

因为 $q,W$ 都是大于 $R$ 的素数。此系数独立于 $W$，允许 $(s,r)>1$。在 $P$ 的积分中以 $v=sWP$ 换元，忽略外层的负号后主项是

```math
\sum_{q\in J}\gamma_n(q)\log q
\sum_{s\in\mathcal D\cap H}\frac{b_s h_r(s)}s
\int_{\substack{v\in V\\qv\le2N}} e(qv\beta)
\sum_{W_0 < W\le X}
\frac{C_{X/W}(s)}{W\log(v/(sW))}\,dv .
\qquad (2)
```

$W$ 仍只取素数。取任意大的 $E$，每个 $P$ 段的误差至多 $O_{D,E}((N/(qsW))L^{-E})$，因为相位变差仅 $O(R)$。乘上 $\tau(s)$，按 $q,s,W$ 调和合计仍能任意省对数。

## 两个对数分母的有限差分

固定 $v,s$，令 $A_0=\log(v/s)$， $Z=\log X$。展开 $C_{X/W}(s)$，以 $t=\log W$ 积分。每个 $d\mid s$ 都有 $X/d>W_0$。按[第 9 轮式 (7)](009-balanced-cutoff.md)分部求和，(2) 内的素数和等于

```math
\sum_{d\mid s}\mu(d)
\int_{\log W_0}^{Z-\log d}\frac{dt}{t(A_0-t)}
+O_E(\tau(s)L^{-E}).
\qquad (3)
```

在积分区间上 $t\ge0.05L,\ A_0-t\ge0.25L$，故分部求和一致。原函数可取

```math
F(t)=\frac{\log t-\log(A_0-t)}{A_0}.
```

设 $s$ 有 $k$ 个不同素因子 $\ell_i$。常数下端消失，主项为 $F(Z-x)$ 在零点、步长 $\log\ell_i$ 的 $k$ 阶差分乘 $(-1)^k$。由重复中值定理，它的绝对值至多

```math
\frac{2(k-1)!}{A_0(0.05L)^k}
\prod_{i=1}^k\log\ell_i
\le \frac{2}{A_0}(20\xi)^k .
```

最后用算术几何平均和 $\sum_i\log\ell_i\le\log s$。因为 $k\ge c\log L,\ \xi\to0$，此式对任意固定 $G$ 都是 $O_G(L^{-G})$。这一步允许 $s$ 含很小的素因子，也不要求它平方自由。代回 (2)，用积分长度至多 $2N/q$ 和调和和得所需弧上估计。左侧变换绝对值至多 $NL^{O_K(1)}$，总弧长 $O(R^3/N)$，故主弧对每个目标都满足任意次对数节省。

## 对所有区间共用弧外例外集

写 $\Omega$ 为上述小弧的补集。按[第 34 轮](034-box-energy.md)将 $m,q,v,s$ 及 $Wd$ 的整数坐标切成二进分块， $d\mid s$。其中 $Wd\le X$ 恰好实施真正的截点，毋须网格近似。将 $f_n(m)$ 写为增量按时间从 $N$ 到 $n$ 的和，首项也算一次增量。 $\gamma_n(q)$ 同理，另用两套时间分块。固定每个坐标的层数。一段区间在每层至多需要两个块，各坐标均只有 $O(L)$ 层。

令左块权为 $f_i(m)$，右侧将标记块权记为 $z_j(q)$，商块权记为 $w_k(v)$。这里字母 $k$ 仅是块号。所有块权都已与目标 $n$ 无关。每个增量在本层只出现一次，又因三因子分解唯一，

```math
\sum_i|f_i(m)|\le L^K\tau(m)^K,\qquad
\sum_j|z_j(q)|\le L^K,\qquad
\sum_k|w_k(v)|\le\tau(v).
```

令 $P_i$ 是左块傅里叶和， $S_{jk}$ 是右块傅里叶和，仍保留 $qv\le2N$ 及 $\log q$。正交性给出 $\sum_i\int|P_i|^2\ll NL^{O_K(1)}$。右侧有

```math
\sum_{j,k}\sup_{\theta\in\Omega}|S_{jk}(\theta)|^2
\ll N^2 L^{O_K(1)}/R .
\qquad (4)
```

为核对标记也分块时的代价，固定商倍比段 $v\sim M$，令 $Y=2N/M$，则 $q\le2Y$。在 $v$ 上用柯西。第一因子平方为 $\sum_{v\sim M}|w_k(v)|^2$，第二因子平方展开后对 $v$ 求几何和。固定 $q$ 后，另一枚 $q'$ 的模长用 $L^K$，对差值取整段上界，含对角的代价是

```math
M+2\sum_{1\le h\le2Y}\min(M,\Vert h\theta\Vert^{-1})
\ll MYL/R .
```

因为狄利克雷逼近可取 $R < r\le N/R$，且 $M,Y\gg N^{1/3}$。两份乘积上界对 $v$ 截出的仍是区间。故第二因子平方至多

```math
\ll L^{K+3}\frac{MY}{R}\sum_{q\le2Y}|z_j(q)|.
```

保留最后这个和就能在取上确界后对 $j$ 求和，只费 $O(YL^K)$，无须支付块数。第一因子平方合计 $O(ML^{O(1)})$，再合并倍比段即得 (4)。

最后对 $\mathbf1_\Omega P_i S_{jk}$ 的第 $n$ 个系数应用贝塞尔不等式，再按块求和，平方总和至多 $N^3 L^{O_K(1)}/R$。每个目标与每组区间只需合并固定次对数个块，按柯西并合计所有层数组合仍只有固定次对数损失。先取 $D$ 足够大，再取主弧精度，即得 (1)。

## 在四种符号上的含义

可将左侧取成对 $pa=m$ 的非负计数，保留 $a\in\mathcal S$ 和任意一个符号 $(\pm C(a))_+$。 $p$ 的区间预先固定， $a>B$ 的下端可随 $n$ 变。每个 $a$ 的每个约数对于两窗、粗数门槛及截断和仅改变常数次，故左权总变差为约数幂乘对数幂。要同时允许任意左标记区间，只需把 $p$ 加为左侧分块坐标，对固定 $m$ 的所有表示数用约数界，正交性照旧。

右侧取第 274 轮的 $s$ 族和 $b_s=1$，不截去 $C(v)$ 的任一符号， $V$ 可逐目标实施 $v>B$。在第 286 轮的标记区间内，这个子族包含全部共同下界见证。由该轮，对几乎所有偶数，两个右符号各有 $n w(I_p)w(J)L^{-2\eta+o(1)}$ 的质量， $I_p$ 表示左标记区间。由 (1)，对同一批目标，这两份质量之差小于任意固定负对数幂乘 $N$。此处同时性针对每个预先指定的精度。抵消发生在整个三因子族上，未对另外挑出的每个孤立跳点分别断言。

## 严格核验范围

[WitnessDiff.lean](../lean/WitnessDiff.lean) 的 `B33.shifted_deriv`、`B33.shifted_mvt` 核验任意正步长列表的差分求导和中值公式，`B33.witness_partial`、`B33.witness_logs` 核验两个分母的部分分式与指数余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/WitnessDiff.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。素数估计和 (1) 尚未形式化。逐个偶数的弧外控制仍缺。下一步对第 284 轮的完整右权利用自由余因子，争取将例外个数压到更小的幂次。
