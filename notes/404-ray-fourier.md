# 把四个射线权换回同一个整数

**第 404 轮，2026-12-17。** [上轮](403-negative-ray.md)把局部积分写成中心化二阶和的乘积。这里直接在这个表达上作一次傅里叶反演。先保留单个径向输入，再对原目标的两种频率符号合计。以下是纸面恒等式与误差界。

## 单份输入的核

记 $q=up$， $r_1=n/(M\sqrt q)$， $D=r_1/Y$， $L'=q/D$。沿固定角度 $U/V=(u/p)^3$，按上轮的 $\mathcal C_{ij}$ 定义

```math
w_{ij}(v)=\frac{\mathcal C_{ij}(U,V)}{vY^m},
\qquad r=\sqrt{UV}=Y/v,\quad v>0.
```

在负半轴按奇偶性 $(-1)^m$ 延拓，零点取零。这个函数有固定紧支集和一致有界的前 36 阶导数。

事实上，设 $J_0(t)=J_{\ast}(t+D_{up}/2,t-D_{up}/2)$，它的支集在固定紧集。由[第 402 轮](402-positive-ray.md)的径向因子，

```math
\int_{\mathbb R} J_0(t)e^{2at}dt=0,\qquad a=0,1,\ldots,19 .
```

在[第 370 轮](370-abel-angle.md)的积分中置 $\sin\theta=v e^t$。当 $v$ 充分小时，第一种积分为 $2\int J_0(t)(1-v^2e^{2t})^{-1/2}dt$，第二种除以 $r^2$ 后再在积分内乘 $2-v^2e^{2t}$。二者在零的前二十个偶次系数全为零。故 $w_{ij}$ 在正半轴近零是 $v^{39-m}$ 乘一致光滑函数，足够作上述延拓。在远离零的固定紧区间，用原角变量微分，不遇根式端点。支集上界来自 $\sin\theta\le1$。

用[第 398 轮](398-periodic-diagonal.md)的 $F(l)$ 和负号傅里叶变换，单对素数在上轮末式中的主项为

```math
\boxed{\frac{2(-1)^iY^m}{Mq}
 \sum_{l\in\mathbb Z} F(l)\widehat w_{ij}(l/L').}\qquad (1)
```

证明时，先把正 $d$ 补为双向，除以二。有限变换给出两个中心化和的乘积为 $(-1)^i\widehat F(d)$，与 $w_{ij}$ 同奇偶。再用

```math
\sum_l F(l)\widehat w_{ij}(l/L')
 =\frac1D\sum_d\widehat F(d) w_{ij}(d/D).
```

两边绝对收敛。由[第 371 轮](371-polar-slice.md)的 $R_0=n/(MQJ)$，将原长度记为 $T_0$， $J=Q^2/(PT_0)$，有

```math
L'=\frac{Mq^{3/2}Y}{n}
=PT_0 \left(\frac{\sqrt q}{Q}\right)^3\frac{Y}{R_0}.
```

这个长度随径向片变化。不能把所有输入的 $Y/R_0$ 当作一。

## 合成指定的权后

现在直接在[第 359 轮](359-ratio-cutoff.md)的目标和上比较，避免对无限合成逐项使用 (1) 的尾界。写 $L_0=PT_0$， $b=\epsilon n/w$， $\epsilon=\pm1$。取双向频率 $d\ne0$，把两个二阶和的符号定为 $t=-\epsilon \mathrm{sgn}(d)$， $s=\epsilon \mathrm{sgn}(d)$，对应素数 $u,p$。实权为 $(|d|/J)\widehat W(dL_0/q)$，沿用该轮的截断。写 $S_u$ 为未归一化二阶和。除去素数权，对应表达是

```math
\frac1{MqJ}\sum_{d\ne0}\widehat W(dL_0/q)
 S_u(-\epsilon np/(Md))S_p(\epsilon nu/(Md)).\qquad (2)
```

这里先保留 $(d,q)=1$，去掉上端截断的误差为任选次幂小。令 $K_u$ 表示[第 337 轮](337-prime-gap-trace.md)的归一化三阶和，在零取 $1/u$。定义 $F_\epsilon(l)=K_u(\epsilon nl/M)\overline{K_p(\epsilon nl/M)}$。这是将两端各自的两个奇偶投影还原，使用未减中心的版本。对 $d$ 取**正号**有限变换，模 $u$ 处的正交条件是两单位之积等于 $-\epsilon np/(Md)$，模 $p$ 处因共轭得到 $\epsilon nu/(Md)$。在 $(d,q)>1$ 时变换为零。故 (2) 恰为

```math
\frac1{MqJ}
 \sum_{d\in\mathbb Z}
 \widehat W(dL_0/q)\sum_{l\bmod q} F_\epsilon(l)e_q(dl)
=\frac{1}{M Q^2}\sum_{l\in\mathbb Z} W(l/L_0)F_\epsilon(l).\qquad (3)
```

这里用 $JL_0=Q^2$。若 (2) 中先减去偶投影的中心，乘积的变化为 $O(1)$，又 $\sum_d|\widehat W(dL_0/q)|\ll J$，对同一模类合计的代价至多 $O(H^2/(MQ^2))$。因此改变中心无法单独给出所需节省。

式 (3) 正是[第 339 轮](339-prime-shear.md)零附加相位时的矩阵元再除以 $MQ$。它只用于 $u\ne p$。保留两种频率后，长度为 $B^{153.7}$ 的中心值，仍比 $QH$ 小 $B^{5.3}$ 倍。下一步考察当频率在 $u$ 或 $p$ 处为零时，利用这些未指定值能否缩短共同整数支集。

[RayFourier.lean](../lean/RayFourier.lean) 的 `B33.ryfo_measure`、`B33.ryfo_tail`、`B33.ryfo_length`、`B33.ryfo_parity`、`B33.ryfo_crt`、`B33.ryfo_total`、`B33.ryfo_gap` 核验换元、零点阶数、长度、奇偶乘法、两组投影和总因子。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RayFourier.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
