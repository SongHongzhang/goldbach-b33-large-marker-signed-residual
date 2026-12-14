# 合计短除数的均方再作第二次平方

**第 27 轮，2026-12-14。** [第 19 轮](019-fixed-divisor.md)在两次平方中都固定短除数 $j$。这次第一次平方仍固定 $j$，随后先合计这些平方，再用柯西。这样能将一个短变量留在外层，且内层仍有足够多的项。

## 任意双线性权的范围

记 $L=\log(2n)$， $U=\lfloor n^{1/16}\rfloor$， $B=\lfloor n^{1/3}\rfloor$。取 $7/16\le\rho\le0.455$， $1/16<\theta\le0.136$，并要求

```math
7\rho+5\theta\le3.7475.
```

沿用[第 17 轮](017-right-cancellation.md)的素数标记权 $P_{I'}$，这里允许 $I'\subseteq(n^{0.437},n^\rho]$。若 $\alpha_m,\beta_t$ 的模分别受 $L^C\tau(m)^C,L^C\tau(t)^C$ 控制，则对每个固定 $A,C>0$，逐整数有纸面估计

```math
\left|\sum_{\substack{mt< n\\n^{0.0005}\le t\le n^\theta}}
\alpha_m\beta_t P_{I'}(n-mt)\right|\ll_{A,C} nL^{-A}.
\qquad (1)
```

例如 $(\rho,\theta)=(0.455,0.1125)$ 覆盖[上轮式 (2)](026-shift-divisor.md)的整块交叉项所需的右标记范围， $(0.438,0.136)$ 适用于其中的较低一段。这里没有假设左短变量带莫比乌斯权。

## 衔接较短的一段

$t\le n^{0.06255}$ 仍由第 17 轮处理，因为 $7(0.455)+5(0.06255)=3.49775$。补充核对放低右标记下端的影响。按上端点向下分块， $Q\ge n^{0.437}$，故素数仍大于两边的短变量、短除数和删项用的公因子阈值。初段非零频的尺度指数至多 $2(0.455)+0.01+0.06255-0.9999$。其余段三项中去掉公因子与平滑损失后的指数分别至多

```math
2\rho+1/16-0.9999,\quad
3.5\rho+2.5(0.06255)+4/16-1.9998,\quad
3\rho+2(0.06255)+4/16-1.9998 .
```

它们都随右标记长度指数增加，均至多 $-0.000925$。零频的互素与受限莫比乌斯和仍然适用。

对 $t>n^{0.06255}$ 的部分，放宽右商限制，照第 17 轮末节取 $s=(qj_{\rm old},n)$，这次只保留 $s\le n^{0.00001}$。两处删项代价至多 $n^{\rho+1/3+o(1)}+n^{1-0.00001+o(1)}$。分配公因子后写 $z=n/s$，仍用 $t$ 表示缩短后的整数。令 $t\sim T$ 表示 $T/2< t\le T$，各段可在下端截短并以系数补零。于是

```math
n^{0.06254}\le T\le n^\theta,\qquad M=z/T,\qquad n^{0.9999}\le z\le n.
```

按第 19 轮减去模素数的平均值。固定 $q\sim Q$ 的一段， $q\nmid z$，权 $\gamma_q$ 不依赖 $j$，且 $|\gamma_q|\le L^C$。令

```math
D_j(m)=\sum_q\gamma_q\sum_{\substack{t\sim T\\mt\equiv z\bmod j}}
\beta_t\left(\mathbf1_{mt\equiv z\bmod q}-\frac1q\right).
```

取 $j\sim J$， $J\le U$，只求和于 $j\le U/s$、 $(j,sz)=1$ 的项。用[第 15 轮](015-two-stage-dispersion.md)的非负光滑上界 $\Psi$，下面证明

```math
\sum_j\mathcal E_j=\sum_j\sum_{m\in\mathbb Z}\Psi(m/M)|D_j(m)|^2
\ll \frac{MT^2}{J}n^{-0.00002}.
\qquad (2)
```

这里只合计各自的模平方，不含 $j_1\ne j_2$ 的交叉乘积。

## 第一次平方

对角 $t=t'$ 按第 19 轮， $mt\ne z$ 时用约数界， $mt=z$ 时按 $z$ 的因子对计数。总计 $\ll n^{o(1)}(MT+JQ^2)$。除以 $MT^2/J$ 后，两个比值分别满足

```math
J/T\le n^{-0.00004},\qquad Q^2J^2/(zT)\le n^{-0.02744}.
```

非对角要求 $(tt',j)=1$ 和 $t'=t-jk$， $0<|k|\le 2T/J$。两素数记为 $x,w$。相同素数的两条同余不能同时成立，余下三项如第 19 轮合计至多 $n^{o(1)}MT^2/(JQ)$。对 $x\ne w$ 的四项，零频精确相消。至多留一条素数同余的项，其模数与 $M$ 的比值至多 $n^{0.455+1/16+0.136-0.9999}$，非零频可忽略。

## 把 $j$ 放回内层

对保留两条素数同余的非零频取 $H_0=JQ^2/M$， $H=H_0 n^\eta$， $\eta=10^{-6}$，截到 $0<|h|\le H$，尾部由任意次分部积分处理。若 $H<1$ 即无余项。取 $t'\ell=1+jwb$， $Z=wb+k\ell$，有 $t'Z=k+wtb$。由第 15 轮式 (5)，提出 $1/H_0$ 后相位为

```math
e_{wt}(hzZ\bar x),\qquad e_c(a)=\exp(2\pi i a/c).
```

余下振幅包括 $e(hz/(jxwt))$ 和傅里叶变换，对 $x\sim Q$ 模长有界、总变差 $O(n^\eta)$，因为 $j\asymp J$。在 $(x,w,t)$ 上作柯西，内层是 $(j,k,h)$，可以在内层保留两份短变量权。此处利用了 $\gamma_x$ 与 $j$ 无关。把第二因子中的 $x$ 放宽到整数段，每项保持 $(x,wt)=1$，原来素数支集上这也排除了 $x=w$。其余限制均可放在内层或外层各自的权里。

记放宽后内和模平方对 $x,w,t$ 的和为 $\mathcal B$，令 $P_0=Q^2T$、 $P_1=TH$。后者用到 $J(T/J)H=TH$。我们有

```math
\frac{\mathcal B}{P_0}\ll n^{\eta+o(1)}
\left(P_1+P_1^2\left(\sqrt{T/Q}+1/Q\right)\right).
\qquad (3)
```

固定 $t$，展开两组三元组，写 $t'_i=t-j_i k_i$。相位差的模数为 $wt$，分子 $A_0$ 满足

```math
A_0=z(h_1Z_1-h_2Z_2),\qquad
A_0t'_1t'_2\equiv z\Delta\bmod w,\qquad
\Delta=h_1k_1t'_2-h_2k_2t'_1.
```

若 $\Delta\ne0$，用[第 12 轮式 (6)](012-two-short-divisors.md)的完成界， $x$ 和至多

```math
n^{\eta+o(1)}\left(\sqrt{QT}+Q\frac{(z\Delta,w)}w\right).
```

此时 $\Delta$ 与 $w$ 无关，公因子比对 $w$ 求和至多 $n^{o(1)}$。这给出 (3) 的两项非对角代价。

若 $\Delta=0$，则 $h_ik_i/t'_i$ 两个分数相等。给定第一组，令 $D_0=(h_1k_1,t'_1)$。分母 $t'_2\sim T$ 是 $t'_1/D_0$ 的倍数，只有 $O(D_0)$ 种选择。给定 $t'_2$， $j_2k_2=t-t'_2\ne0$ 至多有 $n^{o(1)}$ 种分解， $h_2$ 随之唯一确定。又

```math
(hk,t')\le (h,t')(k,t),\qquad (k,t-jk)=(k,t).
```

先求和于 $h$ 再求和于 $k$，两次用 $\sum_{1\le i\le Y}(i,d)\le Y\tau(d)$，最后按 $j$ 计数，得到每个 $t$ 至多 $P_1n^{o(1)}$ 对。平凡估计 $x$ 和即证 (3)。

## 归一化及恢复

由柯西，非零频至多 $n^{o(1)}\sqrt{P_0\mathcal B}/H_0$。因为 $P_0P_1/H_0=(MT^2/J)H$，除以 $MT^2/J$ 后的界为

```math
\ll n^{\eta/2+o(1)}
\left(\frac H T+H^2\sqrt{T/Q}+\frac{H^2}Q\right)^{1/2}.
```

三项分别至多 $n^{\eta-0.0274}$、 $n^{2\eta-0.00105}$ 和 $n^{2\eta-0.27}$。中间项使用 $2/16+(7\rho+5\theta)/2-1.9998\le-0.00105$。这一界与对角的估计给出 (2)。

因 $\sum_j\sqrt{\mathcal E_j}\le\sqrt{J\sum_j\mathcal E_j}$，再对 $m$ 用柯西和左权的约数矩，减过平均的部分至多 $zn^{-0.00001+o(1)}$。加回的部分恰为第 19 轮式 (4) 乘素数调和权。此时 $U^2/M\le n^{2/16+0.136-0.9999}$， $U/s\ge n^{0.06}$，仍可在平方内合并所有 $j$，非零频任意次节省，零频用同一受限莫比乌斯和。最后按第 17 轮分离 $mt< z$，还原 $s$ 的分配并用约数矩求和，即得 (1)。

## 严格核验范围

[PooledEnergy.lean](../lean/PooledEnergy.lean) 的 `B33.same_outer` 和 `B33.same_gap` 核验变动间距时的同余与公因子，`B33.collision_mul` 对取绝对值后的自然数分数核验约分母的整除性，`B33.pooled_budget` 与 `B33.two_windows` 核验指数。按[第 1 轮环境](001-signed-overlap.md)运行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/PooledEnergy.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化。下一步检验 (1) 能否把整块交叉项左侧改成非负权。
