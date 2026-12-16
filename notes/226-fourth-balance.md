# 光滑商四次矩与四个同时取等的指数

**第 226 轮，2026-12-16。** 在[第 224 轮](224-short-progression.md)的任意公差等差段上，令 $K=N^r$ 为项数。若

```math
 2/7\le r\le 23/64,\qquad h=(5r+2)/12,
```

则对固定 $A,\epsilon>0$，有纸面估计

```math
 \boxed{\displaystyle
 \#\{n\in\mathcal A: |F(n)|>N(\log N)^{-A}\}\ll_{A,\epsilon}N^{h+\epsilon}.}
 \qquad (1)
```

同样适用于[第 222 轮](222-global-exception.md)的 $G$。下表略去任意小的 $\epsilon$。

| 项数指数 | 本轮例外指数 | 此前可用指数 |
| --- | --- | --- |
| $3/10$ | $7/24$ | $3/10$ |
| $1/3$ | $11/36$ | $26/81$ |
| $23/64$ | $81/256$ | $1/3$ |

当 $23/64\le r\le55/144$ 时，下文同样给出 $h=3r/4+3/64$。再大的 $r$ 可直接接回第 224 轮，直至 $11/24$。所有这些界都允许某个指定偶数属于例外集。

## 改取临界线四次矩

沿用[上一轮](225-hybrid-box.md)的多项式与记号，仍用 $\lesssim$ 吸收任意小幂次损失。先看 (1) 的范围。令

```math
 \delta=r-h,\quad y=1-r/2,\quad x_0=(1+h)/2 .
```

参数满足 $0\le\delta\le 11/256$， $2/7\le h\le81/256$， $y\le6/7$。若 $M=XL\le N^{1-\delta}$，由全圆正交已有局部平方界 $\lesssim N^{1-\delta}$。对其余盒，按 $x=\log_N X$ 分成三组。

* $x\le x_0$。用上一轮的整除限制和光滑商泊松，上确界 $\lesssim N^{x_0}$。这里 $1/3-\delta-1/16>1/5$，故零频仍可略去。任意一侧用此界就够。
* $x\ge 1-h$。取第 224 轮式 (3) 中的 $H=N^h$，因为 $\delta\le 13/48-(1-h)/3$，仍得到局部平方界 $\lesssim N^{1-\delta}$。其中若 $K/H$ 有界，可直接用正交性。
* $x_0 < x < 1-h$。按上一轮在每个中心取分母至 $\sqrt K$ 的逼近。现在只需处理这一组。

仍以 $k$ 为逆像分母， $e=ab$， $f\mid k/e$， $U=X/a$， $W=L/b$， $Y=fT\ll N^y/e$。按上一轮式 (3)，若 $k/f\ge N^\delta$，对整个乘积取二次矩即可，因为 $1-\delta>y$。其余 $e\le k/f < N^\delta$，故 $U\gg Y^{2/3}$，这里 $(1+h)/2-\delta>2y/3$。若 $f=1$，必有 $k < N^{1/8}$，低频截断消去留数。

按 $|P_\chi|/U\asymp p$ 与 $|Z_\chi|/W\asymp w$ 分层，令 $S$ 为层测度。极小值照上一轮略去。仍用 [Chen、Gupta 与 Li 定理 1.1](https://arxiv.org/pdf/2507.08296v2#page=2)，辅助约数仍取整个导子 $f$，得

```math
 S\lesssim p^{-2}+B_0 p^{-4},\qquad
 B_0=Y^{1/2}/U+Y^{4/3}/U^2+Y/U^{8/5}.
```

此处改用[第 221 轮式 (3)](221-denominator-moments.md)的两部分，得到

```math
 Sw^4\lesssim Y/W^2,\qquad w^2\lesssim Y^{1/3}/W.
 \qquad (2)
```

第一项来自临界线的混合四次矩，参见 [Bui 与 Heath-Brown 首页回顾的 Montgomery 估计](https://arxiv.org/pdf/0903.4008#page=1)，导子一用 [Ingham 四次矩](https://arxiv.org/pdf/0709.2345#page=2)。高度小于二时放宽到二。第二项使用 [Petrow 与 Young 定理 1.1](https://arxiv.org/pdf/1908.10346#page=1)。两处在移线后均只损失光滑函数的梅林变换一范数和被去掉的有限欧拉因子。导子一的留数在实际时域中已可忽略。

## 长度因子的消去

置 $z=Sp^2 w^2$。由大值界和 (2) 分别有

```math
 z\lesssim w^2+B_0 w^2/p^2,\qquad
 z\lesssim (Y/W^2)p^2/w^2 .
```

若第一式中的 $w^2$ 不足以控制左边，就将另一项与第二式相乘。因此

```math
 z\lesssim w^2+\sqrt{B_0Y}/W .
```

由上一轮式 (3)，还原单侧局部平方积分需乘 $M f/k$。恰有 $M f/k\le M/e=UW$，因此这一层的实际贡献至多

```math
 \lesssim U Y^{1/3} + U\sqrt{Y B_0}
 \ll U Y^{1/3} + U^{1/2} Y^{3/4} + Y^{7/6} + U^{1/5} Y .
 \qquad (3)
```

直接对商的三次幂用二次矩会丢掉这里的 $W^{-1}$。特别是第三项连 $U$ 也消失了。

## 一次比较四项

代入 $U\le N^{1-h}$， $Y\ll N^y$。四项的上界指数恰好相同，

```math
 1-h+y/3=(1-h)/2+3y/4=7y/6=(1-h)/5+y=1-\delta .
```

这是因为 $1-h=5y/6$。等号只说明上界的指数，未断言实际值能同时达到上界。于是中间盒也得到了局部平方界。两个这样的局部界由柯西合成局部一范数界，再按第 224 轮几何和核取等差段，代价为 $K N^{2-\delta}=N^{2+h}$。若一侧已经使用低盒上确界，直接用 $N^{1+2x_0}=N^{2+h}$。按原顺序恢复门槛与固定盒即证 (1)。

在 $23/64\le r\le55/144$，改取 $h=3r/4+3/64\ge(5r+2)/12$。此时 $h\le1/3$， $\delta\le7/144$，仍有 $1/3-\delta-1/16>1/5$， $(1+h)/2-\delta>2y/3$ 和 $1-\delta>y$。高盒的条件恰好取等。增大 $h$ 只会使 (3) 的上界指数下降或不变，预算 $1-\delta$ 则上升，因此合并仍成立。

对 $r=2/7$，第三项 $Y^{7/6}$ 可达到 $N$ 的预算。单改辅助约数不能同时改善 (3) 中的逐点项和最后一项。下一步要检查哪些参数真的允许各项接近界，尤其当 $X$ 接近 $N^{5/7}$ 时，短除数已有正幂长度。

## 核验范围

[FourthBalance.lean](../lean/FourthBalance.lean) 核验两条分层不等式的合并、长度归一化、四项的代数与指数、主区间参数及示例。解析估计、区间拼接与冻结命题未形式化。

按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/FourthBalance.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。
