# 行列和与逐行指数和能否检出负偏差

**第 33 轮，2026-12-14。** 用[上轮](032-recursive-signs.md)的两族短商检验[第 31 轮](031-local-model.md)的比较方法。即使有逐项趋零的相对误差、精确行列和、每行在全部线性相位下的强抵消，仍不足以推出带符号下界。下面的构造是非负实数矩阵，不能据此判定真实素数对存在负偏差。

## 一个矩阵反例

对每个充分大偶数 $n$，取 $N=n$， $L=\log N$，沿用上轮的 $\eta$。设 $B=\lfloor n^{1/3}\rfloor$， $C=C_U$， $e(t)=\exp(2\pi i t)$， $1\le a,b\le B$。以局部密度给出的非负比较矩阵为基准，

```math
P_{ab}=\frac{n}{ab}S(a,b;n).
```

存在实对称矩阵 $\Delta$，满足

```math
\begin{aligned}
&|\Delta_{ab}|\ll L^{-2\eta}P_{ab},\qquad P_{ab}+\Delta_{ab}\ge0,\\ &\Delta_{1b}=0,\qquad \sum_b\Delta_{ab}=0,\\ &\sup_{I,\theta}\left|\sum_{b\in I}\Delta_{ab}e(b\theta)\right|
\ll_A\frac{n}{a}L^{-A}\qquad(A>0),\\ &\sum_{a,b} C(a)C(b)\Delta_{ab}=-4n+o(n).
\end{aligned}
\qquad (1)
```

这里 $I$ 遍历任意区间， $\theta$ 遍历全部实数。这个矩阵保留每个局部零项和普通哥德巴赫所在的整条边。用加性正交可知，第三行也控制任意单个剩余类与区间交集上的和，模数没有上限。相位、区间、模数、剩余类都可以逐行选取。

## 先在两族上匹配指数和

用上轮的 $V,D,j_i,Z_i,a_i,h_i$ 与 $\mathcal A_\sigma$。在两个符号族上分别构造概率权 $u_\sigma$，满足

```math
u_\sigma(a)\ll\frac1{aL^\eta},\qquad
\sup_{I,\theta}\left|\sum_{a\in I}(u_+(a)-u_-(a))e(a\theta)\right|
\ll_A L^{-A}.
\qquad (2)
```

保留上轮从第 $1$ 层开始的全部选择，包括 $Z_1$，在第 $0$ 层也先固定 $r,s$。给每组这样的公共参数以质量 $1/(a_1rs)$。总质量 $Q$ 满足

```math
Q\gg L^{1+\eta}.
\qquad (3)
```

确实，固定 $j_1,a_1$ 后， $r,s$ 的倒数和乘积 $\gg\log V/\log Z_1\gg L/j_1$。其余各层沿用上轮式 (4)。按长度求和时，第零层的常数可以不同，但它只出现一次，故 $Q\gg L\cdot 2^D$。

按所求符号与 $\mu(r)$，一边取 $s'=1$，另一边在 $[V^{0.19},V^{0.20}]$ 的素数上按 $1/s'$ 归一化。写 $k=a_1rss'$， $X=VZ_1$，最后取素数 $t$， $X\le kt\le1.2X$，附加权

```math
\frac{\log t}{t\log(1.2)} .
```

由[第 9 轮式 (7)](009-balanced-cutoff.md)，这个末端总权为 $1+O_H(L^{-H})$，对任意固定 $H>0$ 一致，因为 $t>V^{0.51}$。先除以 $Q$，最后各自归一化只需再乘 $1+O_H(L^{-H})$。由上轮的唯一分解，每个 $a=kt$ 只出现一次，且 $s'$ 的归一化常数有正下界。故点质量 $\ll L/(Qa)$，得到 (2) 的第一部分。

## 相位的一致性

每个 $j_1$ 对应一个区间 $[X,1.2X]$，按区间分别对 $\theta$ 作有理逼近。令 $R=L^P$，其中 $P$ 可以依赖 $A$。取互素的 $c,d$ 满足 $1\le d\le X/R$， $|\theta-c/d|\le R/(dX)$ 且 $|\theta-c/d|\le1/d^2$，这由阶数 $\lfloor X/R\rfloor$ 的 Dirichlet 逼近给出。

若 $d\le R$，令 $\beta=\theta-c/d$。所有 $k$ 的素因子都大于 $R$。按[第 13 轮式 (2)](013-both-signs.md)证明中的小模素数估计，分部求和后有

```math
\sum_{\substack{t\ {\rm prime}\\ kt\in I\cap[X,1.2X]}}
\frac{\log t}{t\log(1.2)}e(kt\theta)
=\frac{\mu(d)}{\varphi(d)\log(1.2)}
\int_{I\cap[X,1.2X]}e(\beta x)\frac{dx}{x}
+O_{H,P}(L^{-H}).
```

这里先对 $\log t$ 权使用任意次对数节省，再乘 $e(\beta kt)/t$，额外的振荡只损失 $O(1+R)$。积分与 $k$ 无关，因而选择 $s'$ 后两边主项相同。按公共参数的质量求平均，误差仍为任意次对数小量。

若 $d>R$，两边分别估计。在固定 $X$ 和符号下，每个 $k$ 的表示仍唯一。因为 $k$ 的不超过 $Z_1$ 的素因子给出 $a_1$，余下按大小分出 $r,s,s'$。所以除去常数和 $Q^{-1}$，求和形如

```math
\sum_k\frac{\alpha_k}k
\sum_{\substack{kt\in I\cap[X,1.2X]\\t\ {\rm prime}}}
\frac{\log t}t e(kt\theta),\qquad |\alpha_k|\ll1 .
```

对 $K < k\le2K$，令 $T=X/K$。两长度都 $\gg V^{0.14}$。对 $k$ 用柯西，展开平方，固定 $t_1,t_2$ 时的 $k$ 在一个区间上。用几何和估计后，该块绝对值的平方至多为常数乘

```math
\frac{L^2}{KT}\left(K+\sum_{1\le h\le 2T}
\min(K,\Vert h\theta\Vert^{-1})\right)
\ll L^3(1/T+1/K+1/d+d/X).
```

最后一步按第 13 轮的间距证明。求和于 $O(L)$ 个倍比块和 $O(L)$ 个 $j_1$，即使略去 $1/Q$ 也只有 $O(L^{7/2}/\sqrt R)$。取 $P>2A+10$ 即得 (2)，归一化的误差也可吸收。

## 只调整局部允许的四格

按 $u_+,u_-,u_+,u_-$ 独立抽取 $a_+,a_-,b_+,b_-$，记 $G$ 为四个整数两两互素且都与 $n$ 互素的事件。由上轮的粗糙度和 (2)，对任意 $m\le n^4$，

```math
\Pr((a_\sigma,m)>1)\ll L^2\exp(-c\sqrt L).
```

故 $\Pr(G)=1-o(1)$。更重要的是，固定四个位置中的任一位置取某个与 $n$ 互素的支持点，其余三个位置使 $G$ 失败的概率仍有上述界，差一个绝对常数。

写 $\delta_x$ 为点质量， $v_a=\delta_{a_+}-\delta_{a_-}$， $v_b=\delta_{b_+}-\delta_{b_-}$，取

```math
\Delta=-n\,\mathbb E[\mathbf1_G v_a v_b^{\mathsf T}].
```

交换两个独立同分布的有序对得对称性。每个外积的行列和都为零。支持上 $P_{ab}\ge n\mathfrak S(n)/(ab)\gg n/(ab)$，又 $|\Delta_{ab}|\ll n/(abL^{2\eta})$，故满足相对误差和非负性。

固定一个与 $n$ 互素的行指标 $a$。若去掉 $G$，该行等于 $-n(u_+(a)-u_-(a))(u_+-u_-)^{\mathsf T}$。恢复 $G$ 改动这一行的绝对和至多为 $O((n/a)L^2\exp(-c\sqrt L))$，由前述条件概率界得到。不与 $n$ 互素的行恒为零。因此 (2) 给出逐行相位估计。最后每一对的两点上 $C$ 分别等于 $1,-1$，每个保留的外积在双侧用 $C$ 测试时恰得四。于是总改动为 $-4n\Pr(G)$，证明 (1)。

## 严格核验范围

[MatchedRows.lean](../lean/MatchedRows.lean) 中 `B33.test_delta`、`B33.row_change`、`B33.change_test`、`B33.signed_change` 核验两点差、零行和、一般双线性测试和负四倍的精确恒等式。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/MatchedRows.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。概率权的解析估计尚未形式化。真实矩阵由同一批素数和方程 $ap+bq=n$ 决定，构造没有满足这一额外要求。
