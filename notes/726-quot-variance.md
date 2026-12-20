# 模比表示数的方差与大公因子行对

**第 726 轮，2026-12-20。** 在[第 724 轮](724-base-trim.md)的基点上同时数相同和不同乘子。先扣除均匀项，再用有理点的间距估计表示数的波动。这样可以把普通行对的截点从 $`C_0T`$ 降到 $`O_\circ(C_0)`$。保留[第 725 轮](725-shift-mass.md)逐素数选择有理系数的范围。

## 新的长度

仍记 $`P=NHK/Q,\ C_0=1+N^2K^2/Q,\ X=(K^4/(QL))^{1/3},\ T=1+\epsilon^2 DX`$。取位置抽取的质量参数 $`b_1\in[b,1]`$，$`b`$ 是[第 706 轮](706-position-blocks.md)原值。凡名单中以位置为禁用对象，按 $`b_1`$ 计质量。频率的质量仍为 $`\epsilon`$。若 $`1\le D=o(q)`$，且

```math
 \epsilon(1+K\sqrt{D/Q})\ll_\circ1,\qquad
 T\ll_\circ\min(C_0,Pb_1),\qquad
 \epsilon^2 D C_0\ll_\circ LN , \qquad (1)
```

则第 724 轮式 (2) 的充分性成立，投影和权按下文重选。实际中心代表的差或和可以避开长 $`D`$ 的指定区间。

中心参数下 $`C_0`$ 指数为 $`23.2`$。沿用全部原位置名单时取 $`b_1=b`$，长度指数可达 $`617/30`$，约 $`20.57`$。若每份名单只禁用约数级个位置，取 $`b_1=1`$，可达 $`737/30`$，约 $`24.57`$。两种长度分别由 $`Pb_1`$ 的指数 $`16.1,20.1`$ 加 $`67/15`$ 得到。不能把后一长度和前一名单规模同时使用。

## 完整模比表

令 $`\mathcal D`$ 为公用的 $`N`$ 个素数乘子，$`I`$ 为公用的非零有符号第二频率盒。放宽到全部 $`a,b'\in\mathcal D,\ w,v\in I`$，包括 $`a=b'`$。设

```math
 R_q(y)=\#\{(a,b',w,v):(b')^2w\equiv y a^2v\bmod q\},
 \quad \mu_q=(N|I|)^2/(q-1),\quad E_q(y)=R_q(y)-\mu_q.
```

所有坐标均模 $`q`$ 非零。要证明

```math
 \sum_{q}\sum_{y\ne0}|E_q(y)|^2\ll_\circ QN^2K^2 . \qquad (2)
```

这里 $`q`$ 取整个素数盒。以 $`\chi`$ 表示模素数乘法特征，$`S_\chi=\sum_{a,w}\chi(a^2w)`$。有限乘法正交给

```math
 \sum_y|E_q(y)|^2=(q-1)^{-1}\sum_{\chi\ne1}|S_\chi|^4 .
```

求和的 $`y`$ 只在单位群。主特征已从完整表示数中减去。写 $`S_\chi^2=\sum_n c_n\chi(n)`$，其中 $`c_n`$ 数有符号整数表示 $`n=a_1^2a_2^2w_1w_2`$。它与素数无关。各表示数至多约数级，故

```math
 \sum_n |c_n|^2\ll_\circ N^2 K^2,\qquad
 0<|n|\ll_\circ N^4 K^2=o(Q^2).
```

最后由[第 692 轮](692-square-shifts.md)的 $`2m_0+15+\kappa< x-0.1`$，即使乘子有对数放大也足够。

## 直接由有理点间距证明 (2)

置 $`F(t)=\sum_n c_n e(nt)`$。对非主特征，

```math
 \sum_{j=1}^{q-1}\overline{\chi(j)}F(j/q)
 =\left(\sum_{j=1}^{q-1}\overline{\chi(j)}e_q(j)\right) S_\chi^2 .
```

括号的模平方为 $`q`$。确实，展开平方后将两指标之比记为 $`r`$，内和在 $`r=1`$ 为 $`q-1`$，其余为 $`-1`$，非主特征总和为零。对左边的模平方求和时可放回主特征。故

```math
 \sum_y |E_q(y)|^2\le q^{-1}\sum_{j=1}^{q-1}|F(j/q)|^2 .
```

不同的 $`j/q`$ 在圆上的间距至少为固定正数乘 $`Q^{-2}`$。取长度 $`d\asymp Q^{-2}`$ 的不交小区间，各含一个点。对每段内的 $`t`$，由微积分基本定理，

```math
 |F(j/q)|^2\le |F(t)|^2+2\int_{\rm segment}|F F'|.
```

段内平均再合计，右边至多 $`d^{-1}\|F\|_2^2+2\|F\|_2\|F'\|_2`$。由有限正交及支撑长度，这至多 $`O_\circ(Q^2\sum_n|c_n|^2)`$。乘 $`O(1/Q)`$ 即得 (2)。全程只对非主特征用高斯和的模长。

## 大公因子行对保留一次平方根

固定 $`q,h,l`$，同基点的实际位置对数至多 $`R_q(l^2/h^2)`$。令 $`C_*=\max(C_0,2\max_q\mu_q)`$，只将 $`R_q>C_*`$ 的行对记为例外。此时 $`R_q\le2|E_q|`$ 且 $`R_q\le4|E_q|^2/C_*`$。设 $`E`$ 为基点上这类异位置有序对数，相同乘子不再自动列为例外。下面证明

```math
 \mathcal B(E/P^2)\ll_\circ 1/C_0+1/P . \qquad (3)
```

当 $`(h,l)\le H^2/Q`$ 时，固定 $`q,y`$，行对至多 $`O_\circ(H^2/Q)`$ 种，沿用第 724 轮斜率间隔。用第二个界和 (2)，所有素数与基点合计至多

```math
 O_\circ((H^2/Q)QN^2K^2/C_*)=O_\circ(Q^2P^2/C_0).
```

当 $`(h,l)\asymp G,\ G\ge H^2/Q`$ 时，固定 $`q,y`$ 的行对数记作 $`n_q(y)`$。既约行比高度至多 $`O_\circ(H/G)`$，同一模根上用交叉差分隔，每个比值乘至多 $`O(G)`$ 个倍数。因此

```math
 \max_{q,y} n_q(y)\ll_\circ G+H^2/(QG)\ll_\circ G,\qquad
 \sum_{q,y} n_q(y)\ll_\circ QH^2/G .
```

总数界只须按公因子计。这里改用第一个界 $`R_q\le2|E_q|`$，对例外处作柯西，再放宽平方和，得

```math
 2\sum_{q,y} n_q(y)|E_q(y)|
 \ll_\circ \sqrt{(QH^2/G)\,GQN^2K^2}
 =QHNK=Q^2P .
```

合计倍比段，除以 $`Q^2P^2`$ 即得 (3)。小分母的合计至多抵消其归一化分母。这里不曾假定相同乘子给出非零整数进位。

## 接回基点投影

普通对按 $`C_*`$ 计表示，第 725 轮的零位移证明给出第 724 轮式 (5) 去掉 $`T`$ 的版本。因此同一阈值下的基点移出代价至多 $`O_\circ(\epsilon^2 D C_0/(LN))`$。由 (3) 及 (1)，$`W_1=1+TE/P^2`$ 仍满足 $`\mathcal B W_1\ll_\circ1`$。

对全部位置用 $`b_1`$ 代替抽取质量 $`b`$，第 706 轮单组范数平方、单行质量、组迹三项上界均可放大到对应的 $`b_1`$ 版本。位置名单按新参数限制，抽取权的期望和乘子全异的要求不变。第 724 轮两位置矩估计中的三项相应变成

```math
 b_1^2P^2 W_1,\qquad b_1PT,\qquad T .
```

第一项仍支配后两项。乘回位置抽取权 $`O_\circ(b_1^{-2})`$ 后得到同样的方差界。于是原判据可用，剩余循环的加权平均上界仍待证明。

两种长度的差来自仅新增一个位置时，对固定位置使用了最坏次数。下一步检查能否把这些次数过高的频率放到基点投影中，用实际总量代替最坏次数。

[QuotVarianceB.lean](../lean/QuotVarianceB.lean) 的 `B33.bquotvariance_gap`、`B33.bquotvariance_tail`、`B33.bquotvariance_small`、`B33.bquotvariance_large`、`B33.bquotvariance_window`、`B33.bquotvariance_center` 核验分数间隔、超出均匀项后的尾界、小公因子及大公因子两项归一化、乘积支撑和中心长度。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/QuotVarianceB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
