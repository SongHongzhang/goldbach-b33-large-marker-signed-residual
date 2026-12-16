# 用商特征的短和矩缩短素数乘子

**第 333 轮，2026-12-16。** 沿用[第 332 轮](332-lift-spectrum.md)的定义与窗口。对素数模 $q$，将素数乘子改为 $U=B^{6.63}$，仍有

```math
\mathbb E\, q\sum_{t\ne0}|G(t)-s/(q-1)|^2\ll B^{-0.0015}.
\qquad (1)
```

这里 $s=S_r/r$， $\mathbb E$ 仍是以 $1/(QJ)$ 合计允许的模数对。结论也适用于满足上轮 (2) 的逐模系数。证明是纸面推导。主特征的贡献仍待估计。

## 先用第 25 次幂

记 $u=\log_B U$， $\theta=B^{-\tau}$， $a_\chi=|P^{-1}\sum_p\chi(p)|^2$，其中 $P$ 是乘子个数。只在非主特征上求和。以下 $\mathbb E_q$ 表示固定 $j$ 后以 $1/Q$ 求和。由[第 330 轮](330-ratio-spread.md)的本原大筛，若 $(2U)^{25}\ll Q^2$，则

```math
A_q=\sum_{\chi\ne1}a_\chi^{25},\qquad
\mathbb E_q A_q\ll Q B^{-25u+o(1)}.
```

两组参数都满足长度条件。对 $a_\chi\le\theta$ 的部分，上轮的 Parseval 给 $B^{0.001+o(1)}\theta Q/M$。大值部分的对角在提出 $B^{0.001+o(1)}$ 后至多为常数倍的

```math
\max_{\chi\ne1}a_\chi\le B^{-3}+B^{72}A_q .
```

对 $u=6.71,\ \tau=5.005$，上轮的非对角按逐个内积取界，平均后的代价至多为

```math
B^{0.001+24\tau+o(1)}\frac{\sqrt Q}M\mathbb E_q A_q
\ll B^{-0.128}.
```

小值代价为 $O(B^{-0.0036})$。改为 $u=6.63,\ \tau=5.003$ 后，小值仍省幂，但以上非对角预算的中心指数变为 $1.823$，需要改进。

## 用全部商特征估计一行

取固定非负光滑紧支函数 $W$，在 $[1,16]$ 上至少为一。置

```math
H(\eta)=\frac1M\sum_m W(m/M)\eta(m),\qquad
D_q=\sum_{\eta\ne1}|H(\eta)|^{66}.
```

取 $E=\lbrace\chi\ne1:a_\chi>\theta\rbrace$。在上轮的对偶柯西中，将线性组合的区间平方和用 $W$ 加权平方和上界。归一化后 Gram 矩阵的元素为 $\sqrt{a_\chi a_\psi}H(\chi/\psi)$。取绝对值后，非对角算子范数至多为

```math
\max_{\chi\in E}\sum_{\substack{\psi\in E\\\psi\ne\chi}}
 a_\psi |H(\chi/\psi)|
\le (\theta^{-1559}A_q)^{1/66} A_q^{64/66}D_q^{1/66}.
\qquad (2)
```

空集时取零。第一步对系数绝对值 $x_\chi,x_\psi$ 使用
$2x_\chi x_\psi\sqrt{a_\chi a_\psi}\le x_\chi^2a_\psi+x_\psi^2a_\chi$，再交换指标。第二步用指数 $66/65,66$ 的 Hölder，因为 $a^{66}\theta^{1559}\le(a^{25})^{65}$，且固定 $\chi$ 后不同 $\psi$ 对应不同非主商特征。此处先对整行估计再取最大值。没有把随 $q$ 变化的原系数送入大筛。

## 把长度换到对偶侧

对非主 $\eta$，按剩余类作泊松求和，用高斯和模长 $\sqrt q$，得

```math
|H(\eta)|=q^{-1/2}\left|
 \sum_{h\ne0}\overline{\eta(h)}\,\widehat W(hM/q)\right|.
```

变换取负号，特征在非单位取零。截到 $|h|\le L=B^{5.01}$，因为 $q/M\ll B^{5.0003}$，固定光滑窗的快速衰减使尾项小于任意指定负幂。分开正负，分部求和写成前缀之和。端点系数有界，导数绝对值统一由

```math
C(M/Q)(1+tM/Q)^{-2}
```

控制，其积分有界。故可先用此共同测度对第 66 次幂作凸性估计，再逐个固定前缀使用大筛。对 $t\le L$，将 $\sum_{1\le h\le t}\overline{\eta(h)}$ 取第 33 次幂，其支集长至多 $L^{33}\ll Q^2$，系数平方和至多 $L^{33}B^{o(1)}$，由固定阶约数界即得。于是

```math
\mathbb E_q D_q\ll Q^{-32} L^{33}B^{o(1)} .
```

对 (2) 按模数再用一次 Hölder，连同原系数损失，平均代价至多为

```math
B^{0.001+1559\tau/66+o(1)}
(\mathbb E_q A_q)^{65/66}(\mathbb E_q D_q)^{1/66}
\ll B^{-0.05}.
```

这里 $u=6.63,\ \tau=5.003$，小值代价 $O(B^{-0.0016})$，而 $B^{72}\mathbb E_q A_q\ll B^{-8.74}$。这就给出 (1)。

按[第 331 轮](331-short-lift.md)和上轮末节删去 $p\mid l$ 及 $|k|\le B^{0.05}$，此时 $UM/q$ 的中心指数为 $1.63$。两项损失均比 (1) 小。故换参后的非零差合计仍与原平方平均相差 $O(B^{-0.0015})$。这次缩短的是乘子支集。下一步取两列不同长度，检验一列的方差是否足以让另一列按任意置换配对，特别是把差换为正整数和。

[ShortGram.lean](../lean/ShortGram.lean) 的 `B33.gram_pair`、`B33.gram_rows`、`B33.gram_threshold`、`B33.gram_budget` 核验带权行和估计、阈值分割的整数幂不等式和两套指数余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ShortGram.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
