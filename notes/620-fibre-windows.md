# 原像中的双区间与带权方差

**第 620 轮，2026-12-19。** 沿用[第 618 轮](618-incidence-tail.md)的完整有符号频率盒。先固定一个大素数 $`q`$。对每个非零余类 $`\rho`$，可分别选行区间 $`I`$ 与列区间 $`J`$，两者均取原盒的子区间并去零。给定实数 $`\theta`$、乘法特征 $`\xi\bmod q`$ 和第二列的复权 $`c_w`$。三者可依赖素数，在选余类前固定。置

```math
 \begin{aligned}
 R(I,J;\rho)&=\sum_{\substack{h\in I,\ w\in J\\ h^2w\equiv\rho\bmod q}}
 e(\theta h)\xi(h)c_w,\\[2pt]
 M(I,J;\rho)&=\frac1{q-1}\sum_{\chi:\,\xi\chi^2=1}
 \overline{\chi(\rho)}\sum_{h\in I}e(\theta h)\sum_{w\in J} c_w\chi(w).
 \end{aligned}
```

其中 $`e(t)=\exp(2\pi i t)`$。主项至多有两个特征，可能为空。得到

```math
 \boxed{\sum_{\rho\ne0}\max_{I,J}|R(I,J;\rho)-M(I,J;\rho)|^2
 \ll_\circ H\sum_w |c_w|^2 .} \qquad (1)
```

这推广了[第 528 轮](528-fibre-tail.md)对整个盒子的无权方差。取 $`\xi=1,\theta=0,c_w=1`$，两个特征是主特征和二次特征。取一般参数时不要沿用无权主项。

## 任意平移区间的乘积同余

设模素数下连续一段有 $`D\le q`$ 个位置，去零后用同一整数区间中的代表。四元组 $`x_1x_2\equiv x_3x_4`$ 的个数至多

```math
 O_\circ(D^2+D^4/q).
```

写成 $`(x_1-x_3)x_2+(x_2-x_4)x_3\equiv0`$。两差皆零只付 $`D^2`$。否则将差向量写作 $`m(a,b)`$，其中 $`m`$ 是正最大公因子且 $`m < q`$，$`(a,b)`$ 本原。以 $`V`$ 为最大坐标绝对值的倍比段下端。候选方向至多 $`O(V^2)`$，每个至多 $`O(D/V)`$ 个倍数。对 $`(x_2,x_3)`$，线性式 $`a x_2+b x_3`$ 取值区间长为 $`O(VD)`$，故至多 $`O(1+VD/q)`$ 条直线。每条的本原步长在最大范数下至少 $`V`$，至多 $`O(1+D/V)`$ 个点。余下两个变量唯一，合计即得。由特征正交，此区间上模长至多一的任意系数的乘法特征和四次方合计至多 $`O_\circ(qD^2+D^4)`$。

## 线性调制后仍只须扣去主特征

给定长度 $`D`$ 的行区间，有

```math
 \sum_{\nu\ne1}\left|\sum_{h\in I}\nu(h)e(\theta h)\right|^4
 \ll_\circ qD^2 . \qquad (2)
```

当 $`D\le\sqrt q`$，直接用上一节。较长时将特征在零处延拓为零。由非平凡特征的完整高斯和变换，左边内和等于模长为 $`q^{-1/2}`$ 的因子乘

```math
 \sum_{a\ne0}\overline{\nu(a)}\sum_{h\in I_{\rm full}}e((\theta-a/q)h).
```

这里可用含零的原整数区间。圆周上以 $`q\theta`$ 为中心先取半径 $`q/D`$，再按距离取倍比段，长度尺度 $`N\ge q/D`$，每段至多常数个平移区间。几何级数至多 $`O(q/N)`$。因此每段对四次矩的代价至多

```math
 O_\circ\left(q^{-2}(q/N)^4(qN^2+N^4)\right)
 =O_\circ(q^3/N^2+q^2)=O_\circ(qD^2).
```

按四范数合并即得 (2)。不要求 $`\theta`$ 是模素数的有理网格点。

## 第二列保留平方权

因为 $`K^2=o(q)`$，原列盒中两乘积同余必在整数上相等。逐个非零乘积按约数个数用柯西，得

```math
 \sum_\chi\left|\sum_{w\in J}c_w\chi(w)\right|^4
 =(q-1)\sum_b\left|\sum_{w w'=b;\ w,w'\in J}c_wc_{w'}\right|^2
 \ll_\circ q\left(\sum_{w\in J}|c_w|^2\right)^2 .
```

固定矩形时，乘法正交展开 $`R`$，去掉 $`M`$ 后行上的特征为非平凡的 $`\xi\chi^2`$，每值至多出现两次。对 $`\rho`$ 用帕塞瓦尔，再以柯西合并两列四次矩，固定矩形的离差平方和至多 $`O_\circ(D\sum_{w\in J}|c_w|^2)`$。

对行、列各用一棵二分区间树。任意矩形可拆成至多对数平方个网格矩形，主项和原和都分别可加。逐余类用柯西，再放宽到全部网格矩形的平方和。固定两个层次时，行长度之和至多 $`O_\circ(H)`$，列平方权各计一次。合计层次即得 (1)。

## 可以逐余类选什么

取一批预定数据 $`(\theta_j,\xi_j,c_{j,w})`$，若

```math
 \sum_{j,w}|c_{j,w}|^2\ll_\circ K B^\alpha,\qquad \alpha+2\delta\le0.6 ,
```

则可在原二次型中按第 618 轮式 (2) 移出使下式失败的所有非空余类

```math
 \left(\sum_j\max_{I,J}|R_j(I,J;\rho)-M_j(I,J;\rho)|^2\right)^{1/2}
 \le B^{-\delta}R_q(\rho).
```

确实，失败处的无权原像数平方和由 (1) 至多为 $`O_\circ(HK B^{\alpha+2\delta})`$。各分量可单独选区间，随后再按任意单位向量作线性组合。可同时保留第 618 轮的原像大小限制。用区间分块的指示作为向量各分量时，每个列坐标只付一次平方权。

这不允许对每个余类重新指定任意权。例如原相位在大素数处含 $`1/(hw)\equiv h/\rho`$，线性调制的斜率随余类而变。下一步检验由同一张权表产生的多组区间和低维投影能在何种尺度上抵消，明确变化斜率要付的代价。

在四个小素数上核对 655876 次乘积同余的差向量化简。对 4800 组区间与调制，67200 个余类值的帕塞瓦尔比较中，最大绝对误差小于 $`4\cdot 10^{-14}`$。试算只检验有限恒等式。

[FibreWindowB.lean](../lean/FibreWindowB.lean) 的 `B33.bfibwin_direction`、`B33.bfibwin_lattice`、`B33.bfibwin_dual`、`B33.bfibwin_resonance`、`B33.bfibwin_mass` 核验乘积差重排、本原直线与对偶段预算、共振特征之商和坏集质量比较。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/FibreWindowB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
