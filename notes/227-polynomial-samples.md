# 从等差段到整系数多项式的取值

**第 227 轮，2026-12-16。** [上轮](226-fourth-balance.md)控制了任意公差的短等差段。其证明还给出一种对正测度的一致控制。把高次和的低阶幂和先固定，就能处理弯曲的取值序列。

## 结论

固定 $k\ge2$， $s=k(k+1)/2$。设 $P(t)=a_0+\cdots+a_k t^k$ 为整系数多项式， $a_k\ne0$，允许系数依赖于 $N$。假定 $1\le t\le T$ 的所有整数取值 $P(t)$ 均在 $[N,2N]$， $T$ 为正整数。令

```math
 K=T^k=N^r,\qquad 2/7\le r\le 11/24,\qquad
 h=\max\left(\frac{5r+2}{12},\frac{3r}{4}+\frac3{64}\right).
```

对任意固定 $A,\epsilon>0$，有纸面界

```math
 \boxed{\displaystyle
 \#\{1\le t\le T: |F(P(t))|>N(\log N)^{-A}\}
 \ll_{k,A,\epsilon} T N^{-(r-h)/s+\epsilon}.}
 \qquad (1)
```

可换用[第 222 轮](222-global-exception.md)的 $G$。这里计的是参数，允许取值重复。例子如下，最后一列略去任意小的正损失。

| 次数 | 参数个数 | 例外参数个数上界 |
| --- | --- | --- |
| 二次 | $N^{1/6}$ | $N^{17/108}$ |
| 三次 | $N^{1/9}$ | $N^{23/216}$ |

一般地，对每个固定 $k$，只要参数长度指数超过 $2/(7k)$ 就开始有幂次节省。若参数更长，分割成许多完整的允许长度的区间并在末端用重叠区间补齐，平移自变量不改变次数或系数的整数性。

## 每对盒共用的正测度

取任意正整数 $D$，满足 $DK\ll_k N$。对[第 224 轮](224-short-progression.md)的每个固定盒，有

```math
 \sup_\theta\int_{\mathfrak m\cap\lbrace\Vert D\alpha-\theta\Vert\le 1/K\rbrace}
 |A_1(\alpha)|^2\,d\alpha\lesssim N^{1+h-r}.
 \qquad (2)
```

这里 $\lesssim$ 允许任意小的幂次损失。上轮在 $r\le55/144$ 时对中间盒和高盒已直接证明 (2)。低盒原来只用全圆系数平方和，现在用其上确界 $\lesssim N^{(1+h)/2}$ 乘以逆像长度的平方根，平方后恰为 (2)。小 $M$ 的盒用全圆正交。 $r\ge55/144$ 时用第 224 轮，低盒的上确界 $\lesssim N^{2/3}$，此时 $h\ge1/3$。这些证明只需 $DK\ll_k N$，常数倍的变化可吸收到估计中。

用[第 223 轮](223-higher-differences.md)的相位合计，保留全部固定盒，无须再去大值集。将每对盒的乘积取绝对值，乘 $\mathbf1_{\mathfrak m}$，除以 $N$ 和足够大的对数幂，所得密度定义正测度 $\mu_i$。由柯西和 (2)，

```math
 \mu_i(\mathbb T)\le1,\qquad
 \sup_\theta\mu_i\big(\lbrace\Vert D\alpha-\theta\Vert\le1/K\rbrace\big)
 \lesssim N^{h-r}.
 \qquad (3)
```

令 $E$ 是 (1) 的例外参数的任意子集， $R=|E|>0$。与第 223 轮相同，在分离标记比较、去共同弧和分盒时，使总逐点误差小于门槛一半。逐个参数取相位，对积累的指标取绝对值，得

```math
 (\log N)^{-C}R\le\sum_i p_i\int |S_i|\,d\mu_i,\quad
 S_i(\alpha)=\sum_{t\in E} c_{i,t}\mathrm e(P(t)\alpha),\qquad
 |c_{i,t}|\le1,\quad p_i\ge0,\quad\sum_i p_i\le1 .
 \qquad (4)
```

常数可依赖固定的比较形式。各盒的取舍和相位均在 $c_{i,t}$ 中。这里的 $i$ 遍历盒对及分离项。 $E$ 的选取不影响 (3)。

## 在一条等差段上的二次型

若 $B(\alpha)=\sum_{m=0}^{\lfloor sK\rfloor}b_m\mathrm e(mD\alpha)$，由 (3) 得

```math
 \int |B|^2d\mu_i\lesssim N^h\sum_m|b_m|^2 .
 \qquad (5)
```

确实，推前到 $\beta=D\alpha\bmod 1$，将圆周切成 $K$ 个等长小段。对 $B_0(\beta)=\sum_m b_m\mathrm e(m\beta)$，每段上的模平方上确界至多为段平均加该段 $\int 2|B'_0B_0|$。乘以最大段质量后合计，用正交和 $\Vert B'_0\Vert_2\le 2\pi sK\Vert B_0\Vert_2$ 即得 (5)。公差取负时用反射即可，整段再平移也不改变范数。

特别地，若 $W(z)=\sum_i p_i|\widehat\mu_i(z)|$，则在任意起点和至多 $sK+1$ 项的公差 $D$ 等差段 $\mathcal B$ 上， $\sum_{z\in\mathcal B}W(z)^2\lesssim N^h$。对每个测度，以相应傅里叶系数作有限线性组合，用 (5) 及 $\mu_i(\mathbb T)\le1$ 得此界，再对指标用柯西。这个结论无需差值段位于 $[N,2N]$。

## 固定低阶幂和

取 $D=|a_k|$。步长 $b=\lfloor(T-1)/k\rfloor$ 的 $k$ 次差分给出 $k!a_k b^k$。在 $t=1$ 处计算，所有差分用到的点都在范围内，该线性组合为 $O_k(N)$。因 $b\gg_k T$，遂有 $DK\ll_k N$。

展开 $S_i^s$，按有序元组的前 $k-1$ 个幂和

```math
 v_j=\sum_{\nu=1}^s t_\nu^j,\quad 1\le j < k
```

分组。组数至多为 $O_k(T^{s-k})$，因为 $1+\cdots+(k-1)=s-k$。每组频率是 $sa_0+\sum_{j < k,\ j\ge1}a_jv_j+a_k v_k$， $0\le v_k\le sK$。即使不同组的频率彼此重叠，也可先在各组之间用柯西，再对每组用 (5)。若 $r_E(\mathbf v)$ 计全部 $k$ 个幂和固定时的有序表示数，则

```math
 \int |S_i|^{2s}\,d\mu_i
 \lesssim T^{s-k}N^h\sum_{\mathbf v} r_E(\mathbf v)^2.
 \qquad (6)
```

例如二次多项式时，三个取值之和在固定三个参数之和后，只剩平方和在变化。这里没有要求一次项与二次项互素，也没有要求组与组之间相隔很远。

最后一步需要依赖实际子集的界

```math
 \sum_{\mathbf v} r_E(\mathbf v)^2\lesssim R^s .
 \qquad (7)
```

使用 [Bourgain、Demeter 与 Guth 定理 4.1](https://arxiv.org/pdf/1512.01565#page=4) 的带权离散限制估计。取 $t_j=j/T$，系数 $\mathbf1_E(j)$，指数 $2s=k(k+1)$。在第 $l$ 个实坐标中周期为 $T^l$。取半径为充分大常数倍 $T^k$ 的球，其内接立方体上权有固定下界，且可铺入总体积至少为球体积固定比例的完整周期盒。每个周期盒上模的 $2s$ 次幂平均恰为 (7) 左端，由正交即得。定理的右端取 $2s$ 次幂后为 $O_{k,\eta}(T^\eta R^s)$，其中 $\eta>0$ 任意。若仅用无权全区间计数 $T^{s+o(1)}$，会损失 (1) 中一半的节省。

对 (4) 的联合测度用 Hölder，再代入 (6)、(7)，有

```math
 R^{2s}\lesssim T^{s-k}N^h R^s .
```

约去 $R^s$ 并用 $T^k=N^r$，即得 (1)。这项限制针对多项式取样。还没有从已有的加性能量下界推出所有例外集都含有这样的稠密取样，更没有排除一个孤立的例外。

## 核验范围

[PolynomialSamples.lean](../lean/PolynomialSamples.lean) 核验复数组间柯西、有限权不等式、约去幂次、次数求和递推、二次式分组和示例。离散限制定理、正测度估计以及完整命题未形式化。

按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/PolynomialSamples.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。
