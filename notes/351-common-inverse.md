# 逐行固定逆元的剩余类，四边环上的相位完全相消

**第 351 轮，2026-12-16。** [上轮](350-cubic-endpoints.md)用短移位平均消去局部因子的影响。现在沿完整的移位变量作酉变换，每一行只取一个频率。这样可以保留分到两端的立方，不再需要短移位平均。以下为纸面证明。

## 逐行选频率

仍写 $m=w|d|=v^2s$， $s$ 平方自由， $t=vs,\ L=j^2t$。取 $Q < u,p\le2Q$，满足 $(up,L)=1,\ p\equiv u\bmod j$。记 $c=up,\ k=(p-u)/j,\ Z=ajs(u^3-p^3)$。对角也允许。令

```math
D_{up}^{(\lambda)}=\mathcal K_{Lc}(Z+\lambda c),\qquad
A_{up}=\mathcal K_c(-ak^3/m).
```

这些定义对整数适用，无须两端互素。对任意 $h\bmod L$，由加性正交，

```math
\frac1{\sqrt L}\sum_{\lambda\bmod L}
D_{up}^{(\lambda)} e_L(-h\lambda)
=\frac1{\sqrt c}
 \sum_{\substack{x\bmod Lc\\(x,Lc)=1\\x^{-1}\equiv h\bmod L}}
 e_{Lc}(x+Z/x).
```

非单位频率的右侧为空。若 $h$ 为单位，则按模 $L,c$ 分开，模 $L$ 的变量固定为 $h^{-1}$，右侧恰为

```math
e_L\left(\frac{h^{-1}+Zh}c\right) A_{up}.
```

这里沿用上轮的 $Z/L^2\equiv-ak^3/m\bmod c$。取 $h=u^{-1}\bmod L$，得到

```math
\boxed{
C_{up}:=\frac1{\sqrt{up}}\sum_{\substack{x\bmod Lup\\(x,Lup)=1\\ x\equiv u\bmod L}}
 e_{Lup}\left(x+\frac{ajs(u^3-p^3)}x\right)
=e_L\left(\frac1p+\frac{Z}{u^2p}\right) A_{up}.
} \qquad (1)
```

这是逐个元素的恒等式。若只在酉变换后用 Parseval 估计一个系数，会多付 $\sqrt L$。这里直接计算了它的值。

## 可以放大到哪些矩形

对每个 $d$，固定一个单位类 $\beta\bmod jv$。列取 $p\equiv\beta\bmod jv$，行只取 $u\equiv\beta\bmod j$。两端都保留与 $L$ 的互素要求。选择 $\beta$ 的整数代表 $b$ 满足 $(b,L)=1$，可以在未被 $jv$ 覆盖的素数处指定余数一。

对该矩形有

```math
C_{up}=\rho_u A_{up}\eta_p,\qquad
\rho_u=e_L\left(\frac{ajs(u^3-b^3)}{u^2b}\right),
\quad \eta_p=e_L(1/p). \qquad (2)
```

确实 $(u^3-p^3)b-(u^3-b^3)p=-(p-b)(u^3+bp(p+b))$。乘以 $ajs$ 后被 $j^2vs=L$ 整除，分母均为单位。与 $b$ 的选法无关。故两矩阵有相同的奇异值。对任何行 $u,u'$ 和列 $p,p'$ 有

```math
C_{up}\overline{C_{u'p}}C_{u'p'}\overline{C_{up'}}
=A_{up}\overline{A_{u'p}}A_{u'p'}\overline{A_{up'}}.
```

若固定所有行共用一个 $h$，相位中的 $1/(hup)$ 会同时依赖两端。选择行频率正是为了把这部分改成纯列因子。

## 四个互异整数的充分条件

沿用[第 348 轮](348-simple-hexagons.md)中的频率范围和 $H=Q/j,\ D=Q^2/T$。矩形两边现在分别有 $O(H)$ 与 $O(Y)$ 个整数，其中

```math
Y=H/v\ge H/\sqrt{w|d|}>B^{44.98}.
```

不再删去第 348 轮中模 $jt$ 相同的两端。以 $\omega=(d,\beta)$ 标记新矩形， $S_4(C)$ 表示对上面四项乘积求和，只取四个顶点互异的情形。交换行后得到共轭，故总和为实数。令

```math
\nu_\omega=\frac{HY}{QHD B^{0.01}} .
```

因每个 $d$ 只有至多 $jv$ 个矩形，权的总和为 $O(1)$。下面的上界足以推出[第 337 轮](337-prime-gap-trace.md)需要的双素数估计

```math
\boxed{\displaystyle
\sum_{\omega}\nu_\omega\frac{S_4(C)}{H^2Y^2}
\ll B^{-20.4}.} \qquad (3)
```

为核对这一点，回到[第 338 轮](338-prime-triangle.md)的原双素数和，只删小频率和高频尾部。按第 348 轮展开光滑系数，每个矩形中带权素数和的绝对值乘 $D$ 后至多为 $O(\sqrt{HY}\lVert A\rVert_{\rm op})$，这里先允许对角。原式不含的素数对角，按各元素的[一般模数 Weil 界](https://arxiv.org/pdf/1609.06097#page=6)，相对 $QH$ 合计花费至多 $B^{0.01+o(1)}/H$。这些新增值只用于矩阵估计，未把泊松公式的非对角恒等式用于对角。

由 (2) 可将算子范数换成 $C$ 的。 $\mathrm{tr}((CC^{\ast})^2)$ 展开后，同行、同列或跨侧相等的项合计至多为 $B^{o(1)}HY(H+Y)$，因为每指定一对相等至少少一个自由标号。由 Hölder，原和除以 $QH$ 后，除已计误差外至多为常数倍的

```math
B^{0.01}\left(\sum_\omega\nu_\omega
 \frac{\mathrm{tr}((CC^*)^2)}{H^2Y^2}\right)^{1/4}
\ll B^{0.01}\left(
 \sum_\omega\nu_\omega\frac{S_4(C)}{H^2Y^2}
 +B^{-44.98+o(1)}\right)^{1/4}.
```

故 (3) 给出 $O(B^{-5.09})$，所需的是 $O(B^{-5.05})$。这条路线直接从原核推出充分条件，无须假定六边环的上界。四次迹的余量来自矩形变长。单独把 (1) 的右侧换回原核不会产生节省。

式 (3) 仍待证。下一步在 (1) 写 $x=u+Lr$。此时 $(x,u)=1$ 等价于 $(r,u)=1$， $(x,p)=1$ 仍需单列。先检验同一行的两个不同列能否共用一次模 $u$ 的变换，避免直接合并不同的列模数。

[CommonInverse.lean](../lean/CommonInverse.lean) 的 `B33.ci_local`、`B33.ci_plug`、`B33.ci_row`、`B33.ci_cycle`、`B33.ci_classes`、`B33.ci_weight`、`B33.ci_budget`、`B33.ci_rectangle` 核验单位关系、相位代入、整除、交替相位、剩余类乘积、总权、指数及复数矩形等式。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/CommonInverse.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。有限变换和解析归约未形式化，完整命题未证。
