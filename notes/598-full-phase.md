# 按中点的完整字符值合计

**第 598 轮，2026-12-17。** 保留[第 597 轮](597-middle-phase.md)的小模数。给中点 $`z=(l,m,n)`$，令 $`M_z=qmn`$。以 $`\epsilon=\pm1`$ 定义 $`\theta_z(k,\rho)\bmod M_z`$，满足

```math
 e_{M_z}(\theta_z(k,\rho))=
 e_{qm}(-bn/(glk))\,e_{qn}(-\epsilon bm/(glw)),
 \qquad l^2w\equiv\rho\pmod q .
```

其中 $`e_N(t)=\exp(2\pi i t/N)`$。加号对应实际显式字符，减号另作检验。只给中点允许的标签赋值。模 $`g`$ 的局部平均、分离权仍在原矩阵内，不把它们视为显式字符。

把[第 596 轮](596-joint-square.md)的直和输出按此值合计。对同一输入 $`v`$ 写

```math
 (Zv)_{z,t}=\sum_{k,\rho:\,\theta_z(k,\rho)=t}(Y_{k,\rho}v)_z .
```

本轮得到

```math
 \boxed{\langle\|Z\|_{\rm op}\rangle\ll_\circ U B^{-8.37}.} \qquad (1)
```

符号可以逐中点指定，求和号内部仍是带原相位的矩阵元。

## 两条短同余

由[第 511 轮](511-shared-factor.md)和[第 513 轮](513-shift-range.md)的单位条件，剥离 $`-b/(gl)`$ 合法。给定相位等于给定

```math
 F=n^2\,\overline{k}_{qm}+\epsilon m^2\,\overline{w}_{qn}\pmod{qmn}.
```

两项分别在自己的模数求逆，改变代表不影响上式。模 $`m`$ 确定 $`k`$，模 $`n`$ 确定 $`w`$，因为 $`(m,n)=1`$。模一按空限制。令 $`k=\alpha+m x_1,\ w=\delta+n y_1`$，取小代表，则 $`|x_1|,|y_1|\ll_\circ R=K/L`$。

若 $`F\bmod q`$ 非零，令 $`P=n^2/F,\ R_1=\epsilon m^2/F`$，均在模素数下计算。由 $`(k-P)(w-R_1)=P R_1`$ 得

```math
 \left(x_1+\frac{\alpha-P}m\right)
 \left(y_1+\frac{\delta-R_1}n\right)
 =\frac{P R_1}{mn}\ne0\pmod q .
```

由[第 533 轮](533-carry-peak.md)的平移乘积计数，至多 $`O_\circ(1+R^{4/3}Q^{-1/3})`$ 解。该证明只用两个平移、非零右端以及短盒，整数进位分解不要求平移量小。

若 $`F\bmod q`$ 为零，由[上轮](597-middle-phase.md)的整数提升与互素性，

```math
 k=n^2 t_1,\qquad w=-\epsilon m^2 t_1,\qquad |t_1|\ll_\circ K/L^2.
```

此时仍要用两条短同余。它们分别确定 $`t_1\bmod m`$ 与 $`t_1\bmod n`$，共付 $`O_\circ(1+K/L^4)`$ 种选择。这里允许 $`F`$ 在完整模数下非零。

## 合计与算子上界

给定 $`z`$，列坐标 $`w`$ 确定 $`\rho`$。先对每个相位的原像作柯西。因此 $`\|Z\|_{\rm op}`$ 至多为第 596 轮联合平方和范数的平方根乘以

```math
 O_\circ\!\left((1+(K/L)^{4/3}Q^{-1/3}+K/L^4)^{1/2}\right).
```

以该轮各段的 $`v_0=\beta+e`$ 计算，整个窗口内有

```math
 v_0<-27.09,\qquad v_0+(4\kappa-4\ell-x)/3<-16.74,\qquad
 v_0+\kappa-4\ell<-20 .
```

按原来次序开根、平均即得 (1)。例如中心的非零值计数指数从 $`25`$ 降到 $`31/3`$，零值计数仅为小幂。

若在完整相位值上插入矩阵 $`E_z`$，则 $`Z^*(\bigoplus_z E_z)Z`$ 的算子范数开根后，平均成本至多为 (1) 右侧乘以 $`\sup_{q,z}\|E_z\|_{\rm op}^{1/2}`$。特别可排除 $`B^{16.7}`$ 个指定相位差。若还要同第 595 至 597 轮的零一筛选并用，对新删项在联合标签上直接计两侧度数，仍至多是表长乘以上面的最大原像数，故交集也可控。对任意带符号的 $`E_z`$ 没有断言删项后仍保留其算子范数。

下一步在未删项的两步路径上尝试用正的傅里叶系数作局部化。即便完整相位差不为零，余下的总和也仍需抵消。

[ModFracB.lean](../lean/ModFracB.lean) 的 `B33.bmodfrac_factor`、`B33.bmodfrac_shift`、`B33.bmodfrac_both`、`B33.bmodfrac_zero`、`B33.bmodfrac_window0`、`B33.bmodfrac_window1`、`B33.bmodfrac_window2`、`B33.bmodfrac_window3`、`B33.bmodfrac_window4` 核验平移乘积、进位恒等式、互素合并、零值代入与五组全窗指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ModFracB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
