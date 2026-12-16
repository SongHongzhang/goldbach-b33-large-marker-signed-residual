# 长变量只取一次绝对平均即可删去小分数共振

**第 322 轮，2026-12-16。** [上轮](321-gram-rows.md)把无伸缩的行平方改写成一个无行权的四次和。回到三重和，长边的系数逐项有界，因而可以少用一次柯西。这样既允许稀疏删项，也可以在每一行截去大值。以下是纸面归约。

## 一个充分条件

沿用上轮的 $v_j(m),Y_q,D_q$， $m$ 在固定正倍比段内，外窗在实际段上至少为一。写 $X_q=qJ^2$，于是 $D_q=X_q^2/(MJ^2)$。只须对某个中心邻域及某个 $\delta>0$ 证明

```math
\boxed{\frac1Q\sum_{q\sim Q}\frac1{q^2 J^3}
\sum_{m,m'}\left|\sum_{j\in\mathcal A(m,m')}
 z_j(m)\overline{z_j(m')}\right|\ll B^{-\delta}.} \qquad (1)
```

仍须逐个 $n$ 成立， $b=\pm n/w$。 $z_j$ 是下文截过大值的 $v_j$。允许的原行是所有满足第 313 轮条件的 $j$。从中按以下规则得到 $\mathcal A(m,m')$，有理式都在模 $q$ 的单位群中计算。

**整对删除。** 若有非零整数 $a,c$ 使 $m/m'=a/c$ 且 $|ac|\le B^{79.9}$，则全部删除。

**逐行删除。** 固定一行 $j$。若存在任一原行 $k$、任意支集内短整数 $l,v$ 和非零整数 $a,c$，满足 $|ac|\le B^{4.8}$ 且

```math
\frac{lm}{j^3}=\frac ac\frac{vm'}{k^3}
\quad\text{或}\quad
\frac{lm'}{j^3}=\frac ac\frac{vm}{k^3},
```

就在此对长变量处删除 $j$。检验中的 $k$ 不要求仍被保留。

第二条使两列保留的模 $q$ 斜率之间没有这种关系，包括相等和互为相反数。第一条允许一般小分数，不要求能拆成两短边之比。这里的乘积限制允许分子和分母非常不平衡。

## 先解释为什么只要一次绝对平均

暂取全部原行及 $z_j=v_j$，记 (1) 中每个 $q$ 的归一化量为 $C_q$。选择单位相位 $u_m$ 消去长变量上每一项的辐角。对任意 $|\gamma_j|\le1$，

```math
\left(\sum_m\left|\sum_j\gamma_j v_j(m)\right|\right)^2
\le O(J)\sum_j\left|\sum_m u_m v_j(m)\right|^2
\ll X_q^2 C_q . \qquad (2)
```

第一步只在 $j$ 上用柯西。第二步展开后，先合计所有小模数，再去掉 $u_m\overline{u_{m'}}$。相比上轮的 $Z_q$，这里用到的只是同一个内积的绝对值。由柯西 $C_q\ll\sqrt{Z_q}$。反向没有使用。

回到[第 306 轮](306-mixed-cuts.md)对三份光滑权的共同反演。固定反演频率后，合并长边权的绝对值逐项至多为约数级，因为 $m=t_1t_2$ 的表示数至多为 $\tau(m)$。所以对本原核取 (2) 已够。除以 $(qJ)^2$ 后，所付为 $n^{o(1)}\sqrt{C_q}/q$，再用柯西合计 $q$。

还须检查[第 313 轮](313-primitive-rows.md)的缩模修正。模 $q$ 修正和大 $d$ 的行平方界仍可用柯西转为一次和，乘 $\sqrt M$。若目标邻域很窄，先选 $0 < \kappa$ 小于邻域宽度的十分之一，初始指数偏差与 $\log_B w$ 至多取 $\kappa/100$。对 $d\ge B^\kappa$，该轮的行估计乘 $\sqrt M$ 后再合计 $J$ 行，相对 $X_q$ 的费用至多为约数级乘

```math
B^{-2\kappa}\frac{M\sqrt N+\sqrt M N(qJ)^{1/4}}{qJ}
\ll B^{-1.9\kappa}.
```

这里按每行的约数计数。对 $d < B^\kappa$，固定 $d,a,c$，换成 $m'=m/c,l'=l/a,j'=j/d,w'=wd^3/(ac)$，参数仍在目标邻域内。原长权在 $cm'$ 处仍然有同一个上界，改后的外窗只需覆盖相同的倍比段。新行筛选可用零系数。相对 $X_q$，新预算缩小到 $1/d^2$，乘回系数后总费用至多为

```math
\sum_d\frac{\tau(d)^2}{d^3\varphi(d)} < \infty .
```

最后按[第 317 轮](317-ratio-all-moduli.md)末节合计，即回到[第 303 轮](303-rational-residue.md)的 (R)。这里可以在开头任取足够小的固定邻域，所需的是其中某个正幂节省。

## 每行可用不同的删除集合

记 $L=\max(1,\max_j\lVert v_j\rVert_2^2/D_q)\ll B^{7\eta+o(1)}$， $\eta\le0.002$。若对每个 $j$ 删除的有序对构成对称关系，每个 $m$ 至多关联 $\Delta$ 个 $m'$，则这行的绝对损失至多为

```math
\sum_{(m,m')\ {\rm deleted}}|v_j(m)v_j(m')|
\le\Delta\sum_m |v_j(m)|^2 .
```

这只用了两个平方的算术平均。合计全部行再归一化，损失为 $O(\Delta L/M)$。

第一条中 $a,c$ 至多有 $O(B^{79.9}\log B)$ 种选择。因长变量段短于 $q$，每个比值至多给一个 $m'$。第二条中，对固定 $j,m$，只要给定 $k,l,v,a,c$ 及方向也至多给一个 $m'$。所以它的度数至多为

```math
O(JN^2 B^{4.8}\log B)\ll B^{79.81+o(1)}.
```

两种删除合计花费 $O(B^{-0.08})$。若预先对所有 $j,k$ 取并集，第二个计数会多乘 $J$，这份预算便不再够用。

还有一种可选的整对删除。若仅按第二条的等式测试 $a=c=1$，要求至少 $B^{6.1}$ 个元组 $(j,k,l,v)$ 命中才删除整对，双向计数给度数 $O(J^2N^2 B^{-6.1})$，归一化费用为 $O(B^{-0.07})$。它可以与前两条同用。

## 行内大值也可删

取

```math
z_j(m)=v_j(m)\mathbf1_{|v_j(m)|\le B^{0.05}\sqrt{D_q/M}} .
```

由平方和上界，大值部分的一次和至多为 $B^{-0.05}L\sqrt{MD_q}$，全行一次和至多为 $\sqrt{LMD_q}$ 的常数倍。对每一行按两个位置分别取绝对值，归一化总损失至多为 $O(B^{-0.05}L^{3/2})\ll B^{-0.02}$。若先将 $\eta$ 取得更小， $0.05$ 也可换成任意固定正数，只需它大于 $10.5\eta$。由此证明 (1) 足够。

剩下的是固定移位下小模数求和的抵消。两列斜率互不重合本身没有提供新的完整平均。下一步先按 $r=m'/m\bmod q$ 分组，检查同一比值下两个小模数坐标的联合分布能否与模 $q$ 的相关估计同时使用。

[RatioColumns.lean](../lean/RatioColumns.lean) 的 `B33.column_sym`、`B33.column_degree`、`B33.column_scale`、`B33.column_restrict`、`B33.column_sparse` 核验对称换序、按度数删项、归一化、缩模及三个稀疏预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RatioColumns.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
