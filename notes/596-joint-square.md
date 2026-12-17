# 两列联合平方和中的输入向量

**第 596 轮，2026-12-17。** 对[上轮](595-middle-relations.md)的联合标签，给行权再添非负项，使

```math
 S=\sum_{k,\rho}Y_{k,\rho}^2,\qquad
 \boxed{\left\langle\|S\|_{\rm op}^{1/2}\right\rangle
 \ll_\circ U B^{-13.545}.} \qquad (1)
```

取[第 513 轮](513-shift-range.md)参数，仍限 $`6a+4c+\gamma<5.1`$。保留[第 585 轮](585-hyperbola-chords.md)的整边。这里对第二列也取平方和，不直接改善只按第一列取平方和的界。

## 从一行输入到全部频率

沿用[第 589 轮](589-small-fibres.md)的 $`A,G,u_h`$，其中

```math
 X_0=(HL^2)^{-1/3},\quad A=K^2(L^{2/3}+L^4X_0),
 \qquad \sum_h u_h^6=H,\qquad \langle G^6\rangle\ll_\circ 1.
```

固定 $`h,\rho`$，行内的第二列频率 $`w`$ 至多一个。以 $`E_{h,\rho}`$ 表示[第 517 轮](517-integer-row.md)中 $`P_q(h,k,w)`$ 从行向量到各 $`k`$ 的线性映射，保留单位条件及实际局部平均，缺项补零。第 $`k`$ 行记作 $`f_{h,k,\rho}`$。有

```math
 \|f_{h,k,\rho}\|_2^2\ll_\circ L^2,\qquad
 \|E_{h,\rho}\|_{\rm op}^2\ll_\circ G u_h\sqrt A . \qquad (2)
```

第一式按元素计。第二式先固定局部变量，取[第 564 轮](564-spectral-cut.md)的第一列矩阵，乘回归一化。第二列相位和其余权成为与 $`k`$ 无关的对角乘子。用[第 576 轮](576-scaled-cycles.md)在 $`m=3`$ 时对单端 Gram 阵的界，再用凸性取回平均。这一步不能把行向量的每个分量任意改成随 $`k`$ 变化的量。

## 先对输入行求和，再合计频率

按[第 593 轮](593-fibre-operator.md)把原像数分成 $`R_q(\rho)\asymp T`$ 的段，记 $`n_h`$ 为该段命中行 $`h`$ 的余类数，$`D_q=\sum_h u_h n_h`$。所有段都令 $`p_h\ge H u_h n_h/D_q`$，零分母略去。这只需给原有的权补上小原像段，每段总量至多 $`H`$。仍令 $`p_h\ge1`$。此前的平方和界由两侧收缩保持。

在保留的行对上，调权矩阵从 $`h`$ 到 $`l`$ 的块为

```math
 f_{l,k,\rho}^* f_{h,k,\rho}/\sqrt{p_l p_h}.
```

对输入 $`v=(v_h)_h`$，在固定 $`l,k,\rho`$ 的输出上，先对至多 $`O(T)`$ 个输入行用柯西。以 (2) 第一式控制输出行，再合计至多 $`O(T)`$ 个 $`l`$。由此得到

```math
 \begin{aligned}
 \sum_{\rho\ {\rm in\ band}}\sum_k\|Y_{k,\rho}v\|_2^2
 &\ll_\circ L^2 T^2\sum_{\rho\ {\rm in\ band}}\sum_h
       \|E_{h,\rho}v_h\|_2^2/p_h\\[2pt]
 &\ll_\circ L^2 T^2G\sqrt A\sum_h n_h u_h\|v_h\|_2^2/p_h\\[2pt]
 &\le L^2G\sqrt A\,T^2(D_q/H)\|v\|_2^2 .
 \end{aligned}
```

最后一行表示对上一行主量的比较。关键在于没有对输入端的小模数对逐项取模。即使把每个块乘以依赖 $`h,l,k,\rho`$ 的模长至多一的标量，左侧仍有同一上界，非厄米时按算子与其伴随组成平方和。

## 三段预算

记 $`T=B^r`$，$`j=3d/2+3\kappa-x`$。写

```math
 \beta=2x+2p-2d-5\kappa+\max(-5\ell/3,-(d+2\ell)/6).
```

这是 $`L^2\sqrt A/U^2`$ 的上界指数。设 $`\langle T^2 D_q/H\rangle\ll_\circ B^e`$。可用下列各值。

```math
 \begin{array}{c|l}
 r\le12 & \kappa+14\\[2pt]
 12\le r\le20.5 & \kappa+r+\max(d-2r,(j-r)/2-\kappa)/6\\[2pt]
 20.5\le r\le\kappa & j-d+\max(d-2r,d-(j-r)/2)/6
 \end{array}
```

首段在 $`T\le B^7`$ 直接用 $`n_h\ll_\circ K`$。其后至 $`B^{12}`$，只计 $`R_q(\rho)>B^7`$，由[第 528 轮式 (1)](528-fibre-tail.md)有 $`\sum n_h\ll_\circ HK/T`$。与逐行界插值得 $`D_q\ll_\circ HK T^{-5/6}`$。其余两段直接用[第 592 轮式 (2)](592-common-rows.md)。每个列频率至多有两行，故可取 $`r\le\kappa`$，常数及截频照旧计入小幂。

全窗均有 $`\beta+e<-27.09`$。先开根再对 $`G^{1/2},D_q^{1/2}`$ 用赫尔德，倒数之和为 $`1/12+1/2`$，合并各段即证 (1)。

由上轮的直和表示，现可另排除任意中点依赖、两侧度数均不超过 $`B^{27}`$ 的联合关系。与两张单列表取交只会降低度数。下一步检验真实相位相等需要多少度。

[JointFibreB.lean](../lean/JointFibreB.lean) 的 `B33.bjfiber_output`、`B33.bjfiber_input`、`B33.bjfiber_holder`、`B33.bjfiber_window0`、`B33.bjfiber_window1`、`B33.bjfiber_window2`、`B33.bjfiber_window3`、`B33.bjfiber_window4` 核验输出向量、输入权的标量界、平均所用幂次和分段全窗余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/JointFibreB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
