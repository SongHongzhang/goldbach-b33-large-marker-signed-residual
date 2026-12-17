# 只保留近零和半圈两段的相位差

**第 551 轮，2026-12-17。** 从[第 543 轮](543-primitive-rows.md)的完整平方另作上界。新权的峰值随参数增长，故不把它乘到[上轮](550-shift-kernel.md)的换核误差上。以下是局部充分条件，尚未得到所需的带符号估计。

## 结论

沿用[第 513 轮](513-shift-range.md)的缩短参数与局部平均，在[第 517 轮](517-integer-row.md)移出整数相等项，按第 538 至 540 轮移出大公因子、短方向及重复位置。记 $`f_s(k)=a_s(k)e_q(t_s(k))`$，其中 $`t_s(k)=\lambda\Phi_s(k)`$、$`\lambda=b/g`$，如[第 540 轮](540-phase-disjoint.md)。所有小模数相位和原来的分离权留在 $`a`$ 中。置

```math
 J=\lfloor B^{1/4}\rfloor,\quad m=\lfloor q/J\rfloor,\quad
 I=\{0,\ldots,m-1\},\qquad T(z)=\frac q{m^2}|I\cap(I+z)|
```

（模 $`q`$ 相交）。记 $`d=t_{s'}(l)-t_s(k)`$，以 $`z`$ 表示 $`2d`$ 的最小绝对值代表。设 $`\mathcal B=r_0^2K^2L^8 B^{-2p}`$。只需对全部原权和某个 $`\delta>0`$ 证明

```math
 \boxed{
 \Re\,\mathbb E\frac1{W_*}
 \sum_{\substack{k\ne l,\ s,s'\\[2pt]|z| < m}}
 \overline{a_s(k)}a_{s'}(l)
 \frac{q(m-|z|)}{m^2}(-1)^z e_{2q}(z)
 \ll_\circ\mathcal B B^{-\delta}.} \qquad (1)
```

确实，充分大时 $`2m < q`$。由 $`2[d]_q=z+nq`$ 知 $`n,z`$ 同奇偶，故 $`e_q(d)=(-1)^z e_{2q}(z)`$。偶数对应零附近，奇数对应半圈附近。段内的字符未舍弃。

## 先在完整平方中调制

有限正交给出

```math
 T(z)=\sum_{j\bmod q}\tau_j e_q(jz),\quad
 \tau_j=m^{-2}\left|\sum_{a\in I}e_q(ja)\right|^2,\quad
 \tau_0=1,\qquad\sum_j\tau_j=q/m\ll J .
```

对每个行对分别写 $`S(c)=\sum_{s,k}a_s(k)e_q(c\,t_s(k))`$。由于 $`\tau_j\ge0`$，

```math
 |S(1)|^2\le\sum_j\tau_j |S(1+2j)|^2
 =\sum_{s,k,s',l}\overline{f_s(k)} f_{s'}(l)T(2d).
```

左端正是[第 534 轮](534-weighted-rectangle.md)重新用 $`W_*`$ 作柯西所需的平方。不能先删去同频率再用非负性。

## 同频率的代价

令 $`D_q(c)`$ 为固定 $`q`$ 后对全部 $`\rho`$、行对求和的

```math
 \frac1{W_*}\sum_k\left|\sum_s a_s(k)e_q(c\,t_s(k))\right|^2 .
```

这里未计 $`Q^{-2}`$。有

```math
 Q^{-2}\sum_q\max_{c\ne0}D_q(c)\ll_\circ\mathcal B B^{-0.34}. \qquad (2)
```

逐素数选择达到最大值的 $`c_q`$。令 $`M_q`$ 为 $`g`$ 与所有用到的小因子的最小公倍数。由 $`(M_q,q)=1`$，可选

```math
 b'_q\equiv c_q b\pmod q,\qquad b'_q\equiv b\pmod{M_q}.
```

这个整数仍是公共单位。拆开模 $`qu,qv`$ 的字符，仅模 $`q`$ 部分乘上 $`c_q`$。模 $`g`$ 的 $`D_g`$ 原样保留。[第 511 轮](511-shared-factor.md)及[第 514 轮](514-scale-window.md)允许公共单位随素数改变，没有代表元大小限制。此处已经移去大素数核，不要求改变原问题中的核参数。

- 小原像沿用第 517 轮式 (2)。异对差的碰撞不受乘单位影响，真正对角仍保留 $`|D_g|^2`$。
- 大原像沿用[第 529 轮](529-row-rectangle.md)式 (3)。对每个非零短差 $`a`$，$`h\mapsto-b'_qa/(gh)`$ 在模 $`q`$ 下仍单射，因此可补到模 $`qu`$ 的完整四矩，再对素数平均。此处要求同一素数的所有行共用调制。
- [第 538 轮](538-cross-merge.md)、[第 539 轮](539-lattice-cut-row.md)及第 540 轮的删项同频率误差只用个数和模长。先估未删的平方，再用三角不等式。分母只在非负项上由 $`W`$ 增至 $`W_*`$。这给出 (2)，无需一个对每个素数分别成立的解析界。

于是非零调制的同频率总量至多 $`O_\circ(J\mathcal B B^{-0.34})=O_\circ(\mathcal B B^{-0.09})`$。唯一的退化项 $`j=(q-1)/2`$ 有 $`|1-e_q(j)|\ge1`$，几何级数给 $`\tau_j\le4/m^2`$。甚至它的完整平方用 $`\mathbb E1\ll_\circ r_0^2`$ 与逐项模长后，相对预算也至多

```math
 O_\circ(B^{2p}J^2/Q^2)\ll_\circ B^{-115}.
```

同频率再省一份 $`K`$。由此得 (1) 的充分性。下一步检验相反符号的两段是否可以逐项保持原权配对。

取 $`(q,J)=(43,5),(59,7),(71,9),(101,13),(179,14)`$，遍历 453 个差值，傅里叶式及奇偶分解最大偏差小于 $`2\cdot10^{-14}`$。取 $`b=17`$，用 $`2,3,5,7,11,13`$ 的积作小模数公倍数，核对 57344 次字符参数的整数同余。仅为有限验证。

[ArcModB.lean](../lean/ArcModB.lean) 的 `B33.btwoarc_positive`、`B33.btwoarc_envelope`、`B33.btwoarc_crt`、`B33.btwoarc_shift`、`B33.btwoarc_range` 核验正权和下界、逐模最大值上界、中国剩余定理的应用、奇偶关系与退化频率预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ArcModB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
