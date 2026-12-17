# 全部乘积余类的矩阵平方和

**第 593 轮，2026-12-17。** 用[上轮](592-common-rows.md)的共同行计数。可给[第 589 轮](589-small-fibres.md)的行权再添若干非负项，总权逐素数仍是 $`O_\circ(H)`$，使

```math
 \boxed{\left\langle\left\|\sum_\rho Y_\rho^2\right\|_{\rm op}^{1/2}
 \right\rangle\ll_\circ U B^{-0.015}.} \qquad (1)
```

求和遍历所有第二列乘积余类，包括任意大的原像。这里控制的是算子范数。第 589 轮直接用于六次迹的三次范数界尚未覆盖全段。

## 每个素数的加法权

从第 589 轮的公共权开始。沿用其 $`A,G,u_h`$，有 $`\sum_h u_h^6=H`$，$`\langle G^6\rangle\ll_\circ1`$。单个未调权列对块满足

```math
 \|M_{hl,\rho}\|_{\rm op}\ll_\circ
 G\sqrt{A u_h u_l}.
```

$`R_q(\rho)\le B^{12}`$ 已由第 589 轮覆盖。更大时按 $`R_q(\rho)\asymp T`$ 分段，使用上轮的 $`N,n_h,D_q=\sum_h u_h n_h`$。给行权加上

```math
 u_h^6,\qquad H u_h n_h/D_q .
```

另有一个加数见下节。全部段同时相加，零分母项省略，每项总和至多 $`H`$。增大权不破坏已有的平方和界。事实上，若同一族厄米矩阵由 $`X_i`$ 压缩到 $`C X_i C`$，其中 $`C`$ 是非负对角收缩，则平方和按半正定序至多为 $`C(\sum X_i^2)C`$，各 Schatten 范数和算子范数都不增。

记最终权为 $`p_h`$，写 $`s_h=p_h/u_h\ge1`$。每段允许对各余类分别取对称的行对支集。记对应加权矩阵为 $`Z_\rho`$，令 $`V=\|\sum Z_\rho^2\|_{\rm op}^{1/2}`$。则

```math
 V^2\ll_\circ G^2 A\, T^2 D_q/H. \qquad (2)
```

确实，单步块的算子范数至多为 $`O_\circ(G\sqrt A/\sqrt{s_hs_l})`$。两步的中间行另付 $`1/s_l\le1`$。对两步块范数的非负上界用向量 $`(\sqrt{s_h})_h`$ 作 Schur 检验。固定行涉及至多 $`n_h`$ 个余类，每个余类给出 $`O(T^2)`$ 种中间行与末行，且 $`n_h/s_h\le D_q/H`$。对输入向量先按行块取范数即得 (2)。

## 特别大的原像

当 $`T>B^{30.5}`$，分成两类对称支集。第一类两端都满足 $`u_h>B^{1/4}`$。中间行也满足这个条件，故 $`s_l\ge u_l^5>B^{1.25}`$，(2) 右端再乘 $`B^{-1.25}`$。

第二类至少有一端满足 $`u_h\le B^{1/4}`$。令 $`a_h`$ 为该段该类从行 $`h`$ 出发的未调权块算子范数之和，$`a=\sum a_h`$。将 $`Ha_h/a`$ 加入行权。除 (2) 外还有

```math
 V\le a/H\ll_\circ
 G\sqrt A\, B^{1/8} (T/H)\sqrt{D_q NT}. \qquad (3)
```

对各余类任取独立符号。带符号和的算子范数由向量 $`(\sqrt{p_h})_h`$ 的 Schur 检验控制，至多为 $`a/H`$。对任意单位向量取输出的模平方再对符号平均，即得第一步。求 $`a`$ 时将较小端的 $`\sqrt{u_h}`$ 用 $`B^{1/8}`$ 控制，从另一端枚举。每次命中可接出 $`O(T)`$ 个邻行，且 $`\sum n_h\sqrt{u_h}\ll\sqrt{D_q NT}`$，给出第二步。

合计两类时，将各矩阵在竖直方向拼接，$`V`$ 就是拼接矩阵的算子范数，故可用三角不等式。不把两个部分的平方和直接相加当成原平方和。

## 平均和指数

取[第 513 轮](513-shift-range.md)的参数和原来的缩短条件。写

```math
 r=\log_B T,\quad j=3d/2+3\kappa-x,\qquad
 \alpha=2x+2p-2d-4\kappa+
 \max(-10\ell/3,-(d+2\ell)/3).
```

于是 $`J=B^j`$，$`A/U^2\ll B^\alpha`$。按上轮式 (2)，$`\langle D_q\rangle\ll_\circ N_0 T B^{\delta/6}`$，其中可以按段分别使用

```math
 \begin{array}{c|c|c}
 &N_0&\delta\\ \hline
 r\le20.5 & HK/T^2 & \max(d-2r,(j-r)/2-\kappa)\\[2pt]
 r>20.5 & J/T^3 & \max(d-2r,d-(j-r)/2).
 \end{array}
```

(2) 开根后按 $`G,D_q^{1/2}`$ 用赫尔德。相对 $`U`$ 的平均上界指数是 $`v/2`$，其中

```math
 v=\begin{cases}
 \alpha+\kappa+r+\delta/6 & r\le20.5,\\[2pt]
 \alpha+j-d+\delta/6 & r>20.5 .
 \end{cases}
```

当 $`r\le30.5`$ 有 $`v<-0.03`$。更大时 $`\delta=d-(j-r)/2`$，第一类有 $`v-1.25<-0.03`$。这里用 $`R_q(\rho)\ll_\circ K`$，因为给定列频率至多有两个行，按 $`r\le\kappa`$ 核算，常数和截频损失照旧计入小幂。

第二类取 (2) 开根后上界的三分之一次幂，乘 (3) 的三分之二次幂。素数平均中三项为 $`G,D_q^{1/2},N^{1/3}`$，赫尔德指数的倒数恰为 $`1/6,1/2,1/3`$。相对 $`U`$ 得到的指数为

```math
 (v+4e)/6<-0.015,\qquad
 e=\alpha/2+j-d-r+1/8+\delta/12 .
```

这里没有单独平均 (3)。按段合并即得 (1)。

下一步对两列同时使用独立符号，检验在算子范数下的短路径或高次迹中能否排除两列的全部重复。尚未估计两列均无重复时的带符号和。

[RhoOpB.lean](../lean/RhoOpB.lean) 的 `B33.bopprod_mix`、`B33.bopprod_holder`、`B33.bopprod_small`、`B33.bopprod_mid`、`B33.bopprod_high` 核验取小与混合项比较、赫尔德幂次、三段全窗余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RhoOpB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
