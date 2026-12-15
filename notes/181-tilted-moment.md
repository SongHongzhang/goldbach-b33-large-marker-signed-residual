# 按小素因子个数加权的截断和二阶矩

**第 181 轮，2026-12-16。** [上一轮](180-smooth-balance.md)最后使用了截断莫比乌斯和的支集和二阶矩。这里给两者配上相反的权，得到一个一致适用于移动截点的纸面估计。

## 结果

设 $L=\log(2n)$， $n^{0.42}\le H\le n$， $1\le Y\le n^{1/16}$， $T=\log(2Y)$。以下 $T$ 只表示这个对数。置

```math
b=\frac1{\log 2},\qquad z=b/2,\qquad
\delta=1-b+b\log b=0.086071\ldots,\qquad
C_Y(k)=\sum_{d\mid k,\ d\le Y}\mu(d).
```

则

```math
\boxed{\displaystyle
\sum_{k\le H}|C_Y(k)|\ll
H(\log L)^{O(1)}L^{-\delta}(L/T)^{1-z/2}.}
\qquad (1)
```

因此上一轮的两份非负计数都满足 $N_\pm\ll nL^{1-\delta}(\log L)^{O(1)}$。这里 $b$ 只是实参数。用 $y=n^{1/(\log L)^3}$，令 $\omega_y(k)$ 数不重复的素因子 $p\le y$， $\Omega(k)$ 数所有素因子且计重。关键是同时证明

```math
\begin{aligned}
\sum_{k\le H}z^{\omega_y(k)}C_Y(k)^2
 &\ll H(\log L)^{O(1)} L^{z-1}T^{z-1},\\  \sum_{\substack{k\le H\\ C_Y(k)\ne0}}z^{-\omega_y(k)}
 &\ll H L^{2z-2-2b\log z}(L/T).
\end{aligned}
\qquad (2)
```

在支集上用柯西。由于 $b\log 2=1$，有 $2z-2-b\log z=-\delta$，即得 (1)。

## 加权后的局部密度

令 $P=\prod_{p\le y}(1-(1-z)/p)$，并将下式的 $f$ 完全乘性延拓。

```math
\rho_p=\begin{cases}
z/(1-(1-z)/p),&p\le y,\\  1,&p>y,
\end{cases}
\qquad f(p)=\rho_p/p .
```

若 $t\le Y^2$ 平方自由，则任意固定 $K>0$ 下

```math
\sum_{k\le H,\ t\mid k}z^{\omega_y(k)}
= HP f(t)+O_K((H/t)L^{-K}).
```

确实，写 $k=tm$， $p\mid t$ 且 $p\le y$ 时固定贡献 $z$。余下对 $p\le y$ 且 $p\nmid t$ 的位置展开 $\prod(1-(1-z)\mathbf1_{p\mid m})$。如[第 29 轮式 (3)](029-narrow-band.md)，分别取相邻的偶数、奇数阶截断作上、下界。这也可由独立地以概率 $1-z$ 选入每个素数，再对避开选中素数的条件用容斥得到。取阶数为充分大的常数倍 $\log L$，乘积尾省 $L^{-K}$，取整只费 $n^{o(1)}$，而 $H/t\ge n^{0.295}$。对已固定的素数，局部因子正好是 $(1-(1-z)/p)f(p)=z/p$。

将 $C_Y^2$ 展开， $t$ 取 $d,e$ 的最小公倍数。由按最大公因子分组得 $\sum_{d,e\le Y}1/[d,e]\ll T^3$。所以只需估计 $HP$ 乘以下二次型

```math
Q=\sum_{d,e\le Y}\mu(d)\mu(e)f([d,e])
=\sum_{r\le Y}\mu^2(r) f(r)\prod_{p\mid r}(1-f(p))
 \left|M_r(Y/r)\right|^2,
\quad
M_r(X)=\sum_{\substack{m\le X\\(m,r)=1}}\mu(m)f(m).
```

等号来自展开 $1/f((d,e))$，每个公共素数的局部等式是 $f(p)^2(1+(1-f(p))/f(p))=f(p)$。而 $P\ll (\log y)^{z-1}$。

## 估计二次型

先说明本节所用的初等平均。若 $g$ 非负乘性， $g(p^j)\le(3/2)^j$，则

```math
\sum_{m\le X}g(m)\ll \frac X{\log(2X)}
 \prod_{p\le X}\left(1+\sum_{j\ge1}\frac{g(p^j)}{p^j}\right).
\qquad (3)
```

照第 29 轮式 (2)，按整除的精确素数幂拆 $\log m$，再放掉余因子的互素条件。所用 $\sum_{p^j\le u} j(3/2)^j\log p\ll u$ 仍成立，因 $j\ge4$ 时 $1/4+\log_2(3/2)<1$。小于 $\sqrt X$ 的部分用调和和。乘积中二次及更高次的总影响有界。

写 $\mu(m)f(m)$ 为 $\mu(m)/m$ 与 $c(m)/m$ 的卷积，其中 $c$ 乘性， $c(p^j)=1-\rho_p$ 对所有 $j\ge1$ 成立。因 $z\le\rho_p\le1$，由 (3) 有 $\sum_{m\le X}c(m)\ll X\log(2X)^{-z}$。故

```math
|M_1(X)|\ll\log(2X)^{-z}.
```

具体地，对 $m\le\sqrt X$ 的卷积因子 $c(m)/m$，在余下的 $\mu(k)/k$ 和用[第 5 轮](005-kernel-decay.md)的模一对数节省，调和和至多为 $\log(2X)^{1-z}$。对 $m>\sqrt X$ 按 $X/m$ 的倍比段求和。每段 $c(m)/m$ 合计至多为常数倍的 $\log(2X)^{-z}$，余和取二次对数节省即可。

记 $R(k)$ 为不同素因子之积。按互素卷积和柯西，有

```math
|M_r(X)|^2\ll
 \sum_{\substack{k\le X\\ R(k)\mid r}}
 k^{-1/2}\log(2X/k)^{-2z}.
```

这里用了 $f(k)\le1/k$，柯西另一因子为 $\sum k^{-3/2}$。固定 $k$，置 $u=R(k)$， $r=uj$。由 (3) 对 $g(j)=jf(j)$ 有

```math
\sum_{j\le x}jf(j)\ll x(\log L)^{O(1)}\log(2x)^{z-1}
\qquad (1\le x\le n).
```

确实 $p\le y$ 时 $\rho_p=z+O(1/p)$， $p>y$ 至多多付 $(\log(2n)/\log y)^{1-z}$。对 $X'=Y/(ku)\ge1$，得到

```math
\sum_{j\le X'} f(j)\log(2X'/j)^{-2z}
\ll(\log L)^{O(1)}\log(2X')^{z-1}.
```

在 $j\le\sqrt{X'}$ 上用调和和乘 $\log(2X')^{-2z}$，因 $2z>1$ 足够。余下按 $X'/j$ 的倍比段求和，同样用 $2z>1$。代回 $Q$，外权至多为 $k^{-1/2}/u$。对 $ku\le\sqrt Y$ 直接合计，其余用 $\sum_k k^{-0.4}/R(k)<\infty$ 和 $k>Y^{1/4}$。于是 $Q\ll(\log L)^{O(1)}T^{z-1}$，得到 (2) 第一行。

## 反向权只在非零支集上求和

有 $1/2 < z < 1$， $1 < bz$， $b < 3/2$。先取 $\Omega(k)>b\log L$。用

```math
z^{-\omega_y(k)}\le z^{-\Omega(k)}
\le b^{\Omega(k)}L^{-b\log(bz)}.
```

由 (3) 合计至多为常数倍的 $H L^{b-1-b\log(bz)}$，指数恰为 $2z-2-2b\log z$。

余下 $\Omega(k)\le b\log L$。若 $k=1$ 或最小素因子 $p>\exp(T/8)$，在 (3) 中用相应粗数指示得个数 $O(H/T)$，每个权至多 $L^{-b\log z}$。由 $-1-b\log z\le2z-2-2b\log z$，此项合格。这也处理了 $T$ 很小的情形。

否则按 $v\le\log p < 2v$ 分组， $v$ 从 $1/2$ 起倍增， $v\le T/8$。非零条件给出一个分解

```math
k=dm,\qquad Y\exp(-2v)< d\le Y,\qquad P^-(d),P^-(m)\ge e^v .
```

这是把 $p\nmid d$ 的项与 $pd$ 配对后，至少有一个 $d$ 越过配对截点。由 (3) 对 $x\ge e^v$ 有

```math
\sum_{\substack{j\le x\\P^-(j)\ge e^v}}z^{\Omega(j)}
\ll x\log(2x)^{z-1}v^{-z}.
```

将 $d$ 分为 $O(v)$ 个倍比段， $\log(2d)\asymp T$， $\log(2H/d)\asymp L$。对 $d,m$ 各用一次上式。因 $z^{-\omega_y(k)}\le z^{\Omega(k)}L^{-2b\log z}$，这一组至多贡献

```math
H L^{-2b\log z}(LT)^{z-1}v^{1-2z}
```

的常数倍。按倍增的 $v$ 求和收敛，且 $(L/T)^{1-z}\le L/T$。这就证明了 (2) 第二行。

## 移动截点的代价

在上一轮的最后一步， $Y=U/(Waa')$。固定 $a,a'$，在 $T_0\le\log(2Y)<2T_0$ 上素数 $W$ 的倒数和为 $O(T_0/L)$，从常数尺度开始即可用倍比段的素数上界。乘上 (1) 的损失后只需合计 $(T_0/L)^{z/2}$，按倍增段求和为 $O(1)$。其余因子照旧，得到所述 $N_\pm$ 上界。

这只降低了两段分别估计的代价。要判断是否还可能靠非负性完成比较，需要检验负段自身能否超过线性尺度。

## 核验范围

[TiltedMoment.lean](../lean/TiltedMoment.lean) 核验局部密度、二次型与卷积的局部恒等式、加权柯西、指数合并、收敛范围、粗数余量及 $\delta>0.084$。按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/TiltedMoment.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化，完整冻结命题未证。
