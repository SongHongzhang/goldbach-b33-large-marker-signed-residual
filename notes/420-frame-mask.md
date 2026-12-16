# 把所有表示条件移到固定素数一端

**第 420 轮，2026-12-17。** 用[上轮](419-gap-band.md)的 $C,H,M,E,D_0$，仍在最大伸缩的原平方上工作。上轮对第二端删投影时，表示条件和另一素数处的核放在一起。这里把表示条件全部移到第一端，获得对第二端核本身的删选。代价是改用共同的列调制和整个差商区间。

## 同余和区间

固定允许的 $u$。令 $I=[-H,H]\cap\mathbb Z$。给定 $0 < |m|\ll M$，记 $q=|m|$。按[第 412 轮](412-frame-multiplicity.md)写

```math
 w=(s,t),\qquad d=(x,y),\qquad w'=w+jd,\qquad sy-tx=m .
```

要求两个短向量在原矩形内， $(s,t)=1$。由[第 410 轮](410-frame-shear.md)的计数，这样的 $(w,d)$ 至多 $B^{o(1)}M$ 个。每个选择给出

```math
 a=(uy-ct)/m,\qquad b=(cs-ux)/m .
```

把 $w$ 补为整数基，得唯一 $h\bmod q$ 满足 $d\equiv hw\bmod q$。两式同时为整数恰要求 $c\equiv hu\bmod q$。长矩形上界又给出 $c$ 的一个区间。满足同余时 $a,b$ 自动非零，因为 $as+bt=u$，而坐标绝对值均小于 $u$。区间内赋予权 $e(-j(\xi x+\eta y))$。在应取的同余类上合计为 $A_m(c)$。这里暂不要求 $p=u+jc$ 为允许素数。

在每个余类 $b_0\bmod q$ 内，按区间指示函数之和定义 $f_{b_0}(c)$，**暂不**要求 $c\equiv b_0$。区间先交 $I$。有

```math
 A_m(c)=f_{c\bmod q}(c),\quad
 \max_{b_0,c}|f_{b_0}(c)|\ll r,\quad
 \sum_{b_0}{\rm Var}(f_{b_0})\ll B^{o(1)}M . \qquad (1)
```

变差按整数逐点取，区间外补零，最后一式只数两个端点。为证中式，将 $c$ 移到最近的 $c'\equiv b_0\bmod q$，所有参与的 $a,b$ 分别至多变化 $|t|,|s|$，在放宽固定倍数的矩形中仍成立。现在 $u,c',m$ 固定，直接用第 410 轮的重数证明。不同的 $(a,t)$ 都满足 $am\equiv-c't\bmod u$ 且互素，故仅有界多种。其余坐标由剪切给出 $O(r)$ 种选择，因为 $uy=am+c't$ 固定 $y$，再由 $m$ 恢复 $x$。这一步只需 $u$ 为素数。

## 一列所需的频率开销

断言存在实频率展开，在 $I$ 上满足

```math
 A_m(c)=\sum_\nu a_{m,\nu}e(\nu c),\qquad
 \sum_\nu |a_{m,\nu}|\ll B^{o(1)}\sqrt{rM}. \qquad (2)
```

取二的幂 $L\asymp H$ 且 $L>2|I|$，在模 $L$ 上零延拓。对数组 $f_{b_0}(c)$ 按模 $q,L$ 作归一化负号变换，系数为 $\alpha(h,k)$，归一化因子 $1/(qL)$。在 $b_0=c$ 处反演即只用频率 $h/q+k/L$。

对 $K\le |k|<2K$，其中 $K$ 走二的幂且 $K\le L/4$，将 $c$ 平移 $l=L/(4K)$。此频段乘子 $e(kl/L)-1$ 的模至少为一。用 Parseval、(1) 和逐步差的三角不等式，

```math
 \sum_{h,\ K\le|k|<2K}|\alpha(h,k)|^2
 \ll \frac{r}{qL}\sum_{b_0,c}|f_{b_0}(c+l)-f_{b_0}(c)|
 \ll B^{o(1)}\frac{rM}{qK}.
```

频段内至多 $O(qK)$ 项。 $k=0$ 和可能缺少的半周期频率用 $\sum |f|^2\ll B^{o(1)}rLM$ 即可，因每个区间最多占 $L$ 点。逐段柯西再加对数个界得到 (2)。

## 第二端只剩变模核

在全部 $0 < |m|\ll M$ 上取

```math
\begin{aligned}
 X_c(m)&=\sqrt{|m|/M}\,A_m(c)\mathcal K_u(-Cc/m),\\[2pt]
 Y_c(m)&=\sqrt{M/|m|}\,\mathcal K_{u+jc}(-Cc/m).
\end{aligned}
```

当第二素数不允许或 $c=0$ 时置 $Y_c=0$。原平方的非对角项是 $\langle X_c,Y_c\rangle$ 乘上素数权再合计，内积在第一处线性。按 Weil 界， $\sum_c\Vert Y_c\Vert ^2\ll B^{o(1)}HM$。

任选列调制 $D_c={\rm diag}(e(\theta_m c))$。令 $G=\sum_{c\in I}(D_c X_c)(D_c X_c)^*$。从 (1) 及每个区间在要求的余类中至多占 $O(H/q)$ 点，得 $\sum_c|A_m(c)|^2\ll B^{o(1)}rMH/q$。故

```math
 G_{mm}\ll B^{o(1)}rH,\qquad
 |G_{mm'}|\ll B^{o(1)}rM\sqrt Q \quad (m\ne m').
```

第二式用 (2) 两次，余下是上轮不同列带任意实频率的和。于是对任意秩 $d\le d_0=\lfloor r B^{6.15}\rfloor$ 的正交投影 $P$，用 $\sum |P_{mm'}|^2=d$ 得

```math
 \sum_c\Vert P D_c X_c\Vert ^2={\rm tr}(P G)
 \ll B^{o(1)}rH\left(d+\sqrt d\,M^2\sqrt Q/H\right)
 \ll B^{o(1)}rH d_0 .
```

这里 $M^2\sqrt Q/H\ll B^{1.11}$，足以由 $\sqrt{d_0}$ 支付。若对每个方向分别套算子范数上界，就会在第二项多付 $\sqrt d$。

令 $P_c=D_c^* P D_c$，对每个第一素数可在看到数据后分别选定。再次柯西，

```math
 \boxed{\sum_c|\langle X_c,P_c Y_c\rangle|
 \ll B^{o(1)}H\sqrt{r d_0 M}\ll HMrE .}
```

故在[第 412 轮式 (1)](412-frame-multiplicity.md)的预算内可在每个 $u$ 处删掉第二端的这些投影。这里 $M\ge B^{16.2989}$，最后一步有严格余量。特别可以在调制后对 $Y$ 本身取主方向，无须把任何短向量条件放在 $Y$ 中。剩下的高维部分未得估计。下一步利用交换两素数后 $m$ 也反号的关系，检验这些投影在第二端究竟能覆盖多少能量。

[FrameMask.lean](../lean/FrameMask.lean) 的 `B33.frmk_solve`、`B33.frmk_class`、`B33.frmk_near`、`B33.frmk_diff`、`B33.frmk_band`、`B33.frmk_trace`、`B33.frmk_scales` 核验长坐标、同余、移到最近余数、差分、频带与迹预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/FrameMask.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
