# 大素模上三条乘法退化线的精确贡献

**第 312 轮，2026-12-16。** [第 310 轮](310-product-frequency.md)式 (1) 中，先按[上轮](311-frequency-overlap.md)去掉 $g\ge B^4$ 和频率尾部。余下的 $s=Ph$ 满足 $0 < |s| < q$。以下在模 $q$ 的乘法群上做两次变换，计算任一短变量或频率取主特征的全部贡献。推导在纸面上进行。

## 乘法变换中的零点

固定短变量 $l,v$， $g=(j,k)$， $L=[j,k]$。大素模上的频率为 $s/L$。令 $y=sx/L$，依[第 307 轮](307-clean-kernel.md)的缩放，局部因子为

```math
Z(a,c)=\sum_{y\bmod q}K_q(ay)\overline{K_q(cy)}e_q(y),
\quad a=\frac{blk}{gj^2s},\qquad c=\frac{bvj}{gk^2s}.
```

因 $l,v$ 均为模 $q$ 的单位，延拓在这里没有修正。写 $d=q-1$， $\tau(\chi)=\sum_x^*\chi(x)e_q(x)$。有

```math
\boxed{
\sum_{a,c}^{*}\chi(a)\psi(c)Z(a,c)
=\frac{\psi(-1)\tau(\chi)^3\tau(\psi)^3\tau(\overline{\chi\psi})
+d^2\mathbf1_{\chi=\psi=1}}{q^2}.} \qquad (1)
```

在 $y\ne0$ 上，换元 $ay\mapsto a$，用[第 299 轮](299-merged-weights.md)的三次高斯和公式。第二份核由双和同时反号得 $\overline{K_q(x)}=K_q(-x)$，故多出 $\psi(-1)$。剩下对 $y$ 的和恰为最后一个高斯和。 $y=0$ 则由 $K_q(0)=1/q$ 给出分子的第二项。反演时乘 $\overline{\chi(a)\psi(c)}/d^2$。

## 三条线的并集

记 $S(x)=\sum_u^* e_q(u+x/u)$。保留 $\chi=1$、 $\psi=1$、 $\chi\psi=1$ 中任一成立的项，反演得到

```math
\boxed{
Z_{\rm deg}(a,c)=\frac{q+1}{d^2}
-\frac{S(c)+S(-a)}{qd}-\frac qd\mathbf1_{a=c}.} \qquad (2)
```

可直接在原核中验证。第一条线对应对 $a$ 取单位平均。对 $y\ne0$，核均值为 $-1/(qd)$，而 $\sum_y\overline{K_q(cy)}e_q(y)=S(c)$。加回零点，第一条线为 $(1-S(c))/(qd)$，同理第二条线为 $(1-S(-a))/(qd)$。

第三条线对应同时缩放两参数。对单位 $t$ 平均时，非零点的相位均值为 $-1/d$。由[第 306 轮](306-mixed-cuts.md)的单位正交计算，得到

```math
\frac1d\sum_t^*Z(ta,tc)
=\frac1{q^2}-\frac{q\mathbf1_{a=c}-1-1/q-1/q^2}{d}
=\frac{q+2}{qd}-\frac qd\mathbf1_{a=c}.
```

三条线的两两交集都是同一主特征对，其反演值由 (1) 得 $(q-2)/(qd^2)$。故三项相加再减去两次这个值，即得 (2)。

## 相等项要重新数

延拓后不再要求 $(l,j)=(v,k)=1$。写 $j=gj_1,k=gk_1$。由于 $NJ^3\ll B^{65.01} < q$，有

```math
a=c \iff lk_1^3=vj_1^3
\iff (l,v)=(j_1^3u,k_1^3u),\quad u\in\mathbb N_{>0}.
```

在 $g\asymp G$ 的一层，固定两模数，至多有 $O(NG^3/J^3)$ 对。另两项合计为 $O(1/q)$，只用 $|S|\le d$ 即可。小模数部分由上轮完整相关的局部界，至多为 $n^{o(1)}J\sqrt{(h,g)/G}$，根号公因子对带 $1/H_{jk}$ 的频率权取绝对平均只花约数级。再乘 $O(J^2/G)$ 个模数对，(2) 整体贡献至多

```math
n^{o(1)}\left(NG^{3/2}+\frac{J^3N^2}{qG^{3/2}}\right).
```

除以 $Y=(qJ^2)^2/M$，用 $G\le B^4$ 和各长度的指数偏差 $0.002$，合计为 $O(B^{-95})$。这是对固定移位的估计。其余特征对均有 $\chi,\psi,\chi\psi\ne1$，单个反演系数模长为 $q^{3/2}/d^2$。全部取绝对值会得到约 $q^{3/2}$，仍需保留相位。

下一步检验能否在小素模上也去掉主特征，同时把两条短边及乘积频率分离。

[有限检验](../scripts/mellin_lines.py)用 python -B scripts/mellin_lines.py 对不超过 31 的全部素数直接计算 (1) 和 (2)，各 3049 对，绝对误差均小于 $10^{-8}$。有限检验只用于查错。

[MellinLines.lean](../lean/MellinLines.lean) 的 `B33.mellin_expand`、`B33.mellin_sign`、`B33.mellin_line`、`B33.mellin_scale`、`B33.mellin_union`、`B33.mellin_cost` 核验两组有限求和的分离、符号、平均的代数化简、交集扣除及指数预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/MellinLines.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析归约未形式化，完整命题未证。
