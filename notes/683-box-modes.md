# 行与第二频率分块后独立选择投影

**第 683 轮，2026-12-19。** [第 681 轮](681-positive-mode.md)要求一个小分母的全部行共用同一投影。现在将行与第二频率一同分块。各块独立选择方向，秩按块的大小加权。关键是在原和中一次估计所有块移出的位置。

## 分块规则

仍用[第 677 轮](677-residue-strips.md)的余窗 $`c_0>2\gamma`$、共同有理单位和实际局部平均。写

```math
 r_0=d+\kappa-x,\quad R_0=HK/Q,\quad t=\log_B\theta=(x-d)/2-\kappa,
 \quad D=\frac{K^2B^{-p-0.10}}{K/L+\sqrt{K\sqrt{Q/H}}}.
```

取 $`0\le e\le\min(r_0+\ell-p/2-0.05,\ r_0-p-t-0.10)`$。逐素数将非零有符号行列盒分为至多 $`O_\circ(B^e)`$ 个不交矩形 $`I_i\times W_i`$。行集 $`I_i`$ 可取行区间或行等差数列，步长模 $`q`$ 可逆。$`W_i`$ 可取第二频率的任意子集。分块先于小分母，对所有小分母相同。记 $`A_i=|I_i||W_i|`$。空块略去。

逐 $`q,u,i`$ 任选第一频率空间上的正交投影 $`\Pi_{qui}`$，满足

```math
 \sum_i A_i\,\mathrm{rank}(\Pi_{qui})\ll_\circ HKD . \qquad (1)
```

例如每块都可以取秩至多 $`D`$。在第 681 轮的 $`\mathcal R_q`$ 中，改用下文保留集，且每个 $`(h,w)`$ 用所属块的投影。保留该轮的 $`V_h,b_{h,w,a}`$，令

```math
 \mathcal R_q^{\rm box}=\frac1{HLK}\sum_{h,u}
 \left(\sum_{w:(h,w)\in\mathcal G_q}\sum_{a\bmod g}
 \|V_h^{1/2}(1-\Pi_{qu,i(h,w)})b_{h,w,a}\|^2\right)^{1/2}.
```

则[第 514 轮](514-scale-window.md)的原量满足

```math
 \boxed{\mathbb E_q A_{\rm orig}^2\ll_\circ B^{-p-0.10}
 +\mathbb E_q(\mathcal R_q^{\rm box})^2.} \qquad (2)
```

余窗统一可取 $`e=0.80`$。中心两个上限分别为 $`3.45,1.90`$，秩指数仍为 $`23.9`$。式 (2) 是充分条件，右侧实际核的余项未证。

## 每块的移出数

令 $`N_i(z)`$ 数第 $`i`$ 块内 $`h^2w=z\bmod q`$ 的表示。令 $`\psi`$ 为二次特征。把主特征和二次特征一起提出，得

```math
 M_i(z)=\frac{|I_i|}{q-1}\left(|W_i|+\psi(z)\sum_{w\in W_i}\psi(w)\right),
 \qquad \sum_{z\ne0}|N_i(z)-M_i(z)|^2\ll_\circ A_i .
```

这是[第 620 轮](620-fibre-windows.md)的固定矩形估计。若行是等差数列，除以步长后得到模素数的平移区间，非平凡特征和只差模长一的因子，故该轮式 (2) 仍给四矩 $`O_\circ(q|I_i|^2)`$。第二列用子集指示作权，由 $`K^2=o(q)`$ 及非零整数乘积的约数界，四矩至多 $`O_\circ(q|W_i|^2)`$。非例外特征平方映射至多二对一，故乘法正交与柯西给出所写方差。这里在允许盒上计数，无须实际行自身是等差数列。

取 $`m_i=2A_i/(q-1)`$。移出 $`N_i(z)>2m_i`$ 的全部表示，其余构成 $`\mathcal G_q`$。在移出处有 $`m_i N_i(z)\le2|N_i(z)-M_i(z)|^2`$，故每块移出至多 $`O_\circ(Q)`$ 个位置。即使一块小于模数也成立。并集大小除以 $`HK`$ 为 $`f_q\ll_\circ B^e/R_0`$。

在原和中保留实际 $`D_g`$，按[第 517 轮](517-integer-row.md)先合计两小模数。只对整个并集用一次[第 528 轮式 (2)](528-fibre-tail.md)。由大素数核有界及柯西，移出部分的平方平均至多

```math
 O_\circ\left(\frac{B^{2e}}{R_0^2 L^2}+\frac{B^e}{R_0}\theta\right)
 \ll_\circ B^{-p-0.10}.
```

两项正好对应两个上限。代入[第 513 轮](513-shift-range.md)的参数和余窗不等式，两个上限分别大于 $`0.801,1.884`$。

## 先在每个根号内合并所有块

对保留部分按第 681 轮逐 $`h,u`$ 开根。在同一根号内对所有 $`w,a`$ 构成的向量族作正交投影分解，再用三角不等式。因为每个位置只属于一块，投影虽随 $`w`$ 改变，仍然只有两个范数。相位算子范数的平均沿用该轮式 (2)，不分段。

固定 $`q,u,i`$ 及投影像中的单位向量 $`c`$。在本块内每个 $`\alpha^2/(h^2w)`$ 至多出现 $`O(A_i/Q)`$ 次。先放宽实际行，再对非零剩余类作完整二矩，系数仍为同一 $`\overline{c(r)}\beta_{u,r}`$ 在余类上的限制。因此

```math
 \sum_{(h,w)\in\mathcal G_q\cap(I_i\times W_i),a}
 |\langle c,b_{h,w,a}\rangle|^2
 \ll_\circ \frac{A_i}{Q}\frac QK=\frac{A_i}K .
```

放宽时用同一核公式延拓到未启用行。合计标准正交基及各块，用 (1) 得 $`O_\circ(HD)`$。再合计小分母就恢复第 681 轮式 (3)。在根号外对行和小分母用柯西，得 (2)。

下一步在预先给定的任意行排列中分段。检验用素数平均代替区间四矩时，重原像比例的二矩能否同样受控。

[BoxModesB.lean](../lean/BoxModesB.lean) 的 `B33.bboxmodes_tail`、`B33.bboxmodes_budget`、`B33.bboxmodes_density`、`B33.bboxmodes_window`、`B33.bboxmodes_center` 核验重原像合计、按块面积计算秩、移出密度、余窗及中心上限。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/BoxModesB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
