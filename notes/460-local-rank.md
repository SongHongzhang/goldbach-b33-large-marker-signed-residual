# 小模数相位矩阵的列数方差

**第 460 轮，2026-12-17。** [第 457 轮](457-ratio-cost.md)对每个大素数分别给出完整二次正交的代价下限。现在保留四个小模数余类，对大素数取平均。在几乎全部质量上，哪怕对小模数相位作任意精确分离，逐项用该轮的两种办法取小也省不下任何因子。

## 四个余类上的方差

取该轮正频率满盒，固定相异素数 $u,v\asymp B^{11}$，令

```math
 Q=B^{85},\quad q\in[Q,2Q]\ \text{为素数},\quad
 K=B^{s-16},\quad H=B^{107-s},\quad 54.5\le s\le56,
 \qquad M=H^2/Q,\quad P=K^4/Q.
```

在 $(\mathbb Z/u)^2\times(\mathbb Z/v)^2$ 中，取单位四元组 $\lambda$ 指定 $k,k',w,w'$ 的余类。总群大小记为 $D=(uv)^2$。令 $N_\lambda$ 为只限余类的列数， $m_{q\tau}(\lambda)$ 为另限 $kw=\tau^2 k'w'\bmod q$ 的列数。非单位四元组上二者置零。则

```math
 \boxed{\sum_{q,\tau}\mathcal V_{q\tau}\ll B^{o(1)} Q K^4,\qquad
 \mathcal V_{q\tau}=\sum_\lambda\left|m_{q\tau}(\lambda)-
                 \frac{N_\lambda}{q-1}\right|^2 .} \qquad (1)
```

这里 $\tau$ 取所有非零类。先把 $\tau^2$ 换成一般单位，平方映射至多二对一，故只付因子二。对固定 $\lambda$ 用乘法特征正交，主特征恰好产生所减的项。记 $S_i(\chi)$ 为第 $i$ 个指定余类中对 $[1,K]$ 的特征和。对 $\tau$ 合计平方偏差得到上界

```math
 \frac{2}{q-1}\sum_{\chi\ne\chi_0}\prod_{i=1}^4|S_i(\chi)|^2
 \le\frac{1}{2(q-1)}\sum_i\sum_{\chi\ne\chi_0}|S_i(\chi)|^8 .
```

对第 $i$ 个余类，四次幂 $S_i(\chi)^4$ 的系数与 $q$ 无关，支于 $[1,K^4]$，每项至多为四重约数函数，系数和至多 $O((K/B^{11})^4)$。因 $K^4\ll B^{160}< Q^2$，用[第 300 轮](300-conductor-mean.md)的本原特征大筛，对 $q,\chi$ 的八次矩至多 $B^{o(1)}Q^2(K/B^{11})^4$。乘回 $O(1/Q)$ 并合计 $O(B^{44})$ 个余类即得 (1)。

这里的大筛也可直接看出。对长度 $N\le Q^2$ 的系数 $a_n$ 置 $f(x)=\sum_n a_n e(nx)$。对固定 $q$，将 $f(j/q)$ 在单位 $j$ 上作乘法变换。非主特征的高斯和模长为 $\sqrt q$，由展开模平方后按两变量的比值求和即得。故特征平方和至多 $\sum_j^* |f(j/q)|^2$。所有既约点间距至少 $1/(4Q^2)$，在各点取互不相交的长 $1/(8Q^2)$ 的区间。点值平方至多是区间均值加 $2\int|ff'|$。合计后用 Parseval 和柯西，得到 $O((Q^2+N)\sum|a_n|^2)$。

对全部局部频率碰撞， (1) 因而给出

```math
 \sum_{q,\tau,\lambda}m_{q\tau}(\lambda)^2
 \ll B^{o(1)}Q^2(P+P^2/D).
```

用到了 $N_\lambda\ll K^4/D$。中心 $s=56$ 时除以大素数的个数后，偏差项和均值项的指数分别是 $160,191$。若还要求[上轮](459-column-slopes.md)的 $X$ 相同，这仍是上界，尚未利用这个额外条件。

## 为什么二次正交不再节省

只取高度大于 $B^{37}$ 的 $\tau$。令 $C$ 为第 457 轮的局部相位矩阵，行数 $n\ll M$，列数 $m=\sum_\lambda m_{q\tau}(\lambda)$。行对应群中元素

```math
 r_i=((1/h,1/h')\bmod u,\ (1/h,1/h')\bmod v).
```

它们互异，否则相减除以 $uv$ 与高度下限矛盾。列对应 $\lambda$ 经各坐标取逆和单位缩放后的频率 $\xi$，每个坐标的正负号也并入缩放。于是 $C_{ij}$ 就是该频率在 $r_i$ 处的加性特征值。

在 $CC^*$ 中先代入列数均值。每个频率权至多 $O(P/D)$，对任意行向量的二次型用完整频率正交，故这部分算子范数至多 $O(P)$。对偏差矩阵 $E$，其条目恰为列数偏差在 $r_i-r_{i'}$ 的未归一化傅里叶变换。每个差有至多 $n$ 个表示，所以

```math
 \|E\|_{\rm op}^2\le\sum_{i,i'}|E_{ii'}|^2\le nD\mathcal V_{q\tau}.
```

由 (1)， $\mathcal V_{q\tau}>BP$ 的 $(q,\tau)$ 对数至多 $B^{-1+o(1)}Q^2$。其余组有 $nDBP\ll B^{-4}P^2$，因为 $M D/P$ 的指数至多为 $-5$。于是

```math
 \|C\|_{\rm op}^2=\|CC^*\|_{\rm op}\ll P=o(q).
```

对任意精确分离 $C=\sum_\ell a_\ell d_\ell^{\mathsf T}$，用 $C$ 本身作对偶测试。每项和 $C$ 的逐项共轭内积绝对值，既至多为两个一范数之积，也至多为 $\Vert C\Vert_{\rm op}$ 乘两个二范数之积。因此在上述组中

```math
 nm=\langle C,C\rangle\le\sum_\ell
 \min\left(\|a_\ell\|_1\|d_\ell\|_1,\sqrt q\|a_\ell\|_2\|d_\ell\|_2\right).
```

右边正是第 457 轮式 (1) 的理想计费，按单个条目分离则可等于 $nm$。

最后核对例外所占质量。对每个 $q$，第 457 轮式 (2) 给出长比值上 $\sum nm\gg QMP$ 及 $\sum(nm)^2\ll B^{o(1)}Q(MP)^2$。在全部大素数上对例外组用柯西，损失至多 $B^{-1/2+o(1)}Q^2 MP$，相比总质量可忽略。合计相异小素数对并按第 456 轮式 (1) 归一化，再对大素数取平均，理想计费仍至少为 $B^{-22-o(1)}$。在 $s=55.99$ 比目标超支 $4.98$ 个指数单位。

这里给出的是正频率满盒上一种估计的代价。实际带符号和仍可能更小。下一步把对偶测试换成从行二范数到列四范数的估计，检验先分离局部相位是否同样影响第四次矩。

[LocalRankB.lean](../lean/LocalRankB.lean) 的 `B33.blrkz_deviation`、`B33.blrkz_eighth`、`B33.blrkz_trace`、`B33.blrkz_dual`、`B33.blrkz_budget` 核验平方偏差、八次矩放宽、平方合计、对偶取小和尺度余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/LocalRankB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
