# 按模倒数排列后分离两份实际相位

**第 676 轮，2026-12-19。** 将[第 675 轮](675-row-strips.md)的第二频率按加法相位重排。模素数区间的长度只给出预期占比。要对实际短盒使用这个占比，还需要估计命中数。下面给出可逐行改变区间的估计。

## 模素数上的区间

仍设 $`c_0>0`$。取 $`a=(h,r,b)`$。逐素数在实际行上给定两个非零域元素 $`u_h,v_h`$，各自每个值的重数至多任意小幂。定义

```math
 s(a)=u_h/r+v_h/b\bmod q,\qquad
 \delta_q=\frac1{HK^2}\sum_{h,r,b}{\bf1}_{s(a)\in I_h}.
```

每个 $`I_h`$ 是模素数加法群中至多 $`M`$ 段循环区间的并，长度至多 $`q\Delta`$，$`M\ge1`$。先证明

```math
 \boxed{\delta_q\ll_\circ \Delta+\sqrt M\,\theta\, D_q^{1/2},
 \qquad \mathbb E_q D_q\ll_\circ1 .} \qquad (1)
```

这里 $`D_q`$ 仅由原盒和素数决定，本篇专指下述加法能量的归一值。允许先给出任意外部数据，再决定两个映射和区间，重数上界须一致。

## 倒数的完整四矩

写 $`S_q(t)=\sum_{r\in I} e_q(t/r)`$。先对全部剩余类正交，

```math
 D_q=\frac1{qK^2}\sum_{t\bmod q}|S_q(t)|^4
 =\frac1{K^2}\#\{1/r+1/b=1/r'+1/b'\bmod q\}.
```

若和在有理数上相等，取值为零时总共只有 $`O_\circ(K^2)`$ 个四元组。非零时给定首对，写和为既约分数 $`A/C`$，另一对满足

```math
 (Ar'-C)(Ab'-C)=C^2.
```

故每对只有约数级个另一对。有理值不同时，清分母的非零差大小至多 $`O_\circ(K^3)`$，每个四元组只有约数级个素因子可用。于是 $`\mathbb E_q D_q\ll_\circ1+K^2/Q\ll1`$，末端的任意小幂损失按原约定保留。这里用的是素数平均，不能据此对每个素数断言相同的常数上界。

## 逐行变化的区间系数

令 $`c_h(j)=q^{-1}\sum_{z\in I_h}e_q(-jz)`$。非零频率以中心代表计，按 $`T\le |j|<2T`$ 二分。每段均有

```math
 \sum_{T\le |j|<2T}|c_h(j)|^2\ll M/T. \qquad (2)
```

若 $`T\le q/8`$，取 $`t=\lfloor q/(8T)\rfloor`$，则 $`q/16\le |j|t\le q/4`$。否则取 $`t=1`$，有 $`q/8 < |j|\le q/2`$。两种情形下 $`|1-e_q(jt)|`$ 都有正常数下界。指示函数与其平移的差支于至多 $`2Mt`$ 个点。用帕塞瓦尔除以 $`q`$，即得 (2)。

展开命中数，零频代价为 $`O_\circ(\Delta)`$。一个非零频段的未归一和为

```math
 \sum_{h,j}c_h(j) S_q(ju_h) S_q(jv_h).
```

每个固定的非零 $`j`$，按 $`h`$ 求和时两个映射的重数均受控。故两和乘积的模平方之和由柯西至多为 $`O_\circ(qK^2D_q)`$。再对 $`h,j`$ 用柯西和 (2)，整段除回后的代价至多

```math
 O_\circ\left(\frac{\sqrt{HM/T}\sqrt{TQK^2 D_q}}{HK^2}\right)
 =O_\circ(\sqrt M\,\theta D_q^{1/2}).
```

合计对数个尺度即得 (1)。不能预先将所有行替换为同一组傅里叶系数。

## 应用于两份四次迹

取 $`\Delta=\rho^2,\ M=\lfloor J_*\rho^2\rfloor`$，其中 $`J_*=K^4/(QH)`$。中心允许的总长度指数为 $`66.6`$，段数指数为 $`5.6`$。全窗有

```math
 \sqrt M\,\theta\le K\rho/H\le\rho^2 B^{-1.74}.
```

因此即使对第一份三元组取上确界，(1) 的素数平均仍给出 $`O_\circ(\rho^2)`$。固定另一份的行，将 $`b`$ 按 $`v_h/b`$ 的最小非负代表排序。固定 $`r`$ 后只平移区间，切片至多 $`2M`$ 段。于是[上轮式 (2)](675-row-strips.md)允许在两份迹的乘积中移出这些位置。

特别取 $`u_h=-v_h=\alpha/h`$，$`\alpha`$ 是固定素数上的公共单位，这就是[第 640 轮](640-row-lift.md)的模素数代表。可要求第二份代表与第一份代表的循环距离大于 $`\lfloor q\rho^2/4\rfloor`$，也可给每行指定多段其他禁区。这一结论用于两份删点后的非负迹。它不自动处理模小分母的整除条件，也没有证明剩余双迹上界。

下一步回到[第 638 轮](638-packed-rows.md)中合计过小分母的单侧平方。那里出现的是两核相关的一次绝对值。检验能否把命中密度放宽到 $`\rho^{2/3}`$，直接控制这部分在实际权下的代价。

[ArcStripsB.lean](../lean/ArcStripsB.lean) 的 `B33.barcstrips_factor`、`B33.barcstrips_difference`、`B33.barcstrips_band`、`B33.barcstrips_product`、`B33.barcstrips_count`、`B33.barcstrips_scale`、`B33.barcstrips_window` 核验定值分解、清分母、频段位移、乘积平方、频段长度消去、尺度恒等式与全窗余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ArcStripsB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
