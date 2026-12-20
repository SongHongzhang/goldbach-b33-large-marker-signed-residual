# 模倒数的均匀项与过密区间

**第 721 轮，2026-12-20。** 对单位系数，[第 720 轮](720-dense-residues.md)的区间长度可以再放大 $`B^\nu`$ 倍。具体地，设 $`Z=QL`$，模数记为 $`m=qu\asymp Z`$，仍用 $`M=B^{p+0.10}`$。此处 $`m`$ 不表示循环阶数。选择与 $`q,u`$ 无关的有理数 $`A_1/C_1`$ 作为共用筛选系数，其中 $`C_1>0`$。设有固定 $`\sigma>0`$ 使

```math
 C_1K^2\le Z B^{-\sigma},\qquad
 M|A_1|K\le Z^2 B^{-\sigma}. \qquad (1)
```

两整数非零且为所用模数的单位。则可以对两条边的模倒数差标签避开任意指定的差区间，长度为

```math
 \boxed{\lfloor Z/M\rfloor .}
```

中心长度指数为 $`68.9`$，对应每段平均约 $`K/M`$ 个频率。中心 (1) 对分母和分子分别留出指数 $`16`$ 和 $`124.9`$ 以下的范围，均须有固定正余量。这覆盖系数一，不能据此套用任意高度的原相位参数。

## 先估计非零频率

令 $`I`$ 为全体非零有符号短频率 $`|r|\le K_*`$，其中 $`K_*\ll_\circ K`$。只看模 $`m`$ 可逆的 $`C_1r`$，写

```math
 S_j(m)=\sum_{r\in I,\ (C_1r,m)=1} e_m(jA_1\overline{C_1r}).
```

先证明对任意固定 $`C>0`$，

```math
 \frac1Z\sum_{q,u}\sum_{1\le j\le CM}|S_j(qu)|^2
 \ll_\circ MK . \qquad (2)
```

此处不放入实际权，只用满盒检验哪里过密。每个模数的分解次数至多约数级。平方非负，可先放宽到所有整数模数，乘固定光滑非负紧支权 $`\chi(m/Z)`$，在所需的正区间上至少为一，支撑远离零。这样的权例如可由开区间内的 $`\exp(-1/((x-a)(b-x)))`$ 在外部补零再乘常数得到。以下才展开平方。

## 互反与完整周期

固定 $`r,t`$，令 $`d=(|r|,|t|),\ r=d a,\ t=d b`$，故 $`(|a|,|b|)=1`$。写

```math
 L_0=C_1d|ab|,\qquad v=L_0/(C_1r)-L_0/(C_1t).
```

$`(v,|ab|)=1`$，因为 $`v=\mathrm{sgn}(ab)(b-a)`$。对单位有

```math
 \frac{\overline{C_1r}}m\equiv
 -\frac{\overline m}{C_1r}+\frac{1}{mC_1r}\pmod1 ,
```

由贝祖等式立即得到，负频率同样适用，右端逆元可取模 $`L_0`$ 的同一代表。因此一项对模数的和是周期函数

```math
 P(m)=\mathbf1_{(m,L_0)=1} e_{L_0}(-jA_1 v\overline m)
```

乘光滑函数

```math
 w(m)=\chi(m/Z)\,e\left(\frac{jA_1}{C_1m}(1/r-1/t)\right)
```

后求和。模一时周期函数取一。

在模 $`L_0`$ 上展开 $`P`$ 的归一化有限傅里叶级数。各系数至多一。用 $`\Delta`$ 表示向前差分。对每个固定正整数 $`k`$，由支撑及链式法则，

```math
 \frac1Z\sum_m|\Delta^k w(m)|\ll_k
 \left(\frac{1+M|A_1|(|r|^{-1}+|t|^{-1})/(C_1 Z)}{Z}\right)^k .
```

确实，差分可写为在单位立方体上积分移位后的 $`k`$ 阶导数。括号乘 $`L_0`$ 至多常数倍

```math
 C_1K_*^2/Z+M|A_1|K_*/Z^2\ll B^{-\sigma/2},
```

最后用 (1)。每个非零傅里叶频率的指数和反复移位相减，除以 $`|1-e(j'/L_0)|^k`$，其倒数至多 $`O(L_0^k)`$。故非零频率合计可省下任意固定幂，只须在求和前取足够大的固定 $`k`$。

## 零频率按公因子合计

零频率是单位类上的完整和除以 $`L_0`$。取逆置换单位类，展开互素指示再正交，该系数为

```math
 \frac1{L_0}\sum_{s\mid(L_0,jA_1v)} s\,\mu(L_0/s).
```

因而模长至多 $`O_\circ((L_0,jA_1v)/L_0)`$，用 $`|ab|\mid L_0`$ 及 $`(v,|ab|)=1`$，又至多 $`O_\circ((|ab|,jA_1)/|ab|)`$。对 $`j`$ 合计，用

```math
 (n,jA_1)\le(n,A_1)(n,j),\qquad
 \sum_{1\le j\le CM}(n,j)\le
 \sum_{s\mid n}s\lfloor CM/s\rfloor\ll_\circ M .
```

每个 $`d`$ 上对有符号 $`a,b`$ 的总和至多任意小幂乘

```math
 M\left(\sum_{1\le h\le K_*}\frac{(h,A_1)}{h}\right)^2\ll_\circ M .
```

最后把公因子放宽到所有正因子之和，每个 $`A_1`$ 的正因子只付一次调和和。合计 $`d\le K_*`$ 即得 (2)。这里的周期零频率与下面局部计数的常数项是两次不同的展开。

## 只移出超过均匀质量的部分

对固定 $`m`$，在单位圆上放置 $`y_r=A_1\overline{C_1r}/m\bmod1`$，只用上面可逆的指标，共 $`n_m\ll_\circ K`$ 个。取 $`J=\lceil M\rceil`$，写

```math
 F_J(y)=\frac1J\left|\sum_{j=0}^{J-1}e(jy)\right|^2,\qquad
 P_m(y)=\sum_r F_J(y-y_r).
```

将圆等分为 $`8J`$ 段。若某段有 $`t`$ 个点，则在该段上 $`P_m\ge Jt/2`$，因为同段相位的实部至少 $`1/\sqrt2`$。设 $`Jt>4n_m`$ 的段为重段。其上 $`P_m-n_m\ge Jt/4`$，所以该段对下式左端的贡献至少为 $`Jt^2/128`$，

```math
 \int_0^1|P_m(y)-n_m|^2\,dy
 =2\sum_{1\le j < J}(1-j/J)^2|S_j(m)|^2 .
```

等式只用几何和按差计数与有限正交。为了不要求 $`n_m`$ 有下界，实际只移出 $`Jt>4\max(n_m,K)`$ 的段内所有点。每段费用至少 $`Kt/32`$。因此 (2) 给出移出点数除以 $`K`$ 后的模数平均至多

```math
 O_\circ(M/K)=O_\circ(\epsilon)\ll B^{-\nu}
```

（小幂损失取小于两指数的间隔）。[第 720 轮](720-dense-residues.md)式 (2) 可以支付。其余段每段至多 $`O_\circ(K/M)`$ 个点，任意长度 $`Z/M`$ 的模区间只跨常数个段。固定两端之一，平移和变号保持这个上界。于是[第 719 轮](719-pair-labels.md)的筛选适用。平均密度的尺度只指满盒的频率数与段数之比，未声称各段都有同样多的点。

余下循环和仍待证明。下一步检查随行变化的实际相位能否通过保留行平均，绕开 (1) 对分子高度的限制。

[InverseDensityB.lean](../lean/InverseDensityB.lean) 的 `B33.binversedensity_reciprocal`、`B33.binversedensity_pair`、`B33.binversedensity_tail`、`B33.binversedensity_phase`、`B33.binversedensity_center` 核验互反的贝祖恒等式、差分系数、过密段的平方费用、光滑权尺度与中心范围。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/InverseDensityB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
