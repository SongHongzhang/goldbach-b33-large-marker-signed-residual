# 从截断和的孤立跳点得到两种符号的下界

**第 182 轮，2026-12-16。** [第 180 轮](180-smooth-balance.md)在上段先合并光滑除数，再把正负部分分别折入下段。这里证明，即使只取粗数因子 $a=1$，两个部分的调和质量也可以同时很大。结论先针对光滑整数上的平均，尚未加上原来的移位条件。

## 目标和参数

沿用[上一轮](181-tilted-moment.md)的 $L=\log(2n)$， $b=1/\log 2$， $\delta=1-b+b\log b$， $C_X(s)=\sum_{d\mid s,\ d\le X}\mu(d)$。置 $\lambda=\log L$， $y=n^{1/\lambda^3}$， $U=\lfloor n^{1/16}\rfloor$。对两个符号定义

```math
A_\pm(s)=\sum_{\substack{n^{0.057525} < W\le U\\ W\ {\rm prime}}}
 \frac{\max(\pm C_{U/W}(s),0)}W .
```

对每个充分大的 $n$，存在一族与 $n$ 互素、平方自由、所有素因子不超过 $y$ 的整数 $\mathcal S$，使得

```math
s\le n^{2/\lambda^2}\quad(s\in\mathcal S),\qquad
\boxed{\displaystyle\sum_{s\in\mathcal S}
\frac{\min(A_+(s),A_-(s))}{s}
\gg L^{1-\delta}\lambda^{-O(1)}.}
\qquad (1)
```

对同一个 $s$ 取较小的一边。下面给出纸面证明。

## 让排序后的素数有足够间距

置 $K=\lambda^4$，取最大的整数 $k$ 使 $K2^k\le\log y$。则 $k=b\lambda+O(\log\lambda)$。对 $j=1,\ldots,k$，第 $j$ 格包含不整除 $n$ 且满足

```math
K2^{j-1}<\log p\le K2^j
```

的素数。每格的倒数和均为 $\log 2+O(1/K)$。这由[第 9 轮式 (7)](009-balanced-cutoff.md)分部求和得到，去掉整除 $n$ 的素数至多损失 $O(Le^{-K})$。记总倒数和为 $Z$。独立抽取 $k$ 次，每次取到 $p$ 的概率为 $1/(Zp)$。保留抽取的标号，允许暂时重复。

要求前 $j$ 格合计至多 $j$ 枚，对每个 $j$ 成立。若格号均匀，此事件的概率至少是 $1/k$。确实，令 $F(j)$ 为前 $j$ 格的枚数减 $j$， $F(0)=F(k)=0$。在 $F$ 的最大值处切开，把后段接到前段之前，所有新前缀差都非正。对每个格号向量，至少一个循环平移合格，所有平移保均匀测度。实际分布下每个向量的概率与均匀概率之比是 $1+O(k/K)$，故仍有 $\gg1/k$。重复抽到同一素数的概率为 $O(k^2e^{-K})$。

在合格且无重复的情形，按从小到大排列 $p_1,\ldots,p_k$，有 $\log p_i>K2^{i-1}$。写 $s=\prod_i p_i$。由 $s\le y^k$ 得到 (1) 中的长度界。

## 固定一个除数，数离它很近的其它除数

对原始抽取标号的任一子集，取相应的积 $d$。若有另一子集的积 $d'$ 满足 $|\log d-\log d'|\le2$，称该子集有近邻。估计合格、无重复且指定子集有近邻的概率。

枚举两子集不同位置中素数最大者的**原始标号**，再枚举它在排序中的秩 $i$。固定其余 $k-1$ 次抽取。若该秩成立，较小的 $i-1$ 个位置已经确定。较大的位置不变，当前标号的取舍必须翻转，故只有 $2^{i-1}$ 种候选。每种候选把待定的 $\log p$ 限在长度四的区间里，并且 $\log p>K2^{i-1}$。这样的区间内素数倒数和为 $O(1/(K2^{i-1}))$，由固定倍比段上的素数上界即可。

因此即使不对排序事件作条件概率归一化，合计也至多为

```math
\sum_{\text{标号}}\sum_{i=1}^k
\frac{O(2^{i-1})}{Z K 2^{i-1}}
\ll k/K=o(1/k).
```

对全部 $2^k$ 个子集取平均，用马尔可夫不等式。合格、无重复且至少一半子集没有近邻的概率 $\gg1/k$。令 $\mathcal S$ 为这批乘积的集合。每个合格乘积的全部 $k!$ 种顺序都合格，因此

```math
\sum_{s\in\mathcal S}\frac1s\gg\frac{Z^k}{k!\,k}.
\qquad (2)
```

## 从除数间距读出两个符号

固定 $s\in\mathcal S$。对没有近邻的每个 $d>1$，在 $\log d$ 左右各取长 $1/2$ 的开区间。不同 $d$ 用到的区间互不相交。令 $\log(U/W)$ 分别落入这两个区间。因 $\log d\ge K$ 且 $\log s=o(L)$，两区间都在上段内。两边的素数倒数和各自 $\gg1/L$，由第 9 轮式 (7) 取任意次对数精度即可。每边的 $C_{U/W}(s)$ 恒定，两边之差是 $\mu(d)=\pm1$。由三角不等式

```math
A_+(s)+A_-(s)\gg2^k/L .
```

再看两者的差。在 $W$ 上先求和，任取固定 $J>0$ 得

```math
A_+(s)-A_-(s)=
\sum_{d\mid s}\mu(d)\log\frac{\log U-\log d}{0.057525\log n}
+O_J(2^k L^{-J}).
```

这里所有上端 $U/d$ 均在下端以上，使用实际取整后的 $U$。主项是函数 $x\mapsto\log(\log U-x)$ 从零开始的 $k$ 次有限差，步长为各 $\log p_i$，符号不影响估计。逐次用微积分基本定理，其绝对值至多

```math
(k-1)!\frac{(\log y)^k}{(\log U-\log s)^k}
\le (O(\lambda^{-2}))^k .
```

这比任意固定负次幂的 $L$ 还小。取 $J=4$ 即得 $\min(A_+,A_-)\gg 2^k/L$。结合 (2)，用 $\log(k!)=k\log k-k+O(\log k)$ 和 $Z=k(\log2+O(1/K))$。所得下界的对数至少为

```math
k(\log2+1+\log\log2)-\lambda-O(\log\lambda)
=(1-\delta)\lambda-O(\log\lambda),
```

即得 (1)。下一步在短支中筛出 $s(n-pVt)=s$ 的精确条件，核对不同 $s$ 的贡献能否相加。

## 核验范围

[IsolatedCut.lean](../lean/IsolatedCut.lean) 核验孤立跳点、两区间合计、间距、位置预算、循环平移与平均、指数及两符号合并。按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/IsolatedCut.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化，完整冻结命题未证。
