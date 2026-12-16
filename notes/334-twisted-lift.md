# 一侧乘素数，另一侧任意置换

**第 334 轮，2026-12-16。** [前两轮](333-short-gram.md)把乘子缩短。现在反过来，只在一侧乘以较长的素数，让另一侧保持原状。两列在大素数上的配对可以任选。以下为纸面推导。

## 一列足以承担两列的误差

取[第 332 轮](332-lift-spectrum.md)的定义， $U=B^{13.7}$， $M=XY$， $r=qj$， $m=xy$。令 $G$ 为乘素数的一列， $H$ 为原列，即

```math
G(t)=\frac1{PM}\sum_{pm\equiv t\bmod q} b_m,\qquad
H(t)=\frac1M\sum_{m\equiv t\bmod q} b_m,\qquad
b_m=\sum_{xy=m}f(x,y).
```

两列之和各为 $s=S_r/r$。对任意逐模选择的单位群置换 $\pi$，有

```math
\boxed{\mathbb E\left|q\sum_{t\ne0}G(t)\overline{H(\pi(t))}-|s|^2\right|
 \ll B^{-0.047}.} \qquad (1)
```

这里以及下文的平均均按 $1/(QJ)$ 合计允许的 $q,j$。只用第 332 轮 (2) 的逐模支集与二阶界。两列用不同的合格系数也成立，主项改为两份一次和的共轭乘积。

确实， $16M < q$ 给 $q\sum|H|^2\ll B^{0.001+o(1)}q/M\ll B^{5.002}$。要抵消这项，取第 332 轮的第 12 次幂，阈值 $B^{-10.1}$。固定 $j$ 时乘子集合仍与 $q$ 无关。写 $a_\chi=|P^{-1}\sum_p\chi(p)|^2$。由 $(2U)^{12}\ll Q^2$，

```math
A_q=\sum_{\chi\ne1}a_\chi^{12},\qquad
\mathbb E_q A_q\ll QB^{-12\cdot13.7+o(1)},\qquad
\max_{\chi\ne1}a_\chi\le B^{-6.5}+B^{11\cdot6.5}A_q.
```

用该轮 (4) 的逐个内积界，方差至多为

```math
\begin{aligned}
\mathbb E\,q\sum_{t\ne0}|G(t)-s/(q-1)|^2
&\ll B^{0.001+o(1)}
\left(\frac{Q B^{-10.1}}M + B^{-6.5}\right.\\ &\quad+\left.\left(B^{11\cdot6.5}
 +\frac{\sqrt Q}M B^{11\cdot10.1}\right)
 Q B^{-12\cdot13.7}\right)
\ll B^{-5.098}.
\end{aligned}
```

对扣除常数后的内积用柯西，先合计剩余类再合计模数，得到 (1)。常数项多出的 $|s|^2/(q-1)$ 可由原二阶界忽略。若用 $U=B^{13.2}$ 和阈值 $B^{-10.05}$，同一非对角预算中心指数为 $-0.349$，不足以支付右列的代价。

## 取负号，变为真正的正整数和

取 $\pi(t)=-t$，写 $z=(x,y),\ z'=(x',y')$，对应 $m,m'$。令 $K=UM/q$，其指数在 $8.699$ 与 $8.701$ 之间。仍以 $f_p$ 表示在 $f$ 中删去 $p\mid l$ 的短边项。则

```math
\boxed{\mathbb E |s|^2 =
\mathbb E\,\frac{q}{P M^2}\Re
\sum_{\substack{p,z,z',k\\pm+m'=kq\\ (k,j)\le B^{0.1},\ (m,m')\le B^{0.1}}}
 f_p(z)\overline{f(z')}+O(B^{-0.047}).} \qquad (2)
```

这里 $K\le k\le48K$，且 $M\le kq-pm\le16M$。故右侧的余量区间相对 $q$ 只占约 $B^{-5}$。由于 $k < p$，还必有 $p\nmid m'$。

先说明删项次序。用[第 331 轮](331-short-lift.md)的单行界， $(p,z)$ 上 $f-f_p$ 的平方平均为 $O(B^{-13.69})$。每个 $t$ 有至多 $O(K B^{o(1)})$ 个原像，故用 $|f-f_p|$ 构成的左列在 $q\sum_t|\cdot|^2$ 下也至多为 $B^{-13.69+o(1)}$。右列用 $|f|$ 仍有上面的 $B^{5.002}$ 界。故即使只保留任意配对子集，更换 $f$ 为 $f_p$ 的损失也小于 $B^{-4}$。

因此先用原 $f$ 估计坏对。固定 $z,k$，由 $p=(kq-m')/m$，可用的整数 $p$ 在长度至多 15 的区间内，每个 $m'$ 仅有约数级个分解。固定 $z',k$，由 $pm=kq-m'$ 也只有约数级个选择。假如对两侧每个固定点分别只有 $L$ 个可能的坏指标 $k$，用 $2|f(z)f(z')|\le |f(z)|^2+|f(z')|^2$，归一化坏对总量至多为

```math
B^{0.001+o(1)}\frac{qL}{PM}\ll B^{0.001+o(1)}L/K.
```

尤其可去掉任意 $B^{8.6}$ 个指标。若 $(k,j)>B^{0.1}$，逐个枚举 $j$ 的大约数，只有 $O(KB^{-0.1+o(1)})$ 个指标。若 $(m,m')>B^{0.1}$，这个公因子必整除 $k$，因为 $m,m'$ 都是模 $q$ 单位。对两侧各自枚举固定乘积的大约数，也得到同样的上界。最后对保留对替换左列，即得 (2)。

## 两处局部参数

设 $b=\pm n/w$。大素数处提出 $bt/j^3$ 后，两列的短边斜率为 $l/p,-l'$。若 $a l/p=-c l'\bmod q$， $0 < |ac|\le B^{13.6}$，因 $B^{13.6}NU=o(q)$，必有整数相等。由 $p\nmid l$ 得 $p\mid a$，矛盾。小模数处为 $blm/q^3$ 与 $bl'(kq-pm)/q^3$，不能直接共用同一坐标。

现在只须对 (2) 的带符号合计证明省幂上界，就能经[第 303 轮](303-rational-residue.md)处理临界区。两边的度数估计用于全体 $k$ 时仍只有 $B^{0.001+o(1)}$。下一步试 $\pi(t)=C/t$，让两个大素核的参数乘积不显含真实移位，检验支集限制和高斯和相位还留下什么。

[TwistedLift.lean](../lean/TwistedLift.lean) 的 `B33.twist_center`、`B33.twist_norm`、`B33.twist_degree`、`B33.twist_divisor`、`B33.twist_budget` 核验任意置换下的常数项分离和柯西、固定左点的乘子间距、公因子整除和指数预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/TwistedLift.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
