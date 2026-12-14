# 稀疏区的逐行平方为什么会超出预算

**第 2 轮，2026-12-14。** 下面给出一个无条件的纸面下界，使用原题的宽弧并集。三个有限引理已通过 Lean 核验。结论只排除一种估计方法。原题要控制的是带符号总和的负部。

## 要检验的量

记 $B=B_2$， $e(t)=\exp(2\pi i t)$，并把素数的对数权留在外层。对大素数 $p$ 定义

```math
C(a)=\sum_{\substack{d\mid a\\d\le U}}\mu(d),\qquad
A_p(t)=\sum_{B < a\le\min(B_3,n/p)} C(a)e(pat).
```

原式的两个负号相消。对 $P < p,q\le 2P$ 的互异有序素数对，设

```math
z_{pq}=\Re\int_{[0,1]\setminus W_n} A_p(t)A_q(t)e(-nt)\,dt,\quad
v_{pq}=\log p\log q,\quad V=\sum_{p\ne q} v_{pq}.
```

这里及以下的素数和限于上述区间。沿无穷多个偶数 $n$，存在 $P\asymp n^{3/5}$ 使这些行全部在大标记区内，并且

```math
V\sum_{p\ne q}v_{pq}z_{pq}^2
\gg \frac{n^{11/5}}{(\log n)^2}.
```

这是直接对 $\sum v_{pq} z_{pq}$ 用加权柯西所得的平方上界。即使精确算出右端，也无法用它证明这个块是 $o(n)$。下界没有给出原和的符号。

## 先造出很多全圆值等于一的行

取趋于无穷的整数 $M$，令 $P=M^3$。除上述 $p,q$ 外，再取两个素数 $M^2 < a,b\le 2M^2$，允许 $a=b$。每个四元组给出一个偶数

```math
n=pa+qb,\qquad 2M^5 < n\le 8M^5 .
```

由文末的初等计数，四元组共有 $\gg M^{10}/(\log M)^4$ 个。故某个这样的 $n$ 至少出现 $\gg n/(\log n)^4$ 次。固定这个 $n$。充分大时 $B < a,b\le B_3$， $U < a,b$， $p,q>n^{59/128}$，且 $pq>n$。

同一对 $p,q$ 至多出现一次。因为 $pa+qb=n$ 的非负整数解满足 $a < q$，而模 $q$ 后 $a$ 唯一，随后 $b$ 也唯一。又因 $a,b$ 是超过 $U$ 的素数， $C(a)=C(b)=1$。于是存在行集 $\mathcal T$，它的大小至少为常数倍的 $n/(\log n)^4$，且每行全圆积分恰为一。还需证明扣掉宽弧不会把这些行一起消去。

## 宽弧的三类贡献

写 $L=\log(2n)$。在既约分数 $c/r$ 的弧上写 $t=c/r+\beta$，其中 $r\le B$， $|\beta|\le H/(rn)$。把 $a=dk$ 代入 $A_p$，内层是连续整数 $k$ 上的几何和，频率为 $pdt$。本块满足

```math
\frac{2PUH}{n}\ll n^{-1/240} L^2=o(1).
```

故 $|pd\beta|\le 1/(2r)$。因为 $p>B$ 且 $(c,r)=1$，中心频率 $pdc/r$ 为整数恰好等价于 $r\mid d$。将这部分记作 $R_p$，其余部分记作 $N_p$。分解依赖当前弧。所有上界先取绝对值，再对覆盖弧求和，无须假设弧不交。

**两个因子都共振。** 由几何级数公式，长度为 $K$、频率为 $\alpha$ 的和至多为 $\min(K,1/(2\Vert\alpha\Vert))$，其中范数指到最近整数的距离，整频率时只取长度界。对 $d$ 的倍数条件求和得

```math
|R_p|\ll \mathbf 1_{r\le U}\frac{nL}{Pr(1+n|\beta|)} .
```

对固定一行，把 $|R_pR_q|$ 在每条弧积分后求和。每个分母至多有 $2r$ 个中心，且 $(1+n|\beta|)^{-2}$ 在实线上的积分为 $2/n$，故总计 $\ll nL^3/P^2=o(1)$。

**只有一个因子共振。** 非共振频率到最近整数的距离至少为 $1/(2r)$，所以 $|N_q|\ll Ur$。在 $r\le U$ 时积分 $(1+n|\beta|)^{-1}$ 的代价至多为 $O(L/n)$。逐行合并两种次序后，所有弧的总计为

```math
\ll \frac{UL^2}{P}\sum_{r\le U}r\ll \frac{U^3L^2}{P}=o(1).
```

**两个因子都不共振。** 此处先沿素数求和。固定 $r,c,d$ 且 $r\nmid d$，令 $s=r/(r,d)>1$， $u=cd/(r,d)$。因 $(u,s)=1$，乘 $u$ 置换模 $s$ 的剩余类。对 $p>B$， $up$ 不落入零类。设 $j$ 是 $up$ 的最小正剩余，则几何和至多为常数倍的 $s/\min(j,s-j)$。这是因为扰动至多为中心到整数距离的一半。

每个非零类中的素数个数至多为区间内整数个数 $P/s+1$。因此固定弧上逐点有

```math
\sum_p |N_p|
\ll \sum_{\substack{d\le U\\r\nmid d}}
  (P/s+1)s\log(2s)
\ll PUL.
```

这里的 $s$ 随 $d$ 改变，始终有 $s\le B < P$。两份相乘并对所有弧积分，总长度按重数至多为 $4BH/n$。于是全块这一部分的绝对值和至多为

```math
\ll P^2U^2L^2\frac{BH}{n}
\ll n^{119/120}L^4=o(n/L^4).
```

## 返回带权二阶矩

对前两类用逐行估计，对第三类用整块估计，得到 $\sum_{\mathcal T}|1-z_{pq}|=o(|\mathcal T|)$。用实数不等式 $z^2\ge 1-2|1-z|$，可知

```math
\sum_{p\ne q}v_{pq}z_{pq}^2
\ge (\log P)^2\left(|\mathcal T|-2\sum_{\mathcal T}|1-z_{pq}|\right)
\gg n/L^2.
```

再用 $V\gg P^2$ 即得所述下界。这里第一次损失发生在用整个素数块的权重乘上逐行二阶矩。以后可以按是否有解重新分组，或者直接估计平方前的和。本例中的大行是正贡献，单边下界本来可以保留它们。

## 素数计数的初等依据

设 $\vartheta(x)=\sum_{p\le x}\log p$，本段素数范围由自变量决定。对整数 $k\ge 2$，区间 $(\lceil k/2\rceil,k]$ 内的素数都整除中心二项式，故 $\vartheta(k)-\vartheta(\lceil k/2\rceil)\le k\log 2$。迭代得到 $\vartheta(x)\le 2x\log 2+O(\log(2x))$。

另一方面， $\log\binom{2m}{m}\ge 2m\log 2-\log(2m+1)$。每个素数的每个幂在阶乘指数差中只贡献零或一。因此 $p\le\sqrt{2m}$ 的总贡献至多为 $\sqrt{2m}\log(2m)$，其余素数至多出现一次，且 $2m/3 < p\le m$ 没有贡献。扣掉 $\vartheta(2m/3)$ 后得到

```math
\vartheta(2m)-\vartheta(m)\ge
\left(\tfrac23\log 2-o(1)\right)m.
```

这给出所用区间内 $\gg m/\log m$ 个素数。去掉 $p=q$ 后仍保留同阶数量的有序对。

## 核验范围

[SparseRows.lean](../lean/SparseRows.lean) 中的 `B33.unique_sparse`、`B33.truncated_prime` 和 `B33.moment_floor` 分别证明非负整数解的唯一性、截断权等于一以及带权二阶矩的有限下界。用[第 1 轮的环境](001-signed-overlap.md)执行下列命令。三条定理的公理均只含 `propext`、`Classical.choice`、`Quot.sound`。素数计数、积分和渐近组合是纸面证明。

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SparseRows.lean
```
