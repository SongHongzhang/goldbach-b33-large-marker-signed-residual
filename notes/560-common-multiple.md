# 保留第二列的共同倍数

**第 560 轮，2026-12-17。** 在[第 558 轮](558-column-tail.md)两端均低的部分，移出列对数 $`C_q\ge B^{16.1}`$。六次条件因此只留在 $`5.5<\log_B C_q<16.1`$。高值层沿用[上轮](559-short-normal.md)的截点 $`13.9`$。

## 同一条边上的两个短和

只需证明 $`C_q\asymp T=B^\tau`$，$`16.1\le\tau\le21.6`$。两端均低指[第 557 轮](557-rare-rows.md)的 $`\delta_q(h),\delta_q(h')\le1/L`$。取本原列对 $`(a,b_1)`$，规定 $`a>0`$。置

```math
 D=K/T,\quad E=H^2D^2/Q,\quad J=1+D/\sqrt H,
 \qquad (w,w')=(at,b_1t).
```

第 554 轮的列对数按完整有符号盒计，非空时所有倍数在盒中的都计入，故 $`|a|,|b_1|\ll_\circ D`$，$`0<|t|\ll_\circ T`$。以下小幂放宽均允许。小模数互素及权的支集限制随后在求和中施加。

展开[第 517 轮](517-integer-row.md)的两份局部平均并固定局部变量。对每条行边和每个 $`u,v,i,j`$，取出模长至多小幂的行因子，余下是第一列 $`k`$ 和与第二列 $`t`$ 和的乘积。第一列为[第 556 轮](556-two-frames.md)的 $`Z_{vj}`$，按全部边和小模数下标合计，其模平方和的素数平均至多

```math
 \ll_\circ K^2 L^3 E. \qquad (1)
```

这里每条边只用一次，未乘列对数，边数由上轮一次和控制。

第二列在固定 $`v,j`$ 后是

```math
 Z'_{ui}=\sum_t c_t\overline{X_{tu}}Y_{ti},\qquad
 X_{tu}={\bf1}_{(t,gv)=1}e_{qv}(-bu/(ghat)).
```

$`Y`$ 将 $`(v,h,a,u)`$ 换成 $`(j,h',b_1,i)`$。只用 $`(a,gv)=(b_1,gj)=1`$ 的位置，并要求 $`(h,v)=(h',j)=1`$。相位只在单位处计算。系数可依赖本原列对、局部变量和 $`v,j`$，包括实际区间限制及两份第二列权，但不含 $`u,i`$。模 $`g`$ 中另外依赖 $`u,i`$ 的行相位已提出。故在固定公共盒中补零即可。

## 第二列的无权八次矩

沿用第 556 轮的矩阵柯西，对 $`u,i`$ 的限制在取模平方后放宽。对 $`v,j`$ 合计，每条边的 $`|Z'|^2`$ 总和至多

```math
 \ll_\circ T^2 L^4\left(1/L+\delta'_q(h,a)+\delta'_q(h',b_1)\right),
```

其中对 $`(v,gha)=1`$ 的原分母求和，记

```math
 S_{qv}(f)=\sum_{0<|t|\ll T,\ (t,gv)=1}e_{qv}(f/t),
 \qquad
 \delta'_q(h,a)=L^{-2}\sum_v\sum_{0<|z|\ll L}
 \frac{|S_{qv}(-bz/(gha))|^2}{T^2}.
```

阵的对角给 $`1/L`$。这里 $`S`$ 在同一个放宽后的盒上，不带本原列对的权。固定 $`v`$，完整频率正交给

```math
 \left\langle\sum_{f\bmod qv}|S_{qv}(f)|^8\right\rangle
 \ll_\circ L(QT^4+T^8).
```

确实，四个倒数之和减另四个，若有理差非零，清分母后限制约数级个素数。若差为零，对每个出现的素数，八个分母的最高赋值至少出现两次，否则乘最小公倍数后取模矛盾。因此最小公倍数至多为八个绝对值之积的平方根，只需 $`O_\circ(T^4)`$ 种八元组。

按 $`(|z|,|ha|)\asymp R`$ 分段。固定 $`h,a`$ 有 $`O_\circ(L^2/R)`$ 个 $`(v,z)`$。又固定 $`q,v`$，同频率在**完整模数** $`qv`$ 下给出相同的 $`z/(ha)`$，因公共单位可约去。交叉差为 $`O_\circ(LHD)=o(Q L)`$，故有理数相等。约分后公因子有 $`O(R)`$ 种，再用 $`ha`$ 的约数界，重数 $`O_\circ(R)`$。此处只需 $`HD=o(Q)`$。

先对本段取四次幂用赫尔德，再按频率计重，得到

```math
 \left\langle\sum_{h,a}(\delta'_{q,R})^4\right\rangle
 \ll_\circ\frac{(L^2/R)^3}{L^8 T^8}\cdot L R\cdot L(QT^4+T^8)
 =\frac{1+Q/T^4}{R^2}.
```

## 合并两个平均

用上轮的 $`d_q(h,a)`$ 对边计重。对 $`d_q^{1/2},d_q^{1/2},\delta'_q`$ 分别用二、四、四次赫尔德，得

```math
 \left\langle\sum_{h,a}d_q(h,a)\delta'_q(h,a)\right\rangle
 \ll_\circ E^{1/2}(EJ)^{1/4}(1+Q/T^4)^{1/4}
 \ll_\circ E/L .
```

最后一步因 $`L^4J(1+Q/T^4)/E\le O(B^{-0.15})`$。写 $`e=2d+2\kappa-2\tau-x`$，四项指数为 $`4\ell-e`$ 分别加上 $`0,x-4\tau,\kappa-\tau-d/2`$ 和后两者之和，逐项代入[缩短参数](513-shift-range.md)及 $`6a+4c+\gamma<5.1`$ 即得，此处 $`a`$ 恢复缩短参数之义。

左右同理，第二列对应 (1) 的上界是 $`O_\circ(T^2L^3 E)`$。两列用柯西，取回局部平均，相对[第 554 轮](554-shared-row.md)目标至多付

```math
 \ll_\circ\frac{KT L^3 E}{N_1 U}
 =\frac{B^p}{TL}\ll B^{-0.07}.
```

两列各自都有小分子相等的成本。下一步尝试保留单个端点上 $`k,t`$ 的完整平方，在同一对小模数上同时区分两列的对角。

[SecondFrameB.lean](../lean/SecondFrameB.lean) 的 `B33.bsecfrm_lift`、`B33.bsecfrm_scale`、`B33.bsecfrm_mix`、`B33.bsecfrm_norm`、`B33.bsecfrm_budget` 核验整除提升、八次矩的尺度化简、赫尔德后乘积比较、归一化和四项余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SecondFrameB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
