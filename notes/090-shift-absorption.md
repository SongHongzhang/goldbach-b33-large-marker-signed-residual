# 把移位的一部分送入差值指标

**第 90 轮，2026-12-15。** [第 87 轮](087-rough-markers.md)中两个缺口的最坏长度是 $0.23755$。在固定移位有适当约数时，先对差值系数补零，就能把整个缺口分支消去。另一个办法是在四次矩里利用移位平方的约数。以下均为纸面推导。

## 两个适用范围

沿用第 87 轮的区域和组合权。对 $1/2 < \rho < \alpha$，有以下两种情形。每行满足一种约数条件即可， $B$ 为正整数。

| 约数条件 | 标记指数和 |
| --- | --- |
| $B\mid n,\quad n^{0.027}\le B\le n^{0.073}$ | $1.0468 < \alpha+\rho\le1.05$ |
| $B\mid n^2,\quad n^{1.047}\le B\le n^{1.063}$ | $1.0468 < \alpha+\rho\le1.049$ |

在对应区域内，[第 86 轮](086-asymmetric-markers.md)式 (2) 仍成立。即每个标记换成两个有序素因子，两侧共乘 $1/4$，保留两个标记的对数、两个莫比乌斯系数和 $S>0.82030,\ T>0.99999$。只需四素因子计数。误差为任意固定 $J>0$ 下的 $O_J(n\log^{-J}(2n))$，逐个满足相应条件的充分大整数成立。

令 $h=\alpha+\rho+\xi+i-1$，其中 $\xi,i$ 是两除数 $d,j$ 的指数。用 $u$ 表示四素因子的最小指数。第一行固定任一合适的 $B$，令 $\beta=\log_n B$，还可同时只保留

```math
\begin{aligned}
C_\beta(h,u)&=\frac{h-1}2+\frac32u+\frac7{128}(1-\beta)
+\frac14\max\left(0,\frac{1-\beta}2-2u\right)\\ &\qquad{}+\frac12\max(0,h+\beta-u)>-0.00001 .
\end{aligned}
\qquad (1)
```

于是 $u>0.23755$。若 $0.049\le\beta\le0.051$，则 $u>0.24030$。

## 在谱分解以前换元

沿用[第 61 轮](061-spectral-average.md)式 (1)。将该式的差值权暂记为 $b_\nu$。移位 $z$ 整除 $n$。若 $B\mid n$，置

```math
D=(z,B),\quad z_1=z/D,\quad N_1=DN,\quad
b'_{D\nu}=b_\nu,\quad b'_j=0\quad(D\nmid j).
```

因为 $Bz_1=[B,z]\mid n$，有 $z_1\mid n/B$。等式 $z_1(D\nu)=z\nu$ 同时保持了克洛斯特曼和与光滑权的自变量。新权的二范数不变， $z_1N_1=zN$，且 $(F,z_1)\mid (F,z)=G$。于是可将该轮的谱因子 $\mathcal P$ 换成

```math
\left(1+\frac{M^2}F\right)^{1/4}
\left[\left(\frac nB\right)^{7/32}
\left(1+\frac{\sqrt{Gn/B}}F\right)\right]^{1/4}
\left(1+\frac{GBN}F\right)^{1/2}.
\qquad (2)
```

这一步使用原估计允许第二端有任意复系数的条件。没有要求 $B$ 与 $n/B$ 互素。三种谱都已包含在原估计内，旧形式的缩放也没有改变。

## 从谱因子到相对指数

暂以 $u$ 表示内组总指数。按[第 71 轮](071-paired-factors.md)把模数按大小排序， $PA\ge WV$，右内尺度改记为 $V$。左、右两副本的公因子记为 $c,d_0$， $H=PAWV/z$。沿用该轮的删项、光滑分离和小损失约定。除去 $n^{O(\eta)+\epsilon}$ 的影响，

```math
G\ll n^{4\eta},\quad F\asymp\frac{(AV)^2}{cd_0},\quad
\frac{M_\ast^2}F\ll\frac{c}{d_0},\quad
\frac{N_\ast}F\asymp\frac H{AV}.
```

在 $u\ge h+0.00003$ 时，原来固定公因子的系数含有

```math
(cd_0)^{-5/2}\left(1+\frac{Hcd_0}{AV}\right)\ll(cd_0)^{-3/2}.
```

式 (2) 中两个四次根各至多再花 $(cd_0)^{1/4}$，末项的 $N_\ast/F$ 没有公因子损失。故仍只需两次调和求和。频率变短时用第 71 轮的两个长度比吸收小参数损失。其余部分为 $HAV/\sqrt{PW}$ 乘式 (2) 在相应上端的界。由 $AV=n^{u+O(\eta+1/\log n)}$ 得相对指数正是 (1) 左端。

对 $h\le0.175$ 和第一行的 $\beta$，有

```math
C_\beta(h,u)\le-0.00011\quad(u\le0.23755).
```

事实上它随 $h,u$ 单调不减，随 $\beta$ 凸。取 $h=0.175,\ u=0.23755$ 后，只需检验两个端点。对 $\beta\in[0.049,0.051]$ 和 $u\le0.24030$，同理得 $C_\beta(h,u)\le-0.00004$。

## 用移位平方的约数

第二行写 $B=n^{1+\beta}$。回到第 61 轮式 (5) 的 Maass 新形式，固定新水平 $L\mid F$、旧形式的缩放和 $a\mid z$。取 $w_f=|c_f(1)|^2$， $K\ge1$ 为谱参数上限。由主特征 Hecke 关系，

```math
\lambda_f(a)^2=\sum_{\substack{k\mid a\\(k,L)=1}}\lambda_f(v),
\qquad v=(a/k)^2.
```

此时 $v\mid n^2$。写 $b=(v,B),\ c_1=v/b$，则 $c_1\mid n^2/B$。再反演一次，

```math
\lambda_f(v)=\sum_{\substack{m\mid(b,c_1)\\(m,L)=1}}
\mu(m)\lambda_f(b/m)\lambda_f(c_1/m).
```

在整除 $L$ 的素数处直接相乘。两次展开一共只有约数级项。对这些项用柯西，对 $b/m$ 用第 61 轮的逐点界。因 $c_1/m\mid z^2$，有 $(F,c_1/m)\le G^2$。对 $c_1/m$ 用[单指标估计，引理 G](https://arxiv.org/pdf/2404.04239#page=17)。这里只需把固定 $L$ 的未缩放新形式按水平 $F$ 归一化，补成同一水平的正交基，参见[旧空间的分解](https://arxiv.org/pdf/2005.13915#page=8)。得

```math
\sum_f w_f|\lambda_f(a)|^4
\ll_\ast B^{7/32}\left(K^2+\frac{G\sqrt{n^2/B}}F\right).
```

这里允许 $(PnK)^\epsilon$ 损失， $P$ 用第 61 轮的定义。其它两个矩不动。全纯谱与连续谱仍直接用该轮的二次矩，两者均无需大移位的幂次损失。故在与上节相同的公因子预算下，相对指数现在可取

```math
\frac{h-1}2+\frac32u+\frac7{128}(1+\beta)
+\frac14\max\left(0,\frac{1-\beta}2-2u\right).
```

当 $h\le0.174,\ u\le0.23655,\ 0.047\le\beta\le0.063$ 时，它至多为 $-0.00004$。第二行可以涵盖从平方中取出一个约为 $n^{1.05}$ 的素数平方，而 $n$ 本身没有第一行所需约数的情形。

## 消去含缺口因子的配对

回到第 87 轮粗数换权后的中心化和。若配对含 $X$ 或 $Y$，取首个这样的位置，指数记为 $l$。第一行条件下，取 $X$ 和两个除数，或 $Y$ 和任一除数，得

```math
h+0.00005 < u < 0.23755.
```

第二行条件下对 $X$ 以 $0.11155$ 为界，不超过时加两个除数，超过时加一个。对 $Y$ 以 $0.17405$ 为界，不超过时加一个，超过时不加。这样 $h+0.00005\le u\le0.23655$。比较和选择按[第 60 轮](060-swap-means.md)分离，只涉及固定有限个有理幂乘积比较。

两行的碰撞都有余量，零频用第 86 轮的 $2h-\min(\alpha+\xi,\rho+i)\le-0.2125$。因上述非零频估计，所有含缺口的项均省固定幂次。剩下的 $A(p)A(q)$ 用第 87 轮的 $S,T$ 裁剪。第一行再把最小素因子放入内组，已知其指数超过 $0.23280$，故碰撞仍有余量。由新估计可加上 (1)。两行剩余项的最小指数都超过原来的 $Z$ 下端 $0.23275$，不必另加这个限制。

从头到这里均在计数减密度的和上操作。只对原权和最终保留项恢复计数。后者有 $\xi+i>0.05310$，且固定四素因子及较小除数后， $S,T,C_\beta$ 随较大除数单调不减。故较大除数仍为下端至少 $n^{0.02655}$ 的区间。[第 77 轮的密度估计](077-four-primes.md)适用，端点代价与第 87 轮相同。

## 核验范围

[ShiftAbsorption.lean](../lean/ShiftAbsorption.lean) 核验补约数、换元与有限二范数、第一行内组选择、两项谱预算、单调性及平方指标的公因子界。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ShiftAbsorption.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计与四素因子归约未形式化。两种约数条件均不覆盖 $n=2p$ 且 $p$ 为充分大素数的情形。下一步直接研究差值系数的同余结构。四素因子计数和其它区域的合计下界仍未证。
