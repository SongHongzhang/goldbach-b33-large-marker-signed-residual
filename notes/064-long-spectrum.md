# 长段的谱平均与至多三个素因子的商

**第 64 轮，2026-12-14。** 在[第 50 轮](050-long-window.md)中先固定一个右除数，再用[第 61 轮](061-spectral-average.md)的谱平均。短差值的重数需要在两份间距上合计。这样能与[第 62 轮](062-close-frequencies.md)直接衔接，且允许较小标记略过平方根。以下为纸面推导。

## 三组可用的长度

沿用第 62 轮的 $P_I,\alpha_m,\beta_t,\gamma_q,L,B,U$ 和权的上界。固定下表任一组参数， $I\subseteq(n^{7/16},n^\sigma]$ 为任意区间。

| 右素数上端指数 $\sigma$ | 左短因子上端指数 $b$ | 下端指数 $\ell$ |
| --- | --- | --- |
| 0.50095 | 0.1269 | 0.002 |
| 0.5 | 0.1275 | 0.0001 |
| 0.448 | 0.1447 | 0.0001 |

对每个充分大的整数 $n$ 和任意固定 $A>0$，有

```math
\left|\sum_{\substack{mt < n\\ n^\ell\le t\le n^b}}
\alpha_m\beta_t P_I(n-mt)\right|\ll_A nL^{-A}.
\qquad (1)
```

令 $C_U(a)=\sum_{d\mid a,\ d\le U}\mu(d)$， $P^-(a)$ 为最小素因子， $P^-(1)=+\infty$。对 $2\ell\le\zeta\le b$ 和有固定次对数及约数界的任意 $\lambda_p$，还有

```math
\left|\sum_{pa < n,\ a>B}\lambda_p
\left(C_U(a)-\mathbf1_{P^-(a)>n^\zeta}\right)P_I(n-pa)\right|
\ll_A nL^{-A}.
\qquad (2)
```

常数也可依赖权的界。对[第 63 轮](063-two-cutoffs.md)后的 $p>q>n^{7/16}$，若 $q\le n^{0.50095}$，则 $pq>n^{1.0148}$。用 (2) 第一组取 $\zeta=b$，因 $a < n^{0.48615}$，左商至多有三个素因子，计入重数。若 $q\le n^{0.448}$，则 $a < n^{0.4332}$，第三组可将个数压至两个。这里用[第 47 轮](047-row-intervals.md)分离每个 $p$ 行内的 $q$ 区间，故乘积门槛和逐行选区间都允许。结论是替换误差小，右商仍带符号。

## 逐模平方

取 $t_0=0.06442$。第 62 轮式 (1) 可用于 $t\le n^{t_0}$，因为 $4(0.50095)+6t_0=2.39032 < 153/64$，且每行 $2\max(\sigma,1/2)-1 < \ell$。其余 $t$ 按第 50 轮式 (4) 化到逐模平方。先在完整右除数范围内扣除素数模的平均，随后将右除数切为 $j\sim J$， $J\le U$。对每个 $j$ 先在长变量 $m$ 上平方，两份短变量因而满足 $t\equiv t'\bmod j$。记抽去公因子后的目标为 $z$，平方自由短变量尺度为 $T$，长变量尺度 $M_0=z/T$，右素数尺度为 $Q$。

沿用第 62 轮的 $\ll_\circ$，允许 $n^{O(\kappa+\eta)+\epsilon}$，其中公因子参数 $\kappa$、截频参数 $\eta$ 和 $\epsilon$ 均充分小。第 50 轮删项及零频中只须检查 $T/J$ 有固定幂次增长， $QJ/M_0$、 $QJ/z$、 $U^2/M_0$ 均省固定幂次，且 $T$ 远小于素数模。这由 $t_0>1/16$、 $b\le0.1447$ 和 $\sigma\le0.50095$ 保证。删项后 $c=(t,t')\le n^\kappa$。写

```math
t=cf,\quad t'=cd,\quad f-d=ja\ne0,\qquad
H=\frac{JQ^2}{M_0} n^\eta,\quad
Y=T^2,\quad B_0=T^2/J,\quad N_\ast=HB_0T .
```

无非零频率时跳过。第二次在两个素数上用柯西，此时 $j$ 放在内和，两份 $j_1,j_2$ 可独立变化。仍要使第 50 轮的 $\mathcal B$ 比 $Q^2Y^2$ 小一个固定幂次。分色后

```math
r=cd_1d_2,\quad s=f_1f_2,\quad
\Delta=h_1 a_1 f_2 d_2-h_2 a_2 f_1 d_1,\quad
0 < |h_i|\le H .
```

有 $(r,s)=1$， $r,s\asymp_\circ Y$， $(rs,z)\ll_\circ1$，最后一条由第一次平方对 $t,t'$ 中只含 $z$ 的素因子的部分所作限制得到。完全碰撞的比值由第 50 轮至多 $\ll_\circ H/Y$。

## 短差值与两个间距

对 $0 < |\Delta|\sim N$ 的系数按第 62 轮记为 $b_{\nu,r,s}$，其中 $\nu=|\Delta|$。给定 $r,s$ 并确定 $c$，还原 $d_i,f_i$ 及 $j_ia_i=f_i-d_i\ne0$ 的分解只有约数级代价。在这些分解上先用柯西。固定分解，写 $A_1=|a_1|f_2,\ A_2=|a_2|f_1$，二者均为正且 $\ll B_0$。固定 $h_2$ 后 $h_1$ 在长 $2N/(A_1d_2)$ 的区间内，所以频率对数至多

```math
\ll_\circ H^2\left(\frac1H+\frac N{N_\ast}\frac{B_0}{A_1}\right).
```

须乘上给定差值的最大重数。按第 50 轮式 (5) 的证明，它至多

```math
\ll 1+H\frac{(A_1,A_2)}{\max(A_1,A_2)}
\frac{(d_1,d_2)}{T/c}.
```

固定 $A_1,A_2$ 后，选符号、分出 $a_i,f_i$ 仍只有约数级代价，但 $d_i=f_i-j_i a_i$ 随 $j_i$ 改变。给定 $j_1$，每个 $l\mid d_1$ 使 $l\mid d_2$ 的 $j_2$ 至多在一个模 $l$ 的类中，因为 $(a_2,f_2)=1$。故

```math
\sum_{j_2\ {\rm allowed}}(d_1,d_2)\le
\sum_{l\mid d_1}(l+J)\ll (T/c)\tau(d_1).
```

这里用到 $J\le T/c$。因此第二项只花一个 $J$。最后用 $\sum_{A_2\ll B_0}(A_1,A_2)/A_2\ll\tau(A_1)\log(2B_0)$，再对 $B_0/A_1$ 作调和求和。即使乘此权，合计重数也仅 $\ll_\circ B_0^2J^2+HB_0J=Y^2+HY$。于是在 $H\le Y$ 时

```math
\sum_{\nu\sim N,r,s}|b_{\nu,r,s}|^2
\ll_\circ H^2Y^2\left(\frac N{N_\ast}+\frac1H\right).
```

## 谱平方与衔接

此时 $N_\ast\asymp_\circ Q^2Y^2/n$。两个光滑外变量仍同为尺度 $Q$，所以第 62 轮式 (4) 起的泊松、零频、变换分离与谱估计均可原样使用。双尖点对相反符号的公式另见 [Drappeau 引理 4.5](https://arxiv.org/pdf/1504.05549#page=12)，连续谱的酉换基只需在几乎每个实参数上成立，归一化见 [Young 第 10.1 节](https://arxiv.org/pdf/1710.03624#page=29)。取 $\rho,i,\xi$ 为 $Q,J,T$ 的指数，略去小损失，令

```math
h=2\rho+i+\xi-1,\quad y=2\xi,\quad
v=h+3\xi-i,\quad\theta=7/32 .
```

碰撞指数 $h-y=2\rho+i-1-\xi\le-0.00002$，完成后的零频指数 $2h-\rho < -0.08$。非零频相对于 $Q^2Y^2$ 的比值平方指数至多

```math
2(h+y-\rho)+\theta/2+
\frac{\max(0,1/2-2y)}2+
\max(0,v-2y)+\max(0,\theta v-h).
```

八个线性分支均随 $\rho,i,\xi$ 不减。代入各行的 $\sigma,1/16,b$，全部至多 $-0.0004$。第三行中最后一个最大值取正值，计算时须保留。把各项小损失压在统一余量以内，得到 (1)。

取 $V=\lceil n^\ell\rceil-1$，由 (1) 把 $C_U$ 换成 $C_V$。再按[第 28 轮式 (3)](028-prime-boundary.md)以 $r=P^-(a)\le n^\zeta$ 配对，余下 $t=re$ 满足 $e\le V < t$。若 $e>1$ 则 $r\le e$，从而 $t\le V^2\le n^\zeta$，若 $e=1$ 也有同一上界。分离 $P^-(a/t)\ge r$ 与 $a>B$ 后再用 (1)，得到 (2)。

## 核验范围

[LongSpectral.lean](../lean/LongSpectral.lean) 的 `B33.long_shapes` 核验尺度恒等式，`B33.long_small_difference` 核验短区间长度比较（实际代入 $D=cd_2$ 并另付 $c$），`B33.long_spectral_budget` 核验八个分支和零频，`B33.long_cover` 与 `B33.long_count` 核验衔接和素因子个数所需的指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/LongSpectral.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计和完整冻结命题尚未形式化。
