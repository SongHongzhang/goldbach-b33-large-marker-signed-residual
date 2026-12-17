# 一行内任取第二列频率的平方和

**第 603 轮，2026-12-17。** 保留[上轮](602-arc-divisor.md)的实际共同单位 $`b=b_1/b_2`$ 和缩短窗。在每个素数、每个有符号行 $`h`$ 内任取第二列频率集合 $`\Omega_h`$，记 $`n_h=|\Omega_h|`$。选择可以依赖 $`q,h`$ 及原权，须对整行小模数对与所有 $`k`$ 通用。用[第 517 轮](517-integer-row.md)的原和 $`P_q`$，含实际局部平均。令

```math
 E_q=\frac1{HKL^4}\sum_h\sum_{w\in\Omega_h}\sum_k |P_q(h,k,w)|^2,\quad
 A=\left\langle H^{-1}\sum_h n_h\right\rangle,\quad
 X=(HL^2)^{-1/6}.
```

则

```math
 \boxed{\langle E_q\rangle\ll_\circ
 A L^{-2}+K^{1/6} A^{5/6} X/L+A^{1/2}X .} \qquad (1)
```

应用之一是在[第 585 轮](585-hyperbola-chords.md)删去整边后的原二次型中，直接移出 $`R_q(\rho)>B^{23.5}`$ 的全部余类。这个结论先于调制，不要求对任意输入向量控制算子范数。

## 同一个整数的两个约数

固定 $`q,h`$ 和局部变量，略去 $`n_h=0`$。沿用[第 561 轮](561-endpoint-energy.md)的第二列异对平方和 $`G_h`$，以 $`\Omega_h,n_h`$ 代替该轮的频率盒和长度。固定两个小分母 $`v,j`$，置 $`R=\mathrm{lcm}(v,j)`$。小分子对的差 $`z=(uj-iv)/(v,j)`$ 有 $`O((v,j))`$ 种表示，$`|z|\ll R`$。因而取 $`N\asymp R`$ 足够大，用[第 562 轮](562-edge-triangle.md)的三角权，有

```math
 G_h\ll_\circ \frac1{L^2 n_h^2}
 \sum_{v,j}\frac1R\sum_{|z| < N}(1-|z|/N)
 \left|\sum_{w\in\Omega_h}^{*} c_w e_{qR}\left(\frac{zb}{ghw}\right)\right|^2 .
```

星号保留单位条件，只在相位定义良好的支集使用。固定 $`v,j`$ 后列权和局部因子给出的 $`c_w`$ 与 $`u,i,z`$ 无关。相同小模数对仍在原展开中另算，这里只给异对加上零频上界。

先展开 $`w,w'`$，再用三角权的非负变换去系数。记

```math
 C=b_1(w'-w),\qquad D=g b_2 h w w',\qquad
 a\equiv C/D\pmod{qR},\qquad |a|\le qR/2 .
```

几何级数给出每对在 $`R^{-1}`$ 归一后的代价至多

```math
 \frac{1}{RN}\left|\sum_{t=1}^N e_{qR}(ta)\right|^2
 \ll (1+|a|/q)^{-2}.
```

固定 $`w,w'`$，先看 $`Da-C\ne0`$。若 $`1+|a|/q\asymp S`$，则 $`a`$ 在模 $`q`$ 下固定，只有 $`O(S)`$ 个可能。每种取值迫使 $`v,j`$ 都整除同一个非零且绝对值至多 $`B^{O(1)}`$ 的整数 $`Da-C`$。即使二者不互素，也只有约数级个分母对。合计 $`S`$ 的倍比段只付 $`O_\circ(1)`$。

若 $`Da=C`$，则 $`w'\mid b_1w`$，故共 $`O_\circ(n_h)`$ 个有序对，允许它们用全部 $`O(L^2)`$ 个分母对。由此逐行得到

```math
 G_h\ll_\circ L^{-2}+n_h^{-1}. \qquad (2)
```

## 保留有界行权

先用凸性固定局部变量。在小模数对上展开行内模平方，相同对按个数计。其余项由两列各自内积的柯西不等式及 (2) 控制。用 $`F_h`$ 记[第 563 轮](563-two-divisors.md)第一列异对的归一平方和，已取局部平均。第二列界与局部变量无关，故再次用柯西得到

```math
 \frac1{K L^4}\sum_{w\in\Omega_h,k}|P_q(h,k,w)|^2
 \ll_\circ n_h/L^2+n_h\sqrt{F_h}/L+\sqrt{n_h F_h}.
```

这里用了每个行权的模长上界。按 $`H^{-1}`$ 合计行再取素数平均，$`F_h^3`$ 的平均至多 $`O_\circ(X^6)`$。第二项用 $`n_h^{6/5}\ll_\circ K^{1/5}n_h`$ 和赫尔德，第三项对 $`n_h,F_h^3,1`$ 用幂 $`1/2,1/6,1/3`$，得 (1)。

## 在乘核之前移出特别大的原像

固定整边筛选后，取 $`R_q(\rho)\asymp T=B^r`$，$`r\ge23.5`$。选取 $`h^2w`$ 落入这批余类的所有 $`w`$。由[第 559 轮](559-short-normal.md)三个不同整数的计数，

```math
 A\ll_\circ \frac{H^{3/2}K^3}{QHT^2}.
```

确实每个整数仅有约数级种表示，段内每个首端可接出的两个端点中，给出三整数互异的选择有 $`\gg T^2`$ 种。此处按完整有符号盒计数。

每个首端在原二次型有 $`O(T)`$ 个邻点。按两倍乘积不超过平方和，先保留每个 $`P_q`$ 内的行权，再放宽整边限制，故本段相对 $`HL^2 U`$ 的平均代价至多

```math
 O_\circ\left((K L^2/U) T \langle E_q\rangle\right).
```

令 $`d=\log_B H,\ u=\log_B U,\ f=(d+2\ell)/6`$，$`t=3d/2+3\kappa-x-d-2r`$，$`b_*= \kappa+2\ell-u+r`$。三项指数在全窗分别满足

```math
 b_*+t-2\ell < -1.4,\qquad
 b_*+\kappa/6+5t/6-f-\ell < -0.29,\qquad
 b_*+t/2-f < -0.89 .
```

所以合计仍省 $`B^{0.29}`$。这里按余类整批取出，绝对值放在合计小模数对之后。不能将其解释为原矩阵的任意单项都有小范数。

另在四个素数的有限盒上核对了 81 个分母对的三角变换，最大相对误差低于 $`3\cdot10^{-15}`$，归一分母至少取一。整数检查覆盖 6280 个非零差、678 个零差，其中后者有 16 个不同频率对。这里只检查恒等式。

下一步将 (1) 的输入保留到两步路径，检验上轮峰高指数 9 时剩余的第二列重复。

[PairDivisorB.lean](../lean/PairDivisorB.lean) 的 `B33.bpairdiv_mods`、`B33.bpairdiv_sparse`、`B33.bpairdiv_shell`、`B33.bpairdiv_sum`、`B33.bpairdiv_exps`、`B33.bpairdiv_window` 核验两个分母的整除、退化邻点、分段与平方恒等式、平均幂次和大原像预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/PairDivisorB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
