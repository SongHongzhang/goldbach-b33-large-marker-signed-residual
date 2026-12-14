# 用小差值的重数补齐短段

**第 62 轮，2026-12-14。** 将[第 61 轮的谱平均](061-spectral-average.md)代入[第 56 轮的两次平方](056-inner-divisors.md)。第一次平方前把每一个素数模的平均减掉，第二次平方后按两频率之差的大小估计重数。这样可在较小标记达到平方根时覆盖任意固定小正幂到 $n^{1/16}$ 的整个短段。以下是纸面证明。

## 两个结论

写 $X_0=n^{7/16}$， $B=\lfloor n^{1/3}\rfloor$， $U=\lfloor n^{1/16}\rfloor$， $L=\log(2n)$。沿用第 56 轮的权，具体为

```math
P_I(y)=\sum_{\substack{qv=y,\ v>B\\q\in I,\ q\ {\rm prime}}}
\gamma_q\sum_{\substack{j\mid v\\j\le U}}\mu(j),\qquad
|\gamma_q|\le L^C,\quad
|\alpha_m|\le L^C\tau(m)^C,\quad
|\beta_t|\le L^C\tau(t)^C.
```

取固定实数 $\sigma,b,\ell$ 满足

```math
\sigma\ge1/2,\qquad b\ge1/16,\qquad
2\sigma-1 < \ell\le b,\qquad 4\sigma+6b < 153/64 .
```

对任意区间 $I\subseteq(X_0,n^\sigma]$ 和任意固定 $A,C>0$，逐个充分大的整数有

```math
\left|\sum_{\substack{mt < n\\ n^\ell\le t\le n^b}}
\alpha_m\beta_t P_I(n-mt)\right|\ll nL^{-A}.
\qquad (1)
```

常数可依赖所有固定参数。取 $\sigma=1/2$ 时可用 $b=0.065$。取 $b=1/16$ 时可用任意 $\sigma < 129/256$ 且 $\sigma\ge1/2$，仍须满足短变量下端的限制。

对[第 55 轮](055-four-corners.md)的 $Z_{pq}$，只取素数 $p>q>X_0$，则

```math
\sum_p\max_I
\left|\sum_{\substack{q\in I,\ q\le n^{0.494}\\pq\le n^{1.00005}}}
Z_{pq}\right|\ll_A nL^{-A}.
\qquad (2)
```

这里每一行可以分别取区间。(1) 在 $q\le\sqrt n$ 上覆盖的是短段，(2) 才是小除数也计入的整行结论。

## 先中心化，再把两份右除数取在同一段

按[第 58 轮](058-split-modulus.md)去掉右商下截点，在完整的 $j\le U$ 上将 $\mathbf1_{q\mid n-mt}$ 换成 $\mathbf1_{q\mid n-mt}-1/q$，保留 $j\mid n-mt$。截点误差为 $n^{\sigma+1/3+o(1)}$。被减的平均按[第 19 轮式 (4)](019-fixed-divisor.md)估计，短变量下界是固定正幂，长变量远大于 $U^2$。取参数 $\kappa>0$ 足够小，抽出右模与 $n$ 的公因子，将短变量的平方部分并入长变量，取新的目标 $n^{1-\kappa}\le z\le n$，短变量平方自由，尺度 $T$，长变量尺度 $M_0=z/T$，素数模尺度 $Q$。保留 $mt\ne z$。

此时在长变量上用柯西之前把右除数切成倍比段。两份右除数 $j_1=gu,j_2=gv$ 中 $g=(j_1,j_2)$，所以 $u,v$ 同在一个倍比段，尺度记为 $J$。固定 $g$ 前的切段由外层求和确定。中心化使每组不同素数下的四个零频抵消，故不再需要在单个倍比段上估计莫比乌斯平均。

沿用第 58 轮第一次平方的对角、相同素数和大公因子删项，第 56 轮式 (4) 对 $u,v$ 都使用。这里 $\sigma < 0.504$， $b < 0.066$，所以 $QU^2\ll M_0 n^{-0.3}$，补回非对角的零差只花 $QUTn^{o(1)}$。同一素数不能整除不为零的两个短变量之差。非零频按第 56 轮处理，两个右除数都放在内和。

下文用 $\ll_\circ$ 允许因子 $n^{O(\kappa+\eta)+\epsilon}$，其中 $\eta$ 为截频参数， $\epsilon$ 可任意小。用 $\asymp_\circ$ 表示两个方向均如此。沿用该轮的 $c=(t,t')\le n^\kappa$， $t=cf,t'=cd,a=(f-d)/g$。令

```math
H_0=gQ^2J^2/M_0,\quad H=H_0 n^\eta,\quad
Y=T^2J^2,\quad N_\ast=HYT.
```

空频段跳过，故 $H\ge1$。此处的 $Y$ 与第 56 轮的 $Y$ 只差 $gc^2$。在两个外素数 $x,w$ 上平方，需要内和的平方合计比 $Q^2Y^2$ 小一个固定幂次，并能吸收上面的损失。展开后记

```math
\begin{aligned}
D_i&=d_i u_i,\qquad F_i=f_i v_i,\qquad
r=cD_1D_2,\quad s=F_1F_2,\\ \Delta&=h_1 a_1 F_2 D_2-h_2 a_2 F_1 D_1,\qquad
0 < |h_1|,|h_2|\le H.
\end{aligned}
```

分色保证 $(r,s)=1$， $r,s\asymp_\circ Y$。因 $u_i,v_i$ 都与 $z$ 互素，且第一次平方已经限制了 $t,t'$ 中只含 $z$ 的素因子的部分，有 $(rs,z)\le n^{O(\kappa)}$。完全碰撞 $\Delta=0$ 的比值按第 56 轮至多 $\ll_\circ H/Y$，由 $2\sigma-1 < \ell$ 有固定余量。

## 小差值的平方范数

将振幅按 $Q^2/(xw)$ 作光滑分离，如第 56 轮。固定一项、染色、模 $c$ 的单位类和差值符号。按 $\nu=|\Delta|\sim N$， $r,s$ 合并内权为 $b_{\nu,r,s}$。取 $1\le N\ll_\circ N_\ast$。我们需要并且有

```math
\sum_{\nu\sim N,r,s}|b_{\nu,r,s}|^2
\ll_\circ H^2 Y^2\left(\frac N{N_\ast}+\frac1H\right).
\qquad (3)
```

给定 $r,s$，分出全部 $d_i,u_i,f_i,v_i$ 只有 $n^{o(1)}$ 种选择，先在这些选择上用柯西。对固定分解，令

```math
A_1=|a_1|F_2,\qquad A_2=|a_2|F_1,\qquad
B_0=T^2J,\qquad 1\le A_i\le B_0 .
```

固定 $h_2$，条件 $|\Delta|\le N$ 把 $h_1$ 限制在长度 $2N/(A_1 D_2)$ 的区间内。因此频率对数至多

```math
\ll_\circ H^2\left(\frac1H+\frac N{N_\ast}\frac{B_0}{A_1}\right).
```

把这个数乘上给定差值的最大重数。[第 56 轮式 (6)](056-inner-divisors.md)给出的重数上界为

```math
\ll_\circ 1+H\frac{(A_1,A_2)}{\max(A_1,A_2)}
\frac{(D_1,D_2)}{TJ}.
```

固定 $A_1,A_2$ 后，选符号、分出 $a_i,f_i,v_i$ 并由 $d_i=f_i-ga_i$ 还原 $d_i$，只有 $n^{o(1)}$ 种选择。剩下在 $u_1,u_2$ 上合计，第一项花 $O(J^2)$，最后一个公因子比值只花 $\ll_\circ J$。确实，固定 $u_1$ 时有 $\sum_{u_2\le J}(D_1,d_2u_2)\le d_2 J\tau(D_1)$。最后用

```math
\sum_{A_2\le B_0}\frac{(A_1,A_2)}{\max(A_1,A_2)}
\le\sum_{A_2\le B_0}\frac{(A_1,A_2)}{A_2}
\ll\tau(A_1)\log(2B_0),\qquad
\sum_{A_1\le B_0}\frac{B_0}{A_1}\ll B_0\log(2B_0).
```

于是即使附带 $B_0/A_1$，重数总和也只有 $\ll_\circ B_0^2J^2+HB_0J=Y^2+HY$。因 $H\le Y$，得到 (3)。

## 完成一个外变量

非零差的相位为 $e_{sw}(\pm z\nu\overline{rx})$，要求 $(rx,sw)=1$。对 $x$ 泊松，固定 $r,s$，得到

```math
\sum_{\nu\sim N}b_{\nu,r,s}
\sum_{\substack{w\asymp Q\\(w,r)=1}}
\frac Q{sw}\sum_{m\in\mathbb Z}
\widehat\Phi\left(\frac{Qm}{sw},\frac wQ\right)
S(m,\pm z\nu\bar r;sw).
\qquad (4)
```

$\Phi$ 是固定紧支集上的光滑外权，只在第一变量取傅里叶变换。分离前的振幅有第 $k$ 阶导数界 $O_k(n^{k\eta})$，按第 56 轮截傅里叶项至 $n^{3\eta}$，故 $\Phi$ 的固定阶导数至多 $O_k(n^{O(k\eta)})$。系数总质量对原始两份内项取绝对值至多 $\ll_\circ H^2Y^2$。

当 $m=0$，Ramanujan 和绝对值至多 $(z\nu,sw)\le s(z\nu,w)$。每个非零 $\nu$ 有 $\sum_{w\asymp Q}(z\nu,w)\ll Qn^{o(1)}$。这一部分相对于 $Q^2Y^2$ 至多 $\ll_\circ H^2/Q$。

非零 $m$ 可由分部积分截到 $|m|\ll s n^{O(\eta)}$，尾部可取任意次幂小。改号后取正数 $m\sim M$， $M\ll_\circ Y$。定义

```math
X=\frac{4\pi\sqrt{M z N}}{sQ\sqrt r},\qquad
X^2\asymp_\circ\frac{MN}{Y N_\ast},\qquad
N_\ast\asymp_\circ Q^2Y^2/n .
```

把 (4) 中的光滑权写成 $m/M,\nu/N$ 以及 $y=4\pi\sqrt{mz\nu}/(sw\sqrt r X)$ 的函数。实际上 $w/Q=\sqrt{(m/M)(\nu/N)}/y$。三个变量都在远离零的固定紧区间内。补光滑截点后对前两个变量作傅里叶展开。对每个固定阶数，关于 $y$ 的导数以及前两变量的混合导数均至多 $n^{O(\kappa+\eta)}$。取前两变量各两次分部积分，系数绝对和连同所需的固定阶导数仍在该损失内。这就把 $m,\nu$ 权分开，余下为第 61 轮的测试函数。该轮只需有限阶导数界，亦可用 [Topaçoğulları 引理 2.5](https://arxiv.org/pdf/1506.02608#page=7) 的带导数版本。

## 谱估计中的损失

由 (4) 中的前因子提出 $Q\sqrt r$，对每个 $r,s$ 用第 61 轮式 (1)。其中 $rs\asymp_\circ Y^2$， $G=(rs,z)\ll_\circ 1$， $X\ll_\circ 1$。再对 $\ll_\circ Y^2$ 个 $r,s$ 用柯西及 (3)。将结果除以 $Q^2Y^2$ 并平方，得到

```math
\ll_\circ
\left(\frac{HY}Q\right)^2
n^{\theta/2}\left(1+\frac{\sqrt n}{Y^2}\right)^{1/2}
\left(1+\frac{N_\ast}{Y^2}\right)
\frac MY\left(\frac{YN_\ast}{MN}\right)^\theta
\left(\frac N{N_\ast}+\frac1H\right),
\qquad \theta=7/32 .
```

此处 $M^2/(rs)\ll_\circ 1$。末尾从 $M/Y$ 开始的三项之积至多 $\ll_\circ 1+N_\ast^\theta/H$，因为 $M/Y\ll_\circ 1$， $1\le N\ll_\circ N_\ast$。这就是 (3) 消除小差值代价的位置。

取 $\rho,i,\xi$ 为 $Q,J,T$ 的指数，略去 $O(\kappa+\eta)$ 和倍比误差，令

```math
h=2\rho+2i+\xi-1,\qquad y=2\xi+2i,\qquad v=h+y+\xi.
```

分别对应 $H,Y,N_\ast$。上式的总指数为

```math
2(h+y-\rho)+\theta/2+
\frac{\max(0,1/2-2y)}2+\max(0,v-2y)+\max(0,\theta v-h).
```

把三个最大值各分两支，八个线性式都随 $\rho,i,\xi$ 不减。代入 $\sigma,1/16,b$，第一和第三个最大值取零，第二个取 $2\sigma-1$，上界恰为 $4\sigma+6b-153/64 < 0$。零频的 $2h-\rho$ 也严格负，碰撞的 $h-y\le 2\sigma-1-\ell < 0$。在 $\sigma=1/2,\ b=1/16$ 时，总指数至多 $-1/64$。先把公因子参数 $\kappa$ 取充分小，继而把任意小次幂及截频损失取充分小，即证 (1)。

## 回到每一行

设 $\alpha=\log_n p,\ \rho=\log_n q$。对任意固定余量，满足下列三条线性约束并且 $\rho\le1/2$ 的素数对也有 (2) 的估计，内和取在这些约束和原行区间的交集。

```math
5\alpha/2+\rho < 31/16,\qquad
8\alpha+29\rho < 147/8,\qquad
28\alpha+61\rho < 355/8.
```

事实上，取足够小的固定 $\ell>0$。左除数 $d\ge n^\ell$ 时，用 (1) 取 $\sigma=1/2,\ b=1/16$，以 $t=d$，把 $p$ 和左商除去 $d$ 后的部分合并为长变量。按[第 47 轮](047-row-intervals.md)分离每行区间和左商下截点。更小的 $d$ 用[第 57 轮式 (6)](057-six-cycle.md)的六次矩证明， $pd$ 的指数至多 $\alpha+\ell$。三条线有固定余量时，因 $\alpha\ge\rho$，第二条还推出 $\rho$ 与 $1/2$ 有固定间隔。代入 (2) 的两个上界即可。

因此[第 60 轮](060-swap-means.md)保留的平衡部分在该轮的权和区间下也有任意次对数节省，由其归约等式和 (2) 相减即得。这里没有对平衡部分的每个任意子集给出估计。

## 核验范围

[CloseFrequencies.lean](../lean/CloseFrequencies.lean) 中 `B33.close_weight` 核验短区间权的基本比较，`B33.loss_absorption` 核验变换损失的吸收，`B33.close_budget` 核验八个分支、零频与碰撞指数，`B33.crossing_wedge` 核验 (2) 的参数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/CloseFrequencies.lean
```

公理仅有 `propext`、`Classical.choice`、`Quot.sound`。谱估计和渐近结论尚未形式化。更高乘积及两标记均超过平方根时的整体单边下界仍未证。
