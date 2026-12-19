# 两列都保留乘法特征

**第 624 轮，2026-12-19。** 回到[第 515 轮](515-four-colours.md)的原平方。沿用[第 513 轮](513-shift-range.md)参数、分离权、公共单位和局部平均，限制 $`6a+4c+\gamma<5.1`$。对[第 517 轮](517-integer-row.md)的 $`P_q`$ 定义

```math
 W(\mathcal S)=
 \frac1Q\sum_q\frac q{(q-1)N^2}\sum_{\chi\in\mathcal S_q}
 \left|\sum_{h,k,w}\chi(h^2kw)P_q(h,k,w)\right|^2,\qquad N=HK^2L^2 .
```

取全谱再对允许权取上确界，就是第 515 轮的 $`W`$。逐素数任选至多 $`m`$ 个特征，允许依赖权。得到

```math
 \boxed{W(\mathcal S)\ll_\circ
 \frac m{K^2}+\frac{m^{1/4}Q^{3/4}}{K^{5/2}\sqrt L}.} \qquad (1)
```

特别地，取 $`m=B^{52.8}`$ 时右侧至多 $`O_\circ(B^{-p-0.19})`$。与[上轮](623-mellin-sieve.md)的区别在于，本轮估计的是在 $`k`$ 上使用柯西**之前**的平方。不能据此扩大上轮对 $`V`$ 的范围。

## 两列对称处理

按[第 622 轮](622-mellin-slice.md)展开 $`D_g`$，固定局部变量，先对 $`u,v`$ 及局部变量用柯西或凸性。固定一对小模数，行和为

```math
 \sum_h c_h\chi^2(h)(A D_1 x_\chi)_h(T D_2 x_\chi)_h,
 \qquad T_{hw}={\bf1}_{(hw,qv)=1}e_{qv}(-bu/(ghw)).
```

第一列 $`A`$ 交换两小模数，用频率 $`k`$。所有行限制放在 $`c_h`$ 中或矩阵的单位条件中。对第二列取范数时可不要求 $`(h,u)=1`$，这使行盒对各个 $`u`$ 完全相同。两列的输入都是整盒上的 $`x_\chi(t)=\chi(t)`$，列权留在各自的共用对角矩阵中。行柯西给出的平方上界是两列平方范数之积乘任意小幂。因此令 $`b_\chi=\|TD_2x_\chi\|^2`$，只须估计

```math
 \frac1{K^4}\mathcal E\sum_{\chi\in\mathcal S_q}b_\chi^2,\qquad
 \mathcal E=\frac1{QL^2}\sum_{q,u,v}
```

及第一列的同类量。每个小模数对先平均局部变量，以下界对它一致。

先试把秩一矩阵 $`x_\chi x_\chi^*`$ 当作输入。其格拉姆矩阵各项是 $`|C_q(\chi/\psi)|^2`$。最大行和至多常数乘 $`K^2+m^{3/4}A_q^{1/4}`$，也至多任意小幂乘 $`K^2+\sqrt{mQ}K`$，记两界的较小者为 $`J_q`$（忽略任意小幂）。因此由分析算子的范数平方等于格拉姆矩阵范数，

```math
 \sum_{\chi\in\mathcal S_q} b_\chi^2\ll_\circ J_q\|T\|_4^4 .
```

照上轮的 $`R_q,\delta_q`$ 分拆，用 $`K^{-3}(\sqrt{\langle J_q^2\rangle}+K\sup J_q/\sqrt{QL})`$ 得到

```math
 W(\mathcal S)\ll_\circ K^{-1}
 +m^{3/4}Q^{1/4}K^{-2}+m^{1/2}K^{-1}L^{-1/2}.
```

这已足以取 $`m=B^{32}`$。再提高时，改按列比的实际重数及共用分子平均。

## 非对角频率的重数

展开 $`b_\chi`$，相同列的贡献至多 $`O_\circ(HK)`$。对不同列 $`w,t`$，按最简比 $`t/w`$ 的分子分母绝对值最大者分段，记其量级为 $`K/D`$，$`1\ll_\circ D\ll_\circ K`$。同一个模 $`q`$ 的比因 $`K^2=o(Q)`$ 只对应一个有理比，每比至多 $`O_\circ(D)`$ 对，段内总共至多 $`O_\circ(K^2/D)`$ 对。

固定 $`q,v`$，置 $`M=qv`$。让 $`n(f)`$ 计本段中所有给出

```math
 f=u(1/w-1/t)\pmod M
```

的三元组 $`u,w,t`$，限制分母为单位。则

```math
 \frac1{QL}\sum_{q,v}\sum_{f\bmod M} n(f)^2\ll_\circ LK^2/D . \qquad (2)
```

两个不同有理值相碰时，非零分子同时限制 $`q,v`$，合计至多 $`O_\circ((LK^2/D)^2/(QL))`$，足够。对相同有理值 $`a/b_0\ne0`$，将 $`d_0=(u,|wt|)`$ 分到量级 $`S`$。因 $`u/d_0`$ 与 $`wt/d_0`$ 互素，前者整除 $`a`$，从而 $`u`$ 只有 $`O_\circ(S)`$ 种。给定 $`u`$ 后，非零倒数差 $`A/B_0`$ 满足

```math
 (Aw-B_0)(At+B_0)=-B_0^2 ,
```

只有约数级种表示。反过来固定两列，枚举 $`|wt|`$ 的约数 $`d_0`$，再数其倍数，三元组总数至多 $`O_\circ(LK^2/(DS))`$。乘上最大重数，再按层对二范数求和，得 (2)。

## 逐列比在两种估计之间选择

令 $`G_u(w,t)=\sum_h^*e_M(-bf/(gh))`$，星号只要求模 $`M`$ 为单位。由 (2)、[第 621 轮](621-slope-cost.md)的完整四次矩和柯西，

```math
 \mathcal E\sum_{w,t\ {\rm in\ block}} |G_u(w,t)|^2
 \ll_\circ \frac1L\sqrt{\frac{LK^2}D\cdot H^4}
 =\frac{H^2K}{\sqrt{LD}} .
```

这里 $`-b/g`$ 对不同 $`u`$ 相同且在模 $`M`$ 下可逆。完整四次矩平均为 $`O_\circ(H^4)`$，用到 $`QL\ll H^2`$。可只对实际有单位分子的模数求和。

将本段在 $`b_\chi`$ 中的贡献记为 $`b_{\chi,D}`$。对列对用柯西可付 $`mK^2/D`$，或对所有特征正交再按每个列比用柯西付 $`QD`$。两法均乘上前一个平方和。于是

```math
 \mathcal E\sum_{\chi\in\mathcal S_q}|b_{\chi,D}|^2
 \ll_\circ\frac{H^2K}{\sqrt L}
 \min\left(\frac{mK^2}{D^{3/2}},Q\sqrt D\right)
 \le\frac{H^2K}{\sqrt L}(mK^2)^{1/4}Q^{3/4}.
```

最后一行的常数按前式理解。按二范数合并各段和对角，除以 $`K^4`$ 就是 (1)。两项的指数加上 $`p`$ 都小于 $`-0.19`$。

## 逐特征行柯西的限制

取中心满盒，$`g=1`$，正频率，两个小模数取互异素数。先固定特征集合。两列的输入权分别取独立随机符号，行权模长为一。对每个小模数对和每个特征，单列平方范数的期望为单位位置数，量级为 $`HK`$。即使只在共同允许行上取范数也成立。两列独立，故行柯西后两平方范数之积的期望量级为 $`H^2K^2`$。按两小模数平均，只损失对数，存在权使这个非负上界至少为 $`mK^{-2}B^{-o(1)}`$。中心取 $`m=B^{53}`$ 已经没有固定幂余量。这个例子不对原平方给下界。

下一步对余谱保留行特征，把所有小模数对放进同一个矩阵，估计列间内积。

[MellinPairB.lean](../lean/MellinPairB.lean) 的 `B33.bmelpair_split`、`B33.bmelpair_cancel`、`B33.bmelpair_factor`、`B33.bmelpair_interpolate`、`B33.bmelpair_norm`、`B33.bmelpair_window` 核验乘法分离、约去公因子、倒数差分解、两界插值、归一化和全窗余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/MellinPairB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
