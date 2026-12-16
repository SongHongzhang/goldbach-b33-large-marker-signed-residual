# 同余条件在素数和辅助单位之间的分配

**第 363 轮，2026-12-16。** [上轮](362-class-lift.md)只留下模 $j$ 的条件。若愿意多平均一部分特征，则新增同余的收益可以全部留下。以下为纸面估计，仍然逐个保留实频率。

## 任意中间模数

取 $j\mid N\mid M$。在[第 360 轮](360-character-window.md)式 (1) 中，从一个模 $M$ 的固定特征出发，乘以所有模 $N$ 特征并平均。平均时同时扭曲两组端点权，并计入负号，故保留

```math
p+u\eta\equiv0\pmod N .
```

实频率和其余端点权不变。用[第 361 轮](361-layer-gap.md)的记号，固定大分母支内 $\max(s,s')\asymp S$ 的一段。设 $E_*=B^{10.39}$。该段对每个特征陪集的贡献满足

```math
\boxed{
\ll B^{o(1)}\frac{QH}X\frac HM
 \frac{E_*}N
 S_0} \qquad (1)
```

这里 $s\ne s'$ 的部分取 $S_0=S$， $s=s'=1$ 的部分取 $S_0=j$。取 $N=j^3$，可将高度上限取到 $B^{23.4}$，其余特征陪集仍逐个保留。取 $N=M$，高度上限可取到 $B^{65.1}$。两者在各自范围的总量都为 $O(B^{0.10}QH/X)$。后一种选择已平均全部有限特征。

## 只用一次中国剩余定理

固定 $t,d$，仍写 $f=Mt,\ d=(r,f)$。记

```math
F=f/d,\qquad G=(N,F),\qquad g=(j,G).
```

层内有 $s'+s\eta\equiv0\bmod F$，其中 $(ss',F)=1$。两个条件相容当且仅当 $ps\equiv us'\bmod G$，这里先允许所有提升，稍后再限制单位。依次计数。

1. 因 $p,u$ 在模 $j$ 下同属一个单位类，有 $s'\equiv s\bmod g$。当两者不等，每个 $s$ 至多有 $O(S/g)$ 个 $s'$。
2. 给定 $u,s,s'$，第二个素数 $p$ 限于模 $G$ 的一个类和模 $j$ 的原类。因此至多有 $O(Hg/G)$ 个选择。确实 $\mathrm{lcm}(G,j)\mid N\mid M$ 且 $M=o(Q)$，端点处的加一可吸收。
3. 两个同余指定了 $\eta$ 模 $\mathrm{lcm}(F,N)$ 的唯一余数。在模 $f$ 下恰有 $dG/N$ 个提升，限制为单位只会减少。

特别地，两个素数和提升一共至多 $O(H^2dg/N)$ 种。这里不能在第二步省下 $G/g$ 后，又在第三步按 $d/N$ 个提升来计。对 $s'\ne s$，再计入第一步恰好得到 $O(SH^2d/N)$。等比情形直接用 $g\le j$。

## 归一化

各端误差非零，每个误差决定分子，故分子对至多 $O(E^2)$，其中 $E=CQR/X\ll E_*$。每个 $s$ 有 $O(R/(sd))$ 个 $r$。层贡献的归一化因子为 $O(1/(MtR^2))$。在非等比情形对 $s\asymp S$ 合计，用 $\sum 1/s\ll1$ 得

```math
\ll \frac{S H^2 R E^2}{NMtR^2}
\ll \frac{QH}{X}\frac HM\frac{S E_*}{Nt}.
```

合计 $d\mid f$ 和 $t$ 只付约数与对数损失，等比时用 $j$ 替换 $S$。两组参数的中心附加指数分别为

```math
-0.7+23.4+10.39-33=0.09,\qquad
-0.7+65.1+10.39-74.7=0.09 .
```

[整个邻域](338-prime-triangle.md)内两者都小于 $0.10$。这证明了 (1) 和两个推论。对 $N=j$，此法多付了一份误差计数，仍应使用上轮的提升正交。

精确命中不受这些平均影响。大分母的最高比值可到约 $B^{101.31}$，尚超出两种范围。下一步在非等比部分联合保留实比值窗，比较固定素数和固定比值两种计数，查清对实频率局部平均所需的长度。

[ModulusShare.lean](../lean/ModulusShare.lean) 的 `B33.ms_compat`、`B33.ms_same`、`B33.ms_lcm`、`B33.ms_lifts`、`B33.ms_product`、`B33.ms_height`、`B33.ms_budget` 核验相容、同类消去、最小公倍数、提升数的代数、乘积、非零差计数的标量界与指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ModulusShare.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。特征平均与解析推导未形式化，完整命题未证。
