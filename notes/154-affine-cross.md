# 保留共同截距后可以删去左侧的小素因子

**第 154 轮，2026-12-16。** [上一轮](153-dilation-trace.md)在整个单位群上平移，可能留下指定的例外。本轮在整数区间上保留同一个截距 $n$。两个不同素数只产生一个非零移位。这样可以直接估计带有一枚独立小素因子的左列，包括实际修正项中的某些部分。

## 一条短区间估计

取[第 151 轮](151-one-sided.md)的抵消右列 $B$，在 $1\le m < n$ 外置零。写 $L=\log(2n)$。取 $1\le A\le n^{0.0139}$， $p$ 遍历 $[A,2A]$ 中任意一组素数。设 $|c_p|\le L^C$， $\sum_{1\le v < n/A}|u_v|^2\le (n/A)L^C$。对任意固定 $J>0$，有

```math
\boxed{\displaystyle
\left|\sum_p c_p\sum_{1\le v < n/p}u_v B(n-pv)\right|
\ll_J n\left(A^{-1/2}L^{C_1}+L^{-J}\right).}
\qquad (1)
```

$C_1$ 只依赖固定的权界与表示个数。可保留多项式高度虚幂。有限个有理幂乘积比较按[第 60 轮](060-swap-means.md)分离后使用 (1)，须保证每项中 $u_v$ 独立于 $p$，且上式的二范数界一致。

## 平滑放在平方之前

每个 $m$ 出现在 $m=n-pv$ 中的次数至多为 $\tau(n-m)$。因此由约数矩与柯西，

```math
\sum_{p,v}|B(n-pv)|^2\ll nL^{C_2}.
```

这里及以下只计正整数窗。若只计落在长度 $O(nL^{-D})$ 的端段内的 $m$，再用一次柯西和全段高次约数矩，右边可多乘 $L^{-D/2}$。先把右窗两端平滑，取过渡长度 $nL^{-D}$，极短窗直接删去。用 $\sum_{p,v}|u_v|^2\ll n L^C$，选 $D$ 足够大就能支付这次误差。另删 $p\mid n$ 的至多 $O(L)$ 枚素数，其代价由同一柯西界控制为 $n A^{-1/2} L^{O(1)}$。

写 $B_0$ 为平滑后的列。在 $v$ 上用柯西，需估计 $\sum_v|\sum_p c_p B_0(n-pv)|^2$。相同素数由上面的全段估计支付。对不同素数 $p,q$，证明

```math
\sum_v B_0(n-pv)\overline{B_0(n-qv)}
\ll_J \frac nA L^{-J}.
\qquad (2)
```

这样合计后再乘 $(n/A)L^C$ 并开平方，就得到 (1)。

## 不同素数对应一个固定移位

置 $m=n-pv,\ m'=n-qv$。因 $(p,q)=1$，两个开窗内有精确等价

```math
q m-pm'=(q-p)n \quad\Longleftrightarrow\quad
m=n-pv,\quad m'=n-qv\quad\text{对某唯一正整数 }v .
```

记 $z=(q-p)n\ne0$，特别有 $(pq,z)=1$。将两侧模数 $x,y$ 换成 $qx,py$，变量变成 $qm,pm'$。平滑尺度为 $N=nA$，在该尺度上导数只有对数幂损失。两窗相交后用 $qm$ 作积分变量。

先评估密度。写 $A_B(r)=\sum_{r\mid x}a(x)/x$，其中 $a$ 是右列的模数权。密度系数是

```math
\frac1{pq}\sum_r c_r(z)
 A_B(r/(r,q))\overline{A_B(r/(r,p))}.
```

对 $r\le n^{0.001}$，用[第 150 轮](150-twisted-center.md)及小模整除条件，每侧有任意次对数节省。因 $(r,pq)(r,z)\mid(r,pq|z|)$，用 $|c_r(z)|\le\tau(r)(r,z)$ 后，余下的和满足

```math
\sum_{r\ge1}\frac{\tau(r)(r,pq|z|)}{r^2}
\ll\sum_{d\mid pq|z|}\frac{\tau(d)}d\ll L^2.
```

大模改用 $A_B(r)\ll n^{o(1)}/r$。按 $d\mid pq|z|$ 合计 $d\sum_{d\mid r,\ r>n^{0.001}}r^{-2}$，得 $n^{-0.001+o(1)}$。乘积分长度 $O(N)$，总密度满足 (2)。

## 在外组柯西中保留两个整倍数条件

下面证明计数减密度。不可直接把放大后的模数视为任意权，因为目标尺度是 $n/A$，只有积分尺度 $N$ 的 $A^{-2}$。

先删 $(qx,z)$ 或 $(py,z)$ 超过 $n^\eta$ 的部分， $\eta>0$ 足够小。固定 $x$ 后，若 $p\mid x$，计数与密度均为零。否则 $x\mid n-pv$ 的 $v$ 至多有 $n/(Ax)+1\ll n/(Ax)$ 个，另一列用约数界。密度中只需计 $g=(qx,py)\mid z$，此时 $g=(x,y)$，固定 $x$ 后用 $\sum_y (x,y)/y\ll n^{o(1)}$。对 $y$ 同理。由 $z\ne0$ 的约数界，合计误差为 $(n/A)n^{-\eta+o(1)}$。

沿用[第 71 轮](071-paired-factors.md)的分组证明。只在第二份右列取内组，余因子在 $X$ 带时取它乘完整除数，在 $Y$ 带时只取它。第一份内组为一。固定公因子 $g\mid z$，按该轮分配后，两个外组仍分别是 $q,p$ 的倍数。记两个外组尺度为 $P,W$，内组尺度为 $U$，约去公因子后的第一频率尺度为 $H=PWU/(N/g)$。忽略 $n^{O(\eta)+o(1)}$。

第一泊松提出 $1/H$ 后，对外组用柯西。权的平方和至多为 $PW/(pq)$ 乘小损失，因为只有这么多整倍数对。第二因子才放宽整倍数条件、平滑并完成求和。若这一平方和相对第 71 轮的 $PWU^2$ 有节省因子 $n^{-E}$，则原和的界是

```math
\frac1H\sqrt{\frac{PW}{pq}}\sqrt{PWU^2 n^{-E}}
\ll\frac NA n^{-E/2}.
```

所以只需 $E>2\log_n A$ 且有固定余量。各倍比块的内组长度与外组的乘积限制仍先分离，倍数条件固定不动。

## 代入两个模数的实际长度

全用底数 $n$。记原模数指数为 $a,y_0\le0.573975$， $\lambda=\log_n A$， $u=\log_n U$ 略去小损失， $0.19065\le u\le0.21055$。两个放大后的指数均增加 $\lambda$，而尺度 $N$ 的指数是 $1+\lambda$。置 $h=a+y_0+\lambda-1$， $\beta=\log_n|z|\in[1,1+\lambda]+O(1/L)$。用[第 86 轮](086-asymmetric-markers.md)的第二零频和[第 141 轮](141-period-reflection.md)的非零频估计，三个相对指数为至多

```math
\begin{aligned}
&h-u,\qquad 2h-y_0-\lambda,\\ &\frac{\max(a,y_0)+y_0}2+\lambda+1.5u-(1+\lambda)
+\frac{7\beta}{128}+\frac{(\beta/2-2u)_+}{4}
+\frac{7(1+\lambda-\beta)}{64}.
\end{aligned}
```

三项均至多 $-2\lambda-0.001$，不计小损失。第一项最紧，因为 $-0.0427+3(0.0139)=-0.001$。第三项中平移损失用 $N/|z|$，单指标仍用 $|z|$，不可都换成 $n$。两个外组仍在固定正指数区间， $H/U$ 省幂次。先把 $\eta$ 和谱估计的小损失取到远小于余量，计数减密度便满足 (2)。这样完成了 (1) 的纸面证明。

## 与实际左列的关系

取左模数或商的一个独立素因子 $p$，只要剩余部分在 $v$ 上给出约数级系数，便可用 (1)。特别地，[第 149 轮](149-prime-center.md)左除数 $d=aV$ 的 $[a] < 0.00995$，整个 $a$ 都在这一上端以内。选首枚素因子时要处理重数和大小比较，不能从 (1) 直接推出没有小素因子的那一段也可删除。

## 核验范围

[AffineCross.lean](../lean/AffineCross.lean) 核验移位等价、非零性、密度的公因子整除、三项指数、稀疏外组与开平方前的预算。按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/AffineCross.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化，完整冻结命题未证。
