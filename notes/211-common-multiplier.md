# 原频率乘子与大相关的个数

**第 211 轮，2026-12-16。** 这次用原频率 $\alpha=k/b$，不乘左因子 $Z$。相位中加上整数倍的 $\alpha$ 只会平移右列，故[上一轮](210-right-shifts.md)能控制不同平移产生的交叉项。还允许每个平移另选右列。

## 平移向量的二次型

设 $L=\log(2n)$， $I$ 是 $[-C_0n,C_0n]$ 内的整数区间， $C_0$ 固定。 $h$ 遍历同一范围内的任意一组不同整数。对每个 $h$ 独立选取上一轮的右列 $V_h$，一致使用固定的权界，允许另取区间 $I_h$。用 $V_h^*$ 表示在零点改为零的列，写

```math
 W_h(v)=\mathbf1_{I_h}(v)V_h^*(v-h).
```

对任意复向量 $\kappa$，有固定的 $C,\delta>0$ 使

```math
 \boxed{\displaystyle
 \sum_{v\in I}\left|\sum_h\kappa_h W_h(v)\right|^2
 \ll nL^C\Vert\kappa\Vert_2^2 + n^{1-\delta}\Vert\kappa\Vert_1^2 .}
 \qquad (1)
```

事实上展开平方，在 $I\cap I_h\cap I_j$ 上令 $u=v-h$，另一份的自变量为 $u+h-j$。当 $h\ne j$，上一轮式 (1) 一致适用。对角项用约数矩。 $I_h$ 可用于限制 $v-h$ 为正，因它允许随 $h$ 移动。

固定左权 $A$，设 $\sum_{v\in I}|A(v)|^2\ll nL^C$。记 $T_h=\sum_{v\in I}A(v)W_h(v)$。用柯西得到

```math
 \left|\sum_h\kappa_h T_h\right|
 \ll nL^{C'}\Vert\kappa\Vert_2+n^{1-\delta'}\Vert\kappa\Vert_1 .
 \qquad (2)
```

可取任意固定 $0 < \delta' < \min(\delta/2,0.4)$。若另有 $\Vert A\Vert_\infty\le n^{o(1)}$，则 (2) 还允许用原来的 $V_h$，每个 $h$ 只在 $v=h$ 补回一次，花 $n^{0.573976+o(1)}|\kappa_h|$。不能在 (1) 的对角项直接用这个补法。

对任意 $M$ 个移位，取 $\kappa_h=\overline{T_h}$ 后用一范数与二范数的比较，得到

```math
 \sum_h |T_h|^2\ll n^2(L^{2C'}+M n^{-2\delta'}).
 \qquad (3)
```

若全零则直接成立。故对固定 $J>0$，满足 $|T_h|>nL^{-J}$ 的移位至多 $O(L^{2C'+2J})$ 个。即使对每个 $h$ 取右列和截点的上确界，也只须各选一份越过门槛的见证。结论需要共用左权。

## 代入局部配平公式

用[第 205 轮](205-right-positions.md)的精确大位置公式或[第 206 轮](206-upper-denominator.md)的固定列公式。以下指它们右端的实际和，不计原归约误差。保留全部分子，将每个频率项乘以同一个

```math
 P(\alpha)=\sum_{|h|\le C_0n}\kappa_h\,\mathrm e(h\alpha).
```

记所得和为 $\mathcal S(P)$。有

```math
 \boxed{|\mathcal S(P)|\ll nL^{C_1}\Vert\kappa\Vert_2+
 n^{1-\delta_1}\Vert\kappa\Vert_1 .}
 \qquad (4)
```

其中 $C_1$ 可独立于段长参数， $\delta_1>0$ 固定。证明的关键是左商配平权还含右参数。

先用[第 204 轮式 (1)](204-merged-frequencies.md)把该权写成 $K_I(t,t_0)$ 乘 $P^-(t_0)>n^\theta$ 的指示再求和。这里 $I$ 改指左商段。按[第 200 轮](200-variable-roughness.md)， $\theta$ 是两个有理仿射式的较小者。固定右行后条件是两个乘积比较的并。按[第 60 轮](060-swap-means.md)用虚幂分离这些比较、跨侧互异和移动带的跨侧限制。**只分离跨侧条件**，保留上一轮所需的所有纯右长度界，必要时先补入它们。固定次分离的系数绝对和为 $L^{O(1)}$。每个右列中，反演系数仍可留在 $Waj_0$ 上，精确分母版本的短权留在 $Wd$ 上。

完整段条件 $ZT' < n$ 放在左侧，给定 $t$ 后至多一个 $I$。先在系数中对 $t_0$ 求和。第 204 轮给出 $\sum_{t_0}|K_I(t,t_0)|\ll L^{2A_0+3}$，其中 $A_0$ 是配平用的小模指数。给定 $m=Zt$，大素数位置来自 $m$ 的固定正幂以上的素因子，表示有界。因此合到 $v=n-m$ 的左权逐点为 $O(L^{2A_0+4})$，没有乘段数。

固定每一分离项，因

```math
 \mathrm e(h\alpha)\mathrm e(-(n-m)\alpha)
 =\mathrm e(-(n-m-h)\alpha),
```

所求正是 (2) 的原值版本。加回分离系数即得 (4)。同理 (3) 可用于改变相位中的 $n$ 而保持外参数不变的和，由 (4) 对支集在给定移位集上的所有 $\kappa$ 成立即可推出。

取 $P=1$ 时只剩第一项，仍不足以估计指定的那个整数。下一步用 (4) 估计公共硬区间并，并另查能否在 (3) 中同时放回随目标整数改变的全部截点。这里仍只涉及 $S_1$， $S_0$ 与其它区域不变。

## 核验范围

[CommonMultiplier.lean](../lean/CommonMultiplier.lean) 核验移位相位、复数平方展开、二次型的对角与交叉项上界、非零差、门槛和零点。

按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/CommonMultiplier.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化，完整冻结命题未证。
