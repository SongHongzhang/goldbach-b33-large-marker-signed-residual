# 跨素数合计第二列的特征和

**第 623 轮，2026-12-19。** 沿用[上轮](622-mellin-slice.md)的完整平方及[第 513 轮](513-shift-range.md)的参数，$`6a+4c+\gamma<5.1`$。逐素数任取至多 $`m`$ 个特征，选法可依赖实际权。下文得到

```math
 V(\mathcal S)\ll_\circ
 \frac{\sqrt m}{K}+\frac{m^{7/8}Q^{1/8}}{K^{3/2}}
 +\frac{m^{3/4}}{Q^{1/4}K^{1/2}L^{1/2}} .
```

取 $`m=B^{25.5}`$，全窗内右侧至多 $`O_\circ(B^{-p-0.05})`$。这里控制的是按第一列频率用过柯西的量。还没有控制剩下的特征。

## 先看行调制在哪里损失

固定小模数与局部变量，记 $`U_\chi=D_{\chi^2}TD_2x_\chi`$。对第一列用迹柯西后需估计各对 $`U_\chi,U_{\chi'}`$ 内积的模方和。写 $`\chi'=\chi\nu`$，每个商出现 $`n_\nu`$ 次。置 $`G_\nu=T^*D_{\nu^2}T`$，则

```math
 \langle U_\chi,U_{\chi\nu}\rangle
 =\sum_{w,t}\chi(t/w)\nu(t)\overline{(D_2)_{ww}}(D_2)_{tt}G_\nu(w,t).
```

由迹柯西 $`\|G_\nu\|_{\rm HS}^2\le\|T\|_4^4`$。两个满足 $`\nu^2=1`$ 的商合计只付 $`O_\circ(mK^2\|T\|_4^4)`$。其余商若把 $`t/w`$ 的表示数限制在 $`D`$ 到 $`2D`$，该段内积的平方按入选的 $`\chi`$ 合计，补全后正交只给 $`O_\circ(qD\|T\|_4^4)`$，直接对该段矩阵用柯西则给 $`O_\circ(n_\nu K^2\|T\|_4^4)`$。当 $`n_\nu=1`$ 时，即使 $`D=1`$，补全也更贵。只靠这两项和 $`\sum n_\nu\le m^2`$ 无法保证改进。以下改在输入端跨素数求和。

## 只让无权输入经过大筛

用尖括号表示素数和除以 $`Q`$。为所有素数取同一有符号输入盒，实际截断、权和互素条件留在 $`D_2`$。令 $`C_q(\nu)=\sum_w\nu(w)`$，有

```math
 \left\langle A_q\right\rangle\ll_\circ QK^4,\qquad
 A_q=\sum_{\nu\ne1}|C_q(\nu)|^8 . \qquad (1)
```

给出推导。取四次幂后，系数 $`d(n)`$ 计四个有符号频率之积，支撑在 $`0<|n|\ll_\circ K^4`$，约数界给 $`\sum_n |d(n)|^2\ll_\circ K^4`$。令 $`P(t)=\sum_n d(n)e(nt)`$。非主特征模素数的高斯和模长为 $`\sqrt q`$，由完整正交可得，直接平方后令两个非零变量之比为 $`r`$，内和在 $`r=1`$ 时为 $`q-1`$，其余为 $`-1`$。因此将特征写成加性和后，再对所有乘法特征正交，得

```math
 A_q\le\frac{q-1}{q}\sum_{j=1}^{q-1}|P(j/q)|^2 .
```

这些分数在圆上相距至少常数乘 $`Q^{-2}`$。指数矩阵取覆盖支撑的整个整数区间，其行内积在对角至多 $`O_\circ(K^4)`$，其余至多常数除以圆周距离。每行绝对值和至多 $`O_\circ(K^4+Q^2)`$，也控制行格拉姆矩阵的算子范数。由 $`4\kappa<2x`$ 即得 (1)。

令 $`G_q=\|XX^*\|_{\rm HS}`$，其中 $`X`$ 的列是入选输入。主商单列，其他商对每个起点用四次方平均，得到

```math
 G_q^2=\sum_\nu n_\nu|C_q(\nu)|^2
 \ll_\circ mK^2+m^{7/4}A_q^{1/4},\qquad
 \langle G_q^2\rangle\ll_\circ mK^2+m^{7/4}Q^{1/4}K .
```

同时保留[上轮](622-mellin-slice.md)逐素数的 $`G_q\ll_\circ m^{3/4}Q^{1/4}K^{1/2}`$。

## 相位表的权不能直接拿出平均

取 $`M=qv`$，按[第 621 轮](621-slope-cost.md)定义倒数能量 $`E_D(M)`$。令 $`E_K^\ne`$ 只计不在有理数上成立的同余。写

```math
 R_q=\frac{QL}{H^4}\frac1L\sum_v E_H(qv),\qquad
 \delta_q=\frac1{LK^2}\sum_v E_K^\ne(qv).
```

该轮清分母计数给 $`\langle R_q\rangle\ll_\circ1`$、$`\langle\delta_q\rangle\ll_\circ K^2/(QL)`$。有理等式逐模至多 $`O_\circ(K^2)`$。在 $`v`$ 上用柯西，得

```math
 \frac1L\sum_v t_{qv}^4
 \le\frac1L\sum_v\sqrt{E_K(qv)\,qv E_H(qv)}
 \ll_\circ H^2K\sqrt{(1+\delta_q)R_q}.
```

第一列模数也取同一完整范围。按上轮迹估计和归一化，先对两个小模数的四次范数平方之积用柯西，再对素数用柯西，得

```math
 V(\mathcal S)
 \ll_\circ K^{-2}\left\langle G_q\sqrt{(1+\delta_q)R_q}\right\rangle
 \ll_\circ K^{-2}\left(\sqrt{\langle G_q^2\rangle}
     +\frac K{\sqrt{QL}}\sup_q G_q\right).
```

代入两条界即得结论。三项的指数加上 $`p`$ 后分别小于 $`-0.23,-0.05,-0.60`$。本轮在非主商特征上使用了同一输入盒，未要求相位表、选中特征或原始列权跨素数一致。

下一步回到[第 515 轮](515-four-colours.md)以 $`h^2kw`$ 分组的原平方。保留第一列输入的 $`\chi(k)`$，检验能否把同一个八次矩用在两列。

[MellinSieveB.lean](../lean/MellinSieveB.lean) 的 `B33.bmelsv_twist`、`B33.bmelsv_split`、`B33.bmelsv_mix`、`B33.bmelsv_gram`、`B33.bmelsv_window` 核验商特征换元、非负量分离、两类能量合并、八次矩代入和全窗余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/MellinSieveB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
