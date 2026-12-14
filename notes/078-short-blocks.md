# 第一次平方前把短变量分段

**第 78 轮，2026-12-15。** 在[第 62 轮](062-close-frequencies.md)的第一次柯西中，把短变量所在的区间编号留在外面。这样两份短变量接近，频率差的长度缩短。代价是碰撞所占比例增大，谱变换也会在更小的参数上取值。下面给出同时计入这两项的纸面推导。

## 两个估计

用第 62 轮的 $P_I,\alpha_m,\beta_t,\gamma_q,U,L$，右除数仍取全部 $j\le U$。设 $I\subseteq(n^{7/16},n^{0.5064}]$ 为区间，固定 $0.0128 < \ell\le1/16$。对任意固定 $A>0$ 及每个充分大的整数 $n$，有

```math
\left|\sum_{\substack{mt < n\\n^\ell\le t\le U}}
 \alpha_m\beta_t P_I(n-mt)\right|\ll nL^{-A}.
\qquad (1)
```

对[第 65 轮](065-row-spectrum.md)中素数标记的 $Z_{pq}$，有

```math
\sum_{p\le n^{0.5492}}\max_I
\left|\sum_{\substack{q\in I,\ n^{0.5039} < q < p\\ q\le n^{0.5064}}}Z_{pq}\right|
\ll_A n L^{-A}.
\qquad (2)
```

每行都可以单独选区间。特别地，[第 77 轮](077-four-primes.md)考察的范围中，较小标记不超过 $n^{0.5064}$ 的整段可在换成四个素因子之前删去。

## 第一次柯西

证明 (1)。按第 62 轮去掉右商下端、在完整除数和上减去素数模平均，再按[第 58 轮](058-split-modulus.md)取出与目标的公因子、把短变量的平方部分并入长变量及分离乘积截点。暂保留 $mt\ne z$，新目标 $z$ 在 $n^{1-\kappa}$ 与 $n$ 之间。素数模取 $q\sim Q$，短变量 $t\sim T$，长变量尺度为 $M_0=z/T$，右除数在第一次柯西前已切到同一倍比段。记

```math
\xi=\log_n T,\quad
w_0=\begin{cases}0,&\xi\le0.03,\\0.0128,&\xi>0.03,\end{cases}
\qquad W=n^{w_0},\qquad R=T/W .
```

取 $\kappa$ 充分小，故 $\xi\ge\ell-O(\kappa)>0.0128$ 且 $R$ 大于固定正幂。把 $(T/2,T]$ 分成 $O(W)$ 个不交区间，每个长至多 $R$。在 $m$ 及区间编号上一起用柯西。第一因子平方至多 $M_0Wn^{o(1)}$，故需将第二因子平方估到比 $M_0T^2/W$ 小一个固定幂次。把第二因子展开后**合计所有区间**，只留下两份短变量在同一区间的条件。这个限制留在内和，不对它求导。

沿用[第 56 轮](056-inner-divisors.md)及第 58 轮的删项。固定 $m,t$ 且 $mt\ne z$，所有同余权的绝对和由约数界和素数调和和控制。对角只花 $M_0Tn^{o(1)}$。非对角若 $l\mid t-t'$，给定 $t,l$ 至多有 $2R/l$ 个候选 $t'$，因为差非零。这同时处理两份右除数的公因子 $g$、两短变量的公因子 $c$、差中支于 $z$ 的素因子部分和第 56 轮式 (4)。具体说， $g$ 及式 (4) 第一项的公因子从 $mt-z$ 的约数中选，第二项交换两份， $c$ 从 $t$ 的约数中选。支于 $z$ 的整数在所需多项式范围内只有 $n^{o(1)}$ 个，见[第 48 轮](048-moving-short.md)。若 $t$ 本身支于 $z$ 的部分超过 $n^\kappa$，则这样的 $t$ 至多 $Tn^{-\kappa+o(1)}$ 个，另一份只花 $O(R)$。故各项都相对于新预算节省固定幂次。

补回 $mt=z$ 或 $mt'=z$ 仍只花 $QUTn^{o(1)}$，远小于新预算。相同素数、不同短变量时两条素数同余不相容，余下三项每对短变量用第 58 轮的同一界，只合计 $O(TR)$ 对。不同素数时四个零频逐组抵消。只保留至多一条素数同余时模数至多 $QU^2\le n^{0.6314}$，比 $M_0$ 小固定幂次。这些论证都不要求短变量在不同区间自由配对。

## 缩短差值，但保留原来的谱水平

记两份右除数为 $gu,gv$， $u,v$ 同尺度 $J$。仍取 $t=cf,\ t'=cd,\ a=(f-d)/g$。用 $\ll_\circ$ 允许 $n^{O(\kappa+\eta)+\epsilon}$，其中 $\eta$ 是截频参数。取

```math
H_0=gQ^2J^2/M_0,\quad H=H_0n^\eta,\quad
Y=T^2J^2,\quad V=Y/W,\quad D=HVT .
```

空频段跳过。在两个外素数上用第二次柯西。因 $Q^2V/H_0=M_0T^2/(gW)$，只需内和的平方合计比 $Q^2V^2$ 小固定幂次。按第 62 轮分色并展开，令

```math
D_i=d_i u_i,\quad F_i=f_i v_i,\quad
r=cD_1D_2,\quad s=F_1F_2,\quad
\Delta=h_1a_1F_2D_2-h_2a_2F_1D_1 .
```

这里 $0 < |h_i|\le H$。仍有 $r,s\asymp_\circ Y$，而 $|a_i|\le R$，故 $|\Delta|\ll_\circ D$。每一份 $f,d,u,v$ 至多有 $O(TRJ^2)=O(V)$ 种选择，所以非空的 $(r,s)$ 只有 $O(V^2)$ 对。先固定一份，碰撞时另一份分母须是约分母的倍数，第 56 轮的碰撞证明逐项适用，得到 $\ll_\circ HV$ 对。相对代价为 $H/V$，后面验证有余量。

对 $\nu=|\Delta|\sim N$ 非零，按第 62 轮合并系数。有

```math
\sum_{\nu\sim N,r,s}|b_{\nu,r,s}|^2
\ll_\circ H^2 V^2\left(\frac ND+\frac1H\right).
\qquad (3)
```

事实上，取 $A_1=|a_1|F_2,\ A_2=|a_2|F_1,\ B_0=RTJ$。固定分解与 $h_2$ 后，按 $h_1$ 的区间长度计数，两频率的选择数至多

```math
\ll_\circ H^2\left(\frac1H+\frac ND\frac{B_0}{A_1}\right).
```

这是因为 $D=HB_0TJ$。给定差值的重数仍以第 62 轮的

```math
\ll_\circ 1+H\frac{(A_1,A_2)}{\max(A_1,A_2)}
\frac{(D_1,D_2)}{TJ}
```

控制。给定 $A_1,A_2$，两份带符号的 $a_i$ 及 $f_i,v_i$ 只有约数级选择，再由 $d_i=f_i-ga_i$ 恢复。照该轮先合计 $u_1,u_2$，再合计两个 $A_i\le B_0$，即使带 $B_0/A_1$，重数总和仍至多 $\ll_\circ B_0^2J^2+HB_0J=V^2+HV$。由 $H\le V$ 得 (3)。

## 小谱参数的代价

完成第一个外变量。零频以 $H^2/Q$ 控制，因总绝对质量只有 $\ll_\circ H^2 V^2$。非零频长度 $M\ll_\circ Y$，谱水平 $rs\asymp_\circ Y^2$。第 62 轮的光滑分离照用。因 $DzW\asymp_\circ Q^2Y^2$，谱参数现在满足

```math
X^2\asymp_\circ\frac{MzN}{Y^3Q^2}
\asymp_\circ\frac{MN}{WYD}.
```

取 $\theta=7/32$。用[第 61 轮](061-spectral-average.md)式 (1)，再对有贡献的 $O(V^2)$ 对 $r,s$ 用柯西及 (3)。前因子 $Q\sqrt r$ 和 $\sqrt M$ 给出 $QY\sqrt{M/Y}$，两份 $V$ 抵消分母的 $V^2$。将相对界平方，得

```math
\ll_\circ\left(\frac{HY}Q\right)^2 n^{\theta/2}
\left(1+\frac{\sqrt n}{Y^2}\right)^{1/2}
\left(1+\frac D{Y^2}\right)
\frac MY\left(\frac{WYD}{MN}\right)^\theta
\left(\frac ND+\frac1H\right).
```

末尾从 $M/Y$ 开始的三项合计至多 $\ll_\circ W^\theta(1+D^\theta/H)$。虽然频率差长度缩短为原来的 $1/W$，仍须支付 $W^\theta$。

以 $\rho,i$ 表示 $Q,J$ 的指数，令 $h=2\rho+2i+\xi-1,\ y=2\xi+2i,\ v=h+y+\xi$。忽略充分小的参数损失，碰撞指数为 $2\rho-1-\xi+w_0$，在短段由 $\ell>0.0128$ 控制，在长段小于 $-0.0044$。零频指数 $2h-\rho\le-0.105$。非零频平方指数为

```math
2(h+y-\rho)+\theta/2+
\frac{\max(0,1/2-2y)}2+\max(0,v-w_0-2y)
+\theta w_0+\max(0,\theta(v-w_0)-h).
```

固定 $w_0$，展开后各线性式随 $\rho,i,\xi$ 不减。分两段代入上端，最坏在 $\rho=0.5064,\ i=\xi=1/16$，结果是 $-1/64+(1+\theta)0.0128=-0.000025$。损失取得充分小即证 (1)。

## 回到逐行和

在 (2) 中先按[第 63 轮](063-two-cutoffs.md)第一次缩短的方式用 (1)，令左除数 $d\le n^{0.01281}$。取 $\alpha=\log_n p,\ \rho=\log_n q,\ a=\alpha+\log_n d,\ y=\rho+\log_n j$。用[第 72 轮](072-tilted-region.md)的 Vaughan 截点 $\delta=\max(0.01,\alpha+\rho-1+0.00004)$ 及相交倍比块，第一类有 $1.5a+\delta+\log_n j-1\le-0.038$。第二类仍取该轮表中三种分组。若较短标记因子指数为 $l$，则 $\delta\le l\le\rho/2$，内组总指数依次为

```math
u=\begin{cases}
l+\log_n d+\log_n j,& l\le0.1,\\ l+\log_n j,&0.1 < l\le0.168,\\ l,&l>0.168 .
\end{cases}
```

先按第 65 轮分离每行独立的区间，行系数及端点信息均留在含 $p$ 的外组中。再按第 77 轮选择完成方向，令较小模数在右。方向比较可在分离时一起处理，原左外组即使交换到右边仍是外组。由 $a\le0.56201,\ y\le0.5689,\ u\le0.2532$ 及上述分组有

```math
\begin{aligned}
a+y-1-u&\le-0.00004,\\ 2(a+y-1)-\min(a,y)+u&\le-0.04,\\ (a+y)/2+u+\max(0,u-0.25)/2-0.8203125&\le-0.0000575 .
\end{aligned}
```

因此可用[第 71 轮](071-paired-factors.md)的分组证明。所有方向只用于已减完整密度的部分。恢复素数权及原来的右除数区间，按第 65 轮末节消去密度，得到 (2)。

## 核验范围

[ShortBlocks.lean](../lean/ShortBlocks.lean) 中 `B33.block_cs` 核验带编号的实数柯西，`B33.block_count`、`B33.block_scale` 核验重数预算和谱参数尺度，`B33.block_loss`、`B33.block_budget` 核验小参数损失和分段指数，`B33.block_first`、`B33.block_split` 核验逐行应用的两类指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ShortBlocks.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。(1)、(2) 仍是纸面估计。较大标记区的单边下界未证。
