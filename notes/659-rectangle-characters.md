# 在分离矩形中移出乘法变换的两端

**第 659 轮，2026-12-19。** 沿用[第 658 轮](658-rectangle-modulation.md)的两种参数和矩形选择，记 $`R=\lceil B^r\rceil`$，$`N=q-1`$。将该轮 $`V(h)`$ 中的公共单位 $`\alpha`$ 暂换为一，所得函数记为 $`V_1(t)`$。矩形集合保持原样。定义

```math
 T_\chi=\frac{1}{qK^3}\sum_{t\ne0}\chi(t)V_1(t),\qquad
 S_\chi=\sum_{0 < |a| < R}(1-|a|/R)\chi(a).
```

只需在下列范围内对**非主偶特征**保留原相位估计。端点可直接移出。

| 版本 | 全参数窗的剩余范围 | 中心的剩余范围 |
| --- | --- | --- |
| 短版 | $`B^{-56.01} < \lvert T_\chi\rvert < B^{-14.8}`$ | $`B^{-56.01} < \lvert T_\chi\rvert < B^{-20.78}`$ |
| 长版 | $`B^{-56.01} < \lvert T_\chi\rvert < B^{-16.5}`$ | $`B^{-56.01} < \lvert T_\chi\rvert < B^{-22.64}`$ |

记相应集合为 $`\mathcal C_q`$，$`\tau`$ 为加法相位取正号的高斯和。本轮的待证充分条件为

```math
 \boxed{\mathbb E_q\Re\left(
 \frac{q}{QNR}\sum_{\chi\in\mathcal C_q}
 \tau(\bar\chi)\chi(\alpha) S_\chi T_\chi
 \right)\ll_\circ B^{-27}.} \qquad (1)
```

在全部特征上求和就等于上轮 $`Z_q/(RQK^3)`$ 的素数平均，因为 $`h=\alpha t`$，且 $`e_q(a\alpha t)=N^{-1}\sum_\chi\tau(\bar\chi)\chi(a\alpha t)`$。式 (1) 中保留 $`q/Q`$，使单侧上界乘回 $`QK^3`$ 后正好对应上轮条件。奇特征两短边对称抵消。主特征有 $`\tau(1)=-1`$，由上轮 $`|T_\chi|\ll_\circ1`$，自身只付 $`O_\circ(Q^{-1})`$。

## 完整行的第二矩

有逐素数上界

```math
 \sum_\chi |T_\chi|^2\ll_\circ Q/K^2. \qquad (2)
```

写 $`\mathcal P`$ 为上轮选中的第一频率对，$`n(u)`$ 计其中比值为 $`u`$ 的重数，$`X=t^2k,Y=t^2k'`$。用上轮的 $`C,W`$，以 $`n`$ 加权用柯西，得

```math
 |V_1(t)|^2\ll
 \left(\sum_{\mathcal P} n(k/k')\right)
 \sum_{\mathcal P}\frac{C(X,Y)^4+W(X,Y)^2}{n(k/k')}.
```

第一因子由整数交叉积计数至多 $`O_\circ(K^2)`$。第二因子对 $`t`$ 合计时，每个 $`(X,Y)`$ 的加权重数至多二。冲突条件依赖第一频率对，但已由上轮的有界度数不等式移到外面，$`W`$ 使用固定的第二盒分组。

由[第 631 轮](631-dilation-moment.md)，$`\sum_{X,Y}C^4\ll_\circ Q^2K^2`$。按[第 656 轮](656-eight-fejer.md)的同组列对拆分，$`W`$ 的同频率项为 $`O_\circ(K)`$，余项平方和至多 $`O_\circ(Q^2 M+QM^2)`$。两版均有 $`M\le K^2 < Q`$，得 $`\sum_{X,Y} W^2\ll_\circ Q^2K^2`$。故 $`\sum_t|V_1(t)|^2\ll_\circ Q^2K^4`$，乘以 $`N/(qK^3)^2`$ 即得 (2)。

## 大系数的总代价

对任意特征子集 $`\mathcal E_q`$，只计非主特征。令短版 $`j=6,z=23.90`$，长版 $`j=5,z=25.13`$，$`u=2j/(2j-1)`$。若

```math
 \mathbb E_q\sum_{\mathcal E_q}|T_\chi|^u\ll_\circ B^z, \qquad (3)
```

则它们在 (1) 中的绝对贡献至多 $`O_\circ(B^{-27})`$。特别地，任意平均个数至多 $`O_\circ(B^z)`$ 的集合都可以移出。

确实，[第 654 轮](654-ratio-sieve.md)的分数采样证明给出

```math
 \mathbb E_q\sum_{\chi\ne1}|S_\chi|^{2j}
 \ll_\circ (Q^2+R^j)R^j/Q .
```

将三角权的 $`j`$ 重乘积按非零有符号整数乘积合并，系数平方和至多 $`O_\circ(R^j)`$，绝对频率至多 $`R^j`$，同一组系数供各素数共用。因此用该轮长度约 $`Q^{-2}`$ 的不交小弧和导数界即可，不要求长版 $`R^j\le Q^2`$。

用 $`|\tau(\bar\chi)|=\sqrt q`$ 及赫尔德，所需指数条件是

```math
 (2j-1)z+\max(2x,jr)-x+jr\le 2j(x/2+r-27).
```

短版代入 $`r=27`$，长版代入 $`r=x-d-0.05`$，两者成立。若 $`|T_\chi|\ge B^{-b}`$，则 $`|T_\chi|^u\le B^{(2-u)b}|T_\chi|^2`$。由 (2)，只需

```math
 x-2\kappa+(2-u)b\le z .
```

全窗分别取 $`b=14.8,16.5`$，中心分别取 $`20.78,22.64`$，即得表中的上截点。

## 小系数的总代价

由正交 $`\sum_\chi|S_\chi|^2\ll QR`$。在 $`|T_\chi|\le B^{-56.01}`$ 的部分，$`\sum |T_\chi|^2\ll QB^{-112.02}\ll R B^{-54}`$。两式用柯西，再乘 $`O(1/(\sqrt Q R))`$ 即达标。由此只剩 (1)。若成立，仍能推出上轮的局部结论 $`\mathbb E_q A_{\rm orig}^2\ll_\circ B^{-p-0.10}`$。

取 $`q=11,17,23,41,59,83,101`$，$`R=2,3,5`$，用单个乘积组 $`(1,2,3,6)`$ 验算变换，遍历全部非零公共单位共 984 例。两边同时去掉归一化，最大浮点偏差小于 $`4\cdot10^{-14}`$。这只核对相位与归一化，不要求样本满足渐近间距。

下一步用偶特征的两个平方根，把 $`T_\chi`$ 化为两份带扭曲的完整四重相关，检查拆成两对核后的低阶特征。

[RectDigitB.lean](../lean/RectDigitB.lean) 的 `B33.brectdigit_weight`、`B33.brectdigit_cost`、`B33.brectdigit_cut`、`B33.brectdigit_residual`、`B33.brectdigit_window`、`B33.brectdigit_second`、`B33.brectdigit_band` 核验矩估计的代数拆分、指数合并、大值截断、小值平方、两版参数、二矩归一化和中段范围。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RectDigitB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
