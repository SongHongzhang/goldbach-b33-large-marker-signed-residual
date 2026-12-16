# 临界邻域上只剩连续窗外的带符号配对

**第 451 轮，2026-12-17。** [第 303 轮](303-rational-residue.md)的条件 (R) 允许按每个模数选择三边，因此连乘积尺度决定的频率窗也会变动。下面将[第 450 轮](450-squarefree-arcs.md)的估计推广至整个指定邻域，并从 (R) 中扣去已估部分。这里的等价只涉及一项局部充分条件。

## 精确的剩余量

取 $\varepsilon=10^{-10}$， $B=n^{1/176}$。沿用第 303 轮的全部范围和上确界，包括 $j=j_0$ 平方自由、 $w\le n^{229\varepsilon}$、 $(nw,qj)=1$、 $b=\pm n/w$ 以及

```math
 w\le n^{29\varepsilon}(B^{11}/j)^2,\qquad
 T=H_1H_2H_3\le n^\varepsilon(qj)^3w/n.
```

令 $c_t$ 为三条光滑边按乘积 $t$ 合并的系数，**不加任何算术限制**。写 $C(\alpha)=\sum_t c_t\mathrm e(t\alpha)$。取第 450 轮的 $M=M_T$，即在每个既约分数 $a/d$ 上放一个 $\psi(T(\alpha-a/d)/Z_d)$ 的周期化光滑窗，分母和宽度满足

```math
 d\le B^{53.3},\qquad 1\le Z_d\le\min(B^{1.5},B^{106.96}/d^2).
```

$Z_d$ 事先统一固定。写 $v_+,v_-$ 分别为 $MC,(1-M)C$ 的逆变换，令

```math
 S(v)=\sum_{t\in\mathbb Z} v(t) K_j^*(bt/q^3)K_q(bt/j^3),\qquad
 \mathcal A(S)=\sum_w\frac{\tau(w)^{24}}w
 \sum_{q,j}\frac{\sup|S|}{(qj)^2}.
```

上确界与 (R) 完全相同，空族取零。小模核在非单位上为零，大素数核在零处为 $1/q$。写 $\mathcal R$ 为 (R) 左端。纸面结论是

```math
 \boxed{\mathcal A(S(v_+))\ll B^{-0.01},\qquad
 |\mathcal R-\mathcal A(S(v_-))|\ll B^{-0.01}.} \qquad (1)
```

因此 (R) 等价于对每个 $A>0$ 有 $\mathcal A(S(v_-))\ll_A(\log(2n))^{-A}$。**此界待证**。用 $R=qj$，将第 450 轮式 (2) 取 $u=1$，精确地有

```math
 S(v_-)=\frac1{\sqrt R}\sum_{k\bmod R}(1-M(k/R))C(k/R)
 \sum_{\substack{r\mid j\\(k,R/r)=1}}
 \frac{\mu(r)}{r^{3/2}}\mathcal K_{R/r}\left(\frac{b}{r^2 k}\right).
 \qquad (2)
```

这里 $C$ 用正号变换，完整和用负号。 $q\mid k$ 时内和为空。必须在 $k$ 求和后才取绝对值。

## 先把随模数变化的窗分离

固定 $w$ 和符号，按 $q\sim Q,j\sim J,H_i\sim X_i$ 分倍比盒。取 $T_0=\prod X_i$， $T=\lambda T_0$， $1\le\lambda\le8$。在固定盒内可只取满足各限制的任意一批模数对，每对选一组允许参数。令 $z=T_0(\alpha-a/d-\ell)/Z_d$。有

```math
 \psi(\lambda z)=\psi(z)+\int_1^8 {\bf1}_{h\le\lambda}\,z\psi'(hz)\,dh.
```

指标放入逐模系数。对固定 $h$，新窗仍支于 $[-2,2]$，各阶导数一致有界。估计窗内项只需这些性质。三份 $V_i(t_i/H_i)$ 则在 $t_i/X_i$ 上按[第 336 轮末节](336-fiber-sieve.md)展开，外乘共同光滑截断，支于固定的正区间。固定频率后，权与模数无关。下文只需有限阶导数，损失至多是展开频率的固定多项式，逐模系数的一致快速衰减足够合计。共同正盒替换 $[1,2]^3$ 只改变常数。

记 $x=\log_B Q,y=\log_B J,t_0=\log_B T_0$。由[第 298 轮](298-unit-boxes.md)，置 $\delta=176\varepsilon$，原指数分别在 $[85-16\delta,85+6\delta]$、 $[11-146\delta,11]$、 $[112-900\delta,112+900\delta]$。倍比常数吸收后可取

```math
 84.99999\le x\le85.00001,\quad 10.99999\le y\le11,\quad
 111.9999\le t_0\le112.0001.
```

以下对固定共同权及窗，按 $Q^2J^2$ 归一化模数对绝对和，允许任意小的指数损失。

## 分子差和分子平均的首尾段

各窗不交，由 $1.5+106.6<t_0$ 即得。[第 448 轮](448-phase-variance.md)的变换方差只需 $(1+2Z_d)^3d^2\ll T_0$，左端指数至多 $106.96+3$。所以分子差的平方长度仍至多 $B^{106.96+o(1)}$。对逆变换截到 $T'=T_0 B^{0.01}$ 的常数倍，尾部由光滑窗任意阶衰减处理。 $T'j<Q^2$，故[第 432 轮](432-shared-projection.md)两矩阵的平方和估计仍适用。具体地，对固定 $j$ 和差向量 $u$，两份平方长度分别为

```math
 \ll B^{o(1)}j\Vert u\Vert_2^2/T',\qquad \ll j .
```

前者用平方自由模数单位群上立方重数至多 $3^{\omega(j)}$ 及小模核平方和至多 $j$。乘回该轮式 (1) 的系数，按 $Q^2j$ 归一后得 $B^{o(1)}\Vert u\Vert_2/(\sqrt Q j)$。合计 $j$ 后相对指数至多 $53.48-x/2-y<-0.019$，略去任意小损失。

分子平均按[第 447 轮](447-mean-decay.md)处理。整除变量 $u\le B^{53.3}$，容斥乘积 $H_0\le B^{22}$ 时余下长度积大于 $B^{36}$，最长边超过 $B^{12}$，足够控制实频率。大于该界的 $H_0$ 仍付 $B^{-22+o(1)}$。由第 450 轮式 (2)，零频消失，归一化完整和至多 $B^{o(1)}$。光滑截至实参数 $O(B^\eta)$， $\eta>0$ 可任意小。高尾和主段中 $u\le B^{47}$ 的相对指数分别至多

```math
 53.3-(x+y)/2+1.5-22<-15,\qquad
 47-(x+y)/2+\eta<-0.99+\eta
```

另加 $o(1)$。这里长度为 $Z$ 的实频率区间内非零频率个数至多 $O(uqj Z/T_0)$，截点小于一时没有额外常数项。

## 两次缩短与三项余量

在 $u\asymp U=B^s$， $47\le s\le53.3$ 时，令 $K=UqJ B^\eta/T_0$。先按[第 445 轮](445-continuous-arcs.md)分离实变量，损失 $B^{O(\eta)+o(1)}$。再按第 450 轮式 (2)、(3) 写 $j=rml$， $u=md$，保留共同参数 $b/(r^2m)$。在 $r\asymp B^a,m\asymp B^c$ 段，外长度和小模尺度为

```math
 D'=U/m,\qquad J'=J/(rm),\qquad
 \log_B K=s+x+y-t_0+\eta+o(1).
```

$J'$ 不足一按一计。 $D'\gg B^{36}$， $30<s+x+y-t_0<37.31$。[第 449 轮](449-mixed-pairs.md)的证明仍适用。其第一次截频比 $H/q$ 和第二次碰撞比 $HR/N$ 均为 $O((J')^2/D')\ll B^{-14}$，这里 $R$ 仅指该轮式 (4) 的差分子长度。 $H\gg q/D'$，且 $K\le B^{37.4}$， $K^{3/2}/\sqrt q\le B^{13.61}$，在单素数倒数能量与其后的 $B^{11}$ 放宽中均有余量。

将 $D'J'K$ 乘回 $T_0/(U\sqrt{qJ})$、 $r^{-3/2}m^{-1/2}$，除以 $qJ^2$ 并计入 $r,m$ 的个数，公共指数为 $p=s-(x+y)/2-3(a+c)/2$。第 449 轮式 (1) 三项开方后分别给出

```math
 \begin{aligned}
 p-(y-a-c)/2 &< -0.19,
 \\ p+(x/2-s+c)/2 &< -0.09,
 \\ p+\big((x+11)/2-3(s-c)/4-(s+x+y-t_0)/2\big)/2 &< -0.0124 .
 \end{aligned}
```

第三项化为 $3s/8-x/2-3y/4+t_0/4+11/4-3a/2-9c/8$。以上略去 $O(\eta)+o(1)$。这一步是固定 $q$ 的估计，合计 $q$ 正好得到所需归一化。

## 合计和扣除

五个倍比变量只花固定对数幂，两个符号分开。每盒 $(qj)^{-2}\ll(QJ)^{-2}$，再用 $\sum_{w\le n}\tau(w)^{24}/w\ll(\log(2n))^{2^{24}}$。选充分小的 $\eta$，即得 (1) 第一式，仍允许逐模上确界。

在原支集上每边都小于素数 $q$，所以 $S(c)$ 恰为带单位限制的全和。设 $A_0,A_1$ 分别为其中无、有窗口约数的部分。由线性性

```math
 A_0-S(v_-)=S(v_+)-A_1 .
```

单独的 $v_\pm$ 仍要保留大素数核在零处的值。[第 302 轮](302-divisor-window.md)可用共同上端点，三者乘积至多 $8B^{112+900\delta}\le B^{112.02}$，故如第 303 轮有 $\mathcal A(A_1)\ll B^{-0.15+o(1)}$。逐模两个绝对值上确界之差的模至多为右边两项绝对值上确界之和，得 (1) 第二式。没有对已筛权套用三维泊松。下一步保留方差中随实频率增长的项，检验较小分母能否具有更宽的窗。

[NeighbourhoodArcs.lean](../lean/NeighbourhoodArcs.lean) 的 `B33.bnhdz_box`、`B33.bnhdz_spread`、`B33.bnhdz_trunc`、`B33.bnhdz_cost`、`B33.bnhdz_margins` 核验有理指数的邻域、方差范围、截频、两次缩短的系数及三项余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/NeighbourhoodArcs.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析归约未形式化，完整命题未证。
