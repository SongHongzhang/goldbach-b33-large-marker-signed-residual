# 保留短行区间，把八次展开中的十六个乘积同时分开

**第 656 轮，2026-12-19。** [第 652 轮](652-ratio-block.md)若直接用四个位置的平方和，补全行后中心指数还差 $`0.25`$。这里用费耶尔核保留部分行限制。在八次展开里，不要求对两份四元组分别取模。保留项的十六个整数乘积**按绝对值两两相隔至少 $`B^{50.6}`$**。

## 充分条件

沿用[第 643 轮](643-spectral-tail.md)的参数窗、素数平均和公共有理单位。记

```math
 J=B^{30},\quad M=B^{50.6},\quad R=\lceil B^3\rceil,\qquad
 \Phi(h)=\frac1R\left|\sum_{0\le j < R}e_q(jh)\right|^2 .
```

将两个短频率盒分别按绝对值分成倍比段，略去小于 $`J`$ 的部分。每个子矩阵必要时转置，使第一盒 $`\mathcal I`$ 和第二盒 $`S`$ 分别满足

```math
 P\le |k| < 2P,\qquad U\le |w| < 2U,\qquad
 J\le U\le P\ll_\circ K .
```

取 $`\mathcal P=\{(k,k')\in\mathcal I^2:\big||k|-|k'|\big|\ge J\}`$。令 $`n(r)`$ 计 $`\mathcal P`$ 中 $`k/k'=r\bmod q`$ 的对数。对每对，令 $`X=h^2 k,Y=h^2 k'`$，定义

```math
 F_{Xw}=\mathcal K_q(c_0/(Xw)),\quad
 D=\lceil M/P\rceil,\quad S_j=\{w\in S:\lfloor |w|/D\rfloor=j\},\quad
 C_j=\sum_{w\in S_j} F_{Xw}F_{Yw},\quad C=\sum_j C_j .
```

对组号 $`i,j`$ 定义冲突。若存在 $`w\in S_i,v\in S_j`$ 和 $`a,b\in\{|k|,|k'|\}`$ 满足 $`\big|a\,|w|-b\,|v|\big| < M`$，则冲突。这里指两个正乘积之差的绝对值。令

```math
 V_8(h;k,k')=\sum_{\text{八个位置两两无冲突}}\prod_{t=1}^8 C_{j_t}.
```

位置有序，组内保留符号。每个位置内部两个乘积的绝对值差至少为 $`JU\ge J^2>M`$，不同位置由冲突定义保证。所有乘积均为 $`O_\circ(K^2)=o(q)`$，不会出现模素数下的额外重合。

对任一这样的子矩阵选择，定义实数

```math
 S_q=\sum_{h\ne0\bmod q}\Phi(h)
 \sum_{(k,k')\in\mathcal P}\frac{V_8(h;k,k')}{n(k/k')^3}.
```

本轮的纸面归约为

```math
 \boxed{\mathbb E_q S_q\ll_\circ QK^6
 \quad\Longrightarrow\quad
 \mathbb E_q A_{\rm orig}^2\ll_\circ B^{-p-0.10}.} \qquad (1)
```

左侧指对各倍比段统一的**单侧上界**，允许逐素数选择段。该上界尚未证明。因为 $`\Phi(h)=\sum_{|a| < R}(1-|a|/R)e_q(ah)`$，只需控制长度约 $`B^3`$ 的加法频率合计。

## 冲突的代价

固定一个组和 $`a,b`$，另一组中可能的绝对值落在长度至多 $`2D+2M/P\le4D`$ 的区间。因此每个组只有常数个冲突组，包括自身。写 $`W=\sum C_j^2`$。如第 652 轮对冲突事件用容斥，一个含 $`t\ge2`$ 个位置的连通分支保留一边并剥叶，最后用有界度数和 $`2|C_iC_j|\le C_i^2+C_j^2`$，贡献为 $`O(W^{t/2})`$。孤点给 $`C`$。故

```math
 |C^8-V_8|\ll W(|C|+\sqrt W)^6,\qquad
 C^8\le 2V_8+O(W^4).
```

第二式可用 $`4s^3t\le3s^4+t^4`$，以 $`s`$ 为足够小常数乘 $`C^2`$，$`t`$ 为足够大常数乘 $`W`$。这一步同时控制 $`V_8`$ 的负部。

展开 $`W`$，同频率项逐点为 $`O_\circ(K)`$。余项记为 $`Z(X,Y)`$，它只取决于两个坐标与第二盒的固定分组。它是[第 641 轮](641-column-trace.md)同组无序异对列矩阵与其转置乘积的两倍。列数 $`O(UD)\ll M`$，由逐点核界及该轮列内积估计，

```math
 |Z|\ll M,\quad
 \sum_{X,Y}|Z|^2\ll Q^2 M+QM^2\ll Q^2 M,\quad
 W^4\ll_\circ K^4+M^2|Z|^2.
```

固定 $`X,Y`$，每个给出 $`X/Y`$ 的频率对至多有两个 $`h`$，因此按 $`n^{-3}`$ 加权的总原像数至多二。用 $`\Phi\le R`$ 和 $`\sum_{h\bmod q}\Phi(h)=q`$ 分别处理余项与常数项，得

```math
 \sum_{h\ne0}\Phi(h)\sum_{\mathcal P} W^4/n^3
 \ll_\circ QK^6+RQ^2 M^3.
```

## 只在非负项上缩回实际行

[第 449 轮](449-mixed-pairs.md)的实际行满足 $`0 < |h|\ll_\circ H`$，全窗 $`RH=o(Q)`$，故每个指数的实部至少为一半，$`\Phi(h)\ge R/4`$。先对完整域中的 $`C^8`$ 用上节估计，再利用其非负性。由 (1) 左侧假设，

```math
 \mathbb E_q\sum_{h\ {\rm actual}}\sum_{\mathcal P} C^8/n^3
 \ll_\circ QK^6/R+Q^2 M^3 .
```

由[第 631 轮](631-dilation-moment.md)的整数交叉积计数，$`\sum_{\mathcal P} n(k/k')=\sum_r n(r)^2\ll_\circ K^2`$。用赫尔德，$`C^2=(C^8/n^3)^{1/4}n^{3/4}`$。除以 $`HK^4`$ 后，四次迹平均中这部分至多

```math
 \ll_\circ K^{-2}
 \left(\frac{QK^6/R+Q^2 M^3}{HK^2}\right)^{1/4}.
```

最后说明分段和略去的范围。四次 Schatten 范数满足三角不等式，转置不变，合并至多损失对数幂。任一盒的低段放在第一位，或第一盒中绝对值差小于 $`J`$ 的对，都只有 $`O_\circ(KJ)`$ 个位置。相等对直接付 $`O_\circ(1/K)`$，其余按[第 653 轮](653-ratio-mellin.md)交换两盒，合计代价 $`O_\circ(Q/K^3+\sqrt{Q/H}J/K^2)`$。

把这些四次迹界开根除以 $`L`$，按第 643 轮控制[第 514 轮](514-scale-window.md)的原量。除已有余量的项外，三项指数加回 $`p`$ 分别为

```math
 p-\ell-\kappa+(x-d)/4+15,\quad
 p-\ell-\kappa/2+(x-d-3)/8,\quad
 p-\ell-\kappa+(2x+151.8-d-2\kappa)/8 .
```

中心为 $`-0.5,-0.125,-0.15`$，全窗均小于 $`-0.10`$，故得 (1)。下一步检查按行倒数变换时，短加法频率如何同时作用于十六个因子。

[FourArcB.lean](../lean/FourArcB.lean) 的 `B33.bfourarc_near`、`B33.bfourarc_weight`、`B33.bfourarc_absorb`、`B33.bfourarc_split`、`B33.bfourarc_cost`、`B33.bfourarc_window` 核验相邻区间、重数权、八次吸收的四次不等式、四次拆分、归一化及全窗指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/FourArcB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
