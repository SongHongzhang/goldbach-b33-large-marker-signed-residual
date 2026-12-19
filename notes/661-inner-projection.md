# 先投影内层特征，再按剩余系数选中段

**第 661 轮，2026-12-19。** [第 660 轮](660-root-convolution.md)保留原中段，按外层特征的二矩付费。这里先回到行上的非负平方，允许内层投影后重新选中段。对每个素数、每个选中的第一频率对，可以任取至多 $`E=\lfloor B^e\rfloor`$ 个内层特征删去。取共轭封闭的集合 $`\Lambda`$，短版 $`e=51.39`$，长版 $`e=52.34`$。一般集合可先添上共轭，常数倍不影响估计。

在上轮式 (1) 中只保留 $`\lambda,\mu\notin\Lambda`$，得到 $`T^*_\chi`$。令 $`\mathcal C_q^*`$ 使用[第 659 轮](659-rectangle-characters.md)表中的门槛，按 $`|T^*_\chi|`$ 选非主偶特征。新的纸面充分条件为

```math
 \boxed{\mathbb E_q\Re\left(\frac q{QNR}\sum_{\chi\in\mathcal C_q^*}
 \tau(\bar\chi)\chi(\alpha)S_\chi T^*_\chi\right)
 \ll_\circ B^{-27}
 \quad\Longrightarrow\quad
 \mathbb E_q A_{\rm orig}^2\ll_\circ B^{-p-0.10}.} \qquad (1)
```

只需一版，左侧在各倍比段上一致，允许逐素数选段。该上界仍待证明。

## 同时处理整盒和分组

用[第 658 轮](658-rectangle-modulation.md)的第二盒 $`S`$ 及各组 $`S_j`$。令 $`u_\lambda`$ 为整盒和各组上 $`\bar\lambda`$ 的和组成的向量，$`L_\lambda=\|u_\lambda\|_2^2`$。有

```math
 L_1\ll_\circ K^2,\qquad
 \sum_\lambda L_\lambda\ll_\circ QK,\qquad
 \mathbb E_q\sum_{\lambda\ne1}L_\lambda^4\ll_\circ QK^4 . \qquad (2)
```

前两式用计数和正交。用上轮同一对正负二分树，每个组在每棵树的每层至多用两个区间。各组互不交，整盒另用一次。对节点和用柯西，$`L_\lambda`$ 至多为对数倍的全树节点模平方之和。取素数与非主特征上的四范数，每个节点由上轮八矩贡献 $`O_\circ(Q^{1/4}|I|)`$，每层区间总长 $`O_\circ(K)`$。用三角不等式即得 (2)，对变动的分组仍然成立。

固定第一对。把整盒和各组的实相关 $`(C,(C_j)_j)`$ 写成 $`P(h)+P^*(h)`$，其中

```math
 P(h)=\frac1N\sum_{\lambda\in\Lambda} A_\lambda
 \lambda(\alpha^2/h^2)u_\lambda .
```

两份都是实向量。令 $`J_q`$ 为各第一对中 $`\sum_{\lambda\in\Lambda} L_\lambda`$ 的最大值。按上轮两核变换、完整正交及每个平方至多两个原像，

```math
 \sum_{h\ne0}\|P(h)\|_2^2\ll J_q,\qquad
 \max_h\|P(h)\|_2^2\ll E J_q/Q,\qquad
 \mathbb E_q J_q^2\ll_\circ K^4+E^{3/2}Q^{1/2}K^2 . \qquad (3)
```

末式对非主特征用赫尔德及 (2)。单用 $`\Phi/R\le1`$，当 $`e=48.99`$ 时就有 $`\mathbb E_q J_q\ll_\circ QK B^{-27}`$。

## 用差特征改善投影代价

实际需要的是

```math
 \mathbb E_q\max_{k,k'}\sum_{h\ne0}\frac{\Phi(h)}R\|P(h)\|_2^2
 \ll_\circ QK B^{-27}. \qquad (4)
```

主特征先单独用 (3) 的完整和证明，代价 $`O_\circ(K^2)`$，两份平方合并至多损失二倍。对非主投影展开平方。写 $`\delta=(\mu/\lambda)^2`$。当 $`\delta=1`$ 时每个 $`\lambda`$ 至多配两个 $`\mu`$，由 $`\sum\Phi\le q`$，这部分至多 $`O(J_q/R)`$。其余用 $`|\sum_{h\ne0}\Phi(h)\delta(h)|=\sqrt q |S_{\bar\delta}|`$，故除以 $`QK`$ 后的代价至多常数乘

```math
 \frac1{Q^{3/2}RK}\mathbb E_q\max_{k,k'}
 \sum_{\lambda,\mu\in\Lambda\setminus\{1\},\ \delta\ne1}
 \sqrt{L_\lambda L_\mu}\,|S_{\bar\delta}| .
```

短版取 $`j=6`$，长版取 $`j=5`$。在每个素数上先选取得最大值的第一对，对两份根号和短和分别用 $`8,8,2j`$ 次矩，剩余用计数。每个 $`\lambda`$ 或 $`\mu`$ 至多重复 $`E`$ 次，每个 $`\delta`$ 至多重复 $`2E`$ 次。由 (2) 与第 659 轮的短和矩界，上式至多

```math
 \ll_\circ E^{7/4-1/(2j)}
 Q^{-5/4}R^{-1/2}(Q+R^j/Q)^{1/(2j)} .
```

令 $`u=\max(2x,jr)`$。满足 (4) 只需

```math
 (7j-2)e-(5j+2)x-2jr+108j+2u\le0 .
```

代入两版参数均有严格余量。

## 投影后的二矩

用 $`P^*`$ 中的组分量代替 $`C_j`$ 组成原相容矩形和 $`V^*(h)`$。用 $`C^*, W^*`$ 表示其整盒分量及组分量平方和。由冲突度数有界，

```math
 |V^*(h)-\sum_{k,k'}(C^*)^2|\ll \sum_{k,k'}W^*,\qquad
 |V^*(h)|\ll\sum_{k,k'}(C^2+W+\|P(h)\|_2^2).
```

把公共单位换成一，完整行上的 $`V^*_1`$ 作与第 659 轮相同的变换，正好给出 $`T^*_\chi`$。这里第一对、分组和删除集合全部固定。由 (2)、(3) 和第 658 轮完整二矩，$`\sum_h|V^*_1(h)|\ll_\circ QK^3`$。另有

```math
 \mathbb E_q\sum_h|V^*_1(h)|^2
 \ll_\circ Q^2 K^4+K^4(E/Q)\mathbb E_q J_q^2
 \ll_\circ Q^2 K^4 .
```

确实，原来的 $`\sum(C^2+W)`$ 用第 659 轮的比值重数证明。投影部分对至多 $`O_\circ(K^2)`$ 对用三角不等式，每对用峰值乘平方和。末步只需 $`e+4\kappa\le3x`$ 与 $`5e+4\kappa\le5x`$。因此 $`|T^*_\chi|\ll_\circ1`$，且 $`\mathbb E_q\sum_\chi|T^*_\chi|^2\ll_\circ Q/K^2`$。这次二矩是素数平均。第 659 轮的大值估计只用平均二矩，小值估计只用计数，所以可沿用全部门槛。

最后由 (1) 左侧及两端估计，加回零加法频率，得 $`\mathbb E_q\sum_h(\Phi/R)V^*(h)\ll_\circ QK^3 B^{-27}`$。由 $`C^2\le2(C^*)^2+2\|P\|_2^2`$ 和 $`W^*\le2W+2\|P\|_2^2`$，用 (4) 和第 658 轮两版各自的组内预算，便能对原来的非负 $`C^2`$ 缩回实际行。第一对的近邻仍按该轮在实际行另算，得到 (1)。

下一步从未筛的四次迹出发，检验能否让两盒同时截断，利用完整核的算子范数估计两侧都出现余项的部分。

[RootGateB.lean](../lean/RootGateB.lean) 的 `B33.brootgate_square`、`B33.brootgate_off`、`B33.brootgate_peak`、`B33.brootgate_moment`、`B33.brootgate_window` 核验两份平方合并、差特征指数、投影峰值归一化、四矩指数及两版全窗余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RootGateB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
