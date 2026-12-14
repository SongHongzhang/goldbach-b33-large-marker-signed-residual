# 先合并反向格点，再算共享坐标的贡献

**第 1 轮，2026-12-14。** 有限和恒等式已在 Lean 核验。四组有限样本显示，同一行内和不同行之间都能看到抵消。这里的算术行使用格点计数减密度，尚未把它等同于原题的宽弧外积分。

## 共享一个端点与共享两个端点

沿用[开题笔记](000-collision-budget.md)的 $D(x)$ 与 $O(x)$。令 $T=\sum_{d,e}x_{de}$， $L=\sum_d x_{dd}$。把两个方向合并为一条无向边，写 $y_{\lbrace d,e\rbrace}=x_{de}+x_{ed}$，其中 $d\ne e$。在端点 $v$ 汇总所有相接的边，记为 $s_v=\sum_{f\ni v} y_f$。则

```math
D(x)=L(2T-L)+\sum_v s_v^2-\sum_f y_f^2.
```

先从 $T^2$ 减去 $(T-L)^2$，这就取出了至少有一个对角格点的全部项。对于剩余的两条边，端点平方和按公共端点个数计数。不同的相交边恰好出现一次，同一条边出现两次，所以扣掉最后一项。这个等式允许每个格点有任意实权。

[SignedOverlap.lean](../lean/SignedOverlap.lean) 中 `B33.incidence_gram` 给出交集大小的加权展开。`B33.signed_overlap` 证明去掉对角格点后的等式，允许多个指标对应相同的二元集合。取 $i=(d,e)$、 $A_i=\lbrace d,e\rbrace$ 且 $d\ne e$ 就得到这里的端点项减边项。补回对角项只用平方差。

## 如何生成算术行

取互异素数 $p,q>U$，令 $l=B_2$， $h=B_3$。设 $C_{de}$ 计数 $l < a,b\le h$ 内满足 $pa+qb=n$、 $d\mid a$、 $e\mid b$ 的正整数对。写 $g=(d,e)$，则

```math
Z = \max(0,\min(ph,n-ql)-\max(pl,n-qh)).
```

```math
x_{de}=\mu(d)\mu(e)\left(C_{de}-\frac{Z}{pq}
  \frac{g}{de}\mathbf 1_{g\mid n}\right),\qquad 1\le d,e\le U .
```

因为 $(pd,qe)=(d,e)$，这正是[小标记先例的计数偏差](https://github.com/CGandGameEngineLearner/goldbach-proofs/blob/e2cca9593b78168ebcf790f9d0c976cf1b43b1fe/lean/Conjectures/Goldbach/B33SmallMarkerSignedResidual/Shared3.lean#L1417-L1440)乘上莫比乌斯权。程序按 $a\equiv np^{-1}\pmod q$ 枚举，再检查 $ql < n-pa\le qh$，避免反射时把开闭端点互换。

取 $n=U^{16}$，对每个 $c$ 取大于 $c\sqrt n/4$ 的前 100 个素数。每组使用全部 9,900 个互异有序素数对。它们都通过大标记门槛。下表各列为以 $\log p\log q$ 加权后的平均，数字保留五位小数。命中数指至少有一解的行数。

| U | c | 命中数 | 行和 T | 行和绝对值 | 行和平方 | 绝对质量平方 |
| --- | --- | --- | --- | --- | --- | --- |
| 6 | 3 | 9900 | 0.00288 | 0.45625 | 0.22856 | 73.10586 |
| 6 | 6 | 4334 | 0.00735 | 0.16426 | 0.08517 | 26.67276 |
| 8 | 3 | 9900 | 0.00175 | 0.35097 | 0.39208 | 73.94479 |
| 8 | 6 | 4390 | −0.00437 | 0.09121 | 0.10058 | 22.87904 |

| U | c | 对角项 | 端点平方和 | 边平方和（须减） | 四坐标互异项 |
| --- | --- | --- | --- | --- | --- |
| 6 | 3 | −1.49651 | 4.54691 | 5.57670 | 2.75486 |
| 6 | 6 | −1.29056 | 2.42262 | 2.36429 | 1.31741 |
| 8 | 3 | −0.45231 | 3.42868 | 3.20020 | 0.61591 |
| 8 | 6 | −0.64555 | 2.15615 | 1.82457 | 0.41455 |

例如第一组的共享坐标项约为 $-2.52630$，与四坐标互异项相加才得到 $0.22856$。即便精确保留这种抵消，逐行平方之后仍无法利用各行之间的正负相消。下一步检验在 $pq>n$ 的稀疏区，原积分逐行平方能否给出足够小的上界。

## 复算

用 Python 3.10 以上版本执行 `python -B scripts/signed_rows.py`。[脚本](../scripts/signed_rows.py) 将每行乘以 $pq$ 与前 $U$ 个正整数最小公倍数的乘积，用整数比较直接四重和与端点公式。只有归一化及加权统计使用浮点数。样本没有给出渐近估计。

Lean 4.36.0，Mathlib 提交 `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`。在装有该版本 Mathlib 的 Lake 项目中执行以下命令，文件路径按存放位置调整。上述两个定理的公理检查均只列出 `propext`、`Classical.choice`、`Quot.sound`。

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SignedOverlap.lean
```
