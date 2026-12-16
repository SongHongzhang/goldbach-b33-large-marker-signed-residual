# 只限制粗因子的种数

**第 261 轮，2026-12-16。** [上轮](260-smooth-cut.md)写 $m=al$，其中 $a$ 是整个 $Y$ 光滑部分， $Y=\exp(L^\xi)$， $X=\exp(L^\xi(\log L)^2)$。以下保持 $0 < \xi < \delta < \eta/4$，记 $\epsilon_0=\eta/2=0.0430356\ldots$，见[第 54 轮](054-rough-support.md)。

## 新的删点条件

取固定 $0 < c\le0.006$。若

```math
(2-\epsilon_0)\xi+c\left(1+\log\frac{4(1-\xi)}c\right) < \epsilon_0,
\qquad (1)
```

可在两侧同时删去满足下列条件的点， $J$ 为其指示。

```math
a>1,\quad \#\{p\mid m:Y < p\le U,\ p\ {\rm prime}\}\le c\log L .
```

即逐个充分大的偶数有

```math
\Re F(n)=[(1-J)R^\sharp,(1-J)R^\sharp]+o(n).
\qquad (2)
```

不限制 $a$ 的大小、重数或不同素因子数。例如 $\xi=0.015$ 时可取 $c=0.0015$， $\xi=0.005$ 时可取 $c=0.004$，只需分别用 $\log(4/0.0015)<8$ 和 $\log(1000)<7$。后者由 $2.7^7>1000$ 即得。取 $\delta=0.0155$ 时，两例都能同时保留[第 259 轮](259-edge-removal.md)末节按全部小素因子数限制的两类删点。

## 移动截点的一阶矩

对任意固定正整数 $K$，置 $w(a)=\tau((a,n))^K$。下面证明

```math
\sum_{1 < a\le X}\frac{w(a)}a\int_1^X |C_t(a)|\frac{dt}t
\ll L^{(2-\epsilon_0)\xi+o(1)} .
\qquad (3)
```

固定 $1\le t\le X$，二阶矩可上放到所有 $X$ 光滑数。因为 $d,e\le t$ 的最小公倍数也光滑，精确地有

```math
\sum_{P^+(a)\le X}\frac{|C_t(a)|^2}a
=\prod_{p\le X}(1-1/p)^{-1}
\sum_{d,e\le t}\frac{\mu(d)\mu(e)}{[d,e]}
\ll \log X .
```

末和有界正是[第 29 轮二阶矩](029-narrow-band.md)中先对公因子展开得到的界，那里对任意上限都成立。故二阶积分总量为 $O((\log X)^2)$。

取 $z=1/\log 2$， $\lambda=\log z/\log 2=z\log z\in(0,1)$。对 $a>1$ 取最小素因子 $x$，按 $b,xb$ 配对， $C_t(a)\ne0$ 需要某个平方自由 $b\mid a$ 满足 $b\le t < xb$。记支集在 $[1,X]$ 上的对数长度为 $H(a)$。则

```math
H(a)\le\min\{\log X,2^{\omega(a)}\log x\}
\le(\log X)^{1-\lambda} z^{\omega(a)}(\log x)^\lambda .
```

以 $b=2^j$ 分层， $b\le\log x < 2b$，第一层 $b=1$ 也包括 $x=2$。由欧拉乘积，

```math
\sum_{\substack{1 < a\le X\\\log P^-(a)\ge b}}
\frac{w(a)^2 z^{\omega(a)}}a
\ll L^{o(1)}\left(\frac{\log X}b\right)^z .
```

第一层允许所有素数。确实 $p\nmid n$ 时局部因子是 $1+z/(p-1)$， $p\mid n$ 时至多 $1+O_K(1/p)$，且 $\sum_{p\mid n}1/p\ll\log\log L$，可按 $p\le L^2$ 与其余分开。于是由 $\lambda < z$，

```math
\sum_{1 < a\le X}\frac{w(a)^2 H(a)}a
\ll L^{o(1)}(\log X)^{1-\lambda+z}
=L^{o(1)}(\log X)^{2-\eta}.
```

对 $a,t$ 联合用柯西，即得 (3)。这里平均的是随 $t$ 变化的支集长度，未使用逐个 $a$ 的移动上确界估计。

## 固定光滑部分后的矩形

写 $E=JR^\sharp$。按上轮和[第 257 轮](257-tolerant-sieve.md)先在 $E$ 中限制 $a\le X$， $m/\mathrm{rad}(m)\le L^T$，其中 $T$ 足够大。略去的反射可任意省对数。因 $L^T < Y$，余下 $l$ 平方自由，且 $\omega(l)\le r=c\log L+15$。由上轮式 (2) 得

```math
|E(m)|\ll L\sum_{\substack{uv=l\\U/X < v\le U}}|C_{U/v}(a)|3^{\omega(u)},
\qquad |E(m)|\ll L\tau(a)4^r.
\qquad (4)
```

前者用三因子分解数，后者对 $v\mid l$ 合计。先估计 $[|E|,|P|]$。在 $auv+yq=n$ 中，右侧 $q$ 是标记素数， $B < y\le n^{0.5382}$，权至多 $L|C_U(y)|$。同第 257 轮舍去 $g=(n,y)>n^{0.01}$。置

```math
h=(a,g)=(a,y),\quad k=g/h,\quad y'=y/g,\quad n'=n/g.
```

第二个等号用 $a\mid n-yq$。故 $a/h$ 与 $y'$ 互素， $k\mid uv$。分配 $k=d e$， $u=di,v=ej$，至多 $\tau(k)$ 种。于是

```math
(a/h)ij+y'q=n',\qquad (n',y')=1.
```

固定 $a,y$ 和分配。在 $Z < v\le 2Z$ 内按 $U/v$ 经过整数的位置及原区间端点细分，记一小段长度为 $\Delta$。段数为 $n^{o(1)}$，端点按 $C_{U/v}$ 的实际值归属，单点可单列。取 $u\le n/(aZ)$。由[第 252 轮矩形估计](252-sparse-windows.md)，未筛主项至多

```math
\frac n{aZd}\frac{\Delta}e\,\frac{\varphi(y')}{(y')^2}
\le\frac{nh}{ay}\frac{\Delta}Z .
\qquad (5)
```

筛到 $n^{1/(\log L)^2}$，略去整除 $2nay$ 的素数。每个筛素数 $\ell$ 命中 $q$ 时权为零。若 $\ell\le Y$，命中 $ij$ 时也给零。对 $\ell>Y$，命中 $i$ 时给 $3t$，只命中 $j$ 时给 $t$，其余给一，其中 $t=c/(4(1-\xi))$。真解上，乘积乘 $t^{-r}$ 控制 $3^{\omega(u)}$，因为漏筛只会增大这个乘积。按[第 258 轮](258-witness-weights.md)的偶数阶容斥，小素数的局部主因子为 $1-3/\ell+O(1/\ell^2)$，大素数的为 $1-(3-4t)/\ell+O(1/\ell^2)$。两段合计

```math
L^{-3+4t(1-\xi)+o(1)}.
```

截断阶和余项沿用第 257 轮。矩形误差每个 $y$ 连同所有分段、所有 $a$、权和局部展开至多

```math
n^{o(1)}\left(\sqrt y + n^{1-1/16}g/y\right).
```

这是因为 $Z=n^{1/16+o(1)}$， $X=n^{o(1)}$。按 $y$ 合计有幂次节省。只有在误差中才放大分段数。主项按 (5) 保留长度，故各段合计只需

```math
\sum_{\rm pieces} |C_{U/v}(a)|\Delta/Z
\le 2\int_1^X |C_t(a)|\,dt/t ,
```

其中每一段在左边取段内常值。

## 公因子与右侧总和

对固定 $g\le n^{0.01}$，由[第 255 轮](255-paired-edges.md)所用的指定倍数界，

```math
\sum_{\substack{B < y\le n^{0.5382}\\g\mid y}}\frac{|C_U(y)|}y
\ll \frac{\tau(g)^3}g L^{1-\epsilon_0+o(1)}.
```

此处先按精确 $g$ 分组，再放宽 $y$。计入 (5) 的 $h$ 和分配数 $\tau(k)$，额外的代价为

```math
\sum_{g\mid n}\frac{h\tau(k)\tau(g)^3}g
\le\sum_{h\mid(a,n)}\tau(h)^3
\sum_{k\mid n}\frac{\tau(k)^4}k
\ll \tau((a,n))^4 L^{o(1)} .
```

最后对 $a$ 用 (3)，合计两个对数、筛乘积和 $t^{-r}$ 后得

```math
[|E|,|P|]\ll nL^{(2-\epsilon_0)\xi-\epsilon_0+c(1+\log(4(1-\xi)/c))+o(1)}=o(n).
\qquad (6)
```

## 自反射与交叉项

在右侧另取 $y=a'\le X$ 为光滑部分， $q$ 为粗因子，使用 (4) 的第二界。左侧也放大为 $L\tau(a)4^r$，仍要求存在一个 $v$ 位于原窗口。因 $k\mid uv$ 且 $k\mid a'$，有 $k=1$。沿用矩形和筛，对 $\ell\mid ijq$ 一律给 $t_0=0.01$，筛乘积为 $L^{-3+3t_0+o(1)}$，真解代价至多 $t_0^{-2r}$。光滑部分合计满足

```math
\sum_{a,a'\le X}\frac{\tau(a)\tau(a')(a,a',n)}{aa'}
\le\sum_{d\mid n}\frac{\tau(d)^2}d
\left(\sum_{j\le X}\frac{\tau(j)}j\right)^2
\ll L^{4\xi+o(1)} .
```

这里若直接用整个 $v$ 窗口，还要多付 $L^{\xi+o(1)}$。也可以在左侧保留 (4) 第一界中的 $|C_{U/v}(a)|$，只把 $3^{\omega(u)}$ 放大成 $4^r$。此时对固定 $a$，右侧合计有

```math
\sum_{a'\le X}\frac{\tau(a')(a,a',n)}{a'}
\ll \tau((a,n))^2 L^{2\xi+o(1)} .
```

再用 (3)，两侧含窗口在内共耗至多 $L^{4\xi+o(1)}$。因此

```math
[|E|,|E|]\ll nL^{-1+4\xi+3t_0+2c\log(4/t_0)+o(1)}=o(n).
```

对旧两类删点取并集后扣除重叠，记其余旧点的权为 $E_0$。在上述两个例子和 $\delta=0.0155$ 时，旧点沿用上轮末节对标记和自身的绝对反射界。在 $[|E|,|E_0|]$ 的右侧用 $y=1,q=n-m$，因 $\omega(q)\le0.0034\log L+15$，去掉重复素因子尾部后权至多 $L4^{\omega(q)}L^{o(1)}$。取 $c_*=\max(c,0.0034)$ 代替 $c$，同一自反射上界仍成立。

最后，上轮按最大素因子分行的证明适用。对于 $p>Y$ 且 $p\nmid s$， $m=sp$ 的新计数只在 $p=U$ 这处分界， $a(m)=a(s)$。故 $[E,V^\sharp]$ 及旧点相应项都为 $o(n)$。展开两侧即得 (2) 与所述并集版本。

下一步检查 (4) 中的三因子代价能否通过对数卷积消去。式 (2) 还保留没有小素因子的点及粗因子种数较多的点，余权反射的下界仍待证明。

## 严格核验范围

[RoughBudget.lean](../lean/RoughBudget.lean) 中 `B33.absorbed_gcd`、`B33.remaining_gcd`、`B33.reduced_rectangle`、`B33.support_balance`、`B33.smooth_log`、`B33.smooth_budget` 核验公因子分配、矩形换元、支集指数关系和部分数值余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RoughBudget.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。积分估计、筛与原命题尚未形式化。
