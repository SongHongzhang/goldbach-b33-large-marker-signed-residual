# 稀疏加性频率与共同投影同时删选

**第 434 轮，2026-12-17。** [第 433 轮](433-critical-rows.md)的模型没有大素数周期。本轮保留这个周期以及加性变换的逐点界。沿用[第 432 轮](432-shared-projection.md)的 $U,V,W,Q,j,T,H,L$。设每个素数 $q$ 各自选出 $`S_q\subseteq\{1,\ldots,q-1\}`$，个数至多 $s$，令

```math
 F_q(t)=\frac1{\sqrt q}\sum_{h\in S_q} g_{qh}e(ht/q),\qquad
 |g_{qh}|\le1,\qquad
 \Phi'_{tq}=\sqrt{W(t/T)/Q}\,F_q(t).
```

允许任意复系数。[第 337 轮式 (1)](337-prime-gap-trace.md)对实际核给出同一形式，差一个绝对常数。对任一固定类 $q\equiv e\bmod j$ 的列限制 $\Phi'_e$，有

```math
 \boxed{\Vert\Phi'_e\Vert^2\ll L+s/j.} \qquad (1)
```

这里是算子范数。特别地，频率删选不要求 $t$ 上的测试函数有光滑性或乘积表示。

## 固定素数，计算相邻分数

令 $D=Q^2/T$。固定 $q$，对 $R\ge D$ 统计同类 $q'\ne q$、 $h\in S_q$、 $h'\in S_{q'}$ 满足

```math
 |q'h-qh'|\le R
```

的三元组，允许给 $h'$ 加上任意整数倍的 $q'$。写 $q'=q+jk$， $r=q'h-qh'$。略去 $q'$ 的素性及 $h'$ 的限制，只需数

```math
 0 < |k|\le H,\quad |r|\le R,\quad r\equiv hjk\bmod q.
```

因为 $k,r,h$ 给定就定出 $q',h'$。以下先取 $R < q$。固定 $h$，将 $(k,r)$ 缩放为 $(k/H,r/R)$，上述同余给出面积 $1/A$ 的格，其中 $A=HR/q\gg B^{46.99}$。记最大范数的最短非零长度为 $\lambda_h$。由抽屉原理 $\lambda_h\ll A^{-1/2}$，具体可将前 $\lceil H/\sqrt A\rceil+1$ 个 $hjk$ 的余数分箱作差。沿最短向量的平行线计数，线距 $\asymp 1/(A\lambda_h)$，每条线的点距 $\asymp\lambda_h$。总数至多

```math
 \ll(1+A\lambda_h)(1+1/\lambda_h)
 \ll A+1/\lambda_h .
```

若 $0 < x\le1$，则

```math
 \#\{h:\lambda_h\le x\}\ll HRx^2 .
```

因为长度至多 $x$ 的格向量两坐标均非零，且每个 $(k,r)$ 至多确定一个非零 $h\bmod q$。按 $\lambda_h$ 从小到大排序，第 $i$ 项至少为常数乘 $\sqrt{i/(HR)}$。因此全部三元组个数至多

```math
 \ll sHR/q+\sqrt{sHR}. \qquad (2)
```

若 $R\ge q$，固定 $h,k$ 直接用 $O(R/q)$ 即可。这一步允许取样点靠近小分母，不需要[第 336 轮](336-fiber-sieve.md)中对乘积的一边作泊松。

## 代回 Gram 矩阵

对 $t$ 泊松后，非对角某一行的绝对值之和至多为

```math
 \ll \frac{L}{Q}\sum_{\nu\ge0}2^{-3\nu}
 \left(\frac{sH\,2^\nu D}{Q}+\sqrt{sH\,2^\nu D}\right)
 \ll s/j+\sqrt{sL/j}.
```

这里取 $R=2^\nu D$，用 $\widehat W$ 的衰减。移过整数频率相当于平移 $h'$，已在 (2) 中计入。对角由完整周期的 Parseval 至多为 $O(Ls/Q)$。用两倍几何平均不超过和，按厄米矩阵的最大绝对行和估计，即得 (1)。

令 $Z'=\Phi'V/H$。每类素数权平方和为 $O(H)$，故

```math
 \Vert Z'\Vert_{\rm F}^2\ll j(L/H+s/Q).
```

对任意共同左正交投影 $P$、秩至多 $d$，重复第 432 轮的迹估计得到

```math
 \boxed{
 \sqrt{\frac T{Qj^4}}\left|\mathrm{tr}(U^*PZ')\right|
 \ll B^{o(1)}\sqrt{\frac{T\min(d,j)}{Qj^3}
                       \left(\frac LH+\frac sQ\right)}.} \qquad (3)
```

这里 $L/H\ll B^{-46.99}$。例如 $d\le B^{6.1}$、 $s/Q\le B^{-0.20}$ 时仍省 $B^{0.049}$。用全部方向、 $s/Q\le B^{-5.2}$ 时仍省 $B^{0.099}$，这次可直接附上无窗口约数指标。若每个素数只给自身的上限 $s_q$，可按 $s_q$ 倍比拆列，用 (1) 乘各段实际权平方和。因而在 (3) 中可将 $s/Q$ 换成 $Q^{-2}\sum_q s_q$，多出的对数因子已在次幂损失中。

若使用全部频率，(3) 在临界秩 $Qj^3/T$ 处仍无余量。下一步检验仅用真实周期和加性变换上界，是否可能越过此处。

[SparseClass.lean](../lean/SparseClass.lean) 的 `B33.bflp_det`、`B33.bflp_congr`、`B33.bflp_pack`、`B33.bflp_amgm`、`B33.bflp_cost`、`B33.bflp_budget` 核验行列式与同余、格点乘积估计、交叉项吸收、尺度换算和两个指数预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SparseClass.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
