# 跨小分母共用的中心代表和整数商名单

**第 710 轮，2026-12-20。** [第 709 轮](709-local-pairs.md)在每个小分母上都限制删项费用。改为先按该费用归一化，再取加权平均，便可利用[第 708 轮](708-cycle-lift.md)的第二个计数界。固定整数商时还有一个更强的约数界。

## 三种名单

取第 707 轮的完整位置版本，每层每个位置 $`U=(a,h,w)`$ 可指定下表的名单。固定 $`q,t,U`$，共用指不随小分母 $`u`$ 改变。$`s`$ 是模素数中心代表，$`n_h`$ 为第 707 轮的整数商。频率两两不同，原有位置和频率名单保留。令 $`D=\epsilon^{-2},\ \epsilon=M/K`$。

| 禁用对象 | 逐小分母选择的长度 | 共用的长度 | 中心两种指数 |
| --- | --- | --- | --- |
| 相邻频率对 | $`D`$ | $`LD`$ | 25.8 和 36.8 |
| 中心代表 | $`D/(1+K^{3/2}/\sqrt{qug})`$ | $`LD/(1+K^{3/2}/\sqrt{qg})`$ | 13.8 和 19.3 |
| 整数商 | $`D`$ | $`LD`$ | 25.8 和 36.8 |

名单可以并用，长度取整。共用的长度适用于下文带权的充分条件。没有把它当成各模一致的计数界。

## 固定整数商后

沿用第 708 轮移出行的证明，把阈值由 $`2K_*`$ 改成 $`4K_*`$。因此 $`|h|/(h,A)>4K_*`$。给定一个非零整数 $`n`$，若有贡献，设 $`d=r'-r`$，则

```math
 A d-q n=Cghrr's,\qquad h\mid A d-q n .
```

$`d`$ 在长度 $`4K_*`$ 的区间内，而任意两个可用的差相差 $`|h|/(h,A)`$ 的倍数，故只有一个。右边非零，因为频率不同，$`s\ne0`$。若给定整数不是多项式高度，就没有贡献，否则 $`rr'\mid A d-q n`$ 给出约数级个频率对。此证明只要求模 $`q`$ 的条件，且每对还须满足 $`u\mid n`$。所以同一商在全部小分母上合计也只有约数级个三元组 $`(u,r,r')`$。

固定有序频率对时，中心代表与商都已确定，由第 708 轮同样只有约数级个小分母。固定中心代表时直接用该轮式 (1)。于是对上表任意一种选择，按原来的 $`L`$ 归一化，每个位置每层实际禁用的有贡献频率对数平均至多 $`O_\circ(D)`$。这里只数该层的边，不向整圈的其他边再收一份小分母节省。

## 控制总费用

仍记上轮的 $`V=\max_l\sum_U\|B_{l,U}\|_{\rm HS}`$，令 $`W=1+V`$。固定 $`q,t`$ 时，在保留余类中取所有可能的位置作共同包络，数量至多 $`O_\circ(NR_0)`$。对不同小分母不使用的位置补零。每个位置的每个元素都受同一个 $`O_\circ(\epsilon/(N R_0))`$ 控制。由位置柯西及上述平均计数，逐层有

```math
 \frac1L\sum_u\left(\sum_U\|B_{l,U}\|_{\rm HS}\right)^2
 \ll_\circ (NR_0)^2
 \left(\frac{\epsilon}{NR_0}\right)^2 D=1 .
```

对固定层数的最大值也成立。因此 $`\mathcal B W^2\ll_\circ1`$。不要求各模的分母 $`\lambda_P`$ 相同，也没有替换实际的核权。若使用其他已知的费用上界，也可用大于等于 $`1+V`$ 且平均为 $`O_\circ(1)`$ 的权。

## 加权后还需证明什么

对任意大固定阶数 $`m\ge2`$，设 $`C'_m`$ 是删项后原权循环和。一个充分条件为

```math
 \boxed{\mathcal B\, W^{1-m}\Re C'_m\le O_\circ(M).} \qquad (1)
```

写 $`T=\mathrm{tr}((FF^*)^m),\ X=T/W^m`$。将第 705 轮式 (1) 与第 709 轮式 (1) 合用再除以 $`W^m`$。由 $`W\ge1`$ 与 $`V\le W`$，有

```math
 X\le W^{-m}\Re C'_m+ O_\circ\left(
 M+M^{1/(2m)}X^{1-1/(2m)}
 +\sum_{b=1}^m X^{1-b/m}\right).
```

例如上轮的 $`V^b T^{1-b/m}`$ 除后恰为 $`(V/W)^b X^{1-b/m}`$。取非负测度 $`W\,d\mathcal B`$，总质量至多任意小幂。由 (1) 和赫尔德吸收低次幂，得到 $`\mathcal B W X\ll_\circ M`$。再用

```math
 \mathcal B\|FF^*\|_{\rm op}
 \le\mathcal B W X^{1/m}
 \le(\mathcal B W)^{1-1/m}(\mathcal B W X)^{1/m}
 \ll_\circ M^{1/m}.
```

按第 705 轮先选充分大的固定阶数，就能接回局部平方。**式 (1) 尚未证明。** 权随模数和基点变化，不能从未加权的实部上界直接推出它。下一步保留整数商作为边的标签，检验不同位置上重复的商能否用同一组随机符号移出。

[CommonListsB.lean](../lean/CommonListsB.lean) 的 `B33.bcommonlists_average`、`B33.bcommonlists_norm`、`B33.bcommonlists_weight`、`B33.bcommonlists_absorb`、`B33.bcommonlists_center`、`B33.bcommonlists_delta`、`B33.bcommonlists_product`、`B33.bcommonlists_lift` 核验名单费用的柯西、归一化、平均权、低次项吸收、共同代表尺度、固定商决定差与乘积整除、商的名单尺度。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/CommonListsB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
