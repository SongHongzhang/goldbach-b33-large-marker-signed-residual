# 双光滑边的完整变换与两组倒数

**第 440 轮，2026-12-17。** 考虑[上轮式 (4)](439-outer-prime.md)中的一类替换和。写 $R=qj$，取互异素数 $q\asymp B^{85}, j\asymp B^{11}$， $(b,R)=1$。令 $F=B^\theta$， $0\le\theta\le 3$， $U=B^{50.5}/F$， $M=B^{61.5}$。令 $V,W$ 为固定光滑紧支权，允许 $W$ 为 Schwartz 函数。对 $f\asymp F$ 定义

```math
 S_f=\sum_{u,m\in\mathbb Z}V(u/U)W(m/M)
 {\bf1}_{j\nmid um} K_R(bfum).
```

按[第 298 轮](298-unit-boxes.md)取完整核。这里允许 $q\mid um$，与上轮的约定一致。纸面结论为

```math
 \boxed{\sum_{f\asymp F}|S_f|\ll R B^{(31\theta-80)/32+o(1)}.} \qquad (1)
```

特别地 $\theta < 80/31$ 取固定值时有余量。尚未恢复素数权。

## 两条坐标轴

取正号完整变换。对 $p\mid R$ 置 $c=R/p$， $A=bf/c^3$， $s=h/c$， $t=k/c$，在模 $p$ 中计算。局部和为

```math
 \begin{aligned}
 \sum_{x,y\bmod p} K_p(Axy)e_p(sx+ty)
 &=\sum_{a,d\bmod p}^*e_p(a+d-stad/A)
 \\ &=1+p{\bf1}_{p\nmid hk}e_p(A/(st)).
 \end{aligned}
```

条件不成立时整项省去。第一步先求 $x$ 强迫 $y=-sad/A$，第二步求 $d$。若 $st=0$，两份单位和都等于 $-1$。在 $p=j$ 时须减去两条坐标轴，因为 $K_p(0)=1/p$，补正量为

```math
 -{\bf1}_{j\mid h}-{\bf1}_{j\mid k}+1/j .
```

两处变换相乘，用 $A/(st)=bf/(chk)$，得到完整变换

```math
 R{\bf1}_{(hk,R)=1}e_R(bf/(hk))+O(q). \qquad (2)
```

这包括双零频。泊松用负号实变换，前因子 $UM/R^2$，频率尺度为 $H=R/U$ 和 $K=R/M$。变换权绝对和为 $O(HK)$，故 (2) 中误差每个 $f$ 只花 $O(q)$。五组小模数的 38079 个频率及参数组合上，原变换与含修正项的精确乘积的最大绝对偏差小于 $7\cdot10^{-12}$。

## 完整正交要用在哪一步

令 $E_X(R)$ 计 $0 < |x_i|\le X$ 上四个单位满足

```math
 1/x_1+1/x_2=1/x_3+1/x_4\bmod R
```

的组数。对 $1\le X\le B^{50}$ 有

```math
 E_X(R)\ll B^{o(1)}X^2(1+X^{3/2}/\sqrt R). \qquad (3)
```

倒数和为零时只有相反数对。固定非零和 $a$，用抽屉原理找 $1\le d\le\lfloor\sqrt{RX}\rfloor$，使 $r\equiv da\bmod R$ 且 $|r|\ll\sqrt{R/X}$。若 $r=0$，则 $d < q$ 强迫 $q\mid x+y$，从而 $x+y=0$，矛盾。否则写

```math
 rxy-d(x+y)=zR,\qquad (rx-d)(ry-d)=d^2+rzR .
```

有 $|z|\ll X^{3/2}/\sqrt R$。右端不为零，否则平方自由性给出 $R\mid d$。每个 $z$ 只给出约数级个带符号因子对。用最大非零纤维大小乘总对数，再加零和能量，得到 (3)。

对两段内任意模长至多一的分离权，记单位上的双和为 $S=\sum_{h,k}\alpha_h\beta_k e_R(bf/(hk))$，两段包含在上述对称区间内，上界分别为 $H',K'$。则

```math
 |S|^{16}\ll (H'K')^{12} R E_{H'}(R) E_{K'}(R). \qquad (4)
```

先在 $h$ 上用四次 Hölder，付 $O(H'^3)$，展开 $k$ 四次矩。按两对倒数和之差 $v$ 计数 $N_v$，有 $\sum N_v\ll K'^4$ 且 $N_v\le E_{K'}$，后者是两份平移计数的柯西。余下的上界为

```math
 \sum_v N_v\left|\sum_h e_R(bfv/h)\right|.
```

再取四次幂，付 $(\sum N_v)^3\max N_v$，此时才对全部 $v$ 用正交，未加权的四次矩恰为 $R E_{H'}$。这就给出 (4)。

## 指数

取 $H'=HB^\eta,K'=KB^\eta$，其中 $\eta>0$ 可任意小，尾部由快速衰减忽略。在 (4) 除以 $(HK)^{16}$ 后，上界的指数为

```math
 96-2(45.5+\theta+34.5)
 +(1.5(45.5+\theta)-48)+(1.5\cdot34.5-48)
 =-40-\theta/2
```

另加 $O(\eta)+o(1)$。乘回 $R$ 再对 $f$ 合计，得 (1)。常数可依赖任意小的指数损失。下一步只在长边上变换，保留全部小素数，检查能否在平方中移去素数权。

[DoubleInverse.lean](../lean/DoubleInverse.lean) 的 `B33.binvzz_crt`、`B33.binvzz_axes`、`B33.binvzz_curve`、`B33.binvzz_nonzero`、`B33.binvzz_moment`、`B33.binvzz_scale` 核验局部缩放、双轴容斥、双曲线分解、平方自由非零条件的自然数形式、两步矩不等式的合并与指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/DoubleInverse.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
