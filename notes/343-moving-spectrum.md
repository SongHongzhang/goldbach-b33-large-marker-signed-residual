# 每个频率可以独立选择线性和二次相位

**第 343 轮，2026-12-16。** [上轮](342-reciprocal-rows.md)把两个取样点放到同一模数上。固定一个素数，另一素数所在的区间短于完整网格。下面直接在该区间证明两个不同频率之间的相关界。由此可以对另一端的每一行单独选取傅里叶系数并删去。以下为纸面推导。

## 完整网格与实际区间

取上轮的 $C^0$，先删去 $|d|\le DB^{-5.2}$，由上轮的一致界，相对 $QH$ 花费 $B^{-5.2+o(1)}$。其余频率组成集合 $\mathcal D$，记 $Z=|\mathcal D|\asymp DB^{0.01}$。设 $\log_B w\le0.0001$，如[第 326 轮](326-ratio-targets.md)取足够小的参数即可。固定素数 $u$，写

```math
p=u+jk,\quad N_d=M/j=wj^2|d|,\quad
A_d(k)=F_{u,a}(1/M+k\bar u/N_d).
```

其中 $\bar u$ 为模 $N_d$ 的逆元， $a,M$ 均随带符号的 $d$ 变化。令 $I$ 为 $Q < u+jk\le 2Q$ 对应的整数区间，长度 $L\asymp H$。有 $H B^{0.6} < N_d < u$。对整段 $I$ 定义 $A_d$，无需 $p$ 为单位。

在完整网格上作模 $N_d$ 的变换，给定一个频率就指定了 $y\bmod N_d$，每类有 $O(u/N_d)$ 个代表。因此未归一化的变换为 $O(\sqrt u)$。两个相同网格频率的碰撞等价于 $N_d\mid y-y'$。截到 $I$ 并乘任意实线性相位，只多一个对数。若两行的 $d$ 不同，则它们的周期也可能不同，不能直接沿用同一碰撞条件。

## 用同一素数作有限展开

写 $p=u+jk$，对 $y$ 在上轮的居中代表系上作有限展开

```math
e(-py/(uM))=\sum_{t\bmod u} c_{d,t}(k)e_u(ty).
```

令 $V_I$ 表示上确界加总变差。取 $|t|\le u/2$，则

```math
V_I(c_{d,t})\ll (1+|t|)^{-1},\qquad
\sum_t |c_{d,t}(k)|^2=1 .
```

确实 $p/M\ll H/N_d\ll1$，把 $p/M$ 当连续参数，系数及其一阶导数由等比和与分部求和给出相同上界。平方和是有限 Parseval。于是由上轮 (2) 的反向代入，

```math
A_d(k)=\sum_{t\bmod u} c_{d,t}(k)
 \mathcal K_u(-a(p/M+t))
=\sum_t c_{d,t}(k)
 \mathcal K_u\left(-\frac{\sigma n}{wj^2d}k-at\right).
\qquad (1)
```

第一处括号内的除法是模逆。固定 $t$ 后，斜率由带符号的 $d$ 唯一确定，因为 $2DB^{0.01} < u$。

对任何两个不同的 $d,f\in\mathcal D$ 和实数 $\beta$，有

```math
\left|\sum_{k\in I} A_d(k)\overline{A_f(k)}e(\beta k)\right|
\ll B^{o(1)}\sqrt Q. \qquad (2)
```

对 (1) 中的任意两项，两个仿射变换的斜率不同。用 [Fouvry、Kowalski 与 Michel 推论 3.3](https://arxiv.org/pdf/1405.2293#page=18)，秩与因子数均为二，任意模 $u$ 加性扭曲下的完整和均为 $O(\sqrt u)$。零点约定的差别只影响有限项。对任意子区间乘实线性相位再完成只付对数，故能分部求和合计系数。

同一方法给出

```math
\left|\sum_{k\in I}(|A_d(k)|^2-1)e(\beta k)\right|\ll B^{o(1)}\sqrt Q.
```

不同 $t$ 的截距互异。相同 $t$ 时先减一，非零扭曲仍用上述推论。零扭曲下由加法正交， $\sum_{z\bmod u}|\mathcal K_u(z)|^2=u-1$，减一后完整和为 $-1$。最后利用系数平方和恰为一。

## 实二次相位

在 (2) 左边把 $\beta k$ 改成任意实二次多项式 $P(k)$，上界变为

```math
B^{o(1)}\sqrt{H\sqrt Q}. \qquad (3)
```

固定 (1) 中的两项并先去系数，在任意子区间上将和的模平方按差 $h$ 展开。零差花 $O(H)$。非零差留下的相位 $P(k+h)-P(k)$ 为线性。两个不同斜率各出现两次，每个斜率的两个截距相差该斜率乘 $h$，故四个仿射变换互异。再用上述推论，因子数取四，得到每个差的代价至多 $O(\sqrt Q\log Q)$。合计、开方并恢复系数即得 (3)。

## 每行独立选取

固定任意 $|v_k|\le 1$。对 $i=1,2$ 定义

```math
U_{d,i}=\sup_{\deg P\le i}\left|
\frac1L\sum_{k\in I}v_k A_d(k)e(P(k))\right|,\qquad
\delta_1=\sqrt Q/H,\quad\delta_2=\sqrt{\delta_1}.
```

每个 $d$ 独立选择多项式。以 $L^{-1/2}A_d(k)e(P_d(k))$ 为行，行 Gram 矩阵的对角为 $O(1)$，不同两行由 (2)、(3) 至多为 $B^{o(1)}\delta_i$。用最大绝对行和界并取上确界，得到

```math
\frac1Z\sum_d U_{d,i}^2\ll B^{o(1)}(1/Z+\delta_i). \qquad (4)
```

在上轮 (4) 中令 $v_k=\gamma_u\overline{\gamma_p}$，不允许的素数对处置零。令

```math
G_d(k)=D a_{up}(d) F_{p,-a}(s^{-1}/M)
```

在相同位置也置零。其余位置 $s=p/u\bmod M$。对每一行作如下两次正交投影，每次都将投影所得部分删去。

1. 选任意实数 $\beta_d$，在基 $e((\beta_d+t/L)k)$ 中任选至多 $B^{21}$ 项。
2. 在余行上选任意实数 $\lambda_d,\eta_d$，在基 $e(\lambda_d k^2+(\eta_d+t/L)k)$ 中任选至多 $B^{5.2}$ 项。

两次的 $t$ 都走模 $L$ 完整剩余系。基按平均内积归一化。每次所选系数的平方和至多为 $B^{o(1)}$，因为初始 $G_d$ 有该均方上界且正交删除不增加范数。用柯西及 (4)，每次删去 $R_i$ 项对上轮 (4) 的影响，除以 $QH$ 后至多为

```math
B^{o(1)}\frac ZD\sqrt{R_i(1/Z+\delta_i)}
\ll B^{-5.2}.
```

两种 $\delta_i$ 的中心指数分别为 $-31.5,-15.75$。线性项删除后可以再选二次相位，两个投影不必交换。剩余行记为 $G_d^\circ$。于是只需证明

```math
\boxed{\Re\sum_u\sum_{d\in\mathcal D}\sum_{k\in I}
 v_k A_d(k)G_d^\circ(k)
 \ll QHD B^{-5.05}.}
```

这仍是待证的相关估计。单靠每行可以删掉的频率数无法控制余行。下一步检验两端在同一频率上反向取样时，能否在改变素数模数之前把两份取样合到一个算子上。

[MovingSpectrum.lean](../lean/MovingSpectrum.lean) 的 `B33.ms_alias`、`B33.ms_slope`、`B33.ms_shift`、`B33.ms_difference`、`B33.ms_gram`、`B33.ms_cost` 核验碰撞整除、斜率互异、截距碰撞的位移、二次差分、行和估计的标量步骤与指数预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/MovingSpectrum.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析归约未形式化，完整命题未证。
