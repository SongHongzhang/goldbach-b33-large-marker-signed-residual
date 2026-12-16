# 立方分母与本原扭曲的导子

**第 391 轮，2026-12-17。** 先取[上轮](390-far-gamma.md)的一端，暂限平凡中心、实处球型的尖点新向量。水平为 $M$，实际导子记为 $C\mid M$。素数 $u$ 不整除 $2nM$。令 $j=0,1$， $\eta=(-1)^j$， $e_u(a)=\exp(2\pi i a/u)$。

## 三类剩余

把 $B_{u,j}(U)$ 中的 $\phi((U-n)/N)/N$ 提出，余下记为 $b_j(U)$。对模 $u$ 的字符在非单位上取零。则

```math
b_j(U)=\frac u{u-1}
 \sum_{\substack{\chi\ne\chi_0\\ \chi(-1)=\eta}}
 \bar\chi(n)\chi(U)
 +1_{j=0}\left(\frac u{u-1}1_{u\nmid U}-1\right).
```

对单位用乘法正交式，先将全部特征用 $(1+\eta\chi(-1))/2$ 投影。所得两个指标恰为 $U\equiv\pm n$。除去平凡项再还原常数即得。偶投影在 $\pm n$ 取 $u/2-1$，在其他单位与零取 $-1$，奇投影在这两类指定单位分别取 $\pm u/2$，别处为零。因模数为素数，和内均为本原特征。

## 固定方向

写 $\pi$ 为该表示， $L_f(z,\pi)=\sum_m A(1,m)m^{-z}$。由 [BBM (2.6)–(2.7)](https://arxiv.org/pdf/1410.5106#page=5)，第二指标伸缩第二高度，对应 $\mathrm{diag}(m,1,1)$。[Miyauchi 定理 5.1](https://arxiv.org/pdf/1201.3507#page=5) 给出该方向的新向量局部标准级数。原始系数还要乘首系数，下面将这个公共标量放在外面。

用 [Blomer (2.2)、(2.11)、(2.15)](https://arxiv.org/pdf/1205.1781#page=6) 的 Jacquet 积分和 BBM 的双 Mellin 公式。诱导幂为 $y_1^{1+\mu_1}y_2^{1-\mu_3}$。对于 $a=\mathrm{diag}(y_1y_2,y_1,1)$，除去模函数平方根 $y_1y_2$ 后等于 $a_1^{-\mu_3}a_2^{-\mu_2}a_3^{-\mu_1}$。因此按 [Humphries (2.5)、(2.10)](https://arxiv.org/pdf/2008.12406#page=6) 有

```math
G_j(z)=\prod_r
\frac{\Gamma_{\mathbb R}(1-z+j+\mu_r)}
{\Gamma_{\mathbb R}(z+j-\mu_r)},\qquad
\Gamma_{\mathbb R}(w)=\pi^{-w/2}\Gamma(w/2).
```

这里常数中的 $\pi$ 是圆周率。以 $L_f(z,\pi\otimes\chi)$ 为正向，函数方程给其值为

```math
\epsilon_\pi\chi(C)i^{-3j}
\left(\frac{\tau(\chi)}{\sqrt u}\right)^3
(Cu^3)^{1/2-z}G_j(z)L_f(1-z,\pi^\vee\otimes\bar\chi).
\qquad (1)
```

$\epsilon_\pi$ 是未扭曲的根数， $\tau(\chi)=\sum_a\chi(a)e_u(a)$。偶情形可对照 [Van Order 第 643 页](https://www.numdam.org/item/AFST_2021_6_30_3_633_0.pdf#page=12)。一般情形用[非分歧扭曲规则和直和乘性](https://eprints.maths.manchester.ac.uk/2483/1/Epsilon_factors_v10.pdf#page=7)。在 $\ell\mid C$ 处，未分歧角色令根数乘 $\chi(\ell)^{v_\ell(C)}$。在 $u$ 处三条未分歧角色扭曲后各有导子指数一，三参数积为一。与实处合并即[狄利克雷根数](https://dlmf.nist.gov/25.15#E5)的三次方。

## 只有一条大参数

置 $f(v)=\phi(v-1/R)$，以 $f(U/N)$ 的 Mellin 反演变量 $s$ 表示正向级数。第一端含 $U^{x+iT/3}u^{-iT}$，故 $z=s-x-iT/3$。由[近根位置](388-radial-match.md)有

```math
\{z-\mu_r\}=\{s,s-2x,s-x-iT\},\qquad
u^{-iT}(Cu^3)^{1/2-z}=C^{iT/3}(Cu^3)^{1/2-s+x}.
```

第二端先把 $x$ 换为 $\bar x$，再整体共轭。两端公共的 $C^{iT/3}$ 因而相消。本轮没有舍去未扭曲项，也没有由相位相消推断省幂。下一步把 Gauss 和的三次方与未扭曲局部多项式放在一起。

[CubicTwist.lean](../lean/CubicTwist.lean) 的 `B33.ct_split`、`B33.ct_nonunit`、`B33.ct_parity`、`B33.ct_induce`、`B33.ct_roots`、`B33.ct_phase` 核验单位和非单位的分拆代数、奇偶投影、诱导指数、三个参数和导子相位。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/CubicTwist.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
