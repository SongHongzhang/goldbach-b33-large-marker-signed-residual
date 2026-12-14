# 共享坐标的平方展开

**纸面推导，2026-12-14。** 这里只讨论一种辅助平方估计。下面把可以改进的计数损失和仍需要算术信息的部分分开。

## 两种上界

取正整数 $U$ 和网格 $G=\lbrace 1,\ldots,U\rbrace^2$。对实数组 $x$，令 $M=\sum_{i\in G}|x_i|$，并定义

```math
O(x)=\sum_{\substack{i,j\in G\\ i_1,i_2,j_1,j_2\ \text{两两不同}}} x_i x_j,\qquad
D(x)=\left(\sum_{i\in G}x_i\right)^2-O(x).
```

这与小标记证明中的 [off 和 square_split](https://github.com/CGandGameEngineLearner/goldbach-proofs/blob/e2cca9593b78168ebcf790f9d0c976cf1b43b1fe/lean/Conjectures/Goldbach/B33SmallMarkerSignedResidual/Shared3.lean#L1495-L1553) 使用同一组有序对。若 $|x_i|\le 1$，则

```math
|D(x)|\le \min\{6UM,M^2\}.
```

第一项沿用上述证明的计数。任一格点内部两坐标相同的项合计绝对值至多 $2UM$。余下的格点中，每个固定的 $i$ 最多与 $4U$ 个 $j$ 共享坐标，再付出 $4UM$。第二项直接把补集上的绝对值和放宽到所有有序对，所得正是 $M^2$。

对多行 $x_r$，若每行 $M_r\le K$，各项绝对值至多一，并且权 $v_r\ge 0$、 $V=\sum_r v_r$，则加权柯西不等式给出

```math
\left(\sum_r v_r\sum_i x_{r,i}\right)^2
\le V\sum_r v_r O(x_r)+V^2\min\{6UK,K^2\}.
```

## 放回一个素数块

参考 [collision_budget](https://github.com/CGandGameEngineLearner/goldbach-proofs/blob/e2cca9593b78168ebcf790f9d0c976cf1b43b1fe/lean/Conjectures/Goldbach/B33SmallMarkerSignedResidual/Shared4.lean#L35-L66)。考虑互异素数 $p,q>U$，分别在 $(P/2,P]$ 与 $(Q/2,Q]$ 内。取任意这样的有序对的子集。用该引理中的截断莫比乌斯加权计数偏差作行，行权为 $\Lambda(p)\Lambda(q)$。设两个余因子同在整数区间 $(l,h]$，其中 $0\le l < h\le n$。令

```math
T=\max_{1\le k\le h}\tau(k),\quad
R=\frac{4n}{PQ},\quad
K=(1+R)T^2+R\left(\sum_{d\le U}\frac1d\right)^3.
```

因为 $n/(pq)\le R$，原证明所用的行绝对质量界给出 $M_r\le K$。再由素数权总量的切比雪夫界得 $V\ll PQ$。令 $U=\lfloor n^{1/16}\rfloor$，在 $PQ\le n$ 时，用标准约数界 $T=n^{o(1)}$ 可得

```math
6UV^2K\ll n^{17/16+o(1)}PQ,\qquad
V^2K^2\ll n^{2+o(1)}.
```

因此对固定的 $\delta>0$，在 $PQ\le n^{15/16-\delta}$ 的块上，第一项足以把这部分误差压到 $o(n^2)$。当 $PQ$ 与 $n$ 同阶，第二项省去了原上界中的 $n^{1/16}$ 因子，仍未得到所需的小量。

## 一个限制与下一步

令 $x$ 只在 $(1,1)$ 取一，其余全为零。此时 $M=1$、 $O(x)=0$、 $D(x)=1$。给每行都用这个数组，平方左端恰为 $V^2$。所以仅凭上述绝对质量和逐项上界，无法统一把第二项再乘一个趋于零的因子。这个例子没有满足真实的算术行结构，不能反驳原命题。

下一步要检验真实行中共享坐标的贡献，特别是能否在素数对求和前保留符号。即使这一项得到改善，仍需处理四坐标互异的和、宽弧扣除，以及此处未涉及的相等素数和高次素数幂。
