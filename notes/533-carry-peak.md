# 先固定行的剩余类，再计倒数差的重数

**第 533 轮，2026-12-17。** [第 532 轮](532-slope-fibre.md)在同一小模数组内用 $`K|F_s|`$ 估计 $`|F_s|^2`$。这里保留这个平方。对非零进位，第一列的频率还确定两个剩余类，分别缩短了两行。

沿用上轮未取样矩形与全部权。在式 (1) 中，允许的矩阵算子范数上限可从 $`B^{7.4}`$ 提到 $`B^{12.4}`$，仍有 $`0.07`$ 的指数余量。特别可移出任意 $`B^{12.4}`$ 个指定斜率，包括有理高度至多 $`B^{6.2}`$ 的一整批，允许绝对常数。

## 给定频率后的两行

用[第 518 轮](518-row-difference.md)的记号，第二个分子改记 $`j`$。设 $`u=tU,i=tI,t\asymp T`$，$`M=qtUI`$。对固定 $`q,u,i`$ 记

```math
 f=Iv/h-Uj/h'\pmod M,\qquad R=HT/L .
```

两次求逆分别在模 $`qu,qi`$ 上进行。令 $`n(f)`$ 计四元组 $`h,h',v,j`$ 的表示数，不要求存在列对。只对至少有一份表示满足 $`C_q(h,h')>0`$ 的频率，证明

```math
 \boxed{n(f)\ll_\circ L^2(1+R^{4/3}Q^{-1/3}).} \qquad (1)
```

由[第 517 轮](517-integer-row.md)，这时 $`f\bmod q`$ 非零。模 $`U`$ 只剩 $`Iv/h`$，模 $`I`$ 只剩 $`-Uj/h'`$，各自都是单位。固定 $`v,j`$，从原定义直接读出

```math
 h=\alpha+U X,\qquad h'=\beta+I Y,\qquad
 \alpha\equiv Iv/f\pmod U,\qquad \beta\equiv-Uj/f\pmod I .
```

取最小绝对剩余，模一取零，故 $`|X|,|Y|\ll R`$。没有在模 $`I`$ 上约去 $`h`$，也没有在模 $`U`$ 上约去 $`h'`$。只写一个清分母同余会丢掉这两条单独的限制。

现在只在模 $`q`$ 下计算。将 $`hh'=(Iv/f)h'-(Uj/f)h`$ 配成乘积，有

```math
 (X+P)(Y+D)=S,\qquad
 P=(\alpha-Iv/f)/U,\quad D=(\beta+Uj/f)/I,\quad S=-vj/f^2\ne0 .
```

取 $`J=\lfloor(q/R)^{1/3}\rfloor`$。如[第 531 轮](531-affine-rectangle.md)，对 $`(P,D)`$ 的前 $`J^2+1`$ 个倍点分格，得 $`1\le d_1\le J^2<q`$ 及 $`a_1,b_1`$，分别代表 $`d_1P,d_1D`$，绝对值至多 $`O(q/J)`$。取 $`c_1`$ 代表 $`d_1(PD-S)`$，这里只取 $`|c_1|\le q/2`$。于是

```math
 d_1XY+a_1Y+b_1X+c_1=zq,\qquad
 (d_1X+a_1)(d_1Y+b_1)=a_1b_1-d_1c_1+d_1zq .
```

右端模 $`q`$ 等于 $`d_1^2 S\ne0`$。每个整数 $`z`$ 只有约数级个有符号解，且

```math
 |z|\ll 1+J^2R^2/q+R/J\ll 1+R^{4/3}Q^{-1/3}.
```

合计两分子即得 (1)。在[第 513 轮](513-shift-range.md)的参数和 $`6a+4c+\gamma<5.1`$ 下有 $`4(d-\ell)>x`$ 及 $`R\ll H=o(Q)`$，故可吸收括号内的一。

## 把列对数放回平方

以 $`n_C(f)`$ 计每份表示乘 $`C_q(h,h')`$ 后的重数。对每个频率先用柯西，再对第 518 轮的 $`\mathcal E=T(QL^2)^{-1}\sum_{q,u,i}`$ 用柯西，得

```math
 \begin{aligned}
 \mathcal E\sum_f n_C(f)^2
 &\ll_\circ L^2 R^{4/3} Q^{-1/3}\,
             \mathcal E\sum_{h,h',v,j} C_q(h,h')^2,\\[2pt]
 \mathcal E\sum_f n_C(f)|Z(f)|^2
 &\ll_\circ
 \left(L^2 R^{4/3}Q^{-1/3}\frac{L^2H^2K^2}{Q}
                  \frac{QL^2 K^2}T\right)^{1/2}\\[2pt]
 &=H^{5/3}L^{7/3}K^2 Q^{-1/6}T^{1/6}.
 \end{aligned}
```

第二行用第 518 轮式 (2) 前两项。局部平均先用凸性，固定两局部变量后第二列权在短和外取模，第一列仍用共同的 $`Z`$。中心 $`T=1`$ 时，根号内三项指数为 $`47,119,187`$，结果为 $`176.5`$。原先用 $`K|Z|`$ 给 $`181.5`$。

换回 $`\mathbb A`$ 再乘 $`L^2/(QT)`$，结果随 $`T`$ 按 $`T^{-5/6}`$ 衰减。于是上轮的同组项满足

```math
 \mathbb A\sum_{\rm rows}\sum_s |F_s|^2
 \ll_\circ H^{5/3} L^{13/3} K^2 Q^{-7/6}.
```

照上轮先允许 $`k=l`$，再减回去。除以 $`C^2B^{-2p}/J_i`$，计入算子范数后，同组项、不同表示的两项、同频率的同组项依次有

```math
 \begin{aligned}
 2p+12.4+5x/6-d/3-11\ell/3-2\kappa &<-0.07,\\[2pt]
 2p+12.4-x &<-18,\\[2pt]
 2p+12.4-d-(x-\kappa)/2 &<-6,\\[2pt]
 2p+12.4-4\ell-\kappa &<-17 .
 \end{aligned}
```

同频率的不同表示项比对应碰撞项再少一份 $`K`$。第一式中内部公因子指数恰好消去，因而中心节省可以延伸至整个所用范围。

尚需控制稠密相关。下一步回到形成矩形之前，检查按行指定小模数组时，能否只在第一次柯西中计入入选的列对。

[CarryPeakB.lean](../lean/CarryPeakB.lean) 的 `B33.bcarpk_shift`、`B33.bcarpk_strip`、`B33.bcarpk_lift`、`B33.bcarpk_unit`、`B33.bcarpk_energy`、`B33.bcarpk_range` 核验双曲线平移、剩余类代入、进位乘积分解、非零性、二矩归一化与邻域预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/CarryPeakB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
