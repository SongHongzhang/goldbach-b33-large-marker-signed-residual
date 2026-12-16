# 两个大素数之差的立方

**第 337 轮，2026-12-16。** [上轮](336-fiber-sieve.md)以大素数坐标的均方控制移位。回到指定的 $b=\pm n/w$，先估计靠近小分母有理数的点，再把剩余问题放回完整频率上作一次不同的平方。这次配对两个大素数。以下是纸面归约。

## 指定移位可以舍去哪些加性频率

沿用 $T=XYN,\ r=qj,\ A_q=b/j^3\bmod q$ 与上轮的 $P_q$。定义归一化二阶和

```math
\mathcal K_m(z)=m^{-1/2}\sum_{x\bmod m}^*e_m(x+z/x).
```

完整三重和记为 $S_q$，此处的 $j$ 固定。由[第 328 轮](328-dual-slope.md)的局部变换，因原乘积都是模 $q$ 单位，可将大素数核在零点处保留原值 $1/q$。故有精确等式

```math
S_q=\frac1{\sqrt q}\sum_{h=1}^{q-1}
\mathcal K_q(A_q/h)P_q(h/q).
\qquad (1)
```

确实，按 $t$ 作变换时取 $e_q(-ht)$，于是 $uv=A_q/h$，零频为零。对任意逐模指定的至多 $qB^{-5.2+o(1)}$ 个 $h$，由 Weil 界和上轮 (2)，这些项对 $Q^{-1}\sum_q |S_q|/(qj)$ 的代价至多

```math
B^{o(1)}\left(B^{-5.2}\frac{T}{Qj^2}\right)^{1/2}
\ll B^{-0.099}.
```

允许逐模光滑权时先按上轮末节展开。特别地，可删去所有满足下式的点

```math
\exists\,1\le m < q,\qquad
m\left\lVert \frac{mh}q\right\rVert_{\mathbb R/\mathbb Z}
\le B^{-5.2}.
```

固定 $m$ 时 $mh$ 走遍非零类，至多命中 $2q B^{-5.2}/m$ 次。上轮最短向量过短的段全部在内，那里取 $m=jd\ll jT/Q$，左侧至多 $2j^2 T/Q^2$。

## 改用共同乘积取平方

为了保留完整变换，以下直接用全部 $h$。取共同光滑权后写 $c_t$ 为 $t=xyl$ 的系数。固定一个实非负光滑紧支窗 $W$，在这些 $t/T$ 上至少为一。设 $|\gamma_q|\le1$ 任意，可依赖 $j$，也可用零限制允许的大素数。定义

```math
E_j=\sum_{e\bmod j}^* \sum_{t\in\mathbb Z} W(t/T)
\left|\sum_{q\equiv e\bmod j}\gamma_q K_q(A_q t)\right|^2 .
```

小模数核在每个 $e$ 内相同。对 $e,t$ 使用柯西，另一因子由上轮的立方映射重数和乘法 Parseval 控制，

```math
\left|\sum_q\gamma_q S_q\right|^2
\le E_j\sum_{e,t}|c_t K_j^*(bt/e^3)|^2
\ll B^{o(1)}jT E_j .
\qquad (2)
```

这里 $e$ 只取单位。故只需 $E_j\ll (Q^4j/T) B^{-\delta}$，取相位时将 $Q/q$ 也放入 $\gamma_q$。若对某个中心邻域和某个 $\delta>0$ 一致成立，可先恢复逐模光滑权，再按 $j$ 和真实分母合计，走[第 303 轮](303-rational-residue.md)的归约。对角 $q=q'$ 至多 $O(QT)$，因为 $T\gg q$，完整周期上大素数核的平方和为 $O(q)$。这一项比预算省超过 $B^{41.99}$ 的因子。

## 把两处核写成一个核

取 $q\ne q'$ 且 $q\equiv q'\bmod j$。写 $c=(q-q')/j$， $m=qq'$，变换 $\widehat W$ 用负号。对 $t$ 泊松后，第 $d$ 个频率的完整和是

```math
\sum_{z\bmod m} K_q(A_q z)
\overline{K_{q'}(A_{q'} z)}e_m(dz).
```

若 $(d,m)>1$，至少有一侧为零频，和为零。否则按中国剩余定理及 (1) 的计算，提出 $\sqrt m$ 后得到

```math
\mathcal K_q(-bq'/(j^3d))\,
\mathcal K_{q'}(bq/(j^3d))
=\mathcal K_m(bc^3/d).
\qquad (3)
```

右侧的局部参数依次为 $bc^3/(dq'^2)$ 和 $bc^3/(dq^2)$，因为将二阶和的局部变量各除以另一素数。再用 $jc\equiv-q'\bmod q$ 及 $jc\equiv q\bmod q'$，即得两个符号。这里第一次出现的负号来自正号加性频率，另一处因共轭反转。若在 (1) 中按 $h/q-h'/q'$ 配对，泊松约定对应 $d=h'q-hq'\bmod m$。

## 剩余的单侧上界

写 $H=Q/j,\ D=Q^2/T$，指数约为 $74,58$。设星号限制

```math
H B^{-5.2} < |c|\le H,\qquad
D B^{-5.2} < |d|\le D B^{0.01},\qquad
(|c|,|d|)\le B^{5.2}.
```

只须证明对某个固定 $\delta>0$ 有

```math
\boxed{\Re\sum_{q,q',d}^{*}
\gamma_q\overline{\gamma_{q'}}
 \frac{T}{\sqrt{qq'}}\widehat W\left(\frac{dT}{qq'}\right)
 \mathcal K_{qq'}\left(\frac{bc^3}{d}\right)
\ll \frac{Q^4 j}{T} B^{-\delta}.} \qquad (4)
```

只取同类的大素数对，分式用模 $qq'$ 的逆元。高频尾由任意阶分部积分处理。其余 $d$ 均小于 $q,q'$ 的较小者一个固定幂次，故非零就可逆。

计数时固定 $q,c$ 至多有一个 $q'$。对 $(c,d)$，两个下截点删去的对数至多为 $O(HD B^{-5.19})$。大公因子部分按同时整除的整数 $g>B^{5.2}$ 求和，也至多为 $O(HD B^{0.01}\sum_g g^{-2})$，其中和只取这些 $g$。由 (3) 和两个素模 Weil 界，删项总代价至多为

```math
O\left(Q\cdot HD B^{-5.19}\cdot T/Q\right)
=O\left(\frac{Q^3}{j}B^{-5.19}\right)
\ll\frac{Q^4j}T B^{-0.18}.
```

对全和只取绝对值，用 $\widehat W$ 的衰减，得到 $O(Q^3/j)$。与预算之比正好是 $T/(Qj^2)$，中心指数为 5。式 (4) 仍待证。下一步检验固定 $c$ 后，能否利用 $qq'=q(q-jc)$ 和参数 $bc^3/d$ 的共同结构。要保留可变的 $\gamma_q\overline{\gamma_{q'}}$，不能直接假设素数对的权光滑。

[PrimeGapTrace.lean](../lean/PrimeGapTrace.lean) 的 `B33.gap_cube_left`、`B33.gap_cube_right`、`B33.gap_scale`、`B33.gap_sparse`、`B33.gap_height` 核验两处立方同余、局部缩放、稀疏集柯西和指数预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/PrimeGapTrace.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
