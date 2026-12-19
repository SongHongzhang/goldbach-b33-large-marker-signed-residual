# 补齐小分子后估计指定频率对

**第 636 轮，2026-12-19。** 取[上轮](635-column-traces.md)单侧平方 $`S_X`$。保持[第 513 轮](513-shift-range.md)的参数及 $`6a+4c+\gamma < 5.1`$。逐素数 $`q`$、小分母 $`u`$ 可任选至多 $`KD`$ 个有序频率对 $`(k,k')`$，允许依赖原权，但各行 $`h`$ 共用。取 $`D=B^{23.9}`$。在下述放宽后的正平方里，先合计小分子，再按这些频率对取绝对值，所得平均至多 $`O_\circ(B^{-p-0.089})`$。同频率可以全部另计。

## 放宽后的平方

记 $`m=qu`$，$`C_h=M_h M_h^*`$。在[第 633 轮](633-frame-gram.md)的 $`X_h`$ 中固定 $`u`$，保留 $`(k,gu)=(h,u)=1`$ 和全部模 $`g`$ 的列标签。把小分子 $`v`$ 补到 $`|v|<J`$，取整数 $`J\asymp L`$ 足以使原段满足 $`|v|\le J/2`$。补入的列用同一公式，不要求 $`v`$ 或 $`h`$ 满足原有涉及 $`v`$ 的限制。每列乘 $`\sqrt{2(1-|v|/J)}`$。原来启用的列只会增大其在 $`\|X_h^* M_h\|_{\rm HS}^2`$ 中的贡献，其余列给非负项。原权中若有按对禁用的行，整列开启即可。

定义

```math
 P_J(t)=J^{-2}\left|\sum_{j=1}^J e(jt)\right|^2
 =J^{-1}\sum_{|j|< J}(1-|j|/J)e(jt),\qquad
 t=\frac{b\,\overline{gh}(\bar k-\bar k')}{m}\bmod 1 .
```

横线为模 $`m`$ 的逆。放宽后得到

```math
 \frac{2J}{HL^2 K}\sum_{h,u}
 \sum_{k\equiv k'\bmod g}
 \overline{\beta_{u,k}}\beta_{u,k'}\,P_J(t)\, C_h(k',k). \qquad (1)
```

这里用了 $`R=gL^2`$，列权的共轭方向与 $`X_h`$ 一致。$`C_h`$ 的各项至多 $`O_\circ(1/K)`$，故同频率合计至多 $`O_\circ(1/K)`$。在 $`(q,u,g)=(43,5,3),(61,7,10),(83,6,5)`$，取 $`b=1`$、$`1\le h\le18`$、$`|k|,|k'|\le12`$ 和 $`J=6,10,15`$，对合格位置比较三角展开和几何和模平方，4380 次偏差均小于 $`7\cdot10^{-16}`$。只核有限恒等式。

## 相位窗口的质量

记 $`\mathcal E`$ 为 $`q,u`$ 合计除以 $`QL`$。对指定异频率对集合 $`\mathcal D_{qu}`$，有

```math
 \boxed{\mathcal E\frac1{HK^2}\sum_{h,(k,k')\in\mathcal D_{qu}}
 P_J(t)\ll_\circ \frac D{KL}+\sqrt{\frac{QD}{HK^3}}+\frac1{\sqrt{HL}}.} \qquad (2)
```

零调制给第一项。其余按 $`j/h`$ 取模合并，每个 $`0 < |j|< J`$ 的系数是 $`O(1/L)`$。两份同余可用 $`HL=o(Q)`$ 提升为有理等式，交叉积的约数界给碰撞数至多 $`O_\circ(HL)`$。因此系数平方和至多 $`O_\circ(H/L)`$。

另一侧合并 $`f=\bar k-\bar k'`$，重数记为 $`n(f)`$。有

```math
 \mathcal E\sum_f n(f)^2\ll_\circ KD+K^4/(QL).
```

有理等式部分逐模处理。非零差 $`1/k-1/w=a/b'`$ 取既约形式，则 $`(ak-b')(aw+b')=-(b')^2`$，仅有约数级个解。其余碰撞放宽到所有四元组，清分母的非零整数必须被 $`qu`$ 整除，至多有约数级种选择。这里需要同时保留两种模数的平均。

两个合并表之间是模 $`m`$ 的加法傅里叶矩阵，因 $`b/g`$ 为单位，算子范数为 $`\sqrt m`$。柯西后，上界平方为任意小幂乘

```math
 \frac{QL(H/L)(KD+K^4/(QL))}{(HK^2)^2}
 =\frac{QD}{HK^3}+\frac1{HL}.
```

即得 (2)。代入 (1)，对所选位置用 $`C_h`$ 的逐项界，三项指数加 $`p`$ 后依次小于 $`-0.089,-4,-3.9`$。下一步在这些位置保留 $`C_h`$ 的矩估计，检验能否扩大可选集合。

[DirPairB.lean](../lean/DirPairB.lean) 的 `B33.bdirpair_weight`、`B33.bdirpair_rational`、`B33.bdirpair_norm`、`B33.bdirpair_window` 核验三角权比较、有理倒数差分解、两项归一化与指数窗。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/DirPairB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
