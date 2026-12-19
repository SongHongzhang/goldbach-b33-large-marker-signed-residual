# 用有限列权只保留一个中心代表

**第 640 轮，2026-12-19。** 从[第 635 轮](635-column-traces.md)未删项的单侧正平方重新开始。沿用[第 638 轮](638-packed-rows.md)的有理参数和[上轮](639-row-degree.md)的参数窗。

## 相邻两段的差

写 $`m=qu`$。原分子满足 $`0 < c_1\le v/u\le c_2`$，由两个小模数的固定倍比区间保证。取固定数 $`\tau>\max(5,6c_2)`$，令 $`R=\lfloor q/\tau\rfloor`$，在所有 $`v\bmod m`$ 上放列平方权

```math
 W_v=\frac{C_*}{R^2}
 \left|(1-e_m(Rv))\sum_{j=0}^{R-1}e_m(jv)\right|^2 .
```

原分子互不重复。原段上每个和项的实部至少一半，且 $`c_1/(2\tau)\le Rv/m\le1/6`$，故固定常数 $`C_*`$ 可使原段上 $`W_v\ge1`$。按[第 636 轮](636-numerator-pairs.md)放宽涉及分子的限制，各列乘 $`\sqrt{W_v}`$，平方和只会增大。

记 $`T(r)=(1-|r|/R)_+`$，按模 $`m`$ 周期化。完整正交数出长度 $`R`$ 的区间内差为 $`r`$ 的点对，故

```math
 \sum_{v\bmod m}W_v e_m(vr)=\frac{C_*m}R\,P(r),
 \qquad P(r)=2T(r)-T(r-R)-T(r+R).
```

$`P`$ 总和为零，中心代表仅在 $`|r|<2R<q/2`$ 内有贡献。按模 $`q`$ 将同一非周期公式周期化，总和也为零。第 636 轮式 (1) 只须将 $`2J`$ 换为 $`C_*m/R\asymp L`$，将 $`P_J`$ 换为 $`P`$。合计后的权允许取负值，增大正平方用的是非负的 $`W_v`$。

## 两行消元

异频率时设 $`a=A(k'-k),\ d_0=Cgkk'`$，$`s_h`$ 为 $`a/(d_0 h)`$ 模 $`q`$ 的中心代表。因 $`q\nmid a`$，它非零。模 $`qu`$ 的中心代表若有贡献，只能等于 $`s_h`$。因此实际权是

```math
 P(s_h)\,\mathbf1_{u\mid (a-d_0 h s_h)/q}.
```

保留原单位条件。先移出 $`h\mid a`$ 的行，整除式右边的整数非零且高度为 $`B`$ 的固定次幂，故每行仅有约数级个小分母。上轮的标记和同频率先照旧移出。用 $`|P|\le2`$ 和小分母个数，上轮的行度数证明不变，无需相位权非负。

在行平均的模方中，两行同时贡献就给出

```math
 z_h-z_l=qu\,b_0,\qquad z_h=h s_h,\quad z_l=l s_l,\quad
 |b_0|\ll_\circ H/L .
```

这里用了 $`d_0`$ 在模 $`qu`$ 上可逆。固定 $`h,b_0`$，非零整数 $`z_h-qu b_0`$ 的有符号约数给出所有可能的 $`l`$。若该整数为零便无解。反向也成立。因此逐 $`q,u,k,k'`$ 可任取 $`B^{28.35}`$ 个进位，包含零时连同 $`h=\pm l`$ 全部移出。剩下仍是带符号的行对和。

取 $`q=101,109,131`$，$`u=4,5,6`$，$`\tau=9`$，$`C_*=1`$，在全部 5115 个余类上将变换乘 $`R/m`$ 后与 $`P`$ 比较，误差均小于 $`10^{-12}`$。另取 $`a/d_0=1,3,7`$，限制与模数互素，行绝对值至多 48，核对支撑范围内 1048 个有序行对的进位。只核有限等式。下一步改在完整四重相关的列矩阵上分开对角，检查能否提高可删进位数。

[RowLiftB.lean](../lean/RowLiftB.lean) 的 `B33.browlift_weight`、`B33.browlift_zero`、`B33.browlift_center`、`B33.browlift_carry`、`B33.browlift_div` 核验列权放大、零和、中心代表唯一、两行消元与整除。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RowLiftB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
