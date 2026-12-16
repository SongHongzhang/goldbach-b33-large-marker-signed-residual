# 在共同伸缩的每条轨道上分别选取特征

**第 346 轮，2026-12-16。** [上轮](345-fiber-variance.md)发现，两端同时短平移会产生较大的交集。把平移子群扩大一级后，两个端点的位移仍有固定比例，但通常不再相同。按每条轨道实际落入区间的次数求二阶矩，可以整组删除在这个子群上限制相同的特征。以下为纸面推导。

## 轨道与位移

回到[第 344 轮](344-ratio-fibers.md)的 $f,h,J,G$，保留同一组 $d,e$。写 $b$ 为平方自由 $j$ 的奇数部分，故 $j/2\le b\le j$。令

```math
P=M/b^2,\quad X=Q/P,\qquad
U=\{1+Pt:t\bmod b^2\}\subset G .
```

有 $j\mid P$，且 $M$ 的每个素因子都整除 $P$。所以 $U$ 是模 $P$ 约化的核，阶为 $b^2$。沿用 $z=\log_B(|d|/D)$， $-5.2 < z\le0.01$。在中心 $X$ 的指数为 $16-z$，在整个参数范围 $b < X < b^2/2$。

固定 $s\in G$，在每个陪集 $C=xU$ 上定义

```math
m(s,C)=\#\{y\in C:y\in A,\ sy\in A\}.
```

这里 $A$ 仍由整个整数区间给出。若一个被计入的点对应 $u,p$，那么同一轨道上另一个被计入的点一定可以写成

```math
u'=u+Pl,\qquad p'=p+Pl',\qquad
|l|,|l'|\le X,\quad l'\equiv sl\bmod b^2 .
\qquad (1)
```

确实，两个端点同时乘 $1+Pt$ 时，位移满足 $l\equiv tu,\ l'\equiv tp\bmod b^2$，且 $p\equiv su\bmod M$。给定 $l$ 后， $t$ 与 $l'$ 都至多有一种选择，后一条用 $2X < b^2$。

## 占用次数的二阶矩

有

```math
\boxed{\sum_s\sum_{C\in G/U}m(s,C)^2
 \ll B^{o(1)}H^2 X^2/b^2.} \qquad (2)
```

先选第一个点，即任意一对允许的整数 $u,p$。固定 $u$ 后至多有 $O(H)$ 个 $p$， $l=0$ 只给原点。对 $0 < |l|\le X$，写 $g_l=(l,b)$。由于 $p\equiv u\bmod j$，有

```math
s\equiv 1+br\bmod b^2,\qquad
l'\equiv l+brl\bmod b^2.
```

对给定的 $r\bmod b$，可选的 $p$ 至多为 $O(H/b)$ 个。事实上 $p=u+jk$ 时 $r\equiv(j/b)k/u\bmod b$，乘数为单位，且 $H\gg b$。可能的 $l'$ 满足 $l'\equiv l\bmod bg_l$，每个给出至多 $g_l$ 个 $r$。故给定 $u,l$ 后至多有

```math
O\left(\frac H b\, g_l\left(1+\frac X{bg_l}\right)\right)
```

种选择。用 $\sum_{1\le l\le X}(l,b)\le X\tau(b)$，合计后得到

```math
B^{o(1)}H^2(1+X/b+X^2/b^2).
```

由 $X>b$ 即得 (2)。这里 $s$ 由第一对整数唯一决定。若固定一个极端的 $s$ 后再强求同样的平均占用率，就失去了上面的 $r$ 计数。

## 哪些特征可以一起删去

固定 $\omega=(s,C)$，交换端点对应的轨道为 $\omega^*=(s^{-1},sC)$。在 $C$ 的一个基点上用 $1+Pt$ 编号，以计数内积作酉变换。可按下式写出子群的全部特征

```math
\chi_r(1+Pt)=e_{b^2}\left(r(t-Pt^2/2)\right),
\qquad r\bmod b^2 .
```

除二用模逆。参数的乘法是 $t,t'\mapsto t+t'+Ptt'$，而 $P^2\equiv0\bmod b^2$，故 $t-Pt^2/2$ 将其变为加法，逆映射是 $y+Py^2/2$。更换基点只使各系数乘单位相位。 $J$ 对两个配对轨道保留同一特征标号。

在每对 $\omega,\omega^*$ 上独立选择同一组至多

```math
R_d=\left\lfloor B^{6.8}|d|/D\right\rfloor
```

个标号，删去对应的特征分量。自配对时也可这样做。由于每个单位特征向量的各坐标模为 $1/b$，选中系数的模平方和至多为 $B^{o(1)}R_d m(s,C)^2/b^2$。于是由 (2)，对 $f$ 和 $h$ 各自的总删除能量除以 $H^2$ 后至多为

```math
B^{o(1)}R_d\,X^2/b^4
=B^{o(1)}R_d\,(Q/M)^2 . \qquad (3)
```

这组投影与 $J$ 交换。用柯西，所删内积也满足 (3)。对每个倍比段乘 $B^z$，中心指数为 $z+6.8+z-12-2z=-5.2$，计入偏差及段数后合计相对 $QHD$ 花费 $O(B^{-5.18})$。

如果对所有轨道取同一组标号，等价于从 $G$ 的乘法特征中删去限制到 $U$ 属于此组的全部特征。每个标号有 $g/b^2$ 个延拓，故中心可一次删约 $B^{64.8+o(1)}$ 个特征。这里要求按限制成组选择，不能把这个数用于上轮的任意特征集。两轮若都用全局特征集，可删去它们的并集，因它们在同一正交基上取投影。对逐轨道变化的选择不作此推断。

记逐轨道投影的余项为 $f^\circ,h^\circ$。剩余条件为

```math
\boxed{\Re\sum_{d,e}\langle f^\circ,Jh^\circ\rangle
\ll QHD B^{-5.05}.}
```

这仍是待证的带权相关。到这里的投影只利用共同伸缩的支集和坐标上界。下一步把 (1) 的点写成两条短等差数列，固定其中一条的余数，检验两端模数沿数列变化时二阶和的参数与实相位，特别要利用 $P$ 与原分母 $M$ 的整除关系。

[KernelOrbits.lean](../lean/KernelOrbits.lean) 的 `B33.ko_product`、`B33.ko_log`、`B33.ko_inverse`、`B33.ko_offsets`、`B33.ko_overlap`、`B33.ko_cost` 核验伸缩相乘、二次换元及逆映射用到的恒等式、位移比例、占用数合计与指数预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/KernelOrbits.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。格点计数、群上投影与解析归约未形式化，完整命题未证。
