# 共用六种颜色，也可以只取三种

**第 524 轮，2026-12-17。** [第 523 轮](523-distinct-word.md)把六次迹化到了六个互异的频率。这里给出两个可以独立使用的检验。六色版在六个位置用互斥的频率集合。三色版只看三个矩阵的乘积。两种版本都在全部大素数和全部原像上共用划分。

## 两个检验

沿用[第 522 轮](522-variance-cut.md)的 $`M=\sum_k A_k`$ 和 $`Y,Z`$，令 $`Y_0=\sup_d Y`$。固定 $`j=3`$ 或 $`6`$，每个有符号整数 $`k`$ 以概率 $`\theta=B^{-\alpha}/j`$ 取指定的某色，$`0\le\alpha\le0.2`$，剩余概率不着色。各频率的颜色只需六点独立。定义

```math
 C_i=\theta^{-1}\sum_{\chi(k)=i}A_k,\qquad
 F_6=|\mathrm{tr}\,(C_1 C_2 C_3 C_4 C_5 C_6)|^{1/6},\qquad
 F_3=\|C_1 C_2 C_3\|_2^{1/3}.
```

三色版的二范数是矩阵各元素模平方和的平方根。各色可独立选取允许的列权，仍不随原像 $`\rho`$ 变化。记

```math
 T_j(\chi)=\sup_d\frac{\mathbb A\, n F_j}{K n_0^2}.
```

对任一中位数，有

```math
 \boxed{
 Y_0\ll_\circ \mathrm{med}\,T_j+B^{-p-0.01},
 \qquad T_j(\chi)\le\theta^{-1}Y_0 .} \qquad (1)
```

第二边逐划分成立。由 Schatten 赫尔德，将各色的权在其余频率上置零，得 $`F_j\le\prod_i\|C_i\|_6^{1/j}`$，再对原像平均用赫尔德即可。等概率全着色时，两种检验都与 $`Y_0`$ 在所需精度下等价。稀疏时只用第一边作充分条件，不能忽略 $`\theta^{-1}`$。

## 一个颜色的波动

证明第一边时，先固定实现 $`Y_0`$ 的权或任意逼近它的权。固定原像并设

```math
 x=\|M\|_6,\qquad S=\sum_k A_k^2,\qquad z=\|S\|_3^{1/2}.
```

对每个颜色有

```math
 \mathbb E\|C_i-M\|_6\ll_\circ
 \theta^{-1/2} z +\theta^{-5/6}K^{1/6}n . \qquad (2)
```

只需估计左侧六次矩再开根。矩展开至多涉及六个不同频率，故在证明中可换用完全独立的伯努利变量 $`\delta_k`$。取独立副本，条件期望和凸性将中心化和的六次矩界为两副本之差的六次矩。差的分布在逐项独立变号下不变，用三角不等式及第 523 轮式 (2)，得到

```math
 \theta^6\mathbb E\|C_i-M\|_6^6
 \ll \mathbb E\,\mathrm{tr}\left(\sum_k\delta_k A_k^2\right)^3 .
```

写 $`B_k=A_k^2`$，$`a=\mathrm{tr}\,S^3`$，$`b=\sum_k\mathrm{tr}\,B_k^3`$，$`c=\sum_k\mathrm{tr}\,(B_k^2S)`$。展开为均值加中心化和，利用迹的循环性、伯努利中心二矩和三矩均不超过 $`\theta`$，上式右侧的期望至多

```math
 \theta^3 a+3\theta^2 c+\theta b\ll \theta^3 a+\theta b .
```

确实在矩阵直和上对 $`B_k^{3/2}`$ 和 $`B_k^{1/2}S`$ 用柯西，得 $`c^2\le ba`$。每个 $`A_k`$ 的二范数至多 $`B^{o(1)} n`$，因为矩阵有 $`O(n^2)`$ 个有界项。因此 $`a=z^6`$，$`b\ll_\circ K n^6`$，即得 (2)。

## 在所有原像上共用颜色

记 $`e=\max_i\|C_i-M\|_6`$。若 $`32e\le x`$，逐因子展开并用 Schatten 赫尔德，六色迹与 $`x^6`$ 相差至多 $`(x+e)^6-x^6\le x^6/2`$。三色乘积与 $`M^3`$ 的二范数之差至多 $`(x+e)^3-x^3\le x^3/2`$，且 $`\|M^3\|_2=x^3`$。所以无条件有 $`x\le2F_j+32e`$。

在同一划分下先平均此不等式，再限制在 $`T_j`$ 不超过其中位数的事件上取期望。事件概率至少一半，误差用非负性及 (2) 即可。由第 520 轮的原像二次矩，得

```math
 Y\ll_\circ \mathrm{med}\,T_j+\theta^{-1/2} Z+(\theta K)^{-5/6}.
```

代入第 522 轮平方和估计，第一处固定误差为 $`B^{-p-0.11+\alpha/2}`$。另一项 $`(\theta K)^{-1/2}Y^{2/5}`$ 可吸收到左侧，另付 $`O_\circ((\theta K)^{-5/6})`$，此项指数加 $`p`$ 小于 $`-5`$。取逼近极限即得 (1)。开根始终在原像平均以内。

当 $`\alpha=0.2`$ 时，每色频率数的均值为总数乘 $`\theta`$，方差不超过均值，故各色大小同时不超过两倍均值的概率趋于一。只在此事件内一致估计也足够。三个矩阵的乘积仍须获得带符号估计，下一步展开其模平方，检查两条三步路径共用中间小因子的贡献。

[SparseColourB.lean](../lean/SparseColourB.lean) 的 `B33.bspcol_prob`、`B33.bspcol_mixed`、`B33.bspcol_near`、`B33.bspcol_budget` 核验伯努利中心矩、混合项比较、乘积扰动常数及稀疏预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SparseColourB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。矩阵与解析推导未形式化，完整命题未证。
