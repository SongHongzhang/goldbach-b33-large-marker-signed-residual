# 先移出列对数最大的部分

**第 558 轮，2026-12-17。** 沿用[第 557 轮](557-rare-rows.md)对共用行权矩阵的分层。令 $`C_q=C_q(h,h')`$ 是非零进位的列对数。下列分段均在原二次型中进行，每段在删项以后才重新计算行权。

| 两端的行 | 列对数范围 | 处理 |
| --- | --- | --- |
| 均低 | $`C_q\le B^{5.5}`$ | [四次互异循环](554-shared-row.md)待证 |
| 均低 | $`B^{5.5} < C_q < B^{21.6}`$ | 六次互异循环待证 |
| 均低 | $`C_q\ge B^{21.6}`$ | 直接移出 |
| 至少一端高 | $`C_q < B^{24.1}`$ | 四次矩形循环待证 |
| 至少一端高 | $`C_q\ge B^{24.1}`$ | 直接移出 |

## 对原矩阵元素取模

写 $`W=H^2K^2/Q`$，$`r_0=HK/Q`$，$`\langle\cdot\rangle`$ 为按 $`Q`$ 归一的素数和。记 $`\mathcal E`$ 为取定两层后的 $`(h,h')`$ 集合，及

```math
 W_{\mathcal E}=\left\langle\sum_{(h,h')\in\mathcal E}C_q^2\right\rangle
 \ll_\circ W .
```

令 $`X`$ 为两层中较大的层高，低值取 $`1/L`$。在 $`C_q\ge T`$ 的部分，按全部下标计，非零元素个数的平均至多 $`O_\circ(L^4W_{\mathcal E}/T^2)`$。由[第 556 轮](556-two-frames.md)两侧小分子阵的比较，元素模平方和的平均至多 $`O_\circ(K^2L^4 X W_{\mathcal E})`$。两者用柯西，原二次型的这部分相对第 554 轮目标至多付

```math
 O_\circ\left(\frac{K L^4 W_{\mathcal E}\sqrt X}{T N_1 U}\right)
 = O_\circ\left(\frac{B^p\sqrt X}{T}\frac{W_{\mathcal E}}W\right). \qquad (1)
```

这里对第一列的平方和使用了两侧小分子之间的正交信息。两端均低时 $`p-\ell/2-21.6 < -0.07`$，故第一种截点足够。

若一端为高值，固定该侧的 $`h`$，上轮式 (1) 及第 556 轮的 $`\sum_{h'} C_q^2\ll_\circ K^2`$ 给出

```math
 W_{\mathcal E}\ll_\circ K^2 Q/(K^2 X^2),\qquad
 \sqrt X\, W_{\mathcal E}/W
 \ll_\circ \sqrt X\min\{1,r_0^{-2}X^{-2}\}
 \le r_0^{-1/2}.
```

最后按 $`X`$ 是否超过 $`1/r_0`$ 分开即可。写 $`r=\log_B r_0`$。有 $`p-r/2-24.1 < -0.07`$，因为在[缩短参数](513-shift-range.md)中，$`r=x+3y-2a-c-\gamma-t_0`$，该式对 $`a,c,\gamma`$ 的系数均为负。于是第二种截点也足够。对所有剩余范围重新应用第 554、557 轮的非负二矩上界，得到表中条件。

## 什么时候能把闭路提升为有理等式

固定 $`C_q\asymp T`$ 一段。每条边有一个本原列比值 $`w/w'=a/b_1`$，其高度至多 $`O_\circ(K/T)`$，因为同一比值的整数倍才会被计入。沿闭路有

```math
 \prod_{\nu=1}^j\frac{a_\nu}{b_\nu}
 \equiv\prod_{\nu=1}^j\frac{h_{\nu+1}^2}{h_\nu^2}=1\pmod q .
```

若 $`T\ge B^{18.8}`$，四步时可提升到有理等式，因为 $`4(\kappa-18.8)< x-0.1`$。六步时 $`T\ge B^{25.9}`$ 也足够，但这个区间已移出。对提升成立的四步段，有

```math
 \left\langle\sum_{h_1,\ldots,h_4}
 \prod_{\nu=1}^4 C_q(h_\nu,h_{\nu+1})
 {\bf1}_{C_q(h_\nu,h_{\nu+1})\asymp T}\right\rangle
 \ll_\circ H^2K^4/Q,\qquad h_5=h_1 . \qquad (2)
```

先选四个分子，再用相同的非零乘积拆分四个分母，仅 $`O_\circ((K/T)^4)`$ 种。取 $`h_1,h_2`$ 后，由 $`a_1h_1^2-b_1h_2^2\ne0`$ 的约数确定素数。每一步至多给两个方向，剩余两个行坐标有常数个选择。乘回 $`O(T^4)`$ 得 (2)。

例如两端均低时，每个行坐标对上的小模数矩阵块，其元素平方和开根至多 $`O_\circ(C_q K L^{3/2})`$。调权只会减小这个范数。即使在 $`T\ge B^{18.8}`$ 的低值段，用四个块的这个范数相乘来估完整四次迹，(2) 给出的上界仍是 $`O_\circ(H^2K^8L^6/Q)`$，中心指数为 403，目标却要低于 324。这里只说明这份计数与范数组合不够。下一步尝试在第二列的共同倍数上也保留短和。

[ShortRatioCutB.lean](../lean/ShortRatioCutB.lean) 的 `B33.bshframe_cancel`、`B33.bshframe_paths`、`B33.bshframe_lift`、`B33.bshframe_norm`、`B33.bshframe_budget` 核验交叉相乘、两条路径的乘积、整除提升、截点归一化和邻域余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ShortRatioCutB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
