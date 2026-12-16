# 去掉素数限制后的六边环

**第 348 轮，2026-12-16。** [上轮](347-shared-lines.md)说明逐差商选择端点权会允许所有项同号。这次保留不同差商，先把双素数核扩充到完整的整数矩形。用六次迹时，若对每一项取绝对值，重复顶点的代价会过大。以下纸面归约保留了它们的符号。

## 整数矩形

用[第 337 轮](337-prime-gap-trace.md)式 (3) 的原核。保留 $DB^{-5.2} < |d|\le DB^{0.01}$，小频率总代价相对 $QH$ 为 $O(B^{-5.2})$，这里按[第 338 轮](338-prime-triangle.md)式 (1) 归一化。写

```math
m=w|d|=v^2s,\qquad s\ \text{平方自由},\qquad
t=vs,\qquad a=\sigma\,\mathrm{sgn}(d)n,\qquad X=Q/(jt)=H/t .
```

这里 $s$ 和 $t$ 是新的整数。选 $\alpha,\beta\bmod jt$，均为单位，满足 $\alpha\equiv\beta\bmod j$ 且 $\alpha\ne\beta\bmod jt$。删去同一类的代价相对 $QH$ 至多为 $O(B^{0.01}\max_d t^{-1})$，因每个左端至多对应 $O(X)$ 个右端，且

```math
t\ge\sqrt m > B^{26.39},\qquad X\ge H/m > B^{15.98}.
```

行列分别取 $(Q,2Q]$ 中这两个类的**全部整数** $u,p$。记 $k=(p-u)/j$，定义实矩阵

```math
A_{up}=\mathcal K_{up}(-ak^3/m),\qquad
\mathcal K_c(z)=c^{-1/2}\sum_{x\bmod c}^{*}e_c(x+z/x).
```

因 $m$ 的每个素因子都整除 $t$，分母可逆。换 $x$ 为 $-x$ 得实值。[一般模数的 Weil 界 (3.1)](https://arxiv.org/pdf/1609.06097#page=6) 给出 $|A_{up}|\le\tau(up)=B^{o(1)}$，因为首系数为一。这里允许 $(u,p)>1$，也允许两端与 $n$ 不互素。仅在允许素数对上使用第 337 轮的分解等式。对其余位置，以上定义只用来扩大矩阵。

原来的 $D a_{up}(d)$ 是 $u/Q,p/Q$ 的光滑函数，任意固定阶导数一致有界。这由 $\widehat W$ 的快速衰减吸收 $d/D$ 的幂得到。乘上一个在方框上恒为一的固定光滑截断，在较大方框上展开双傅里叶级数，系数绝对和一致有界。每项可以把两份相位与允许素数的指示分别放进两个端点权。因此原和在该矩形上的绝对值乘 $D$ 后至多为

```math
O(X\|A\|_{\rm op}) .
```

## 六次迹中含重复顶点的项

记 $T_6=\mathrm{tr}((AA^{\ast})^3)$。写 $S_6$ 为下式的限和，其中三个行标互异，三个列标也互异

```math
S_6=\sum_{i,j',l}^{\ne}\sum_{x,y,z}^{\ne}
 A_{ix} A_{j'x} A_{j'y} A_{ly} A_{lz} A_{iz}.
```

两类不交，所以六个整数互异。去掉两个互异限制就是 $T_6$。有

```math
\boxed{T_6\le 2S_6+B^{o(1)}X^4.} \qquad (1)
```

对两侧各三种相等事件作容斥。以下各界均可乘 $B^{o(1)}$。

- 仅指定 $i=j'$ 时，完整贡献为 $`\sum_i (AA^{\ast})_{ii}\sum_l |(AA^{\ast})_{il}|^2`$，至多 $O(X)\mathrm{tr}((AA^{\ast})^2)$。对奇异值列用柯西，四次迹至多为 $\lVert A\rVert_F\sqrt{T_6}$，故合计为 $O(X^2\sqrt{T_6})$。其他单个事件由轮换或转置得到。
- 指定 $i=j'$ 以及 $y=z$ 时，至多有 $O(X^4)$ 项。指定 $i=j'$ 以及 $x=y$ 时，也可直接用这个界，或写成 $`\sum_{i,x} A_{ix}^3(AA^{\ast}A)_{ix}`$，由柯西至多 $O(X\sqrt{T_6})$。
- 任意两个不同事件已经只剩至多四个自由标号，故包括同侧三个标号全等在内，所有多重交集都可用 $O(X^4)$。

所以 $T_6\le S_6+C X^2\sqrt{T_6}+C^2X^4$，其中 $C=B^{o(1)}$。吸收中间项得 (1)。 $S_6$ 本身可以有负项，使用 (1) 不需要先对它取绝对值。

## 只须一个带符号平均

用 $\omega=(d,\alpha,\beta)$ 标记矩形。定义权 $\mu_\omega=X^2/(QHD B^{0.01})$。每个 $d$ 至多有 $jt(t-1)$ 个矩形，由 $jtX=Q$，有 $\sum_\omega\mu_\omega\ll1$。只须证明

```math
\boxed{\sum_\omega \mu_\omega\,\frac{S_6(\omega)}{X^6}
\ll B^{-30.6}.} \qquad (2)
```

确实，原和除以 $QH$ 后，余下的绝对值至多为常数倍的

```math
B^{0.01}\sum_\omega\mu_\omega\frac{\|A\|_{\rm op}}X
\ll B^{0.01}
\left(\sum_\omega\mu_\omega\frac{T_6}{X^6}\right)^{1/6}.
```

用 (1)，重复项在括号内花费至多 $B^{-31.96+o(1)}$。若 (2) 成立，则开方后得到 $O(B^{-5.09})$，足够推出所需的 $B^{-5.05}$。六条边都用同一 $d$。这里先将频率分开估计，无须处理不同频率之间的交叉项。

式 (2) 仍待证。下一步利用 $t^2=ms$ 把模逆参数化为整数参数，检验同一矩形内六个局部因子是否可以一起消去。

[SimpleHexagons.lean](../lean/SimpleHexagons.lean) 的 `B33.sh_trace`、`B33.sh_repeat`、`B33.sh_absorb`、`B33.sh_tally`、`B33.sh_budget` 核验奇异值幂和的不等式、重复项估计的标量步骤、吸收、矩形总量与指数余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SimpleHexagons.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。矩阵容斥和解析归约未形式化，完整命题未证。
