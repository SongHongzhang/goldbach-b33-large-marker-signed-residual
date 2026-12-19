# 同一个短盒的四份乘法变换可以同时截断

**第 662 轮，2026-12-19。** 回到[第 641 轮](641-column-trace.md)未筛选的四次迹。把两个短盒同时补成同一个有符号整盒，对四个位置使用同一份截断后的实权。素数平均中引入八次矩的倒数，最后用柯西恢复原来的平均。这是一条独立充分条件，不沿用[第 661 轮](661-inner-projection.md)的相容筛和外层中段。

## 一个带权上界

使用[第 643 轮](643-spectral-tail.md)参数窗及公共有理单位。令 $`f={\bf1}_{0 < |k|\le K_0}`$，其中 $`K_0\ll_\circ K`$ 固定，覆盖所有素数上的两个短盒。看作非零模素数类上的函数。写

```math
 N=q-1,\quad \widehat f(\lambda)=\sum_k f(k)\bar\lambda(k),\qquad
 D_q=1+\frac1{qK^4}\sum_{\lambda\ne1}|\widehat f(\lambda)|^8 .
```

[第 654 轮](654-ratio-sieve.md)给出 $`\mathbb E_q D_q\ll_\circ1`$。取[第 658 轮](658-rectangle-modulation.md)的 $`\Phi,R=\lceil B^r\rceil`$，取两版之一

```math
 (r,m)=(27,42.51)\quad\text{或}\quad(x-d-0.05,38.30).
```

定义 $`a`$ 的乘法变换。只保留下列范围内的非主特征，其余系数归零。

```math
 \sqrt K B^{-m/2} < |\widehat f(\lambda)| < \sqrt K B^{m/6}.
```

令 $`F_{kw}=\mathcal K_q(\alpha^2/(h^2kw))`$，$`\alpha=b/g`$。用非零剩余类作四个指标，定义

```math
 V_h(l,l';s,s')=\sum_{k,k',w,v} l(k)l'(k')s(w)s'(v)
 F_{kw} F_{k'w} F_{kv} F_{k'v},\qquad V_h(l)=V_h(l,l;l,l).
```

所需的新条件为**带符号单侧上界**

```math
 \boxed{\mathbb E_q\frac1{D_q}\sum_{h\ne0}\frac{\Phi(h)-1}{R} V_h(a)
 \ll_\circ Q K^3 B^{-27}
 \quad\Longrightarrow\quad
 \mathbb E_q A_{\rm orig}^2\ll_\circ B^{-p-0.10}.} \qquad (1)
```

左侧待证。虽然 $`a`$ 实且偶，它可取负值，未假设 $`V_h(a)`$ 非负。只有原盒的 $`V_h(f)`$ 用于缩回实际行。

## 截断余项的平方

令 $`c=f-a,\ t=\|c\|_2^2`$。小系数直接计数，大系数用八次方除以下截点的六次方，主特征另算。由帕塞瓦尔，

```math
 t\ll_\circ K B^{-m} D_q+K^2/Q\ll_\circ K B^{-m}D_q,\qquad
 t\le\|f\|_2^2,\quad \sum c=\sum f.
```

这里 $`\kappa-x < -42.51`$。对 $`l=f,c`$ 记 $`C_l(w,v)=\sum_k l(k)F_{kw}F_{kv}`$，依赖 $`h`$。令 $`\omega=\Phi/R`$ 或 $`1/R`$，两者均在零和一之间且总和至多 $`q/R`$。有

```math
 \sum_{h\ne0}\omega(h) C_c(w,v)^2
 \ll_\circ q t+{\bf1}_{w=v} qK^2/R . \qquad (2)
```

确实，作 $`z=\alpha^2/h^2`$，在两核乘积中减去 $`{\bf1}_{w=v}`$。[第 660 轮](660-root-convolution.md)的异列公式和[第 630 轮](630-kernel-isometry.md)的同列公式使剩余的每个乘法变换系数均为 $`O(\sqrt q)`$，包括主特征。与 $`c`$ 作群卷积后，完整平方和至多 $`O(qt)`$。每个 $`z`$ 至多有两份原像。常数部分用 $`\sum c\ll_\circ K`$ 和权的总和。用 $`f`$ 代替 $`c`$ 时同理，把 $`t`$ 换为 $`\|f\|_2^2`$。

## 逐项核算四个位置

令 $`U_l=\sum_h\omega(h)V_h(l)`$。展开 $`U_a`$ 中四个 $`f-c`$。用方形的对称性归并。

- 两个 $`c`$ 在同侧，另侧为 $`f,f`$。记此非负量为 $`J`$。由 (2) 合计得 $`J\ll_\circ qtK^2+qK^3/R`$。只有一个 $`c`$ 时，把 $`C_f C_c`$ 按 $`h,w,v`$ 用柯西，每份至多 $`\sqrt{U_f J}`$。
- 两侧各一个 $`c`$。固定两个带 $`f`$ 的指标 $`k,w`$。此时两份 $`c`$ 分别乘上 $`F_{k'w},F_{kv}`$，以 $`F_{k'v}`$ 为矩阵作双线性求和。由[完整正交](651-mid-orth.md)矩阵算子范数至多 $`\sqrt q`$，核逐点有界，故总计 $`O_\circ((q/R)K^2\sqrt q\,t)`$。
- 三个或四个 $`c`$。从同侧两个 $`c`$ 求出 (2)，另侧取绝对值。用 $`\|c\|_1\le\sqrt{qt}`$，分别得到 $`O_\circ(qtK\sqrt{qt})`$ 和 $`O_\circ(q^2t^2)`$，另各有对角代价 $`O_\circ(qK^3/R)`$。对角只需 $`\sum|cf|\le\sqrt t\|f\|_2`$ 或 $`\sum c^2=t`$。

记 $`u=t/K`$。合并后

```math
 |U_a-U_f|\le 4\sqrt{U_f J}+\mathcal E_q,\qquad
 \frac{\mathcal E_q+J}{qK^3}
 \ll_\circ \frac1R+u+\frac{\sqrt Q}{R}u+
 \sqrt{\frac QK}u^{3/2}+\frac QK u^2.
```

把误差除以 $`D_q`$，再对素数平均。由于 $`D_q\ge1`$ 且平均至多任意小幂，右边中 $`u,u^{3/2},u^2`$ 分别可以换为 $`B^{-m},B^{-3m/2},B^{-2m}`$。关键指数是

```math
 x/2-r-m,\qquad (x-\kappa)/2-3m/2,\qquad x-\kappa-2m .
```

两版在全窗均严格小于 $`-27`$。若无分母，最后一项会用到尚未得到的 $`D_q`$ 二矩。

## 消去零频与恢复平均

对 $`\omega=1/R`$，由 (2) 的 $`f`$ 版得 $`U_f\ll_\circ qK^3/R`$，故 $`\mathbb E_q |U_a|/D_q\ll_\circ QK^3 B^{-27}`$。加回这一零加法频率后，(1) 左侧给出 $`\omega=\Phi/R`$ 时 $`\mathbb E_q U_a/D_q`$ 的同一单侧上界。由 $`4\sqrt{U_fJ}\le U_f/2+8J`$ 移项，得到

```math
 \mathbb E_q \frac{U_f}{D_q}\ll_\circ QK^3 B^{-27},\qquad
 \mathbb E_q\sqrt{U_f}\le
 \sqrt{\mathbb E_q D_q}\sqrt{\mathbb E_q(U_f/D_q)} .
```

实际行上 $`\Phi/R\ge1/4`$。两侧取子矩阵都不增加四次 Schatten 范数，故原行上的未归一四次迹合计至多 $`4U_f`$。按[第 638 轮](638-packed-rows.md)先移同频率与整除例外，合计小分母后在每个素数内用柯西。于是

```math
 \mathbb E_q A_{\rm orig}^2
 \ll_\circ K^{-1}+H^{-1}
 +\frac{\mathbb E_q\sqrt{U_f}}{L\sqrt{HK^4}} .
```

末项的指数加回 $`p`$ 为 $`p-\ell+(x-d-27-\kappa)/2`$，由第 658 轮全窗核验即得结论。下一步把四个核都展开成高斯和平方，检查截断后四个位置的相容条件及特殊项。

[TwoClipB.lean](../lean/TwoClipB.lean) 的 `B33.btwoclip_large`、`B33.btwoclip_absorb`、`B33.btwoclip_weight`、`B33.btwoclip_terms`、`B33.btwoclip_window` 核验大值截断、单余项吸收、带权柯西恒等式、混合项归一化和全窗指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/TwoClipB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
