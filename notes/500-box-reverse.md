# 用半圆取样让全部行权和局部单位共用参数

**第 500 轮，2026-12-17。** [上轮](499-layer-point.md)在固定局部标量后才取中位数。扩大区间并校正首个傅里叶系数，可以让中位数放到全部上确界及组平均之外。以下仍只看同对正频率满盒，$`55.99\le s\le56`$，固定待检验的整数 $`N`$。没有同时控制所有 $`N`$。

## 只对入选数量作一次线性指数和

保留[第 486 轮](486-scalar-mean.md)的组、行和五个位置的限制。记第一列方向 $`x=k'_1/k_1`$，第二列方向 $`y=k'_2/k_2`$，均在模 $`q`$ 下计算。固定局部单位标量对 $`\beta`$。原三处单位相位之积为 $`e(\theta)`$，不含端点权。设

```math
 L=(q-1)/2,\quad D_L=\sum_{j=0}^{L-1}e_q(j),\qquad
 I(\theta)=\lfloor q\{\theta\}\rfloor+\{0,\ldots,L-1\}\pmod q .
```

取四个整数 $`\omega=(a,b,c,d)`$。对每组三行 $`i,l,r`$，令 $`f_{ilr,\beta}(x)`$ 计数方向为 $`x`$ 的第一列与第二列构成的有序对，除原限制外只要求

```math
 y=ax+b,\qquad cx+d\in I(\theta)\pmod q .
```

定义

```math
 H^\omega_{ilr,\beta}=
 \frac{q^2}{D_L}\sum_{x\bmod q} e_q(cx+d)f_{ilr,\beta}(x),\qquad
 T^\omega=\sup_{\beta,\ \Vert e\Vert_2^2=M}
 \left|\sum_{i,l,r}\overline{e_i}e_r H^\omega_{ilr,\beta}\right| .
```

沿用原来的置零规则。记 $`\mathbb E_g`$ 为[第 471 轮](471-residue-sieve.md)的原组平均。四个参数各自在 $`[0,\lceil2Q\rceil)`$ 的整数中独立均匀取值，所有组共用。则

```math
 \boxed{G(N)\ll B^{-5.36+o(1)}
 +\left(\frac{\mathrm{med}_\omega\,\mathbb E_g T^\omega}
 {M^3P^2}\right)^{1/4}.} \qquad (1)
```

只须将分子估到 $`O(B^{517-6s-\delta})`$，其中 $`\delta>0`$。中心 $`s=56`$ 时要求严格低于 $`181`$ 的指数。每组三行与固定标量下，入选列对数平均至多 $`O(P^2/q)`$，中心为 $`O(B^{65})`$。补偿因子模长约为 $`q`$。不能从这个数量界直接推出所需的带符号估计。

## 半圆的首个系数

先在每个固定组内用模 $`q`$ 均匀参数。$`|D_L|=\sin(\pi L/q)/\sin(\pi/q)\asymp q`$。每个列对的加权期望恰为

```math
 \frac{q^2}{D_L}\frac1{q^2}\sum_{j\in I(\theta)}e_q(j)
 =e_q(\lfloor q\{\theta\}\rfloor)=e(\theta)+O(1/q).
```

这里区间从取整后的点开始。若把区间改成以该点为中心，归一化因子也要跟着平移。

用 $`H_{ilr,\beta}`$ 表示取样前的列对相位和。按[第 498 轮](498-dual-ratio.md)记方向重数为 $`d_x`$，$`D=\sum_x d_x^2`$。不同 $`x`$ 的两仿射像两两独立。给定第一方向 $`x`$，第二方向为 $`y`$ 的概率是 $`1/q`$，每项权为 $`O(q)`$，至多 $`d_xd_y`$ 项。因此各第一方向的二次矩合计至多 $`O(qD^2)`$。加上均值偏差，得

```math
 \mathbb E_\omega |H^\omega_{ilr,\beta}-H_{ilr,\beta}|^2
 \ll qD^2+P^4/q^2 . \qquad (2)
```

现在换回公共整数参数。每个系数在模 $`q`$ 下的点概率至多 $`2/q`$，故非负二次矩至多放大十六倍。(2) 及前述入选数的上界照用。不要求不同素数间独立。

## 先取最大值，再对所有组求平均

令 $`\Delta_{ilr,\beta}=H^\omega_{ilr,\beta}-H_{ilr,\beta}`$。按三行用柯西，端点权可同时处理，因为

```math
 \sum_{i,l,r}|e_i e_r|^2=n M^2\ll M^3.
```

这里 $`n`$ 是行数。记 $`W`$ 为第 486 轮的原上确界。逐组有

```math
 |T^\omega-W|\ll
 M^{3/2}\left(\sum_{\beta,i,l,r}|\Delta_{ilr,\beta}|^2\right)^{1/2}.
```

局部标量对至多 $`uv`$ 个，三行至多 $`O(M^3)`$ 种。先在参数上取平均，用 (2) 后才在原组上平均。由第 498 轮式 (1) 得

```math
 \frac{\mathbb E_\omega|\mathbb E_g T^\omega-\mathbb E_g W|}{M^3P^2}
 \ll \sqrt{uv}_{\max}\left(\frac{\sqrt Q B^{o(1)}}P+\frac1Q\right)
 \ll B^{-21.46+o(1)} ,
```

其中 $`\sqrt{uv}_{\max}`$ 表示所有小素数对中 $`\sqrt{uv}`$ 的最大值。关键是方向重数的平方和 $`D`$ 在这里只用一次平均。中位数与常数 $`\mathbb E_g W`$ 的距离至多为上式分子两倍，由第 486 轮即得 (1)。所以这个取样也保留了原五重和中可能存在的大值，未证其小。

另以 $`q=7,11,13,17`$ 及有重复方向的五列，分别遍历全部 $`q^4`$ 组系数。按方向直接求得的均值与枚举均值绝对偏差小于 $`10^{-12}`$，中心二次矩相对偏差小于 $`10^{-12}`$。只检验有限等式。

下一步考察 $`f(x)`$ 与 $`f(x+\Delta)`$ 的相关。先检验较长平移平均能否处理对角和少量差值，保留其余差值上的线性相位。

[BoxReverseB.lean](../lean/BoxReverseB.lean) 的 `B33.bbrvz_average`、`B33.bbrvz_geom`、`B33.bbrvz_norm`、`B33.bbrvz_median`、`B33.bbrvz_ranges` 核验归一化均值、几何级数因子、平方比较、中位数双向放缩及指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/BoxReverseB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
