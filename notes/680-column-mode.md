# 保留整个第一频率，只投影第二频率

**第 680 轮，2026-12-19。** [第 679 轮](679-phase-frame.md)能在行空间或频率对空间移出任意秩至多 $`D_*`$ 的投影。这里改用频率对空间的两个坐标。第二坐标可以移出若干个在盒中分布均匀的方向，同时完整保留第一坐标。

## 回到未删列的矩阵

沿用上轮 $`c_0>2\gamma`$ 的参数。逐 $`q,u`$，令 $`I_u`$ 为短盒内与 $`gu`$ 互素的全部非零频率，取与 $`m=qu`$ 互素的行。置

```math
 V_h(r,r')=P\left(\alpha(1/r-1/r')/h\right),\qquad
 U_h(r,r')={\bf1}_{r\equiv r'\bmod g}\,T_h(r,r')\qquad (r,r'\in I_u).
```

禁用频率通过原权补零。这里从[第 640 轮](640-row-lift.md)完整平方出发，包括同频率、整除例外和仅模相等的倒数差。按矩阵内积方向，把原频率权的乘积和 $`m/(RL)`$ 等系数吸收到 $`U_h`$，记所得为 $`U'_h`$。此处 $`R`$ 是第 640 轮的段长。由[第 677 轮式 (3)](677-residue-strips.md)，加回同频率的代价在平方和中为 $`O_\circ(HK)`$，所以

```math
 \sum_h\|U'_h\|_{\rm HS}^2\ll_\circ HK^2\theta/g .
```

设 $`\Pi`$ 为 $`I_u`$ 上正交投影，可逐 $`q,u`$ 选择，所有行共用。要求存在标准正交基 $`c_i`$ 张成其像，且

```math
 \mathrm{rank}(\Pi)\le B^{2.76},\qquad
 \max_{i,r}|c_i(r)|\ll_\circ K^{-1/2}.
```

则在单侧平方的矩阵配对中将 $`U'_h`$ 换成 $`U'_h(1-\Pi)`$，按素数和小分母平均的绝对改动至多 $`O_\circ(B^{-p-0.10})`$。例如在完整的 $`I_u`$ 上按任意次序取离散傅里叶基的一部分，条件是 $`|I_u|\gg K B^{-o(1)}`$。投影在频率对空间的秩为 $`|I_u|\mathrm{rank}(\Pi)`$，中心可达指数 $`42.76`$，但限定了投影形式。

## 两种展开

写 $`e_m(t)=\exp(2\pi i t/m)`$，$`P(s)=\sum_j b_j e_m(js)`$。由第 640 轮，$`b_j`$ 为非负实数，$`b_0=0`$，$`\sum b_j=P(0)=2`$。设

```math
 S(t)=\sum_{r\in I_u}e_m(t/r),\qquad
 C(t)=\sum_{r\in I_u}c(r)e_m(-t/r)
```

其中 $`c`$ 是任一上述单位向量。若直接把 $`V_h`$ 拉成一行，则与另一行的内积是

```math
 \sum_{j,j'} b_j b_{j'} |S(\alpha(j/h-j'/l))|^2.
```

两个分母不同，单个分数的碰撞数不能直接控制差的重数。改为展开同一行上的 $`\|V_h c\|^2`$。两项此时共用分母，故只需对一个分数取平均。令

```math
 A_h=\sum_j b_j |C(\alpha j/h)|^2,\qquad
 B_h=K^{-1}\sum_{j\ne j'} b_jb_{j'} |S(\alpha(j-j')/h)|^2.
```

对角用 $`\max b_j\ll1/L`$。非对角中两个 $`C`$ 的乘积和一个 $`S`$ 用加权柯西，去掉两份 $`C`$ 平方上的异对限制，得

```math
 \|V_h c\|^2\ll_\circ (K/L)A_h+\sqrt K A_h\sqrt{B_h}. \qquad (1)
```

## 行均方根

以 $`D_q`$ 表示[第 676 轮](676-arc-strips.md)的无权倒数能量归一值，$`\mathbb E_q D_q\ll_\circ1`$。完整正交后取模，由坐标上界和模 $`m`$ 的等式必给模 $`q`$ 的等式，

```math
 \sum_{t\bmod m}(|C(t)|^4+K^{-2}|S(t)|^4)\ll_\circ mD_q .
```

上轮的碰撞证明给出如下对偶式。若 $`a_0=0`$ 且中心代表满足 $`|a_j|\ll\min(1/L,L/j^2)`$，任取函数 $`f`$ 有

```math
 \sum_h\left|\sum_j a_j f(\alpha j/h)\right|^2
 \ll_\circ L^{-1}\sum_{t\bmod m}|f(t)|^2. \qquad (2)
```

事实上在上轮式 (1) 的证明中把 $`b_j`$ 换成 $`a_j`$ 不改变估计。完整正交后除以 $`m`$，即得从行向量到合并频率表的算子范数平方界 $`O_\circ(1/L)`$。取伴随并置换模单位即得 (2)。这里仍允许 $`j`$ 与 $`m`$ 不互素。

对 $`A_h`$ 直接取 $`a_j=b_j`$。对 $`B_h`$ 在非零位置取 $`a_j=\sum_v b_v b_{v-j}`$，零位置置零。因 $`v,v-j`$ 的循环绝对值至少一个达到 $`|j|/2`$，且总系数有界，这些系数也满足 (2) 的条件。因此写 $`Y=\sqrt{Q/H}`$ 有

```math
 H^{-1}\sum_h(A_h^2+B_h^2)\ll_\circ Y^2 D_q.
```

在 (1) 中先按行用柯西，再按素数平均，得到

```math
 \mathbb E_q H^{-1}\sum_h\|V_h c\|^2
 \ll_\circ (K/L)Y+\sqrt K Y^{3/2}. \qquad (3)
```

可在左侧按素数另对 $`u`$ 取上确界，因为行平均的界只用到公共的 $`D_q^{1/2},D_q^{3/4}`$，向量也可逐模改变。

## 投影的代价

对基向量合计 (3)，将投影移到 $`V_h`$ 上，按[第 679 轮](679-phase-frame.md)的配对用柯西。令 $`t=(x-d)/2`$。全窗有

```math
 2.76+\max(\kappa-\ell+t,\kappa/2+3t/2)
 < \gamma-c_0+2\kappa-2\ell .
```

所以 $`\mathbb E_q\sup_u H^{-1}\sum_h\|V_h\Pi\|_{\rm HS}^2\ll_\circ g\rho K^2/L^2`$，按 $`HK^2`$ 归一化的改动至多 $`O_\circ(\sqrt{\theta\rho}/L)`$。中心 (3) 的两项指数为 $`46,45.5`$，投影合计的上限为 $`48.8`$。这没有给任意同秩投影的界，也没有估计剩余配对。

下一步将原频率权放回单独两边，先对同一向量估计 $`U'_h c`$。它含两个核，内层只有一个乘积坐标。检验能否在这个坐标上利用完整四矩和实际行的碰撞数。

[ColumnModeB.lean](../lean/ColumnModeB.lean) 的 `B33.bcolumnmode_pair`、`B33.bcolumnmode_cross`、`B33.bcolumnmode_product`、`B33.bcolumnmode_scale`、`B33.bcolumnmode_window` 核验成对展开、同索引平方和比较、两指标柯西、频段缩放及全窗指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ColumnModeB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
