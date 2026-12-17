# 两个大原像能共用多少行

**第 592 轮，2026-12-17。** 对每个素数，取完整有符号盒上 $`R_q(\rho)\asymp T`$ 的余类，$`T\ge B^{12}`$。令 $`N=N_q`$ 为这批余类的个数，$`n_h`$ 为第 $`h`$ 行命中的余类数。由 $`2K<q`$，同一行每个余类最多一次。下面的估计控制 $`n_h`$ 的二矩，用于把第一列行权加回第二列的计数中。

## 首端数的两种估计

置 $`J=H^{3/2}K^3/Q`$。有

```math
 \langle N\rangle\ll_\circ N_0=\min(HK/T^2,J/T^3),\qquad
 \sum_h n_h\ll_\circ NT .
```

第一项来自[第 528 轮](528-fibre-tail.md)。第二项由[第 559 轮](559-short-normal.md)的三个互异整数计数，因为单个整数的表示数只有约数级。若在[上轮](591-shorter-fibres.md)仅把首端总量换成 $`J/T^2`$，中心 $`T=B^{18}`$ 时指数为 $`75.5`$，原有的 $`HK/T`$ 为 $`B^{73}`$。单作这次代换没有改善。

## 共用行的二矩

记 $`I_{\rho\sigma}`$ 为这批余类中 $`\rho,\sigma`$ 的共同行数，允许相等。下式中的 $`W`$ 在后面定义。

```math
 \boxed{\sum_h n_h^2\ll_\circ N^2+N\sqrt W,\qquad
 \langle W\rangle\ll_\circ J/T.} \qquad (1)
```

写 $`S=\sum_h n_h^2=\sum_{\rho,\sigma} I_{\rho\sigma}`$。在 $`\sum I_{\rho\sigma}^2`$ 中，固定共同行 $`h`$ 后，再取另一共同行 $`j`$。先只看余类 $`\rho`$ 在这两行的列频率 $`w,w'`$。

若 $`h^2w=j^2w'`$ 在整数中成立，则 $`j`$ 只有约数级选择。否则按上轮取 $`t=(|w|,|w'|)`$，缩短盒直接用列长上限除以 $`t`$，令 $`m`$ 为 $`\rho/t`$ 在缩短盒里的原像大小。固定任意充分小的 $`\epsilon>0`$。若 $`m\le B^\epsilon`$，由于 $`t`$ 是 $`w`$ 的约数，$`j`$ 只有 $`O_\circ(B^\epsilon)`$ 种。对 $`\sigma`$ 也做同样检验。这些情形合计只付 $`O_\circ(B^\epsilon S)`$。

令 $`C_{hj}`$ 计这批余类中通过检验的数目，即整数不同且 $`m>B^\epsilon`$。置 $`W=\sum C_{hj}^2`$。两边都通过的四元组恰好贡献 $`W`$。由柯西，

```math
 S^2\le N^2\sum_{\rho,\sigma} I_{\rho\sigma}^2
 \ll_\circ N^2(B^\epsilon S+W).
```

按两项大小分开，因 $`\epsilon`$ 可任意小，得到 (1) 第一式。严格地说，$`W`$ 可随所需的小幂损失选择。

为证第二式，按 $`t\asymp D`$ 分段。每段沿用上轮式 (2) 的证明，$`m>B^\epsilon`$ 足以保证至少固定比例的三份表示给出三个互异整数。对首端数用 $`\langle NT\rangle\ll_\circ J/T^2`$ 和约数界。缩短后延拓数的平方和在平均上至多 $`O_\circ(J/D^2)`$。每对行只有一个本原列比值，每段至多 $`O(D)`$ 个倍数，故

```math
 \langle W\rangle\ll_\circ D\sqrt{(J/T^2)(J/D^2)}=J/T
```

在每段成立。段间交叉项用柯西，仍只花小幂。

## 与第一列的行权相乘

取逐素数的非负权 $`u_h`$ 满足 $`\sum u_h^6\le H`$，例如第 589 轮的归一权。设 $`D_q=\sum_h u_h n_h`$。由赫尔德，

```math
 D_q\le H^{1/6}(\sum n_h)^{2/3}(\sum n_h^2)^{1/6}
 \ll_\circ H^{1/6}T^{2/3}(N+N^{5/6}W^{1/12}).
```

于是

```math
 \boxed{\langle D_q\rangle\ll_\circ
 N_0 T\left[(H/T^2)^{1/6}+
 \left(\frac{H\sqrt{J/T}}{N_0 T^2}\right)^{1/6}\right].} \qquad (2)
```

这里 $`5/6+1/12<1`$，没有将 $`N`$ 的一次平均当成逐素数上界。若把未归一的行权直接放入，则这个平均步骤还要承担额外因子。

下一步用 (2) 给每个素数的行重新调权，目标换为第二列矩阵平方和的算子范数。这样可以测试更高次的迹，但不会自动给出上轮的三次范数界。

[OverlapVarB.lean](../lean/OverlapVarB.lean) 的 `B33.bovvar_double`、`B33.bovvar_bound`、`B33.bovvar_scale`、`B33.bovvar_subst` 核验行与余类对的换序、二次不等式、权重归一化和两种代入。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/OverlapVarB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
