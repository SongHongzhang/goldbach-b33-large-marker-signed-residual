# 在一个小素数上先分列，再改变斜率

**第 473 轮，2026-12-17。** [第 472 轮](472-shift-fiber.md)的抽象函数只受两个方向的条件矩约束。现在回到实际列。对[第 470 轮](470-slope-gram.md)的投影碰撞，若在任一小素数上还要求两列的局部坐标相同，就能再省 $11$ 个指数单位。这里先删去一部分总贡献可控的列。

## 结论

仍取该轮的 $q,\tau,R=v/u,M,P$ 和正频率满盒， $55.99\le s\le56$。每列记为

```math
 (k,w,k',w'),\quad kw=\tau^2 k'w'\bmod q,\quad
 \lambda_u=(k,k')\bmod u,\quad \lambda_v=(w,w')\bmod v.
```

投影为 $X=RA+C/R$，其中 $A=1/(\tau k')-1/k$， $C=1/(\tau w')-1/w$。先做第 470 轮的删列。再作下文两次删列，均不使用任何移位或行权。对每个 $q$，两次新增的损失按 $MP$ 归一化并平均于 $\tau,R$ 后，逐移位至多为 $B^{-11+o(1)}$，此处短比值已由第 470 轮处理。

记 $D_p$ 为余下列中 $X$ 相同且 $\lambda_p$ 相同的有序列对数。对每个固定 $R$，

```math
 \boxed{\mathbb E_{q,\tau}(D_u+D_v)
 \ll B^{o(1)} P^{3/2} B^{-11}.} \qquad (1)
```

这里 $q$ 在 $[Q,2Q]$ 中的素数上均匀平均。第 470 轮只固定 $X$ 时的上界为 $B^{o(1)}P^{3/2}$，对每个 $q$ 成立。

## 在固定余类内删去重线

固定 $q,\tau,u$，按单位对 $\lambda=\lambda_u$ 划分类别。暂时不要求 $w,w'$ 与 $v$ 互素，使用未做任何删列的全集。各类大小为 $m_\lambda$，按点 $(A,C)$ 再分的重数平方和为 $d_\lambda$。记不加局部条件的相应量为 $m,d$。则

```math
 \sum_\lambda m_\lambda\le m,\qquad
 \sum_\lambda d_\lambda\le d .
```

对每类用第 470 轮的直线计数。此时斜率只取 $v/u$，允许 $v$ 遍历除 $u$ 以外的所有小素数，仍有 $B^{11+o(1)}$ 个，平方互异。重数超过 $2\sqrt{d_\lambda}$ 的直线在所有这些斜率上合计至多拿走 $2m_\lambda$ 列。将这些列在各自方向上标记删除。另一边固定 $v,\lambda_v$，让 $u$ 变化，同样标记。实际取全部标记的并集，并恢复两边的互素条件。由长比值上 $n_\tau\ll M$ 且 $\mathbb E_\tau m\ll P$，得到上述逐移位损失。

对保留的列，每个固定 $R$ 都有

```math
 D_u\le 2\sum_\lambda\sqrt{d_\lambda}\,m_\lambda .
```

为估计右边，需要的是放宽了 $v$ 处条件的列数二次矩。

## 恢复放宽条件前后的列数关系

对固定 $u,\lambda$ 及另一小素数 $v$，以 $m_{\lambda,\eta}^{(v)}$ 记再指定单位余类 $\eta=(w,w')\bmod v$ 的列数，仍未做删列。每个正整数 $ww'\le K^2$ 在这一段至多有常数个素因子。因此取充分大 $B$ 后，

```math
 m_\lambda\le 2\mathbb E_{v\ne u}\sum_\eta m_{\lambda,\eta}^{(v)},\qquad
 \sum_\lambda m_\lambda^2
 \ll B^{22}\mathbb E_{v\ne u}\sum_{\lambda,\eta}(m_{\lambda,\eta}^{(v)})^2 .
```

用[第 460 轮式 (1)](460-local-rank.md)及其均值项，得到

```math
 \mathbb E_{q,\tau}\sum_\lambda m_\lambda^2
 \ll B^{22+o(1)}(P+P^2 B^{-44})
 \ll B^{o(1)} P^2 B^{-22}.
```

这里辅助平均所用的 $v$ 不要求等于最终斜率中的 $v$。左侧本来就不依赖它。再由[第 459 轮式 (1)](459-column-slopes.md)给出的 $\mathbb E_{q,\tau}d\ll B^{o(1)}P$，对 $q,\tau,\lambda$ 一起用柯西，即得 (1) 的 $u$ 项。交换两处得另一项。

若列对在两处的局部坐标都不同，局部移位正交仍要求行差在两处各落入一条指定直线。下一步计算两个射影方向同时相同的行差对数。

[FiberLinesB.lean](../lean/FiberLinesB.lean) 的 `B33.bfllz_refine`、`B33.bfllz_recover`、`B33.bfllz_incidence`、`B33.bfllz_marginal`、`B33.bfllz_fee` 核验重数细分、边际列数恢复、关联数柯西、方差与删列指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/FiberLinesB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
