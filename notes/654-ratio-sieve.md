# 用素数平均把特征个数降到固定的二十四个

**第 654 轮，2026-12-19。** 沿用[第 653 轮](653-ratio-mellin.md)的非负差 $`\delta_\chi=A_1-A_\chi`$，$`D=\lceil B^{30.8}\rceil`$，设

```math
 M=\lceil K/D\rceil,\qquad R=\lceil M^{1/24}\rceil .
```

逐素数任选二十四个乘法特征 $`\psi_0,\ldots,\psi_{23}`$，要求下列集合至少有 $`M`$ 个不同元素，

```math
 \left\{\prod_{j=0}^{23}\psi_j^{e_j}:0\le e_j < R\right\}.
```

例如取一个阶 $`q-1`$ 的特征 $`\chi`$，令 $`\psi_j=\chi^{R^j}`$，指数覆盖从零到 $`R^{24}-1`$，而 $`M < q-1`$。本轮得到纸面充分条件

```math
 \boxed{\mathbb E_q\sum_{j=0}^{23}\delta_{\psi_j}
 \ll_\circ QK^5
 \quad\Longrightarrow\quad
 \mathbb E_q A_{\rm orig}^2\ll_\circ B^{-p-0.008}.}
```

待证的是左边的上界。覆盖条件本身不保证任何差值小。下面也给出直接用 $`M`$ 个特征时余量较大的版本。

## 同时控制一整个第一频率盒

把出现的第一频率盒都放大到同一个有符号整数盒 $`\mathcal B`$，含所有 $`0 < |k|\le K_0`$，其中 $`K_0\ll_\circ K`$。这里只放大例外频率对的计数。令 $`S_q(\eta)=\sum_{k\in\mathcal B}\eta(k)`$，则

```math
 \sum_{q\asymp Q}\sum_{\eta\ne1}|S_q(\eta)|^8
 \ll_\circ Q^2K^4. \qquad (1)
```

大模数仍只取素数。设 $`b_u`$ 计四个盒内整数乘积等于 $`u`$ 的表示，$`\sum b_u^2\ll_\circ K^4`$ 由约数界立即得到。用 $`f(t)=\sum b_u\exp(2\pi iut)`$。非主特征的高斯和模长为 $`\sqrt q`$，因为展开平方模，按两指标之比求和，比值一时内和为 $`q-1`$，其余为负一。于是

```math
 \sum_{a=1}^{q-1}\bar\eta(a) f(a/q)
 =\tau(\bar\eta) S_q(\eta)^4 .
```

平方后合计非主特征，在左边添回主特征并用正交，得该素数在 (1) 中的贡献至多 $`\sum_a|f(a/q)|^2`$。

这些既约分数在圆上相隔至少常数倍 $`Q^{-2}`$。各取不交的同长度小弧 $`I`$，弧长为足够小的常数乘 $`Q^{-2}`$。中心值 $`|f|^2`$ 不超过弧内均值加 $`2\int_I |f f'|`$。相加用柯西和指数正交，得

```math
 \ll Q^2\|f\|_2^2+\|f\|_2\|f'\|_2
 \ll (Q^2+K_0^4)\sum b_u^2.
```

全窗 $`4\kappa-2x<-9.95`$，故得 (1)。若存在非主特征使 $`|S_q(\eta)|^2>KD`$，将该素数全体移出。例外素数个数除以 $`Q`$ 至多

```math
 O_\circ\left(\frac{Q^2 K^4}{Q(KD)^4}\right)=O_\circ(Q/D^4).
```

[第 514 轮](514-scale-window.md)原量由逐点核界及权界为 $`O_\circ(1)`$，故这些素数的贡献足够小，$`p+x-4\cdot30.8<-11`$。

## 用真实比值重数作权

对余下素数，取任意 $`M`$ 个不同特征组成 $`\mathcal C`$，设 $`\phi(r)=M^{-1}\sum_{\chi\in\mathcal C}\chi(r)`$。令 $`n(r)`$ 计第一盒有序对给出比值 $`r`$ 的重数。则

```math
 \begin{aligned}
 \sum_r n(r)|\phi(r)|^2
 &\le \sum_{k,k'\in\mathcal B}|\phi(k/k')|^2\\[2pt]
 &=M^{-2}\sum_{\chi,\chi'\in\mathcal C}|S_q(\chi\bar\chi')|^2
 \ll_\circ K^2/M+KD\ll_\circ KD .
 \end{aligned}
```

因而 $`\Re\phi(r)>1/2`$ 的那些比值上，有序对总数仍在第 653 轮预算内。余下步骤直接沿用该轮。所取 $`M`$ 个差值的平均再作素数平均，若至多 $`O_\circ(QK^5)`$，则目标仍省 $`0.08`$。中心个数由 $`B^{23.4}`$ 降至约 $`B^{9.2}`$。若特征恰成子群，第一盒按各特征值组成的向量分成至多 $`M`$ 类，同类对至少有 $`|\mathcal I|^2/M`$ 个，且此时 $`\phi(k/k')=1`$。这解释了对任意集合保证上述例外对计数时第一项的作用。

## 用短幂生成

对开头的二十四个特征，从乘积集合中任选 $`M`$ 个不同元素。固定 $`r`$，由单位圆上的望远镜求和，

```math
 \left|1-\prod_j\psi_j(r)^{e_j}\right|^2
 \le24R^2\sum_j|1-\psi_j(r)|^2 .
```

用第 653 轮的 $`G(r)/(2(q-1))`$ 作权相加，每个所选差值至多 $`24R^2\sum_j\delta_{\psi_j}`$。因此回代时仅增加因子 $`R^2\ll B^{(\kappa-30.8)/12}`$，经历五次根和平方根，最终指数满足

```math
 p-\ell-\kappa/2+
 \frac{2x-d-2\kappa+(\kappa-30.8)/12}{10} < -0.008 .
```

这里使用的是同一批生成元在不同幂次下的三角不等式。即使允许逐素数选取生成元，也仍须证明它们对原核的差值上界。下一步把差值写成五项矩阵与对角特征矩阵的交换子平方范数，先检验只用单个短频率块的交换子能给出什么尺度。

[RatioSieveB.lean](../lean/RatioSieveB.lean) 的 `B33.bratiosieve_sample`、`B33.bratiosieve_exception`、`B33.bratiosieve_pairs`、`B33.bratiosieve_step`、`B33.bratiosieve_digit`、`B33.bratiosieve_window` 核验采样交叉项、例外素数、比值重数、平方和合并、短幂代价与全窗余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RatioSieveB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
