# 单侧平方保留同余类，缩小待估参数窗

**第 677 轮，2026-12-19。** 从[第 635 轮](635-column-traces.md)的单侧平方重新开始。两频率必须模公共因子相等。这一限制既减少相位命中数，也减少交换两盒后的列对数。第二种用法给出了一个完整子区间的估计。

## 满盒结论

用[第 513 轮](513-shift-range.md)的参数，取 $`6a+4c+\gamma < 5.1`$。设 $`b=A/C`$ 满足[第 638 轮](638-packed-rows.md)的共同有理表示及高度条件。记 $`\alpha=b/g`$，并令

```math
 \theta=\sqrt{Q/H}/K,\quad J_*=K^4/(QH),\quad
 c_0=2(p-\ell+0.10)+(x-d)/2-\kappa,\quad \rho=B^{-\max(c_0,0)}.
```

则[第 514 轮](514-scale-window.md)含实际 $`D_g`$ 的原量满足

```math
 \boxed{\mathbb E_q A_{\rm orig}^2\ll_\circ
 \frac1K+\frac1H+\frac1L\left(\sqrt{\frac Q{gK^3}}+\frac{\sqrt\theta}{g}\right).} \qquad (1)
```

其中 $`\mathbb E_q=Q^{-1}\sum_{q\asymp Q}`$ 只取素数，允许任意小幂损失。因此当 $`c_0\le2\gamma`$ 时，右侧为 $`O_\circ(B^{-p-0.10})`$。全窗 $`c_0 < 9.236-1.5\gamma`$，特别是 $`\gamma\ge2.64`$ 都已足够。这个结论只涉及该局部平方。

## 在两处使用同余

令 $`r=k,\ r'=k'`$。按[第 636 轮式 (1)](636-numerator-pairs.md)补齐小分子。这里对 $`u\asymp L`$ 保留平方自由、$`(u,g)=1`$、$`(ACg,qu)=1`$、$`(h,u)=(rr',gu)=1`$ 和 $`r\equiv r'\bmod g`$。行与两个频率非零，模 $`q`$ 均为单位。原分子涉及的限制只在补列以前使用。模 $`g`$ 的列标签和实际局部矩阵按[第 633 轮](633-frame-gram.md)处理，无须把每个局部求和变量独立放宽。

写 $`F_{rw}=\mathcal K_q(\alpha^2/(h^2rw))`$，用原公共列盒 $`I_w`$，令

```math
 T_h(r,r')=K C_h(r',r)=K^{-1}\sum_{w\in I_w} F_{rw}F_{r'w}.
```

先移出同频率和异频率中 $`h\mid A(r'-r)`$ 的行，代价分别为 $`O_\circ(1/K),O_\circ(1/H)`$。在其余部分对分子合计后的式子取绝对值。频率权有任意小幂上界，而 $`T_h`$ 与 $`u`$ 无关。由第 638 轮式 (1)，每个三元组的所有允许小分母上的三角权之和至多任意小幂。[第 640 轮](640-row-lift.md)的有限列权版本也成立，因其唯一代表使贡献的小分母个数已有同一上界。故任一三元组集合 $`S`$ 在任一版本中的代价至多任意小幂乘

```math
 \frac1L\mathbb E_q\frac1{HK^2}\sum_{(h,r,r')\in S}|T_h(r,r')|. \qquad (2)
```

只在这个非负界中放宽互素条件。取全部异频率同余对。盒内有 $`O_\circ(K^2/g)`$ 对，这是第一次使用同余。第二次在[第 667 轮](667-scale-filter.md)的加权列对估计中使用。具体地，把 $`w`$ 作为行侧短频率，只取上述无序异对为列，记其数为 $`P`$。行侧矩阵的迹和平方和开根仍至多 $`O_\circ(HK),O_\circ(\sqrt H K)`$。列侧格拉姆矩阵对角的算子范数至多 $`O(Q)`$，非对角平方和开根至多 $`O(\sqrt Q P)`$。由[第 641 轮](641-column-trace.md)的极分解，逐素数

```math
 \frac1{HK^2}\sum_{h,r\ne r',\,r\equiv r'\bmod g} T_h(r,r')^2
 \ll_\circ\frac{QHK+\sqrt{QH}KP}{HK^4}
 \ll_\circ Q/K^3+\theta/g. \qquad (3)
```

实核使展开恰好为相应列的平方和，每列计两次。此处不含相同频率的列。对 (2) 用柯西，结合占比 $`O_\circ(1/g)`$ 和 (3)，即得 (1)。中心固定其余参数、令 $`a=c=0`$，有 $`c_0=9.2-1.5\gamma`$，分界点为 $`\gamma=9.2/3.5`$。

## 余窗可逐行选区间

现取 $`c_0>2\gamma`$。令

```math
 \eta=\max(\rho^{2/3},g\rho),\qquad \Delta=\min(1,g\eta),\qquad
 M=\lfloor J_*\eta\rfloor .
```

每个 $`q,h`$ 可任意指定模 $`q`$ 至多 $`M`$ 段循环区间，总长度至多 $`q\Delta`$。在两种补列版本中，移出

```math
 s_h=\frac{\alpha}h\left(\frac1r-\frac1{r'}\right)\bmod q
 \quad\text{落在这些区间内}
```

的代价均为 $`O_\circ(B^{-p-0.10})`$，允许再任意缩小移出的集合。中心 $`g=1`$ 时，总长度和段数指数分别是 $`78.866\ldots,17.866\ldots`$。

为证此事，在同一整盒 $`I`$ 上按同余及区间选点，记三元组数除以 $`HK^2`$ 为 $`\delta_q`$。由[上轮](676-arc-strips.md)的方法，

```math
 \delta_q\ll_\circ \Delta/g+\sqrt M\,\theta\sqrt{D_q},
 \qquad \mathbb E_q\delta_q\ll_\circ\eta .
```

零频直接数同余对。非零频用 $`g^{-1}\sum_{j\bmod g}e_g(j(r-r'))`$ 表示同余，倒数和多出模长一的系数。完整四矩正交后逐项取模，仍至多 $`qK^2D_q`$，一致于 $`j`$。两个映射 $`\pm\alpha/h`$ 各自单射。逐行区间的频段估计照旧，最后才用素数平均。这里 $`\theta\sqrt{J_*\eta}=K\sqrt\eta/H\le\eta B^{-1.74}`$，且 $`1\le J_*\eta`$。

若 $`\eta=g\rho`$，用 (3) 和命中占比对 (2) 作柯西。除去已达标的 $`Q/K^3`$ 项，代价至多 $`O_\circ(\sqrt{\theta\eta/g}/L)`$，即得所需。

若 $`\eta=\rho^{2/3}`$，先按[第 637 轮](637-pair-collision.md)在整盒移出仅模相等的标记，代价 $`O_\circ(H/Q)`$。每行将 $`r'`$ 先按模 $`g`$ 余类分组，再在组内按 $`-\alpha/(hr')`$ 的代表排列。固定 $`r`$ 后只有一个组，至多 $`2M`$ 段。取 $`I_w`$ 为[第 673 轮](673-weighted-anchor.md)公共分划的一块，未标记处 $`T_h^2\le W_h^*`$。这一步没有扩大带符号内积的求和区间。对完整的命中集合用[第 675 轮式 (1)](675-row-strips.md)，再用柯西，得

```math
 \mathbb E_q\frac1{HK^2}\sum_{S}^{*} T_h^2
 \ll_\circ \theta\sqrt{\mathbb E_q\delta_q+M/J_*}
 \ll_\circ\theta\sqrt\eta,\qquad
 (2)_{\rm unmarked}\ll_\circ
 \frac{\sqrt\theta}{L}\eta^{3/4}=\frac{\sqrt{\theta\rho}}L .
```

星号排除标记。最后一次开根保留命中数，故密度的幂为四分之三。两种估计都达到目标。余窗剩下的带符号和未证。下一步固定实际小分母，在完整模 $`qu`$ 上按倒数差统计每个相位区间内的行数，检验能否分离平方后的两行。

[ResidueStripsB.lean](../lean/ResidueStripsB.lean) 的 `B33.bresstrips_piece`、`B33.bresstrips_hit`、`B33.bresstrips_scale`、`B33.bresstrips_window`、`B33.bresstrips_branches` 核验分划单块的平方比较、保留命中数的柯西估计、列对归一化、全窗余量和两支指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ResidueStripsB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
