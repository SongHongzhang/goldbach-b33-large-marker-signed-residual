# 三处移位同时正交后的行差估计

**第 475 轮，2026-12-17。** [第 472 轮](472-shift-fiber.md)的短段构造限制了分别估计两种移位均值的办法。这里用真实相位同时约束列对的投影与行差方向。对[第 471 轮](471-residue-sieve.md)的同对局部量，例外数的指数可降低 $11$。

## 结论

沿用第 471 轮的 $\mathcal I,Y,B,Q,M,P,R=(u,v),f_{q,R},G$。仍只处理 $55.99\le s\le56$、未缩短、两份小模数对相同的正频率满盒。设 $P=B^c$，其中 $c=4s-149$。对固定 $0<\kappa<8.5$，

```math
 \boxed{\#\{N\in\mathcal I:G(N)>B^{-\kappa}\}
 \ll B^{4\kappa-11+o(1)}P^{-1/2}
 \left(\frac YQ+QB^{22}\right).} \qquad (1)
```

取 $Y\asymp B^{176}$ 和 $\kappa=5+\delta$，其中 $0<\delta<3.5$，得到例外数至多 $B^{78.52+4\delta+o(1)}$，比例至多 $B^{-97.48+4\delta+o(1)}$。这个结论不适用于整个临界区或原题。

## 行差的筛选

固定 $R$，以下 $\mathbb E$ 表示对 $q,\tau$ 取平均。记 $m$ 为实际列数，含两处互素条件，在任何删列之前计数。由[第 460 轮式 (1)](460-local-rank.md)对所有局部列余类合计，再用柯西，

```math
 m\le C P+e,\qquad e\ge0,\qquad
 \mathbb E e^2\ll B^{44+o(1)}P . \qquad (2)
```

确实均值项合计至多 $K^4/(q-1)$，偏差平方至多为局部余类数乘该轮方差。

按[第 470 轮](470-slope-gram.md)扣去短比值和重线列，再按[第 473 轮](473-fiber-lines.md)删列。只在长比值上对保留的列作柯西。行对中去掉整数共线者，含相同行，再去掉某处两个局部差坐标同时为零者。令 $J$ 为去掉的行对数，短比值置零。由[第 467 轮](467-row-difference.md)的本原方向计数和[第 468 轮](468-local-shift-gram.md)的差向量除以小素数计数，

```math
 J\ll M^2,\qquad \mathbb E J\ll B^{o(1)}(M+M^2 B^{-22})\ll B^{o(1)} M .
```

这两处计数只要求行数 $O(M)$ 或对全部比值直接合计，所以允许第 470 轮的高度门槛 $Q/H$。用 (2) 得

```math
 \mathbb E Jm\ll B^{o(1)}(MP+M^{3/2} B^{22} P^{1/2})
 \ll B^{o(1)}MP .
```

末步用 $M B^{44}\le P$。

令 $T_{il}$ 为保留列在行差上的无权变换，定义

```math
 W=\sum_{(i,l)\ \text{保留}}|T_{il}|,\qquad
 Z_{q,R}(b,x,y)=(M^2P)^{-1}\mathbb E_\tau W .
```

短比值上置 $W=0$。三个移位 $b,x,y$ 分别取模 $q,u,v$，任一非单位时令 $Z=0$。列柯西给出的平方上界为 $m(Jm+W)$。由于逐 $q,R$ 都有 $\mathbb E_\tau m\ll P$，对比值用柯西可得

```math
 f_{q,R}\ll c_{q,R}+\sqrt{Z_{q,R}},\qquad
 \mathbb E_{q,R}c_{q,R}\ll B^{-8.5+o(1)} . \qquad (3)
```

其中 $c_{q,R}$ 与移位无关，包含短比值、删列及 $(\mathbb E_\tau Jm/(M^2P))^{1/2}$。这次对该确定项也使用了大素数平均。

## 三个同时成立的条件

用 $\mathbb E_*$ 表示在三个完整剩余类集合上独立平均。对每个保留的行对，求 $|T_{il}|^2$ 的平均时可以先把非单位处补上相位和，因为平方非负。由[第 457 轮](457-ratio-cost.md)的相位，存活的有序列对 $j,j'$ 满足

```math
 X_j=X_{j'},\qquad
 r_{il,p}\cdot(\xi_{j,p}-\xi_{j',p})=0
 \quad(p=u,v).
```

首式因为两行在大素数处的倒数差非零。局部向量 $\xi_{j,p}$ 由 $\lambda_p$ 的两个坐标分别取逆再乘固定非零因子得到，符号也计入因子。故两列的该向量相同恰好等价于 $\lambda_p$ 相同。

- 若至少有一处 $\lambda_p$ 相同，则按第 473 轮式 (1)，列对数的平均至多为 $B^{o(1)}P^{3/2} B^{-11}$。每对至多配 $O(M^2)$ 个行对。
- 若两处均不同，则两个非零线性型的核各自指定一个行差方向。令 $U$ 为[第 474 轮](474-row-directions.md)的最大方向对重数除以 $M^2$，空集取零。故 $U\ll1$ 且 $\mathbb E U^2\ll B^{-22+o(1)}$。每个列对至多配 $M^2 U$ 个行对。

第二类无需假定方向与投影独立。令 $d$ 为第 470 轮的平面点重数平方和，按放宽互素的全部列计算， $\mathbb E d\ll B^{o(1)}P$。删去重线后每个投影至多有 $2\sqrt d$ 列，故该类配对数的平均至多为

```math
 2M^2\mathbb E(U m\sqrt d)
 \le 2M^2(\mathbb E d)^{1/2}(\mathbb E U^2 m^2)^{1/2}.
```

由 (2) 和 $c\ge74.96$，

```math
 \mathbb E U^2m^2\ll B^{o(1)}(P^2 B^{-22}+B^{44}P)
 \ll B^{o(1)} P^2 B^{-22}.
```

因此两类合计给出

```math
 \mathbb E\mathbb E_* \sum_{(i,l)\ \text{保留}}|T_{il}|^2
 \ll B^{o(1)} M^2 P^{3/2} B^{-11}.
```

对 $W$ 用柯西，行对数至多 $O(M^2)$，对 $\tau$ 用平方均值不等式，得到对每个 $R$ 都成立的联合界

```math
 \boxed{\mathbb E_q\mathbb E_* Z_{q,R}^2
 \ll B^{o(1)}P^{-1/2}B^{-11}.} \qquad (4)
```

## 再沿进程取平均

固定两个局部余类，只在大素数处补全，仍由第 470 轮的轻线重数得到 $\mathbb E_b Z_{q,R}^2\ll B^{o(1)}P^{-1/2}$。这是对删列后重新做正交，未用删列前后变换模长的单调性。故在模 $uv$ 的每条进程上，所减均值仍至多为 $B^{-18.74+o(1)}$。

在第 471 轮的大筛中，对每条进程保留中心化后的实际系数平方和。合计 $r\bmod uv$ 与 $q$ 后，Parseval 给出

```math
 \sum_{r\bmod uv}\sum_q\sum_{a=1}^{q-1}|c_{q,a}(r)|^2
 \le uv\,\#\{q\}\,\mathbb E_q\mathbb E_* Z_{q,R}^2 .
```

这里局部余类对由 $r$ 遍历，大素数余类由进程参数遍历，允许各处预乘固定单位。于是第 471 轮的偏差平方和再省 $B^{11}$。用 (3) 扣去确定项，按相同门槛计例外即得 (1)。

下一步细分上述第一类，检查只有一处局部坐标相同和两处都相同时，各自还允许怎样的方向限制。

[MixedShiftB.lean](../lean/MixedShiftB.lean) 的 `B33.bmshz_line`、`B33.bmshz_max`、`B33.bmshz_split`、`B33.bmshz_mass`、`B33.bmshz_norm`、`B33.bmshz_save` 核验非零线性型的核、最大重数、偏差拆分、合并指数、归一化与例外数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/MixedShiftB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
