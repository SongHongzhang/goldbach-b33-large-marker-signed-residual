# 固定原权后只保留行的绝对值

**第 568 轮，2026-12-17。** 另一种四次条件可以先用原权把每个块压成标量。所得条件依赖原权，要对所有允许的权一致成立。好处是在[上轮](567-strip-energy.md)中间的均衡谱段也能按整行去重，而且可以合并正负号。

## 先压缩，再调权

按[第 554 轮](554-shared-row.md)保留非零进位，$`A_{h,h'}`$ 取两端小模数上的矩阵块。可先作[第 565 轮](565-paired-bands.md)的谱段限制。小列对数也可直接按同样方式分谱，只使用正交投影展开的恒等式，不使用中段的删项。

对每个 $`q`$ 固定全部允许权，写 $`c_h=\gamma_h/L`$，其范数至多任意小幂量级。取正整数 $`i,j`$，置

```math
 S_{ij}=\sum_{|h|=i,\,|h'|=j} c_h^* A_{h,h'}c_{h'},\qquad
 D=\sum_{i,j}|S_{ij}|^2 .
```

原二次型是 $`L^2\sum S_{ij}`$。同一个 $`c_h`$ 用在涉及该行的每条边上。因 $`2K<q`$，行绝对值相同时只有整数相等，故 $`S_{ii}=0`$。不将有向谱段矩形假定为厄米阵。

若 $`D>0`$，取

```math
 l_i=1+H\sum_j|S_{ij}|^2/D,\qquad
 r_j=1+H\sum_i|S_{ij}|^2/D,\qquad
 Y_{ij}=S_{ij}/\sqrt{l_i r_j}.
```

行列总权分别为 $`O_\circ(H)`$，故 $`|\sum S_{ij}|\ll_\circ H\|Y\|_{\rm op}`$。空阵全置零。写

```math
 Z=\sum_{i,i',j,j'\ {\rm distinct}}
 Y_{ij}\overline{Y_{i'j}}Y_{i'j'}\overline{Y_{ij'}} .
```

由[第 566 轮](566-block-repeats.md)的重复项比较，$`\|Y\|_{\rm op}^4\le Z+2D^2/H`$。只要

```math
 \frac{\langle D\rangle^2}{H U^4}\ll_\circ B^{-\delta}, \qquad (1)
```

就只需检验 $`\langle\max(0,Z)^{1/4}\rangle\ll_\circ U B^{-\eta}`$，其中 $`\delta,\eta>0`$。仍是先开根再取素数平均，重复项用柯西。

## 乘积截点

设 $`F_1=H^2K^4/Q`$。按同一条边上列对的个数 $`C_q`$ 估算，算子范数至多 $`O_\circ(K C_q\sqrt{\lambda\mu})`$。用第 554 轮列对数二矩，

```math
 \langle D\rangle\ll_\circ F_1\lambda\mu,\qquad
 \frac{F_1^2}{H U^4}=\frac{Q^2 B^{4p}}{HK^4 L^8}=B^{v_0}.
```

[第 513 轮](513-shift-range.md)参数下 $`v_0=2x+4p-d-4\kappa-8\ell`$，中心值为 $`-21`$。故以下条件足以推出 (1)：

```math
 \log_B(\lambda\mu)\le 10.4+11a+7.5c-\gamma/2 .
```

代入后的指数小于 $`-0.14`$。此处 $`\gamma`$ 表示内部公因子的尺度指数。中心若两端均为 $`B^5`$，这个判据达标，而上轮式 (1) 的指数为正。超过截点时，仍可使用以前的条件。

## 不分谱的检验

保留原矩阵。写 $`P_q`$ 为[第 517 轮](517-integer-row.md)的完整和，定义

```math
 e(h,w)=\frac1{K L^2}\sum_k |P_q(h,k,w)|^2.
```

对标量块先在 $`k`$ 上用柯西，再对列对用柯西，两端对称时得到

```math
 D\ll K^2 \sum_{h,h'} C_q(h,h')
 \sum_{w,w'}^* e(h,w)^2 .
```

这里用 $`2e e'\le e^2+e'^2`$。星号仍按完整非零进位列对计，单位条件保留在 $`P_q`$ 中。限制到 $`C_q\asymp T`$ 后，按[第 559 轮](559-short-normal.md)的本原列对和延拓数计重，除以 $`F_1`$ 的平均至多

```math
 \ll_\circ \frac1E\left\langle\sum_{h,a}d_q(h,a)
 \frac1T\sum_{0<|t|\ll_\circ T}e(h,at)^2\right\rangle,\qquad
 E=H^2(K/T)^2/Q.
```

这里 $`a`$ 为本原列坐标。下一步先估计完整第二列上的能量高矩，再检查延拓计重的损失。标量四次矩形仍未证明。

[ScalarBandB.lean](../lean/ScalarBandB.lean) 的 `B33.bscalband_ratio`、`B33.bscalband_repeat`、`B33.bscalband_mix`、`B33.bscalband_both`、`B33.bscalband_budget` 核验标量归一化、重复项吸收、双端平方比较、乘积比较及乘积截点。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ScalarBandB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
