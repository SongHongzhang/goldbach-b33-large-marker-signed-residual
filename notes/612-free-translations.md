# 让第一列自由平移，求出最小值与原平方的差

**第 612 轮，2026-12-17。** 用[第 609 轮](609-residue-slots.md)中 $`P=1`$ 的基础位置，保留原矩阵与实际共同单位。只要求 $`\lambda,\mu>0,\ \lambda+\mu\le8`$，不再要求 $`\lambda/2+\mu\le6.5`$。第一列可以独立指定组号和平移，甚至连续平移。下面给出逐向量的双向比较。

## 任意两张表

固定输出行 $`l`$，设 $`b_l(k)\in\mathbb Z/c`$，$`h_l(k)\in\mathbb R/\mathbb Z`$。同一行对所有小分母共用。由第二列的基础位置 $`(a,j)=p_z(w)`$，得到

```math
 g=a+b_l(k),\qquad \sigma=j/D+h_l(k).
```

用[第 611 轮](611-two-column-slots.md)式 (1)，取 $`d=\sigma-\sigma'`$。固定一套基础位置。记未删平方为 $`T`$，扣去两列重复、首尾同行与逐点指定的至多 $`B^7`$ 个完整差后为 $`P_{b,h}`$。记 $`\alpha=2\tau_1(A)`$。逐素数可取与两表无关的 $`E_q\ge0`$，使

```math
 \boxed{\left|\inf_{b,h}\Re(v^*P_{b,h}v)-\alpha\|Yv\|^2\right|\le E_q
 \quad(\|v\|=1),\qquad
 \langle\sqrt{E_q}\rangle\ll_\circ UB^{-0.1}.}
 \qquad (1)
```

同样适用于满足统一同格上界的一族基础位置再取下确界。上界方向只须固定其中一套。

## 为什么降低峰高

每个奇频 $`r`$ 单独使用[第 605 轮](605-split-arcs.md)的输出界。固定一个列对和局部变量后，先按 $`b_l(k)`$ 正交划分输入，再在第 $`k`$ 个坐标乘 $`e((r-1)h_l(k))`$。单位乘子与输出的两个小分母无关。不同组在每个输出处仍然互异。故该调制的算子范数不增加。依赖 $`r`$ 的乘子使[第 600 轮](600-odd-gram.md)合并向量的证明不能直接使用。

逐调制平方权总量为 $`cA\le B^8`$，长尾照旧以联合标签平方和控制。第一列同频时两张表都消掉，仍只看基础位置是否相同。因此[第 609 轮](609-residue-slots.md)的同格计数给出同频费用 $`O_\circ(L+AC)`$。其余删项按第 605 轮的第二列重复、首尾同行和指定差预算，得到

```math
 \|T-P_{b,h}\|_{\rm op}\le E_q^{(1)},\qquad
 \langle\sqrt{E_q^{(1)}}\rangle\ll_\circ UB^{-0.1}.
```

此处和下文取第一列同频的整项时，包含第二列也重复的部分。该交集按[第 596 轮](596-joint-square.md)的联合平方和乘峰值直接控制。

## 平均只留下原频率和同频修正

在未删平方中，奇频 $`1`$ 对全部组的常数方向给出 $`\alpha Y^2`$。其余是模平方，故 $`T\succeq\alpha Y^2`$。现在令各 $`(l,k)`$ 的两个偏移独立均匀，分别在有限群和圆上取值。

若 $`k\ne k'`$，两条边同组的概率正好是 $`1/c`$。平移的差均匀，故

```math
 \int_0^1 e(-d)H_A(x+d)\,{\rm d}d=\alpha e(x).
```

核的期望恰为 $`\alpha e(x+t-t')`$。若 $`k=k'`$，核与偏移无关。写 $`T_=`$ 为只取同频项的矩阵，$`S=\sum_kY_k^2`$。得到精确等式

```math
 0\preceq\mathbb E T-\alpha Y^2=T_=-\alpha S\preceq T_= .
```

上面的同频估计给 $`\langle\|T_=\|_{\rm op}^{1/2}\rangle\ll_\circ UB^{-0.1}`$。对固定向量，未删平方的下确界介于原平方乘 $`\alpha`$ 与期望之间。加回删项范数上界，取 $`E_q=E_q^{(1)}+\|T_=\|_{\rm op}`$ 即得 (1)。

**界限。** 对给定向量优化只能把额外的平方压小。对独立平移求平均不会减弱原平方的系数。式 (1) 没有给出一张同时适合全部单位向量的表，也没有证明原平方达标。

下一步对所有额外调制竖直拼接，按 $`(l,k)`$ 分成独立随机矩阵。要查两侧的平方和，特别是输出行上的那一侧。

[SlotPhaseB.lean](../lean/SlotPhaseB.lean) 的 `B33.bslotphase_shift`、`B33.bslotphase_unit`、`B33.bslotphase_count`、`B33.bslotphase_surplus`、`B33.bslotphase_mean` 核验平移消去、单位乘子保范、组号正交计数与双向标量比较。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SlotPhaseB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
