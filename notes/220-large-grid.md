# 高标记大值强迫两个频率共用分母

**第 220 轮，2026-12-16。** [第 36 轮](036-multiple-projection.md)对最上端给出 $11/24$ 的全局例外指数。那一轮在全圆只用了一侧的傅里叶上确界。这里检查接近该上界的频率会怎样聚集。先排除一维情形，留下一个明确的分母计数问题。

## 网格上的问题

令 $N$ 充分大， $P$ 为 $10N$ 到 $20N$ 间的素数， $0\le\theta < 1$。用 $\Vert x\Vert _P$ 表示到 $P\mathbb Z$ 的距离。记

```math
 Q=N^{2/3},\quad J=N^{1/16},\quad L=N^{13/48},
 \quad V=JL=N^{1/3},\quad R=N^{0.30}.
```

本篇的 $L$ 是商的长度。取小常数 $\eta>0$，用 $\lesssim$ 吸收 $N^{O(\eta)+o(1)}$，其中 $O$ 的常数独立于 $\eta$。假设

```math
 A(\alpha)=\sum_q b_q\sum_v c_v\,\mathrm e(qv\alpha),\quad
 q\le QN^\eta,\quad v\le VN^\eta,\quad
 |b_q|,|c_v|\le N^{o(1)},\qquad \mathrm e(t)=\exp(2\pi it).
```

两变量都是正整数。令 $S$ 为某些不同的 $0\le i < P$，满足

```math
 \left|A\left(\frac{i+\theta}P\right)\right|\ge QJ N^{-\eta},
 \qquad \Vert d(i+\theta)\Vert _P>2R\quad (1\le d\le R).
```

若 $|S|\ge L^2 N^{-\eta}$，则存在 $Z,D$ 满足

```math
 J^2\lesssim Z,\qquad D\asymp V_0^2/Z,\qquad
 R < D\lesssim L^2,\qquad V_0=C V N^{3\eta},
```

使得令 $M_d$ 为 $S$ 中满足 $\Vert di\Vert _P\le D$ 的点数，则有

```math
 \boxed{\displaystyle L^2D\lesssim \sum_{1\le d\le D} M_d^2.}
 \qquad (1)
```

$C$ 是足够大的绝对常数。频率集合过大时取其中 $\lceil L^2 N^{-\eta}\rceil$ 个证明即可。此后按这个数目计算。

## 两个大值的整数关系

写 $s=|S|$。给每个网格点选相位使所求和同向，对 $q$ 柯西，以光滑非负权放宽其支集。展开后按 $q$ 泊松，变换在

```math
 |a(i+\theta)-b(j+\theta)-hP|>P N^\eta/(QN^\eta)
```

外快速衰减，这里 $a,b$ 是两份 $v$，取最近的整数 $h$。确实取一个固定光滑紧支函数，在 $[0,1]$ 上大于等于一，尺度为 $QN^\eta$，其傅里叶变换在自变量超过 $N^\eta$ 后可截至任意幂次误差。余下每项至多 $O(QN^\eta)$。把 $(a-b)\theta$ 计入误差，得到

```math
 s^2 J^2\lesssim\sum_{i,j\in S} Z_{ij},\quad
 Z_{ij}=\#\{(a,b,c)\in\mathbb Z^3:\ |a|,|b|,|c|\le V_0,
 \ ai-bj\equiv c\bmod P\}.
 \qquad (2)
```

两个 $Q$ 因子分别来自柯西和泊松，已与大值门槛中的 $Q^2$ 抵消。右边放宽到有符号整数，包含零向量。按 $Z_{ij}\asymp Z$ 倍比分层，选对 (2) 有足够贡献的一层，即 $Z$ 乘该层的有序对数 $\gtrsim s^2J^2$。因此 $Z\gtrsim J^2$。

## 按盒内向量张成的维数分类

这些解构成行列式为 $P$ 的格与立方体的交。若有三个独立的盒内向量，其生成的子格在原格中指数为其行列式绝对值除以 $P$。同一陪集中的点平移同一个半开基本平行体，所得集合互不相交，且落在边长 $O(V_0)$ 的盒中。因此总点数 $O(V_0^3/P)\lesssim1$。零维同样不够。

**一维。** 至少有一个非零向量的三个坐标绝对值都至多 $X=C_1 V_0/Z$，由沿直线的等距排列即得。因 $X\lesssim N^{5/24}$， $a,b$ 均非零。否则会给某个网格点分母不超过 $X$、误差至多 $2X$ 的逼近，或得到零向量。

令 $\nu(y)$ 计 $ai\equiv y\bmod P$ 的表示数，其中 $0 < |a|\le X$， $i\in S$。点 $i=0$ 已排除。按乘法特征正交及 Hölder，

```math
 \sum_y\nu(y)^2
 \lesssim X(1+X^5/P)^{1/5}s^{6/5}.
```

确实，取所有特征的归一化平均，短变量和的十次矩至多 $N^{o(1)}X^5(1+X^5/P)$，因为五数乘积的重数为约数级。集合和的 $5/2$ 次矩由二次矩及上确界给出 $s^{3/2}$。用指数 $5,5/4$ 即得上式。

每个 $c$ 给出的数对数至多 $\sum_y\nu(y)\nu(y-c)\le\sum_y\nu(y)^2$。由此一维部分对 (2) 的贡献至多

```math
 \lesssim ZX^2(1+X^5/P)^{1/5}s^{6/5}
 \lesssim N^{29/24-1/120}.
```

最后一步用 $Z\gtrsim N^{1/8}$，且 $ZX^2$ 随 $Z$ 递减。需求为 $s^2J^2\gtrsim N^{29/24}$，故取 $\eta$ 足够小即可排除这一部分。

**二维。** 在盒内向量所张的平面与原格的交中取最短非零向量 $u$，欧氏长 $\lambda$。在此平面内的整个格中对独立于 $u$ 的向量 $w$ 取 $\Delta=\min |u\times w|$。所有叉积共线，任两个叉积之差也是同类叉积。于是不同叉积相距至少 $\Delta$，且 $\Delta\ll\lambda V_0$。同一叉积的原像点落在平行于 $u$ 的一条直线上，间隔至少 $\lambda$。故

```math
 Z\ll(1+\lambda V_0/\Delta)(1+V_0/\lambda)
 \ll V_0^2/\Delta .
```

取达到此最小值的向量与 $u$，写两行为 $(a,b,c),(a',b',c')$。令 $d=ab'-a'b$，有

```math
 di\equiv cb'-c'b,\qquad dj\equiv ca'-c'a\pmod P .
```

三个二阶子式的绝对值都至多 $\Delta\ll V_0^2/Z$。若 $d=0$，另两个也为 $P$ 的倍数，因都小于 $P$，这与独立性矛盾。可同时换号使 $d>0$。取 $D=C_2 V_0^2/Z$，则 $d\le D$，两下标均计入 $M_d$。若 $D\le R$，加入 $d\theta$ 后仍在 $2R$ 内，矛盾。

二维部分必须承担 (2) 中至少常数比例的所选层贡献。因此

```math
 Z\sum_{d\le D} M_d^2\gtrsim s^2J^2,\qquad
 s^2J^2/V^2\gtrsim L^2.
```

这就证明了 (1)。下一步在 $v=j\ell$、短除数 $j$ 带权而 $\ell$ 可光滑求和时，检验 (1) 右端能否比 $L^2D$ 省固定幂次。分母约分后必须保留重复的倍数以及每个分子附近不止一个的网格点。

## 核验范围

[LargeGrid.lean](../lean/LargeGrid.lean) 核验两行消元、同余、平面计数的代数、一维指数余量及尺度换算。格点分类和大值估计为纸面证明，完整冻结命题未证。

按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/LargeGrid.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。
