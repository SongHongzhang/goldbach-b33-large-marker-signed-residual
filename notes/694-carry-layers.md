# 两个乘积的整数差可以避开多个区间

**第 694 轮，2026-12-20。** [第 693 轮](693-packet-sieve.md)的禁用关系可以依赖两乘子，只需在选择大素数之前固定。这里用它控制非零进位的大小。行和乘子靠近零都可能使整数差变小，合计这两种影响只损对数。

## 位置对按乘子分别计数

沿用上轮所有记号。将该轮式 (1) 换为

```math
 \sum_{a,b\in\mathcal D,\ a\ne b}|\mathcal F_{ab}|
 \ll_\circ N^2(HK)^2 B^{-\rho}. \qquad (1)
```

逐对给定有序位置关系 $`\mathcal F_{ab}`$，不依赖 $`q`$。每项的非零整数差仍只遇到约数级个素数，因此上轮新增禁用总数的证明直接给出相同的坏位置比例一阶平均。其余移出和开根不变。可以合并满足 (1) 的对数个条件。

## 独立指定区间

令

```math
 M=K B^{-\rho},\qquad T=N^2H^2K B^{-\rho}.
```

对每个 $`a,b,h,l`$，任给至多 $`O_\circ(M)`$ 个实区间，总长至多 $`O_\circ(T)`$。将满足

```math
 b^2 h^2 w-a^2 l^2 v\quad\text{落在这些区间内}
```

的全部位置对列为 $`\mathcal F_{ab}`$。给定两行和两乘子，写 $`U=\max(|bh|,|al|)`$。先选系数较小的那一列，另一列的整数步长就是 $`U^2`$，所以两列合计至多 $`O_\circ(K(M+T/U^2))`$。这一步不需要两个乘积平衡。

因行和乘子均非零，

```math
 \sum_{a,b,h,l} U^{-2}
 \le \sum_{a,b,h,l}\frac1{|abhl|}\ll_\circ 1.
```

公共盒的端点及乘子上限都是 $`B`$ 的固定次幂以内，四份调和和只损对数。故总计至多 $`O_\circ(N^2 H^2 KM+KT)`$，恰满足 (1)。若逐段先用最小的行长统一代替 $`H`$，就失去了这一点。

## 对进位的含义

全窗 $`e<5.13`$ 且 $`\kappa-\rho>10`$，所以可把其中一个区间取成 $`[-T,T]`$。结合[第 692 轮](692-square-shifts.md)的整数等式排除，余下交叉项的每一对实际原像都有

```math
 b^2 h^2 w-a^2 l^2 v=Jq,\qquad
 |J|>T/q\gg B^{2m_0+2d+\kappa-\rho-x}=B^{m_0+d-e}.
```

中心 $`M,T`$ 的指数依次为 $`15.05,145.25`$，进位下限指数为 $`60.25`$。这些是对新乘子表的支撑限制。尚须估计第 693 轮逐位置权的实部和。区间指定的是整数差，除以素数以后区间也随之缩放，不能据此任意逐素数指定进位集合。

下一步固定非零进位与两列，考察二元二次方程的原始解能否按模根和坐标大小计数。

[CarryLayersB.lean](../lean/CarryLayersB.lean) 的 `B33.bcarrylayers_max`、`B33.bcarrylayers_width`、`B33.bcarrylayers_scale`、`B33.bcarrylayers_window`、`B33.bcarrylayers_center` 核验两步长比较、区间长度、计数合并、全窗及中心指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/CarryLayersB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
