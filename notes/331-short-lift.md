# 用短素数乘子把配对限制到很小的整数差

**第 331 轮，2026-12-16。** [上轮](330-ratio-spread.md)在原平方中删去了一批短分数。改在乘上素数以后按剩余类取平方，可以只看短分数。这两种平方的权不同，后者把选中的少量配对放大。以下给出两种纸面充分条件。

## 两种模数

沿用上轮的 $z=(x,y)$， $m_z=xy$， $M=XY$， $r=qj$， $b=\pm n/w$， $f(z)$ 已乘 $M/r$。取下列任意一行，令 $\mathcal P$ 为 $[U,2U]$ 中不整除 $r$ 的素数， $P=|\mathcal P|=UB^{o(1)}$，素数计数见[第 9 轮](009-balanced-cutoff.md)。记 $K=UM/D$。

| 取平方所用的模数 $D$ | 乘子尺度 $U$ | 要排除的短分数乘积上限 $A$ |
| --- | --- | --- |
| $q$ | $B^{5.1}$ | $B^{10.1}$ |
| $qj$ | $B^{16.1}$ | $B^{32.1}$ |

两行都有 $B^{0.099} < K < B^{0.101}$。第一行的配对只要求在大素数上相等，第二行还保有小模数上的关系。两行的原核均保留全部因子。

令 $f_u(z)$ 为 $f(z)$ 的短边和中只取 $u\nmid l$ 的结果。下面的充分条件只需对某一行、某个中心邻域和某个 $\delta>0$ 成立。仍要求逐个目标整数，允许逐模光滑权。

```math
\boxed{
\frac1{QJ}\sum_{q,j}\frac{2D}{(PM)^2}
 \Re\sum_{B^{0.05} < k\le 32K}
 \sum_{\substack{u,v\in\mathcal P,\ u\ne v\\ z,z':\ u m_z-vm_{z'}=kD}}
 f_u(z)\overline{f_v(z')}\ll B^{-\delta}.
} \qquad (1)
```

## 为何可以让短边依赖乘子

先固定 $u$。在差 $f-f_u$ 中设 $l=ul_0$。移位变为 $bu$，仍为单位。由[第 306 轮](306-mixed-cuts.md)的单行平方估计及长乘积表示数的约数界，有

```math
\frac1M\sum_z|f(z)-f_u(z)|^2\ll B^{o(1)}
\left(\frac{M^2N}{r^2 U}+\frac{MN^2}{r^{3/2}U^2}\right)
\ll B^{-5.09}.
```

单行界的第三项已因 $N/U < \sqrt r$ 被吸收。两项的中心指数分别为 $-\log_B U$ 和 $-2\log_B U$。因此

```math
\frac{S_r}r=\frac1{PM}\sum_{u,z} f_u(z)+O(B^{-2.5}),
\qquad \frac1{PM}\sum_{u,z}|f_u(z)|^2\ll B^{0.001+o(1)}. \qquad (2)
```

第二式还用了上轮式 (1)。第一式的改动在平方之前完成。

## 在乘积的剩余类上用柯西

右侧平均的模平方至多为

```math
\frac D{(PM)^2}\sum_{t\bmod D}
 \left|\sum_{u m_z\equiv t\bmod D}f_u(z)\right|^2 . \qquad (3)
```

配对满足 $u m_z-vm_{z'}=kD$，故 $|k|\le32K$。固定左点 $(u,z)$ 及一个整数 $k$，右点满足 $v x'y'=u m_z-kD$。右边非正时无解，为正时只有约数级种分解。反向固定右点也一样。用两项平方的算术平均，任意 $L$ 个整数差指标对 (3) 的绝对贡献至多为

```math
B^{o(1)}\frac{DL}{(PM)^2}\sum_{u,z}|f_u(z)|^2
 \ll B^{0.001+o(1)} L/K . \qquad (4)
```

故包括所有整数相等在内的 $|k|\le B^{0.05}$ 部分只花 $O(B^{-0.048})$。当 $u=v$ 时 $u\mid k$，而 $32K < U$，只能是零差。余项中交换左右两点合并正负差即得 (1)。若 (1) 成立，恢复非负平方再用柯西和 (2)，按[第 303 轮](303-rational-residue.md)得到实际移位平均。这里没有用 (1) 的绝对值版本。

## 大素数上的短边斜率互不共振

对保留的两个点， $t=u m_z=v m_{z'}\bmod q$ 是单位。提出 $bt/j^3$，两列斜率为 $l/u,l'/v$。若有

```math
a l/u=c l'/v\bmod q,\qquad 0 < |ac|\le A ,
```

则 $alv=cl'u$ 为整数相等，因为 $ANU\ll B^{80.3}$，小于 $q$ 一个固定幂次。由 $u\nmid l,\ v\nmid l'$ 和 $u\ne v$，必有 $u\mid a$ 和 $v\mid c$。这与 $|ac|\le A < U^2$ 矛盾。第一行还有 $(NU)^2 < q$，这对比较两组斜率的比值有用，但仅凭它还不能把两个分数乘积相等拆成逐项相等。

在 $D=qj$ 的情形，小模数处也能以同一个 $t$ 写两列。若 $D=q$，在模 $j$ 处保留 $m_z,m_{z'}$，不能同时换成一个剩余类。两行都满足 $m_{z'}/m_z=u/v\bmod q$。这些比值虽在上轮可删，此处每个命中的配对却带有 $D/P^2$ 的放大因子，相比不分组的原平方不可忽略。式 (4) 对整段只给 $B^{0.001+o(1)}$，尚无所需的节省。

下一步先取 $D=q$，用大筛检查 $u x y$ 在模 $q$ 上的实际重数，区分有无核权。再检验平移配对在重数正常的剩余类中是否仍能承受额外删项。

[ShortLift.lean](../lean/ShortLift.lean) 的 `B33.lift_squares`、`B33.lift_cross`、`B33.lift_multiple`、`B33.lift_quotient`、`B33.lift_ranges`、`B33.lift_prime_ranges` 核验有限和的柯西界、清分母后的整除关系、同乘子条件、同余转相等和两种尺度余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ShortLift.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析归约未形式化，式 (1) 和完整命题仍待证。
