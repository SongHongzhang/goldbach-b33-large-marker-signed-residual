# 同时扣去所有短分母的拉马努金投影

**第 442 轮，2026-12-17。** [上轮](441-prime-pair-phase.md)处理了支集以外的单素数。对混合分母 $d=ap$，若 $p$ 为超过三条边的素数且 $p\nmid a$，在乘积支集上有 $R_d=-R_a$。所需系数可能随 $j$ 变化。本轮用小模数平均处理这种变化，可以连同其余分母一并估计。

## 结论

沿用上轮的 $q,b,j,J,T,w$，令 $D_0=9B^{50.5}$。取与 $j$ 无关的任意系数 $|c_t|\le B^{o(1)}$，支于 $1\le t\le 10T$。写

```math
 K_e(t)=K_j^*(bt/q^3),\qquad C_e(t)=c_t K_e(t),\qquad
 V_d(t)=w(t/T)K_e(t)R_d(t).
```

定义 $\Pi_j$ 为向 $1\le d\le D_0$， $(d,j)=1$ 的所有 $V_d$ 的正交投影。也可以先取一个与 $j$ 无关的分母子集再施加互素条件。则

```math
 \boxed{\sum_j\left|\sum_t (\Pi_j C_e)(t)K_q(bt/j^3)\right|
 \ll qJ^2 B^{-1}.} \qquad (1)
```

这包括[第 439 轮](439-outer-prime.md)的未切三因子权和无窗口约数部分。这里只减去每个分母上的一个方向。

## 公共系数和误差

令 $I=\int w^2$， $m_j=j^{-1}\sum_{a\bmod j}|K_e(a)|^2\asymp 1$。由[第 438 轮式 (1)](438-window-projection.md)，

```math
 \Pi_j C_e=\sum_{(d,j)=1}\frac{a_{jd}}{\varphi(d)}V_d,\qquad
 a_{jd}=\frac1{T I m_j}\sum_t c_t w(t/T)R_d(t)|K_e(t)|^2 .
```

定义公共系数 $a_d$，将 $|K_e(t)|^2/m_j$ 换成一。下面证明

```math
 |a_d|\ll B^{o(1)},\qquad
 \sum_{j\nmid d}|a_{jd}-a_d|\ll B^{o(1)}\sqrt J. \qquad (2)
```

用单位指标的莫比乌斯反演得 $R_d(t)=\sum_{u\mid(d,t)}u\mu(d/u)$。公共系数界随即成立。固定 $u\mid d$，令 $X=T/u$， $z_x=c_{ux}w(ux/T)$。在 $t=ux$ 上，误差权 $G_j(x)=|K_e(ux)|^2/m_j-1$ 的周期平均为零，均方为 $O(1)$，因为 $j\nmid u$ 且有[第 299 轮的四次矩](299-merged-weights.md)。用归一化加法系数展开再用柯西，得到

```math
 \sum_{j\nmid d}\left|\sum_x z_x G_j(x)\right|^2
 \ll\sum_j\sum_{a=1}^{j-1}\left|\sum_x z_x e_j(ax)\right|^2
 \ll (X+J^2)X B^{o(1)}.
```

最后用[第 428 轮](428-joint-sieve.md)的不交区间采样，所有分数互异且间隔至少 $1/(4J^2)$。由于 $X\gg B^{61.5}$，开方后再付 $\sqrt J$，乘回 $u/(TI)$，按 $u\mid d$ 合计即得 (2)。

## 哪些长度可以用公共权

记

```math
 P_j(u)=\sum_{x\in\mathbb Z}w(ux/T)K_e(ux)K_q(bux/j^3).
```

若 $j\mid u$ 则为零。其余按上轮的单边变换，所有非零频率限制在 $|k|\le uqj/(1000T)$，零频在大素数处消失。由二阶和的界， $|P_j(u)|\ll\sqrt{qj}$，即使截点小于一也成立。

任取 $|\alpha_u|\le B^{o(1)}$ 的公共权，有

```math
 \sum_j\left|\sum_{u\le D_0}\alpha_u P_j(u)\right|
 \ll qJ^2 B^{-1}. \qquad (3)
```

对 $u\le B^{46.5}$ 直接相加，相对指数至多 $46.5-48=-1.5$。其余按倍比段重做上轮证明，写下端 $B^s$，允许末段补零。参数指数变为

```math
 D:B^s,\qquad K:B^{s-16},\qquad H:B^{107-s},
 \qquad 46.5\le s\le 50.5+o(1).
```

$K^3$ 和 $HJ^2$ 仍小于 $qJ^2$ 固定幂次。上轮式 (4) 后的三项对 $A^2$ 的指数为

```math
 \frac{s-22}2-(s-16)=5-s/2,\qquad
 \frac{96+3.75-(107-s)-11}2-(s-16)-11,\qquad -22 ,
```

第二项仍可用最大的能量损失 $B^{3.75+o(1)}$。第一项最大。故不同小素数的主项相对于 $qJ^2$ 指数至多

```math
 s-48+\frac{53.5-s+(5-s/2)/2}{2}
 =-20+3s/8\le-1.0625+o(1).
```

同素数对只花 $s-48-11/2\le-3+o(1)$，完整相关中的常数误差、删原点和补非单位的代价更小。所有损失均可吸收，得到 (3)。

## 合计

将 (1) 内层配对精确写成

```math
 \sum_{(d,j)=1}\frac{a_{jd}}{\varphi(d)}
       \sum_{u\mid d}u\mu(d/u)P_j(u).
```

由 (2) 和 $|P_j(u)|$ 的界，把 $a_{jd}$ 换成 $a_d$ 的总代价为 $B^{o(1)}D_0\sqrt J\sqrt{qJ}$，相对指数为 $-3$。现在可把 $j\mid d$ 也加进来，因为每个 $d$ 至多有常数个这样的 $j$，同样计算相对指数至多 $-8.5$。交换求和后只剩公共权

```math
 \alpha_u=\sum_{d:\,u\mid d}\frac{u\mu(d/u)}{\varphi(d)}a_d
 \ll B^{o(1)} ,
```

其中 $d\le D_0$ 仍限于所选集合。最后一个界来自 $d/\varphi(d)\ll B^{o(1)}$ 和调和和。用 (3) 得到 (1)。

去掉小模数核再投影也有一个推论。令 $P$ 是向全部 $w(t/T)R_d(t)$ 的正交投影，此处包括 $j\mid d$，因为 $P$ 与 $j$ 无关。其系数恰为 $a_d/\varphi(d)$，正交性用第 438 轮同一间距证明。因此 $(Pc)(t)K_e(t)$ 也满足 (1)。下一步检验同一分母上不恒定的分子权，先对未筛选的三条光滑边计算。

[RamanujanFamily.lean](../lean/RamanujanFamily.lean) 的 `B33.brmfz_center`、`B33.brmfz_large`、`B33.brmfz_coeff`、`B33.brmfz_range`、`B33.brmfz_budget` 核验中心化分母、均方换算、系数合并、短段参数范围和误差余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RamanujanFamily.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
