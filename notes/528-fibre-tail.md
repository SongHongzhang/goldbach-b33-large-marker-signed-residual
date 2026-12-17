# 大原像的方差与受限行能量

**第 528 轮，2026-12-17。** [第 527 轮](527-row-energy.md)的互异循环在大原像上需要较高的次数。这里把整个范围的次数从三十降到十二。关键是估计只取某些原像时的真实行能量。

## 两个主项

沿用第 527 轮的范围。$`R=R_q(\rho)`$ 按整个有符号盒计数，不附加小模数条件。记 $`r_0=HK/Q=B^r`$。对每个素数 $`q\asymp Q`$，

```math
 \frac1q\sum_{\rho:\,R>B^7} R^2\ll_\circ r_0 .\qquad (1)
```

令 $`A(\chi),C(\chi)`$ 为 $`h,w`$ 两个区间上的乘法特征和。取模 $`q`$ 的二次特征 $`\psi`$。忽略空的零原像，置

```math
 M(\rho)=\frac{A(1)}{q-1}
 \left(C(1)+\psi(\rho) C(\psi)\right).
```

乘法正交给出

```math
 \sum_{\rho\ne0}|R-M|^2=\frac1{q-1}
 \sum_{\chi^2\ne1}|A(\chi^2)C(\chi)|^2
 \ll_\circ HK.
```

说明末步。长度尺度 $`D\le q`$ 上任意模长至多一的系数，其特征和四次方合计至多 $`B^{o(1)}(qD^2+D^4)`$。由正交，两对非零整数的乘积同余，给定第一对，第二个乘积只有 $`O(1+D^2/q)`$ 种，再用约数界。对 $`C`$ 直接使用，因 $`2\kappa<x-4`$。

对 $`A`$ 只需非平凡特征的四次矩。加法傅里叶反演把它写成对偶特征和乘模长 $`q^{-1/2}`$ 的因子。确实，非零频率的完整变换是同一高斯和乘共轭特征值，零频为零，模长由帕塞瓦尔确定。频率 $`|a|\asymp D`$ 的区间变换由几何级数界为 $`O(\min(H,q/D))`$。故每段的四次方合计至多

```math
 B^{o(1)} q^{-2}\min(H,q/D)^4(qD^2+D^4)
 \ll_\circ qH^2 ,
```

在 $`D=q/H`$ 处分两边即可，因 $`2d>x`$。合计对数段，平方映射每值至多两次，用柯西得到上述方差。因 $`r<6.01`$，两个主项合计远小于 $`B^7`$，故有 (1)。截频可按足够小的任意幂放宽。对 $`q=43,59,71,101,179`$ 各取一组有符号区间，直接计算方差恒等式，两端之差除以较大值均小于 $`10^{-12}`$。这只核对有限恒等式。

## 任取一批第二列频率

设 $`\mathcal S_q`$ 为任取的一批 $`(h,w)`$，令 $`f=(QHK)^{-1}\sum_q|\mathcal S_q|`$。用[第 517 轮](517-integer-row.md)的 $`P_q`$，有

```math
 \frac1{QHK^2L^4}\sum_q\sum_{(h,w)\in\mathcal S_q}
 \sum_k |P_q(h,k,w)|^2
 \ll_\circ \frac f{L^2}+\frac{\sqrt{Q/H}}K . \qquad (2)
```

第一项未取 $`1/g`$ 的节省，故小原像仍用原估计。证明时展开 $`D_g`$ 的平均，用凸性先对每个固定局部变量估计。固定 $`q,h`$，将完整 $`k,w`$ 阵写成 $`X Y^{\mathsf T}`$，两阵的列均按小模数对编号，分别含第一、第二相位及相应列权。只依赖小模数对与 $`h`$ 的权放入 $`Y`$。保留各自单位限制，模长均为任意小幂量级。

写 $`A=X^*X`$，$`C=\overline{Y^*Y}`$，$`C_S`$ 用入选的 $`w`$ 行构成，故 $`0\le C_S\le C`$。用下标 $`o`$ 表示去掉对角，记 $`a=\|A_o\|_2`$，$`b=\|C_o\|_2`$，$`z=\|C_S\|_2`$，此处为矩阵元素的平方和开根。设本行入选数为 $`W`$。于是

```math
 z^2\le\mathrm{tr}(C_S C)
 \ll_\circ K L^2 W + b z,\qquad
 \mathrm{tr}(A C_S)\ll_\circ K L^2 W + a z
 \ll_\circ K L^2 W+a^2+b^2 .
```

第一式用半正定矩阵之积的迹非负及对角上界。第二式的左侧就是入选的模平方和。由[第 514 轮](514-scale-window.md)异对估计，完整 $`a^2,b^2`$ 在 $`q,h`$ 上合计各至多 $`B^{o(1)}QHL^4K\sqrt{Q/H}`$。只依赖 $`h`$ 和小模数对的列乘子可在内积外取模。这里从未把依赖 $`h`$ 的筛选塞进倒数和的系数。合计即得 (2)。

## 十二次的预算

记 $`D=r+2\ell`$，$`F=\kappa-(x-d)/2`$。在 $`R>B^7`$ 中取 $`R\asymp B^\tau`$ 的一段，$`\tau\ge7`$。以 $`\mathbb A_\tau`$ 表示限制到本段的原平均，分母不变。(1) 给出 $`f\ll_\circ B^{-\tau}`$。第 527 轮补项按 $`R^2`$ 估计，其余部分按整数表示数的约数界及 (2)，得

```math
 \mathbb A_\tau e\ll_\circ
 B^{-D-\tau}+B^{-r-F}+B^{-r-\kappa}.
```

另由逐项界 $`e\ll_\circ R/r_0^2`$ 和 (1)，得 $`\mathbb A_\tau e\ll_\circ B^{-r-\tau}`$。因 $`F\le\kappa`$，合并为

```math
 \mathbb A_\tau e\ll_\circ B^{-D-\tau}+B^{-r-\max(F,\tau)} .
```

乘 $`B^{\tau/12+p}`$。由第 517 轮两项预算，$`p-D<\gamma-0.97`$，$`p-r-F<-1.98`$。又有 $`\gamma<5.1`$ 和 $`F<23.01`$。两项指数分别满足

```math
 p-D-11\tau/12<-2,\qquad
 p-r-\max(F,\tau)+\tau/12\le p-r-11F/12<-0.06.
```

小原像已有八次预算。故在全范围上

```math
 \boxed{\mathbb A\, e R^{1/12}\ll_\circ B^{-p-0.06}.}
```

由第 527 轮式 (1)，只需证明 $`\sup\mathbb A\,e\,|U_{12}|^{1/12}\ll_\circ B^{-p-\delta}`$，其中 $`\delta>0`$。大原像不能由上述计费直接删去，因为若改乘 $`R`$，在 $`\tau\ge F`$ 时第二项只给 $`B^{-r}`$。下一步针对这个差距，检查两组不同整数行之间的相关平方，保留两个原像上的行权。

[FibreTailB.lean](../lean/FibreTailB.lean) 的 `B33.bfibtl_shift`、`B33.bfibtl_tail`、`B33.bfibtl_gram`、`B33.bfibtl_trunc`、`B33.bfibtl_cut`、`B33.bfibtl_powers` 核验平方换元、方差尾部、受限矩阵比较中的标量步骤、两界取小及十二次预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/FibreTailB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。矩阵与解析推导未形式化，完整命题未证。
