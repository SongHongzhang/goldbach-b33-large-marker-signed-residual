# 用带特征的大值估计越过三分之一次幂

**第 225 轮，2026-12-16。** 沿用[上一轮](224-short-progression.md)的数列 $\mathcal A$、公差 $D$、项数 $K$ 以及 $F$ 或 $G$。写 $K=N^r$， $5/16\le r\le 1/3$。对固定 $A,\epsilon>0$，有纸面界

```math
 \boxed{\displaystyle
 \#\{n\in\mathcal A: |F(n)|>N(\log N)^{-A}\}
 \ll_{A,\epsilon}N^{h+\epsilon},\qquad h=\frac{11r+5}{27}.}
 \qquad (1)
```

所以 $r>5/16$ 时已有幂次节省。例如 $r=8/25$ 和 $1/3$ 时，略去 $\epsilon$，例外指数分别为 $71/225$ 和 $26/81$。若只有项数上界，可直接用右端的单调性，少于 $N^{5/16}$ 项时用平凡界。逐个偶数的带符号下界仍然待证。

沿用上一轮的共同弧与平滑固定盒。仍用 $\lesssim$ 允许任意小幂次损失。令

```math
 \delta=r-h\in[0,1/81],\quad y=1-r/2,\quad
 x_0=(1+h)/2,\qquad 7y/3-3x_0=-3\delta .
```

单侧和写为 $A_1(\alpha)=\sum_m b_m\sum_\ell\psi(\ell/L)\mathrm e(m\ell\alpha)$，其中 $m=qj\asymp X=N^x$， $M=XL\ll N$。 $q$ 是大于 $N^{7/16}$ 的素数， $j\ll N^{1/16}$。若 $M\le N^{1-\delta}$，单侧在任意集合的平方积分已由全圆正交控制在 $\lesssim N^{1-\delta}$。以下只看更大的 $M$。

## 低乘积盒中，分母整除标记与短除数之积的情形

当 $x\le x_0$，证明 $\sup_{\mathfrak m}|A_1|\lesssim N^{x_0}$。取足够大的固定 $C$，由 Dirichlet 逼近得既约 $c/d$， $d\le CX$， $\alpha=c/d+\beta$， $|d\beta|\le1/(CX)$。对 $d\nmid m$ 求几何和，按剩余类合计得 $\lesssim X+d$。若 $d\mid m$ 且 $d\ge N^{7/16}$，用长度界，代价 $\lesssim M/d\lesssim N^{9/16}$。

剩下 $d\mid qj$ 且 $d < N^{7/16}$，必有 $d\mid j$，因而 $d\ll N^{1/16}$。在共同的 $\mathfrak m$ 中有

```math
 |m\beta|\le1/(4d),\qquad L|m\beta|\gg MN^{-2/3}/d\gg N^{1/5}.
```

对光滑商用泊松求和，零频在傅里叶变换的快速衰减区，非零频距 $m\beta$ 至少为相应整数绝对值的一半，故整段可忽略。这样避开了[第 222 轮](222-global-exception.md)式 (2) 中的 $N/R$。只要一侧可用这个上确界，乘积在 $\mathfrak m$ 上的系数平方和 $\lesssim N^{1+2x_0}=N^{2+h}$。

## 其余两侧各需一个局部界

记 $\Omega_\theta=\mathfrak m\cap\lbrace\Vert D\alpha-\theta\Vert\le 1/K\rbrace$。目标是对所有中心证明

```math
 \int_{\Omega_\theta}|A_1|^2\lesssim N^{1-\delta}.
 \qquad (2)
```

若 $x\ge 139/200$，在上一轮式 (3) 的证明中取 $H=N^{61/200}$。有 $X\ge N/H$， $L\ll H$， $K/H\ll L$ 且 $r-61/200\le 13/48-(1-61/200)/3$。非共振及共振两部分均得 $\lesssim NH/K\le N^{1-\delta}$。此处不使用上一轮低盒所需的 $1-2h\le h$。

现在只余 $x_0 < x < 139/200$。不再按是否共振区分中心。取 $d\le\sqrt K$， $|d\theta-c|\ll K^{-1/2}$。和上一轮共振部分一样，逆像的分母满足 $k\mid dD$，半宽 $\ll 1/(dD\sqrt K)$。因此

```math
 T=1+M/(dD\sqrt K),\qquad kT\ll N^y .
```

对每个 $k$ 放宽到全部既约分子。仍令 $a=(m,k)$， $b=(\ell,k/a)$， $e=ab$， $s=k/e$， $f\mid s$ 为导子。取 $U=X/a$， $W=L/b$， $Y=fT\ll N^y/e$。沿用上一轮式 (4) 的 $P_\chi,Z_\chi,\mathcal I$，以 $M$ 归一化后的贡献至多

```math
 \lesssim \frac f k \sum_{\chi\bmod f}^*
 \int_{\mathcal I}\left|\frac{P_\chi(t)}U\right|^2
 \left|\frac{Z_\chi(t)}W\right|^2dt.
 \qquad (3)
```

这里用了 $UW=M/e$，时域截断中的任意小损失均吸收到 $\lesssim$ 中。

若 $k/f\ge N^\delta$，乘积的长度 $UW=M/e\gg Y$，系数只有约数级重数，直接用固定模数的混合二次矩，得 (3) $\lesssim f/k\le N^{-\delta}$。这一步对未移线的原乘积成立，包含导子一。

剩下 $e\le k/f < N^\delta$。若 $f=1$，则 $k < N^\delta < N^{1/8}$，上一轮的低频截断使主特征留数可忽略。于是[第 221 轮](221-denominator-moments.md)式 (3) 的逐点部分给出 $|Z_\chi/W|^2\lesssim Y^{1/3}/W$。此外

```math
 U\gg Y^{2/3},\qquad W^3\gg Y .
```

第一式由 $x_0\ge21/32$、 $y\le27/32$、 $a\le N^\delta$ 得到。第二式由 $Y/W^3\ll N^{y+5\delta-3+3(139/200)}$，指数严格为负。两式都可容纳截断所需的任意小幂。

## 让两种大值在同一层相遇

在本原特征计数乘时间测度下，按 $|P_\chi|/U\asymp p$， $|Z_\chi|/W\asymp w$ 分层。小于 $N^{-10}$ 的部分由平凡界略去。记层测度为 $S$，置

```math
 A_0=1+Y/U,\qquad B_0=Y^{1/2}/U+Y^{4/3}/U^2+Y/U^{8/5}.
```

固定模数的混合二次矩分别用于 $P_\chi$ 和 $Z_\chi^3$，得 $Sp^2\lesssim A_0$ 与 $Sw^6\lesssim1$。第二处合并三个商，系数仍为约数级。同时有

```math
 S\lesssim p^{-2}+B_0 p^{-4}.
 \qquad (4)
```

这是 [Chen、Gupta 与 Li 的预印本第二版，定理 1.1](https://arxiv.org/pdf/2507.08296v2#page=2) 的应用。其长度取 $U$，模数取 $f$，辅助约数取 $f$，门槛取常数倍 $Up$ 再除以系数上界。若支集跨越倍比段，先分成有界段并选一个达到相应门槛的段。系数中的互素限制在固定组内相同。对每个本原特征在该层时间集合里取极大间距至少一的子集，半径一的区间覆盖整层。不同特征之间无需间距。定理中三项四次倒幂的分子依次为 $Y^{1/2}U^3,Y^{4/3}U^2,YU^{12/5}$，用 $Up$ 归一化便得 (4)。

令 $z=Sp^2w^2$。于是

```math
 z\lesssim A_0 w^2,\qquad zw^4\lesssim p^2,\qquad
 z\lesssim w^2+B_0w^2/p^2 .
```

若第三式的第一项已够，则 $z\lesssim w^2$。否则三式相乘得到 $z^3\lesssim A_0B_0$。合起来，

```math
 z\lesssim w^2+(A_0B_0)^{1/3}.
```

乘回 $M f/(Nk)$，第一项按逐点界至多为

```math
 \lesssim \frac{M}{Ne}\frac{Y^{1/3}}W
 \ll N^{x+y/3-1}\le N^{-\delta}.
```

第二项中 $A_0\ll N^{y-x_0}$。由 $x_0\le 5y/6$，三个大值项分别比较得

```math
 B_0\ll e^{2/3}
 \left(N^{y/2-x_0}+N^{4y/3-2x_0}+N^{y-8x_0/5}\right)
 \ll e^{2/3}N^{4y/3-2x_0}.
```

因此 $(A_0B_0)^{1/3}/e\ll N^{7y/9-x_0}=N^{-\delta}$。对所有层、约数和分母求和，得到 (2)。

## 合并与边界

若两侧都走 (2)，积分柯西给乘积局部一范数 $\lesssim N^{1-\delta}$。沿用上一轮的几何和核，等差段上的系数平方和 $\lesssim K N^{2-\delta}=N^{2+h}$。这与低盒上确界给出的平方预算相同，故按上一轮恢复所有盒和标记比较便得 (1)。

在 $r=5/16$，预算中 $7y/9=x_0$，上述方法不再自动提供节省。这里最紧的是 (4) 中的 $Y^{4/3}/U^2$。它来自对所有模数统一选择辅助约数，未使用实际的分母分解 $k\mid dD$。下一步检查这个分解能否减小该项，还要核对另外两项和低盒的代价。

## 核验范围

[HybridBox.lean](../lean/HybridBox.lean) 核验三项界合并的有限不等式、盒范围、指数比较与端点。大值定理、局部积分和原题的推导为纸面论证，未形式化。

按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/HybridBox.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。
