# 宽弧的逐对逼近

**第 4 轮，2026-12-14。** 把素数与小除数合并为一个整数，可以处理弧内频率跨过整数的情形。下面给出两个范围内的纸面估计。有限算术恒等式已通过 Lean 核验。

## 同时保留两个截点

沿用[第 2 轮](002-sparse-rows.md)的 $A_p,C,e,B$，置 $L=\log(2n)$， $X=n^{7/16}$。取 $X < P\le n/(B+1)$， $U\le D\le B$。设 $W(D)$ 是原宽弧中只用分母 $r\le D$ 的并集，写

```math
\begin{aligned}
W_{pq}(D)&=\int_{[0,1]\cap W(D)}A_p(t)A_q(t)e(-nt)\,dt,\\ Z_{pq}&=(n-(p+q)B)_+,\\ K(U,n)&=\sum_{\substack{d,j\le U\\ (d,j)\mid n}}
 \frac{\mu(d)\mu(j)(d,j)}{dj}.
\end{aligned}
```

以下 $p,q$ 均为 $(X,P]$ 内的素数。包括相等素数在内，有

```math
\sum_{p,q}\log p\log q
\left|W_{pq}(D)-\frac{Z_{pq}}{pq}K(U,n)\right|
\ll L^{10}\left(\frac{P^2U^2 DH}{n}+PU^2+\frac{nU}{H}\right).
\qquad (1)
```

允许任取子集，包括同时保留原题的两个门槛。下列两种取法的右端都比 $n$ 小一个固定幂。

| 素数上界 | 分母上界 | 第一项的幂次，略去对数 |
| --- | --- | --- |
| $n^{29/48-\delta}$，固定 $0 < \delta < 1/6$ | $B$ | $1-2\delta$ |
| $n/(B+1)$ | $\lfloor n^{1/5}\rfloor$ | $119/120$ |

第二行还没有处理更大分母。两行都保留了 $K$，逼近本身不依赖莫比乌斯和的衰减。

## 把跨过整数的频率一起数

固定既约弧 $t=c/r+\beta$， $|\beta|\le H/(rn)$。因为 $p>X$，上限 $n/p$ 已小于 $B_3$。定义

```math
S_r=\sum_{\substack{d\le U\\r\mid d}}\frac{\mu(d)}d,\qquad
J_p(\beta)=\int_B^{n/p} e(px\beta)\,dx,\qquad
E_p=A_p(c/r+\beta)-S_rJ_p(\beta).
```

要证一致界

```math
\sum_p\log p\,|E_p|\ll PU L^3. \qquad (2)
```

把 $a=dk$ 代入。对固定 $p,d$ 写 $m=pd$。需要估计下式的绝对值，然后对 $p,d$ 求和。

```math
\sum_{B/d < k\le n/m} e(mkt)-
\mathbf 1_{r\mid m}\int_{B/d}^{n/m}e(mx\beta)\,dx.
```

这里 $r\mid m$ 等价于 $r\mid d$。每个 $m$ 至多出现一次，因为 $p>U$，第二个不同的大素因子不可能整除 $d$。按 $M < m\le 2M$ 分组，每个非空组满足 $M\ge X/2>B$。记 $h=M|\beta|$，到最近整数的距离记为 $\Vert\cdot\Vert$。

**若 $h\le 1/(4r)$。** 对 $r\nmid m$，扰动不超过中心到整数距离的一半。每个剩余类最多有 $M/r+1$ 项，乘 $c$ 置换剩余类。按几何和界求和，总计 $O(ML)$。对 $r\mid m$，离散和与积分之差为 $O(1)$。事实上，对 $|\theta|\le 1/2$，先把两端取整，各损失至多一。整数端点时比较几何级数与积分，使用

```math
\frac{e(\theta)}{e(\theta)-1}-\frac1{2\pi i\theta}=O(1).
```

零点为可去奇点， $\theta=0$ 时直接比较长度。

**若 $h>1/(4r)$。** 积分项只在 $r\mid m$ 时出现，每个至多 $O(1/h)=O(r)$，合计 $O(M)$。对离散和，先处理 $\Vert mc/r\Vert>4h$ 的类，仍合计 $O(ML)$。余下最多 $O(r\min(1,h))$ 个类，已经计入零类。每类中 $mc/r$ 的小数部分固定， $m\beta$ 沿步长 $r|\beta|$ 的等差数列移动，总跨度至多 $h$。

按最接近的整数分段，每类有 $O(1+h)$ 段。每段距该整数最近的一项用长度 $n/M$ 控制。其余项按距离排序，第 $j$ 项的距离至少是 $jr|\beta|/2$，因为长为 $2x$ 的区间内至多有 $1+2x/(r|\beta|)$ 个点。用几何和界，余下各类的总贡献至多

```math
\ll rh\left(\frac nM+\frac{L}{r|\beta|}\right)
\ll H+ML\ll ML.
```

这里用到了 $H=o(X)$。对所有倍比区间求和再放回对数权即得 (2)。

## 误差与主项

充分大时 $2HB < n$，不同既约中心的距离至少为两分母乘积的倒数，故各弧不交。分母一的两个端点半弧按周期拼成一条。总长度至多 $2DH/n$。另有

```math
\sum_p\log p\,|S_rJ_p(\beta)|
\ll \mathbf 1_{r\le U}\frac{nL^3}{r(1+n|\beta|)}.
```

展开乘积，含两个 $E$ 的项由 (2) 和总长度给出 (1) 的第一项。只含一个 $E$ 时，每个分母最多 $r$ 个中心，积分 $(1+n|\beta|)^{-1}$ 付出 $O(L/n)$，再对 $r\le U$ 求和给出第二项。主项的积分区间延至整条实线。每个分母的尾部代价至多

```math
\ll r\frac{n^2L^6}{r^2}
\int_{|\beta|>H/(rn)}\frac{d\beta}{(1+n|\beta|)^2}
\ll \frac{nL^6}{H}.
```

这给出第三项。以上各步都可以在对素数对求和之前取绝对值。

换元后 $pJ_p$ 是区间 $[pB,n]$ 的正号傅里叶变换。两个区间指示函数的卷积连续，变换的乘积在无穷远为 $O(|\beta|^{-2})$，故逐点反演成立。取值于 $n$，重合长度为 $Z_{pq}$，包括刚好接触时的零长度。于是

```math
\int_{\mathbb R}J_p(\beta)J_q(\beta)e(-n\beta)\,d\beta
=\frac{Z_{pq}}{pq}.
```

剩下的算术因子是 $\sum_{r\le U}c_r(n)S_r^2$，其中 $c_r(n)=\sum_{c\bmod r}^{*} e(-nc/r)$，星号要求既约。分母为 $g$ 的全部分数约分后按分母归类，给出

```math
\sum_{r\mid g}c_r(n)=g\,\mathbf 1_{g\mid n}.
```

展开平方后取 $g=(d,j)$，正得到 $K(U,n)$。这证明了 (1)。

## 严格核验的范围

[RamSquare.lean](../lean/RamSquare.lean) 用莫比乌斯反演的有限和定义实系数 `ram`。`B33.ram_divisors` 核验约数和，`B33.ram_pair` 核验一对指标的权，`B33.ram_square` 对任意实权证明平方和与公因子双和相等。取 $w(d)=\mu(d)/d$ 即为这里的代数步骤。从指数和识别系数、积分及渐近界仍属纸面证明。在[第 1 轮的环境](001-signed-overlap.md)运行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RamSquare.lean
```

三条定理都只使用 `propext`、`Classical.choice`、`Quot.sound`。下一步是证明 $K$ 的一致对数衰减，以及对更大分母保留分子求和中的相位。
