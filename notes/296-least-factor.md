# 按右标记提高左商的粗数门槛

**第 296 轮，2026-12-16。** 对原截断 $U=\lfloor n^{1/16}\rfloor$，在右标记 $q$ 低于 $n^{15/32}$ 一段对数幂时，可以对每个 $q$ 分别把左商换成粗数。门槛还可随 $q$ 提高。所用权可以依赖左标记与左商中所有较大的素因子。以下为纸面推导。

## 逐个右标记的值层

设 $L=\log(2n),\ \omega=\log L,\ H_0=\exp(\omega^2),\ B=\lfloor n^{1/3}\rfloor$。令 $p,q$ 是素数， $n^{7/16} < p\le n/(B+1),\ q>n^{7/16}$。对左商 $a$ 记

```math
C_X(a)=\sum_{\substack{d\mid a\\d\le X}}\mu(d),\qquad
a^{\ast}=\prod_{\substack{r\mid a,\ r\ {\rm prime}\\r>n^{0.080}}}r^{v_r(a)} .
```

这里 $X$ 表示实际截点。取 $P^-(1)=+\infty$。给定 $A,K>0$ 与任意预先指定的权 $|w(p,b)|\le L^K\tau(b)^K$。取[上轮](295-row-means.md)的右商权族 $\mathcal V$，含完整截断莫比乌斯和及幂区间权。设

```math
H_0\le X\le W\le\min(n^{0.080},n/(q^2L^{2D})). \qquad (1)
```

存在 $D=D(A,K)$ 使对每个充分大的整数有

```math
\boxed{
\sum_q \max_{X,W}
\sum_{z\ne0}(1+|z|)^K
\max_{I,J,\ V\in\mathcal V}
\left|
\sum_{\substack{pa+qv=n,\ a,v>B\\p\in I,\ v\in J\\ P^-(a)\le W,\ C_X(a)=z}}
w(p,a^{\ast}) V(v)
\right|\ll_{A,K} n L^{-A}.}
\qquad (2)
```

$I,J$ 是两个独立区间，只有 $V$ 在权族中取值。若 (1) 为空，该 $q$ 不计。所有对数权可通过增加 $A,K$ 吸收。允许 $p>q$，也可以只取负值层。

因此在不分层的和中，允许在每个 $q$ 上作如下替换，仍然是先逐 $q$ 取绝对误差再合计：

```math
C_X(a)\quad\longrightarrow\quad \mathbf1_{P^-(a)>W} .
\qquad (3)
```

因为 $P^-(a)>W$ 时 $C_X(a)=1$。取 $X=U,\ W=n/(q^2 L^{2D})$ 与 $n^{0.080}$ 的较小者，即可覆盖 $q\le n^{15/32}L^{-D}$。例如 $q\le n^{0.462}$ 时，可统一取 $W=n^{0.075}$。这段已经进入[第 76 轮](076-full-threshold.md)留下的标记范围。与[第 275 轮](275-sign-fibres.md)相比，这里的绝对值取在另一枚标记上，并可对不同 $q$ 改变两侧截点，但 $q$ 上界更低。

## 没有命中短素因子的代价

按[第 293 轮](293-affine-bands.md)的思路只从 $a$ 中取一枚素因子。先定足够大的常数 $F$，把 $|z|$ 截到 $L^F$，并在分离前去掉 $\tau(a)>L^F$ 的点。固定 $pa$ 后，所有 $p,q$ 的表示数至多 $\tau(pa)\tau(n-pa)$，每个表示在所选截点下只属于一个值层。连同权在内仍只有约数和对数的固定次幂，故删项按约数矩可任意省对数。下文取 $L^F\ge2$。

置 $Y=L^C$，常数 $C$ 稍后取。令 $s$ 为 $a$ 中所有不超过 $Y$ 的素因子按重数所成的乘积。若 $P^-(a)\le W$，但 $(Y,W]$ 中没有 $a$ 的素因子，则 $s>1$。这时 $a/s$ 的素因子都超过 $W$，若 $s\le X$ 就有

```math
C_X(a)=\sum_{d\mid s}\mu(d)=0 .
```

所以未命中且有贡献时，必有 $s>H_0$。对每个固定 $C$ 和任意 $P>0$，这种 $pa$ 的个数为 $O_P(n L^{-P})$。实际用 $\delta=(\log\omega)/(2C\omega)$，由正项放大得上界

```math
n H_0^{-\delta}\prod_{\substack{r\le Y\\r\ {\rm prime}}}
(1-r^{-1+\delta})^{-1}.
```

乘积的对数为 $O_C(\sqrt\omega\log\omega)$，用 $r^\delta\le\sqrt\omega$、素数倒数和及高次项一致收敛即可。前因子的对数节省是 $\omega\log\omega/(2C)$，超过任意固定倍数的 $\omega$。此处 $C$ 可先取得很大，再令 $n$ 足够大。删点的权由同一约数矩估计吸收。

## 每一行只需两个可变的截点

对余下的 $a$，令 $t$ 为大于 $Y$ 的最小素因子，则 $t\le W$。去掉 $t^2\mid a$，对应的 $pa$ 仅有 $O(n/Y)$ 个，取 $C$ 足够大即可。写 $a=tk$，并记 $r(k)$ 为 $k$ 中超过 $Y$ 的最小素因子，没有时取无穷大。所有首次命中条件等价于

```math
Y < t\le W,\qquad t\ {\rm prime},\qquad t < r(k).
```

此时 $a^{\ast}=k^{\ast}$， $\tau(a)=2\tau(k)$，且

```math
C_X(a)=C_X(k)-C_{\lfloor X/t\rfloor}(k) .
```

这包括 $t>X$ 的情形，第二项为零。对每个 $q$ 固定使 (2) 达到最大值的 $X,W$，对每个 $q,z$ 固定区间和右权。按 $T < t\le 2T$ 切段，从 $T=Y$ 开始。每个 $t,q$ 上可用三角不等式。若有贡献，就有 $q\le\sqrt{n/T}L^{-D}$。故可尝试[第 295 轮式 (1)](295-row-means.md)，取长变量 $m=pk$。这里必须先把 $p,k$ 端从 $t,q$ 端分开。

对固定 $z$，列举 $z_1-z_2=z$， $|z_1|,|z_2|\le L^F$，要求 $C_X(k)=z_1$ 和 $C_{\lfloor X/t\rfloor}(k)=z_2$。给定 $k$，函数 $x\mapsto C_x(k)$ 在整数 $0\le x\le n$ 上至多有 $\tau(k)$ 次跳变。故两个条件分别为 $x=\lfloor X\rfloor$ 或 $x=\lfloor X/t\rfloor$ 落在至多 $\tau(k)+1$ 个区间的并内。对每个整数变量单独使用[第 47 轮](047-row-intervals.md)的有限傅里叶展开。归一化后总包络各 $O(L)$，留在 $k$ 上的系数各为 $O(1+\tau(k))$。相位仅依赖 $t,q$ 和选定的层。

$p\in I$ 在 $p$ 上展开， $tk>B$ 与 $t < r(k)$ 的交集在 $t$ 上展开，各再付 $O(L)$。条件 $v>B,\ v\in J$ 已是逐对的区间，无须分离。剩下的 $2\tau(k)\le L^F$ 与 $w(p,k^{\ast})$ 都放在长端。固定所有频率后，合并 $m=pk$ 的至多 $\tau(m)$ 种表示，长权平方和至多为 $(n/T)L^{O_K(1)}$。短端所有相位和 $t\le W$ 的条件均可在逐对绝对值中去掉。

层数、坐标数、倍比段数和展开的代价都是固定对数幂，先据此选上轮所需的精度，再选 $C$ 至少为该轮下限指数的两倍，最后选 (1) 的 $D$。尾和的估计对这些固定参数均成立。这就证明了 (2)。

## 核验范围和剩余区域

[LeastFactor.lean](../lean/LeastFactor.lean) 的 `B33.least_insert`、`B33.least_vanish` 直接核验了截断莫比乌斯和的拆分与未命中时的消去条件。`B33.least_budget`、`B33.least_rankin` 核验长度比较和光滑尾的指数不等式。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/LeastFactor.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化。(3) 在左侧只留下正权，但右商权仍变号。对原截断 $U$，超过 $n^{15/32}L^{-D}$ 的部分也未由此处理。下一步检验能否借右商权的一个因子，在较大 $q$ 上恢复左侧的短平均。
