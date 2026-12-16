# 平方自由小模数上的连续窗估计

**第 450 轮，2026-12-17。** 这里将[第 448 轮](448-phase-variance.md)的整个连续窗估计推广到平方自由小模数。要点是删原点产生的小素因子和外变量的互素条件有不同的缩放。两种缩放都必须保留。

## 结论

取 $Q=B^{85}, J=B^{11}/2, T=B^{112}$，三条边长度 $B^{40},B^{40},B^{32}$。取[第 443 轮](443-numerator-spread.md)的未筛选光滑乘积权 $c_t$， $C(\alpha)=\sum c_t\mathrm e(t\alpha)$。令

```math
 M(\alpha)=\sum_{d\le B^{53.3}}\sum_{a\bmod d}^*
 \sum_{\ell\in\mathbb Z}\psi\left(\frac{T(\alpha-a/d-\ell)}{Z_d}\right),
 \qquad 1\le Z_d\le\min(B^{1.5},B^{106.96}/d^2).
```

$\psi$ 为[第 445 轮](445-continuous-arcs.md)的固定光滑窗。取 $v$ 为 $MC$ 的逆变换。令 $q\sim Q$ 为素数， $j\in(J,2J]$ 遍历任一批平方自由数， $b$ 为共同单位，包括固定有理数在分子分母均可逆的模数上取值。则

```math
 \boxed{\frac1{Q^2J^2}\sum_{q,j}\left|
 \sum_t v(t) K_j^*(bt/q^3)K_q(bt/j^3)\right|\ll B^{-0.01}.}
 \qquad (1)
```

小模核在非单位上取零，大素数核在零点取 $1/q$。宽度按分母预先选择。这里控制的是频带内的配对，频带外仍待证。

分子差部分的证明完全沿用第 448 轮。具体地，平方长度 $\ll B^{106.96+o(1)}$ 与 $j$ 无关，[第 432 轮](432-shared-projection.md)对平方自由 $j$ 成立。立方重数至多 $3^{\omega(j)}$，小模核平方和至多 $j$，两份矩阵平方和的柯西仍给出相对 $B^{-0.02+o(1)}$。下文估计既约分子平均。

## 删原点的代价

如第 445 轮，以 $u$ 表示整除变量。记 $R=qj$。当 $(u,j)=1$ 时，完整和满足

```math
 \begin{aligned}
 &\frac1{\sqrt R}\sum_{x\bmod R}
 K_j^*(bux/q^3)K_q(bux/j^3)e_R(-kx)
 \\ &\qquad=\sum_{\substack{r\mid j\\ (k,R/r)=1}}
 \frac{\mu(r)}{r^{3/2}}\mathcal K_{R/r}\left(\frac{bu}{r^2 k}\right).
 \end{aligned} \qquad (2)
```

确实 $u\le B^{53.3}< q$。在 $p\mid R$ 处令 $c=R/p$，归一化完整变换的主项是 $p\nmid k$ 时的 $\mathcal K_p(bu/(kc^2))$，否则为零。在 $p\mid j$ 处还要减去 $p^{-3/2}$，包括 $p\mid k$ 的情形。选用修正项的素数之积即 $r$，其余参数分母中的 $c^2$ 共同提出 $r^2$。大素数处不删原点，故总零频消失。

在 $t=ux$ 上应用 (2) 后，每个 $u$ 带有 $T/(u\sqrt R)$ 与 $F_u(kT/(uR))$，其中 $F_u$ 如第 445 轮，窗宽可逐分母变化。由[第 447 轮](447-mean-decay.md)，可截到实参数绝对值不超过 $O(B^\eta)$，高频误差仍相对小于 $B^{-10}$，因为 (2) 右边由素模 Weil 界和约数界至多 $B^{o(1)}$。 $u\le B^{47}$ 直接相加相对不超过 $B^{-1+O(\eta)+o(1)}$。

## 互素条件的代价

在余段取 $u\asymp U=B^s$， $47\le s\le53.3$。取足够小的固定 $\eta>0$，频率截点

```math
 K=B^{s-16+\eta}
```

允许常数倍。按第 445 轮在 $kJ/(Kj)$ 上展开光滑权，所需绝对系数和为 $B^{O(\eta)+o(1)}$。依赖 $u$ 的权和依赖 $j,k$ 的权因而分开。现在固定 $r$，保留 $(u,r)=1$。以

```math
 {\bf1}_{(u,j/r)=1}=\sum_{m\mid(u,j/r)}\mu(m)
```

展开其余条件，写 $j=rm l$， $u=md$。平方自由性保证 $r,m,l$ 两两互素。每项原有 $(k,qml)=1$。这时

```math
 \mathcal K_{qml}\left(\frac{bmd}{r^2 k}\right)
 =\frac{\mu(m)}{\sqrt m}
 \mathcal K_{ql}\left(\frac{bd}{m r^2 k}\right). \qquad (3)
```

在 $m$ 处，二阶和取零参数的普通值。余下模数上参数再除以 $m^2$，与分子的 $m$ 约去一个。注意 (3) 的 $\mu(m)$ 恰与容斥的 $\mu(m)$ 相消。固定 $r,m$ 后， $(d,r)=1$ 只约束外权， $(k,m)=1$ 只约束内权，剩余二阶和有共同单位 $b/(mr^2)$，并允许 $(d,l)>1$。

另以五组模数 $(q,j)=(7,6),(7,10),(11,15),(7,30),(11,21)$， $b=-1$， $1\le u < q$，全部模 $R$ 的 $k$，将直接变换和两次展开后的和比较。共 5892 组，最大绝对偏差小于 $4\cdot 10^{-15}$，包括 $u$ 不互素时容斥复原为零的部分。

## 合计两种缩短

应用[第 449 轮式 (1)](449-mixed-pairs.md)，其外长度和小模数尺度分别为 $D'=U/m$， $J'=J/(rm)$。后者不足一时按一计，两者只差常数。因 $m\le 2J$，有 $D'\ge B^{36}$，且 $K\le B^{37.4}$。将 $D'J'K$ 乘回 $T/(U\sqrt{qJ})$ 及 (2)、(3) 的系数，除以 $qJ^2$，得到每个 $q$ 的相对上界

```math
 \ll B^{s-48+O(\eta)+o(1)}
 r^{-5/2}m^{-5/2}
 \left(\frac1{J'}+\frac{\sqrt q}{D'}+
 \frac{\sqrt{q B^{11}}}{(D')^{3/4}K^{1/2}}\right)^{1/2}.
```

先按 $r\asymp B^a,m\asymp B^c$ 分段。数出段内所有 $r,m$ 后，三项的指数分别至多为

```math
 \begin{aligned}
 &s-53.5-a-c\le -0.2,
 \\ &s/2-26.75-3a/2-c\le -0.1,
 \\ &-20+3s/8-3a/2-9c/8\le -0.0125 .
 \end{aligned}
```

这里均略去 $O(\eta)+o(1)$。取 $\eta$ 足够小，合计倍比段和 $q$ 就得到 (1)。

在这些中心尺度， $v$ 的补项为 $(1-M)C$ 的逆变换。对未筛选的三条光滑边，乘积均不被 $q$ 整除，因此在加回补项后恢复完整单位限制。再用[第 302 轮](302-divisor-window.md)可另扣除有窗口约数的部分。没有估计该补项的带符号合计，也没有把中心参数换成[第 303 轮](303-rational-residue.md)的全部窗口。

[SquarefreeArcs.lean](../lean/SquarefreeArcs.lean) 的 `B33.bsqaz_shift`、`B33.bsqaz_local`、`B33.bsqaz_coprime`、`B33.bsqaz_power`、`B33.bsqaz_margin` 核验修正项的两处模缩放、平方自由分组的互素、分段计数后的三个指数及余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SquarefreeArcs.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
