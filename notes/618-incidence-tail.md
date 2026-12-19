# 只保留原像数接近两项主值的余类

**第 618 轮，2026-12-19。** 从[第 517 轮](517-integer-row.md)的原二次型出发。取[第 513 轮](513-shift-range.md)的参数、$`6a+4c+\gamma < 5.1`$ 和[第 602 轮](602-arc-divisor.md)的实际有理单位。原像数 $`R_q(\rho)`$ 按完整有符号盒中的 $`h^2w\equiv\rho\bmod q`$ 计。逐素数任选一批余类 $`\mathcal B_q`$，使

```math
 \sum_{\rho\in\mathcal B_q} R_q(\rho)^2\ll_\circ HK B^{0.6}. \qquad (1)
```

在这些余类中，即使对每个标签任取允许的行对，仍有

```math
 \boxed{\left\langle
 \sum_{\rho\in\mathcal B_q,k}\sum_{h,l}^{*}
 |P_q(h,k,w_h)P_q(l,k,w_l)|
 \right\rangle\ll_\circ HL^2 U B^{-0.19}.} \qquad (2)
```

尖括号表示素数和除以 $`Q`$，星号表示同余、频率盒与行对限制。给定行和余类，第二列频率 $`w_h`$ 至多一个。$`P_q`$ 先合计小模数对与实际局部平均再取模，$`U=HK^3L^2 B^{-p}/Q`$。这里允许删除整条边，不能在行内任意拆散两列权。

取二次特征 $`\psi`$，设 $`H_*`$ 为行数，$`K_*`$ 为第二列有符号频率数。令

```math
 M_q(\rho)=\frac{H_*}{q-1}\left(K_*+\psi(\rho)\sum_w\psi(w)\right).
```

[第 528 轮](528-fibre-tail.md)的方差 $`\sum_{\rho\ne0}|R_q-M_q|^2\ll_\circ HK`$ 保证 $`|R_q-M_q|\ge B^{-0.3}R_q`$ 的余类满足 (1)。因此余下每个非空原像的大小均在本平方类主值的相对 $`O(B^{-0.3})`$ 范围内。特别有 $`R_q\ll_\circ HK/Q`$，可以将[第 603 轮](603-pair-divisor.md)的截点 $`B^{23.5}`$ 降至 $`B^{6.01}`$。

## 先估每行命中次数的二矩

在 (1) 中取 $`R_q(\rho)\asymp T=B^r`$ 的一段，余类数 $`N\ll_\circ HKB^{0.6}/T^2`$。令 $`D_{h\rho}`$ 为行命中该余类的指示，$`n=D{\bf1}`$。置

```math
 A=\left\langle H^{-1}\sum_h n_h\right\rangle,\qquad
 A_2=\left\langle H^{-1}\sum_h n_h^2\right\rangle.
```

显然 $`A\ll_\circ KB^{0.6}/T`$。把 $`DD^*`$ 逐项按两个乘积整数是否相等拆开。相等部分的绝对行和至多 $`O_\circ(K)`$，因为给定 $`h,w`$ 后非零整数 $`h^2w`$ 只有约数级种表示。矩阵对称，故其算子范数也有此界。其余部分逐项不超过[第 518 轮](518-row-difference.md)的 $`C_q(h,l)`$。该矩阵的元素平方和平均为 $`O_\circ(H^2K^2/Q)`$，因为 $`K^2=o(Q)`$ 使两份列比值在有理数上相等，非零差再限制素数。故用希尔伯特–施密特范数有

```math
 \langle\|DD^*\|_{\rm op}\rangle\ll_\circ K+HK/\sqrt Q\ll_\circ HK/\sqrt Q,
 \qquad A_2\ll_\circ \frac{HK^2B^{0.6}}{\sqrt Q\,T^2}. \qquad (3)
```

第二式用 $`\|D{\bf1}\|^2\le N\|DD^*\|_{\rm op}`$ 和逐素数的 $`N`$ 上界。保留[第 616 轮](616-sample-joint.md)的另一估计 $`A\ll_\circ B^t,\ t=d/2+3\kappa-x-2r`$，只给最后一项使用。

## 对第一列逆元作完整正交

直接把 (3) 代入第 603 轮仍有问题。对角项的相对指数 $`2\kappa+0.6-\log_B U`$ 随 $`\gamma`$ 增加，可以为正。固定 $`h,w\bmod g`$ 和一对小模数，用 $`z=\bar k\bmod g`$。第 513 轮的局部平均可写成

```math
 D_g(z)=\frac1g\sum_{x,y\bmod g}^{*}
 e_g(x-y){\bf1}_{az/x-c/y+t_1=0\bmod g},
```

星号取单位，$`a=b/(qu)^2,\ c=b/((qv)^2w)`$ 都是单位，$`t_1=h/(quv)`$ 任意。这由展开两个归一化二阶和并对局部变量正交得到。对单位 $`z`$，只有 $`c/y-t_1`$ 为单位的 $`y`$ 能出现，且 $`x=az/(c/y-t_1)`$。将代入后的和延拓至全部 $`z`$。这些 $`y`$ 给出的频率互异，故

```math
 \sum_{z\bmod g}^{*}|D_g(z)|^2\le 1. \qquad (4)
```

对模一同样成立。延拓在非单位处不必等于原和。

## 缩短的是项数，分母仍可很大

在第一列固定 $`k`$ 的一个单位剩余类，取 $`P=K/g`$。要把[第 563 轮](563-two-divisors.md)的六次矩用于此列，必须检查有理倒数相等的六元组只有 $`O_\circ(P^3)`$ 种。直接以最大分母估最小公倍数只给 $`O_\circ(K^3)`$。

固定六个符号。对每个素数及其每一级正幂，记被该幂整除的分母下标集合为 $`S`$。非空时 $`|S|\ge2`$，否则最高赋值只出现一次，清分母后模该素数矛盾。将对应于同一个 $`S`$ 的每一级各乘入一次该素数，得 $`d_S`$，从而 $`|k_i|=\prod_{S\ni i}d_S`$。令 $`f_i`$ 指示这个乘积在第 $`i`$ 个位置允许的绝对值集合内。放宽为各个 $`d_S`$ 独立取至多频率盒上端的正整数，六元组数至多为

```math
 \sum_{(d_S)}\prod_i f_i((d_S)_{S\ni i})
 \le \prod_i\|f_i\|_2\ll_\circ P^3 .
```

每消去一个变量，对使用它的 $`|S|`$ 个函数用同次赫尔德，再以计数测度的二范数控制各自的 $`|S|`$ 次范数。迭代即得中间一步。每个允许乘积只有约数级种分解，故每个二范数至多 $`O_\circ(\sqrt P)`$。

有理差非零时仍由其分子限制大素数和两个小分母，六元组总数至多 $`O_\circ(P^6)`$。令 $`F_{h,z}`$ 为[第 561 轮](561-endpoint-energy.md)第一列异对内积平方和除以 $`L^4 P^2`$，只用 $`\bar k=z\bmod g`$，局部因子先提出，第一列系数不依赖行和小分子。第 563 轮的短差重数与完整矩给出

```math
 \left\langle\sum_h F_{h,z}^3\right\rangle
 \ll_\circ Q/P^3+L^{-2}\ll_\circ B^{0.21}L^{-2}.
```

记 $`F_h=\sum_z F_{h,z}`$，故 $`\langle H^{-1}\sum_h F_h^3\rangle\ll_\circ g^3 B^{0.21}/(HL^2)`$。这一步先固定模类，未将它和大素数一起优化。

## 两列合并

将命中的第二列频率按模 $`g`$ 分开，大小为 $`n_{h,\lambda}`$。固定一类，展开 $`|P_q|^2`$。相同小模数对由 (4) 只付 $`O_\circ(L^2 P n_{h,\lambda})`$。不同对记为 $`a_1,a_2`$。由 (4) 及柯西，$`\sum_z |D_{g,a_1}(z)D_{g,a_2}(z)|\le1`$。因而第一列只需取该对的内积绝对值对 $`z`$ 的最大值，其平方至多为各类平方和。第二列内积与 $`z`$ 无关。两列对异对用柯西，第二列用第 603 轮式 (2)，非空类的归一平方和至多 $`O_\circ(L^{-2}+1/n_{h,\lambda})`$。再用 $`\sum_\lambda\sqrt{n_{h,\lambda}}\le\sqrt{g n_h}`$，得

```math
 \frac{\sum_{w\ {\rm hit},k}|P_q(h,k,w)|^2}{KL^4}
 \ll_\circ \frac{n_h}{gL^2}+
 \frac{\sqrt{F_h}}g\left(\frac{n_h}{L}+\sqrt{g n_h}\right).
```

平均后中项对 $`n_h,n_h^2,F_h^3`$ 分别用幂 $`2/3,1/6,1/6`$，末项用 $`A^{1/2}`$ 和三次矩的六次根。令 $`f=(d+2\ell)/6`$。于是归一平方和的行、素数平均至多

```math
 O_\circ\left(\frac A{g L^2}+B^{0.035-f}
 \left(\frac{A^{2/3}A_2^{1/6}}{\sqrt g L}+A^{1/2}\right)\right).
```

每个首端有 $`O(T)`$ 个邻点。用两倍乘积界，除以 $`HL^2 U`$ 后还须乘 $`K L^2 T/U`$。设 $`b_*=\kappa+2\ell+r-\log_B U`$，$`v=\kappa+0.6-r`$，$`z_*=d+2\kappa-x/2+0.6-2r`$。三项的全窗指数满足

```math
 b_*+v-2\ell-\gamma < -0.37,\qquad
 b_*+2v/3+z_*/6-f-\ell-\gamma/2+0.035 < -0.19,\qquad
 b_*+t/2-f+0.035 < -0.85.
```

合计倍比段即得 (2)。小盒中核对了 43 段共 223564 个行对的关联平方及其拆分，另核对了 586 组局部延拓和 7539 次单位值，浮点误差小于 $`10^{-10}`$。这些检验不涉及渐近结论。

剩下的是接近主值的原像内部的相消。下一步用新截点重算[第 617 轮](617-one-bond.md)抽样后的度数，检验能否逐行限制两类标签的重数。

[RowIncidenceB.lean](../lean/RowIncidenceB.lean) 的 `B33.browinc_gram`、`B33.browinc_weight`、`B33.browinc_tail`、`B33.browinc_hs`、`B33.browinc_window`、`B33.browinc_length`、`B33.browinc_inj` 核验关联矩阵展开、赫尔德幂次、离差尾部、二次界、三项预算、缩短长度和单位消去。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RowIncidenceB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
