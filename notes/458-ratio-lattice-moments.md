# 在比值格上平均行倒数的高次矩

**第 458 轮，2026-12-17。** [上轮](457-ratio-cost.md)的行数平均只有 $H^2/q$。这里证明，即使取四次矩或六次矩，这些行的倒数在大素数处仍只有对角量级的平均能量。关键是把基向量的两个坐标合起来看，换基后出现的新参数也只有常数重数。

## 结论

沿用 $q\asymp B^{85}$ 为素数、 $H=B^{107-s}$、 $54.5\le s\le56$，记 $M=H^2/q$。对每个非零 $\tau\bmod q$ 取

```math
 \mathcal H_\tau=\{h:0< |h|\le H,\ \exists\, h',\ 0< |h'|\le H,\ h'\equiv \tau h\bmod q\}.
```

$h'$ 自动唯一。可任取子集，并可令 $H$ 带固定常数。只取最短非零表示高度大于 $B^{37}$ 的 $\tau$，记为 $G$。令 $E_r(\tau)$ 计 $2r$ 个 $h_i\in\mathcal H_\tau$ 满足

```math
 \sum_{i=1}^{2r}\epsilon_i/h_i=0\bmod q,\qquad
 \epsilon_i=1\ (i\le r),\quad \epsilon_i=-1\ (i>r).
```

则有纸面上界

```math
 \boxed{\sum_{\tau\in G}E_r(\tau)\ll B^{o(1)} q M^r,\qquad r=2,3 .} \qquad (1)
```

相应地，任取模长至多一的行权 $a_{\tau h}$，有

```math
 \sum_{\tau\in G}\sum_{x\bmod q}
 \left|\sum_{h\in\mathcal H_\tau} a_{\tau h} e_q(x/h)\right|^{2r}
 \ll B^{o(1)} q^2 M^r .
```

这是完整正交的直接结果。行权可带固定的小模数频率，尚不能在取 $x$ 的和时逐点重选。

## 短基和第二个格

行格由 $h'\equiv \tau h\bmod q$ 定义，行列式绝对值为 $q$。选最短非零向量 $(a,b)$，用最大范数，设长在 $[A,2A)$。按倍比分段， $B^{37}/2\le A\ll\sqrt q$，上界由抽屉原理得。该向量在格中本原，故可以补为一组基。将另一向量沿第一向量取最近整数平移，得 $(c,d)$ 满足

```math
 ad-bc=\pm q,\qquad |c|,|d|\ll q/A.
```

确实垂直高度为 $q/\sqrt{a^2+b^2}$，平行分量至多为第一向量欧氏长的一半。写 $(h,h')=(ax+cy,bx+dy)$，由逆矩阵

```math
 |x|\ll H/A,\quad |y|\ll HA/q .
```

两上限都至少为常数，乘积为 $M$。设 $t=c/a\bmod q$，这里 $a\ne0\bmod q$，否则第一向量的两个坐标都为零。于是 $h=a(x+ty)\bmod q$。

**每段内固定 $t$ 只给出 $O(1)$ 个原比值。** 事实上，将基矩阵转置， $(a,c),(b,d)$ 属于第二个格 $Y\equiv tX\bmod q$，行列式仍为 $\pm q$，因此也是基。在该格的矩形 $|X|\ll A, |Y|\ll q/A$ 中，逆矩阵给出两个基坐标均为 $O(1)$。一旦有一组这样的基，所有候选行都在这个有限列表内。选两行后 $\tau=b/a\bmod q$ 已定。

## 哪些等式是恒等式

固定 $2r$ 个非零小向量 $(x_i,y_i)$，只考虑所有 $x_i+t y_i$ 在实际点都不为零的情形。在 $\mathbb F_q(Z)$ 中写

```math
 F(Z)=\sum_i\frac{\epsilon_i}{x_i+Zy_i}.
```

若 $F$ 不恒为零，清分母得到次数至多 $2r-1$ 的非零多项式。由根数和刚证的重数，每段这部分至多花 $O_r(M^{2r})$。因 $M\ll B^{20}$ 且 $r\le3$，这项小于 $qM^r$。

若 $F$ 恒为零，把各向量按无向本原整数方向分组。不同方向的行列式绝对值至多常数乘 $M< q$，所以模 $q$ 后仍不同。每个非水平组对应独立的简单极点，乘以该组的线性分母再代入极点，该组系数之和必须为零。去掉这些组后水平组的常数项也必须为零。因而在每个大小为 $l$ 的组，写向量为本原方向乘非零整数 $z_i$，便有

```math
 \sum_{i\ \mathrm{在该组}}\epsilon_i/z_i=0\bmod q .
```

设该方向在矩形内允许的最大倍数为 $D$。因 $D\ll\max(H/A,HA/q)\ll B^{15.5}$，清分母后分子绝对值至多 $lD^{l-1}\ll B^{77.5}< q$。所以这是有理数等式，且 $l\ge2$。

乘积 $\prod |z_i|$ 中每个出现的素数至少出现两次，否则清分母后恰有一项不被该素数整除。所有这种正整数都形如 $f^2g^3$，不超过 $D^l$ 的至多 $O(D^{l/2})$ 个，因 $\sum_g g^{-3/2}$ 收敛。再用约数界和有限种符号，每个方向至多花 $B^{o(1)}D^{l/2}$。各方向的 $D$ 之和为 $O(M)$，故合计至多 $B^{o(1)}M^{l/2}$。对各组相乘，再计入有限种分组，恒等部分对每个 $\tau$ 至多花 $B^{o(1)}M^r$。合计所有段即得 (1)。

## 从行回到列

取上轮的 $K=B^{s-16}$，令 $P=K^4/q$。用一个条件计算说明 (1) 的潜力。固定一对 $u,v$，假如每个 $\tau$ 的列可使用同一份行权，且大素数列频率 $X$ 的重数至多 $B^{o(1)}$，则列总数至多 $2K^4$，由 Hölder 及 (1)，合计绝对行和至多

```math
 B^{o(1)}(qP)^{1-1/(2r)}(q^2M^r)^{1/(2r)} .
```

除以 $qPM$ 后，节省的指数为

```math
 \frac{r(129-2s)+(4s-149)-85}{2r}
 =\begin{cases}6&r=2,\\ (153-2s)/6&r=3.\end{cases}
```

在 $s=56$ 时两者均超过所需的 $5$。这里有两个未满足的条件。实际小模数相位依列变化，且列频率的重数未得所需控制。直接将所有小模数频率加到完整矩中会多付 $(uv)^{1/r}$。下一步把列频率的两项分别记录，检验同时碰撞的数量，再考察投影到真实小模数比值时增加的交叉项。

[RatioLatticeB.lean](../lean/RatioLatticeB.lean) 的 `B33.brltz_basis`、`B33.brltz_row`、`B33.brltz_pole`、`B33.brltz_roots`、`B33.brltz_clear`、`B33.brltz_scales` 核验格坐标反演、转置后的比值、极点区分、根数界、四项清分母与尺度余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RatioLatticeB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
