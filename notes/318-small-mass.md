# 小值范围内分开取二阶范数的代价

**第 318 轮，2026-12-16。** [上轮](317-ratio-all-moduli.md)式 (1) 中，若先对每对模数分别取两个二阶范数，再求绝对和，要求对所有实频率一致省幂，代价会过大。这里给出纸面下界，只用一个有限但很长的实区间。

## 只取素数的检验

固定充分大的偶数 $n$，取 $w=1$， $B=n^{1/176}$， $Q=B^{85}$， $J=B^{11}/2$， $M=B^{80}$， $N=B^{32}$。只用与 $n$ 互素的素数 $q\sim Q$ 及相异素数 $j,k\sim J$，同样要求 $(jk,n)=1$。各段取左闭右开的倍比区间。用[第 311 轮](311-frequency-overlap.md)的共同宽窗和上轮的短伸缩。写

```math
D=qjk,\quad S=D/M,\quad Y_q=(qJ^2)^2/M,\quad
V(l)=\phi(l/N)l^{\mathrm i t},
```

其中 $\phi$ 光滑支于 $(1,2)$，在内部一个固定区间上为一。用[第 314 轮](314-conductor-split.md)的 $A=A_{jk}$ 与 $W=W_{jk}(\cdot,1)$，记 $I$ 为模 $D$ 的本原特征中满足 $|W| < B^{-9.61}$ 的部分。范数对特征求和，不取平均。则

```math
\boxed{
\sup_{0\le t\le N^4(\log n)^2}
\frac1Q\sum_q\frac1{Y_q}\sum_{j\ne k}
\sqrt D\,\lVert A|_I\rVert_2\,\lVert W|_I\rVert_2
\ \ge B^{13.5-o(1)}.} \qquad (1)
```

可取所有行权为一。所有大素数共用一个 $t$。所估的是柯西给出的上界本身。

## 频率权的质量

先把 $e=1$ 的表达式延用到所有模 $D$ 的特征，即取第 311 轮的 $\lambda(s)$ 在单位上的乘法变换。对非本原特征，这个延用只用于计算范数。截到 $0 < |s|\le S B^{0.01}$，总尾重可比任意负幂更小。由 $2SB^{0.01} < q$，整数在模 $D$ 下无碰撞。按正交和第 311 轮式 (1) 的自内积，总平方质量为

```math
\varphi(D)\sum_{(s,D)=1}|\lambda(s)|^2
=B^{80+o(1)},
```

这里及下文略去任意小的尾误差。在 $j$ 或 $k$ 处为主时，剩余模数仍含 $q$，相同计算各损失至多总量的 $O(1/J)$。在 $q$ 处为主只有 $O(J^2)$ 项，每项有界。由[第 315 轮](315-ratio-moment-cut.md)式 (2) 的四次矩，删去本原大值只损失

```math
\ll B^{19.22+o(1)}(1+D/S^2)=B^{72.22+o(1)}.
```

故逐对有 $\lVert W|_I\rVert_2=B^{40+o(1)}$。

## 两次正交

记 $\mathbb E_t$ 为 (1) 区间上的均匀平均。对频率间距至少 $\Delta$ 的 $m$ 个指数函数，非对角内积的绝对行和至多为 $O(\log(2m)/(N^4(\log n)^2\Delta))$。按距离排序并积分即可。因此对互异的 $\log(l/v)$ 或四个短整数的乘积的对数，平方平均与系数平方和相差相对 $O(1/\log n)$。前者间距至少为常数乘 $N^{-2}$，后者至少为常数乘 $N^{-4}$。相同频率须先合并。

写 $a_\theta(l,v)$ 为 $T_{qj}(lx)\overline{T_{qk}(vx)}$ 在模 $D$ 单位群上按基 $\theta(x)$ 的系数， $T$ 见[第 313 轮](313-primitive-rows.md)。于是 $A(\theta)$ 由这些系数乘 $V(l)\overline{V(v)}$ 合成。取 $\phi$ 等于一的内段中相异的素数 $l,v$。比值既约，任一更大倍数超出支集，故

```math
\mathbb E_t\lVert A|_I\rVert_2^2
\ge (1-o(1))\sum_{l\ne v\ {\rm prime}}\sum_{\theta\in I}|a_\theta(l,v)|^2 .
```

先对全体特征作 Parseval。每对 $l,v$ 给出两核模平方之积在单位上的平均。小素数部分独立，各有均值 $p(p-2)/(p-1)^2$。大素数部分令 $u_{jl}(x)=|T_q(lx/j^3)|^2$。若把 $j=k$ 和 $l=v$ 也放入这个大素数部分，就得到

```math
\mathbb E_{x\bmod q}^*\left(\sum_{j,l}u_{jl}(x)\right)^2
\ge \left(\sum_{j,l}\mathbb E_x^*u_{jl}(x)\right)^2
\gg J^2N^2/(\log n)^4 .
```

用到了素数定理，排除 $n$ 的素因子只去掉有界个。由核的一致有界性，去掉两种相等项至多花 $O(JN^2+J^2N)$。这里只对大素数部分补全平方。

## 在唯一表示的比值上扣去大值

单侧的主特征系数为零。固定 $\theta$，两个单侧系数模平方之积至多为 $O(1/(jk))$。大素数处的模长等于

```math
|H(r)|,\qquad H(r)=\mathbb E_x^*
 T_q(rx)\overline{T_q(x)}\,\overline{\theta_q(x)},\qquad
r=lk^3/(vj^3)\pmod q .
```

若 $\theta_q$ 为主，则 $r\ne1$，因为 $lk^3,vj^3 < q$ 且不能相等。故由零频公式 $H(r)=-q/(q-1)^2$，在这一层每对 $j,k$ 总损失为 $O(N^2/q^2)$。

对任意固定 $\theta_q$，有 $\sum_r^* |H(r)|^2\ll1$。事实上把 $T_q$ 展成乘法级数， $H$ 的每个系数是两份系数的乘积，其中一份取共轭，两者的特征相差指定的扭转。因此每个系数是 $O(1/q)$，再用 Parseval 即得。固定 $j,k$ 时上面的素数比值模 $q$ 互异，因为 $4N^2 < q$。所以每个大值特征在这些比值上的平方损失合计至多为 $O(1/(jk))$。由第 315 轮的八次矩，坏特征数至多为 $B^{76.88+o(1)}(1+D/S^4)$。逐对损失至多为 $B^{54.88+o(1)}$，比 $N^2$ 低一个幂。这个扣除只针对保留的比值。

## 让范数本身进入平均

以 $\mathbb E$ 同时平均 $q,j,k,t$，素数及有序相异对均用概率权。由以上结果 $Z=\lVert A|_I\rVert_2$ 满足 $\mathbb E Z^2\ge N^2 n^{-o(1)}$。另一方面先放宽到全体特征，再用 Parseval 与柯西，有

```math
Z^4\le\mathbb E_{x\bmod D}^* |F_{j,1}(x)|^4 |F_{k,1}(x)|^4 .
```

固定 $x$，对每行的四次幂用前述乘积对数的正交估计。每个整数只有约数级个四因子表示，各系数有界，故行的八次矩至多为 $N^4 n^{o(1)}$。于是 $\mathbb E Z^4\le N^4 n^{o(1)}$，由 $(\mathbb E Z^2)^3\le(\mathbb E Z)^2\mathbb E Z^4$ 得 $\mathbb E Z\ge N n^{-o(1)}$。乘上频率权范数、模数平方根及素数计数，指数为 $40+53.5+32+22-134=13.5$，证明了 (1)。

这没有给实际交叉项任何下界。真实反演允许截去很大的 $t$。下一步固定 $t$，先核对四个三阶核的完整相关能否直接算出配对系数的总平方，再用它改进大值切分。

[RatioSmallMass.lean](../lean/RatioSmallMass.lean) 的 `B33.mass_separate`、`B33.mass_trim`、`B33.mass_diagonal`、`B33.mass_interpolate`、`B33.mass_exponents` 核验比值唯一性、删项、有限平方不等式、两次柯西后的插值及指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RatioSmallMass.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
