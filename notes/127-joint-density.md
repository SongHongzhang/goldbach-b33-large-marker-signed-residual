# 短因子和同侧除数可联合赋权

**第 127 轮，2026-12-16。** 沿用[第 115 轮](115-wide-correction.md)的区域 $\Omega$，包含在 $0.507 < \rho < \alpha,\ \alpha+\rho\le1.0855$ 内。记 $L=\log n$， $U=\lfloor n^{1/16}\rfloor$。写 $B(X,Y)$ 表示在 $(p,q)\in\Omega,\ d,j\le U$ 上将 $X(p,d)Y(q,j)$ 乘以 $pdk+qjl=n$ 的正整数解数后求和。把解数改成

```math
\frac{ng}{pdqj}\mathbf1_{g\mid n},\qquad g=(pd,qj)
```

得到 $\mathcal D(X,Y)$。置 $P(p,d)=\mu(d)(\log p)\mathbf1_{p\ {\rm prime}}$，并取

```math
A(p,d)=\sum_{rw=p} a(r,d)F(\log r,\log w).
```

$F$ 是固定多项式。实系数 $a$ 可依赖 $n$，由 $\tau(rd)$ 和 $L$ 的固定次幂控制，已经包括完整除数的权。下列各类可以作固定有限和。

* $r\le n^{0.12495}$，系数是两个独立约数级系数的乘积，可另乘固定有限个有理幂乘积比较的指示函数。
* $r\le n^{0.06655}$，系数任意。
* 在 $\log_n p-\log_n q+\log_n d\ge0.00005$ 的区域， $r\le n^{0.12495}$，系数任意。使用这一条时把该限制直接放在改权项上，右侧改权时交换角色。

对侧独立取同类的 $C$。对任意固定 $J>0$，逐个充分大的整数有

```math
\boxed{\displaystyle B(P,P)=B(P-A,P-C)-\mathcal D(A,C)+O_J(nL^{-J}).}
\qquad (1)
```

特别地只改一侧无需补偿。换成原素数计数时商下限的误差按[第 69 轮](069-twin-marker.md)处理。

## 两个窗口一起使用

先估计 $B-\mathcal D$。按第 69 轮对称平滑，对数级或约数级权的两端代价仍省幂次。两边同时改权时直接取两个 $w$ 作[第 111 轮](111-oriented-pair.md)的两次完成。外部指数和至多 $2(0.12495+0.0625)=0.3749$，两个自由数指数都超过 $0.38205$，不要求拆开 $r,d$。

只改一侧，对侧按[第 125 轮](125-mixed-marker.md)展开素数权。可分离情形沿用其证明，完整除数系数的抵消只用于最后的密度。新比较通过有限乘积比较分离，换商时按[第 112 轮](112-swap-quotient.md)在自由变量上处理跳点。对任意联合权，以下始终将 $r,d$ 当一个因子，固定乘积时各表示保留至分离比较之后，合并只花约数界。

两标记指数记作 $m,q_0$，完整除数指数为 $D,I$。记

```math
\begin{aligned}
s&=\log_n r,\quad S=s+D,\quad h=m+q_0+D+I-1,\\ v&=|m+D-q_0-I|,\quad T=\min(0.2631,0.24995+v/4),\\ h_1&=q_0-m+s+I,\quad \delta=0.00005.
\end{aligned}
```

令 $l$ 为对侧任一标记子积的指数。候选内组为 $u=l+\lbrace 0,I,S,S+I\rbrace$ 中任一项，按固定顺序选首个命中者。原窗口 $[h+\delta,T]$ 用[第 114 轮](114-retained-root.md)。若 $m-q_0+D\ge\delta$，单取 $S+I\le0.24995$ 即可。未命中时 $s < 0.08555$， $S+I < 0.21055$，又 $S+I-h_1\ge\delta$，按[第 122 轮](122-wide-swap.md)第一种换商删除。

余下只需 $s\le0.06655$， $m-q_0+D < \delta$。交换 $w$ 和同侧商后，新碰撞指数 $h'\le h_1 < 0.20055$。有 $h_1+\delta\le u < h+\delta$ 时，在新模数上取同一内组，原商留在外组。两外组指数分别至少为 $0.359-O(\eta)$ 和 $0.507-0.21055$。两模数较小指数至少 $0.4215-O(\eta)$，故 $2h'$ 减它仍有余量，且

```math
(1+0.20055)/2+0.21055 < 0.8203125.
```

第 122 轮的分组、边带及两份密度比较适用。特别是 $w$ 和原商的调和步长仍相同。于是所有剩余候选都避开 $[H,T]$， $H=\min(h,h_1)+\delta$。

因 $H\le0.2006$， $v>I-\delta$，有 $H+I\le T$。所以任何 $l\le T$ 都有 $l+I < H$。同理若 $l+S\le T$，则 $l+S+I < H$。把子积分为

```math
\begin{array}{ll}
G:& l+S\le T,\quad l < 0.08555-s,\\ X:& l\le T < l+S,\quad 0.1209 < l < q_0-m+s+\delta < 0.13810,\\ Z:& l>T.
\end{array}
```

出现任一 $X$ 时，利用 $0.24995 < l+s+D$ 得 $s>0.0534,\ q_0>0.5613$。所有单枚 $G$ 指数之和 $g_0 < 0.08555-s$。否则首个越过或达到该界的前缀小于 $0.1711$，只能为 $X$，但这时前缀又小于 $2(0.08555-0.0534)$。加上全部 $G$ 后任一单枚 $X$ 仍在 $X$ 中。

没有 $Z$ 时，四枚或更少 $X$ 连同全部 $G$ 不足 $0.5524$，五枚则超长，没有 $X$ 时更不够。一枚 $Z$ 时至多两枚 $X$，两枚 $Z$ 时没有 $X$。选最长 $Z$ 与 $w$ 作两次完成。外部指数和分别小于

```math
0.06655+0.125+2(0.13810)=0.46775,\qquad
0.08555+0.125+0.5785/2=0.4998.
```

最长位置因指数超过 $0.24995$ 而自由。第 125 轮的两次完成预算仍成立。

## 短端不能直接照搬

取 $m=0.5071,\ q_0=0.5782,\ D=I=0.0624,\ s=0.0852$，对侧四枚自由因子各为 $0.14455$。此时 $h=0.2101,\ T=0.2631$。强制同组的候选为

```math
0.14455k+\{0,0.0624,0.1476,0.2100\},\qquad 0\le k\le4.
```

它们全都避开 $[0.21015,0.2631]$，而拆开后 $0.14455+s$ 命中。换商取加数占比固定在内部，则 $h'=0.2187+o(1)$，超过第 122 轮预算。两次完成在原表示中也有 $\kappa=0.64365$。这只排除强制同组后直接沿用上述判据。

## 恢复密度

在 $\mathcal D(A,P)$ 中以 Ramanujan 和展开 $g\mathbf1_{g\mid n}$。对模数 $c\le n^{0.001}$，先固定两个标记及改权侧的除数。对侧仍有完整的

```math
\sum_{j\le U,\ e\mid j}\frac{\mu(j)}j
\ll_K L^{-K}\tau(e)/e,\qquad e=c/(c,q),
```

见[第 5 轮](005-kernel-decay.md)。在两侧分别按 $c\mid pd$ 和 $(c,q)/c$ 合计调和权，每侧至多再花固定次对数与约数幂，保留各一个 $1/c$。大模数直接对两完整模数用第 69 轮尾界。因此 $B(A,P)$ 和 $B(P,C)$ 均可删。只有 $B(A,C)$ 要补回 $\mathcal D(A,C)$，展开两个差权即得 (1)。

取整个宽区间，记 $V=\iint_\Omega\alpha\rho d\alpha d\rho>0$。只用 $r=1$，两边都取 $(\log p)b(d)$ 形式。考虑 $b_0(d)=\mathbf1_{d=1}$ 与 $b_1(d)=1$。写 $j=0,1$ 表示所用的类型， $A_j$ 表示相应权。置

```math
G(c)=\sum_{t\mid c}\frac{\varphi(t)}t,\qquad
K_j(n)=\sum_{c\ge1}\frac{c_c(n)}{c^2}G(c)^{2j}.
```

则

```math
\frac{\mathcal D(A_j,A_j)}{nL^4(L/16)^{2j}}=V K_j(n)+o(1),
\qquad K_0(n)=\frac{\sum_{d\mid n}1/d}{\zeta(2)},\quad K_j(n)\gg1.
```

确实，小模上 $c\mid pd$ 给 $p$ 的步长 $c/(c,d)$。逐截面调和求和，两标记给 $L^4V$ 乘两个步长的倒数。对每个步长，用下端 $n^{0.507}$ 及分段总变差估计首尾，误差 $O(n^{-0.50})$，包括斜边和对角的开闭变化。合计小模及除数仍省幂次。每侧余下 $1/c$ 乘以

```math
\sum_{d\le U} b_j(d)\frac{(c,d)}d
=\begin{cases}
1 & j=0,\\ (L/16)G(c)+O(\tau(c)\log(2c)) & j=1 .
\end{cases}
```

第二行用 $\sum_{t\mid c}(\varphi(t)/t)\sum_{k\le U/t}1/k$，包括取整。大模及延长尾界同前。对任意固定 $a,b\ge0$，有

```math
\sum_c\frac{|c_c(n)|\tau(c)^a\log^b(2c)}{c^2}
\ll_{a,b} (1+\log L)^{O_{a,b}(1)} .
```

用 $\log^b(2c)\ll_b(\log L)^b c^{1/\log L}$，展开 $|c_c(n)|\le\sum_{e\mid c,\ e\mid n}e$。只剩 $\prod_{\ell\mid n}(1+O_a(\ell^{-1+1/\log L}))$，乘积取素数。到 $L^2$ 为止用[第 9 轮式 (7)](009-balanced-cutoff.md)分部求和，其余至多 $O(L)$ 个。故调和误差经归一化为 $o(1)$。

最后 $K_0$ 由 Ramanujan 和的约数展开直接得出。 $K_1$ 的素数 $\ell$ 处，令 $\nu$ 是 $\ell$ 在 $n$ 中的指数。局部因子只有末项为负，绝对值为

```math
\ell^{-\nu-2}\big(1+(\nu+1)(1-1/\ell)\big)^2 .
```

若 $\nu=0$，至多 $4/\ell^2$，且在二处为 $9/16$。若 $\nu\ge1$，由 $(k+3)^2\le9\cdot2^k$ 取 $k=\nu-1$，奇素数处至多 $9/\ell^3$。在二处， $(\nu+3)^2/2^{\nu+4}$ 随 $\nu\ge1$ 递减，至多 $1/2$。这给出一致正下界。两种例子分别在每侧除以 $L^2$ 和 $L^3/16$ 后仍至少付出线性代价。

## 核验范围

[JointDensity.lean](../lean/JointDensity.lean) 核验扣项恒等式、两次完成的长度、窗口衔接、子积分类的数值界、强制同组的漏例和局部因子的辅助不等式。分组与解析求和为纸面推导。

按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/JointDensity.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化，完整下界尚未证明。
