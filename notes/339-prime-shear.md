# 同时指定差商和频率的同余条件

**第 339 轮，2026-12-16。** [上轮](338-prime-triangle.md)的三次迹用到了完整矩阵的正半定性。现在结合[第 310 轮](310-product-frequency.md)的伸缩，在原采样点插入恒为一的相位。它使短频率可以走一个随两端变化的剩余类。下面给出纸面归约。

## 保留原来的平方

沿用上轮的 $H,D,L$，取任意正整数 $R,P$ 满足 $RP\le B^{41.9}$。写 $K=H/R,\ U=D/P$，它们分别大于 $B^{32.09},B^{16.09}$。对每个允许的素数 $q$ 选任意 $f_q\bmod P$。在模 $jR$ 的各类中定义矩阵

```math
A_{uv}=\frac1Q\sum_{x\in\mathbb Z}W(x/(PT))
 K_u(bx/(j^3P))\overline{K_v(bx/(j^3P))}
 e_P((f_u-f_v)x).
```

每块均为正半定，大小 $O(K)$，对角元 $O(PL)$。这里 $P$ 只在大素数处取逆，无需 $(P,jR)=1$。把[第 337 轮](337-prime-gap-trace.md)的 $E_j$ 每一类再分为 $R$ 类，用柯西，然后保留 $x=Pt$ 的平方并增加其他非负平方，得到

```math
E_j\le QR\sum_{e\bmod jR}\sum_{u,v\equiv e\bmod jR}
 \gamma_u\overline{\gamma_v}A_{uv} .
\qquad (1)
```

在 (1) 右侧对 $P,R,f$ 取任意概率平均也允许。原权不依赖这些新参数。

## 每对素数的一条同余

当 $u\ne v$ 时，写 $k=(u-v)/(jR)$。仍用上轮 $a_{uv}(d)$，有

```math
A_{uv}=\sum_{\substack{0 < |d|\le DB^{0.01}\\ d\equiv(f_v-f_u)uv\bmod P}}
P a_{uv}(d)
 \mathcal K_u\left(\frac{bRk}{j^2d}\right)
 \mathcal K_v\left(\frac{bRk}{j^2d}\right)
 +O(B^{-1000}).
\qquad (2)
```

按模 $Puv$ 泊松。频率 $d$ 的周期相位分子是 $d+(f_u-f_v)uv$。在模 $P$ 上求和给出条件和因子 $P$。模 $u$ 的加性频率是 $d/(Pv)$，故二阶核的参数为 $-bv/(j^3d)$，模 $v$ 同理得 $bu/(j^3d)$。代入差商即得 (2)。任一大素数整除 $d$ 时局部和为零。尾部用变换的任意阶衰减，保留段的非零 $d$ 均可逆。每类权绝对值之和为 $O(1)$，因为 $P a_{uv}(d)\ll U^{-1}(1+|d|/D)^{-2}$ 且间距为 $P$。因而非对角仍为 $O(1)$。

在有序三角形上，沿三条边取出的频率必有

```math
q_3d_1+q_1d_2+q_2d_3\equiv0\pmod P .
```

这是沿环相加时各 $f_q$ 相消的结果。不能对三条边独立指定剩余类。

还有一个有用的选择。每个非空块选其中一个素数 $e$，写 $q=e+jRn_q$。给定整数 $\lambda$，取 $f_q=-\lambda n_q/(eq)\bmod P$。由 $n_uv-n_vu=ek$ 得

```math
d\equiv\lambda k\pmod P .
\qquad (3)
```

取 $\lambda=0,\ P=R$ 时， $d=Ph$，两素数处的参数都化成 $bk/(j^2h)$。取 $P=R^3$ 时，在模 $uv$ 的合成核中得到 $bk^3/h$。

## 先减对角再取迹

记每块去掉对角后的矩阵为 $C_e$。由 (1)，以 $Q^3/j=QR(jR)K^2$ 归一化，对角代价是 $O(PL/K)$，且

```math
\frac{PL}{K}=\frac{PRjT}{Q^2}\ll B^{-5.09}.
```

因此在全部允许范围只须证明

```math
\boxed{\sum_e\mathrm{tr}(C_e^4)\ll (jR)K^4B^{-20.01}.}
\qquad (4)
```

每块的算子范数四次方不超过该迹，合计用 Hölder。由 $K>B^{32.09}$，有重复顶点的环每块至多花 $O(K^3)$，也可删除。这里使用四次方，不需要 $C_e$ 正半定。

若 $PR\le B^{31.9}$，还可用

```math
\boxed{\sum_e \mathrm{tr}(C_e^3)\ll (jR)K^3 B^{-15.01}.}
\qquad (5)
```

确实， $C_e$ 的每个负特征值 $\mu$ 满足 $-\mu\ll PL$。因此每块要加回的负三次幂绝对值至多

```math
O(PL)\,\mathrm{tr}(C_e^2)\ll PL K^2\ll K^3 B^{-15.09}.
```

现在用最大正特征值控制二次型，若无正特征值则上界取零。这样避开了直接展开完整三次迹会出现的 $K(PL)^3$。条件 (4)、(5) 只须在选定一种参数方案后证明。它们控制原来的 $E_j$，没有声称能估计每一种额外相位的平方。

下一步把 (3) 写成两个长度可调的整数变量，检查能否让两变量都长于大素数的平方根，并分清哪一个变量会改变模数。

[PrimeShear.lean](../lean/PrimeShear.lean) 的 `B33.shear_point`、`B33.shear_shift`、`B33.shear_cycle`、`B33.shear_frequency`、`B33.shear_local`、`B33.shear_neg`、`B33.shear_budget` 核验原点集的相位因子、线性同余、环消去、频率整除、局部约分、负三次幂和指数预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/PrimeShear.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。有限变换另以 24 组小参数的 8136 个频率核对，包括 $P$ 与 $jR$ 不互素的样本，最大绝对偏差小于 $4\cdot10^{-13}$。解析归约未形式化，完整命题未证。
