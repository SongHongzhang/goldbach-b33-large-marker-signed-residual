# 直接估计原积分的例外集

**第 14 轮，2026-12-14。** 本轮回到[原题](../README.md)，保留所有素数幂、取整、两个门槛和随 $n$ 移动的宽弧。下面的纸面证明独立于前面各轮的解析估计。

## 一个二次矩

设 $N$ 是充分大的整数， $L=\log(2N)$。对原式的复数值有

```math
\sum_{N\le n\le2N}|F(n)|^2\ll N^{59/24} L^{15}.
\qquad (1)
```

因此任取 $\lambda>0$，

```math
\#\{n\in[N,2N]: |F(n)|\ge\lambda n\}
\ll\lambda^{-2}N^{11/24}L^{15}.
\qquad (2)
```

例如取 $\lambda=L^{-1}$，得到除 $O(N^{11/24}L^{17})$ 个整数外的双侧界。奇偶均可。即使只有一个大偶数违反下界，它对 (1) 的贡献也可能在预算内，所以仍缺逐点结论。

## 在同一批整数上保留全部截点

用 $e(t)=\exp(2\pi i t)$，记 $B_n=\lfloor n^{1/3}\rfloor$， $D_n=\lfloor n^{2/3}\rfloor$， $U_n=\lfloor n^{1/16}\rfloor$。用两种区间

```math
\mathcal P_1(n)=(n^{7/16},\infty),\qquad
\mathcal P_2(n)=(n^{7/16},n^{59/128}].
```

对 $i=1,2$ 设

```math
S_{i,n}(\theta)=\sum_{\substack{p\in\mathcal P_i(n),\ d\le U_n\\ B_n < dj\le D_n,\ pdj\le n}}
\Lambda(p)\mu(d)e(pdj\theta).
```

变量 $p,d,j$ 均为正整数，包括 $p$ 为高次幂的情形。由 $a=dj$ 和 $m=pa$，这恰好将原和的三重指标重新编号， $p>U_n$ 自动成立。原权的负号在平方中消失，原式为

```math
F(n)=\int_{[0,1]\setminus W_n}
(S_{1,n}^2-S_{2,n}^2)e(-n\theta)\,d\theta.
\qquad (3)
```

固定 $i$，对整数区间 $I=[l,r]\subseteq[N,2N]$ 定义 $A_I$，保留在 $I$ 中每个 $n$ 都出现的三元组，权和相位不变。其条件正好是

```math
pdj\le l,\quad d\le U_l,\quad B_r < dj\le D_l,\quad
p>r^{7/16},\quad \text{当 }i=2\text{ 时还有 }p\le l^{59/128}.
\qquad (4)
```

固定三元组时，各条件分别截取一个前缀或后缀，所以该三元组有效的 $n$ 是一个区间，允许为空。固定 $p,d$ 时，(4) 中的 $j$ 仍在一个连续区间内。

## 所有截点共用的上确界

从 $[0,1]$ 去掉所有分母 $v\le B_N$ 的既约分数 $c/v$ 两侧宽度 $N^{-2/3}/v$ 的闭区间，分数包括端点 $0,1$。记剩下部分为 $\Omega$。因原题 $H_n/n\ge N^{-2/3}$，所有 $[0,1]\setminus W_n$ 都包含在 $\Omega$ 内。下文证明

```math
\sup_{\theta\in\Omega}|A_I(\theta)|\ll N^{35/48}L^2
\qquad (5)
```

对全部 $I$ 一致。由 Dirichlet 逼近取 $(c,v)=1$， $1\le v\le\lfloor N^{2/3}\rfloor$， $|v\theta-c|\le1/(\lfloor N^{2/3}\rfloor+1)$。于是 $v>B_N$ 且 $|\theta-c/v|\le v^{-2}$。

把 $pd$ 合成 $k$。非空项要求 $p\le l/(B_r+1)\le(2N)^{2/3}$，故 $k\le K=(2N)^{35/48}$。对给定 $k$，全部分解的权的模长之和至多 $\sum_{p\mid k}\Lambda(p)=\log k$。由 $j$ 区间的几何和，

```math
|A_I(\theta)|\ll L\sum_{k\le K}
\min(2N/k,\Vert k\theta\Vert^{-1}).
```

距离为零时取第一项。对于 $k\le v/2$，这些点彼此及与零的圆周距离至少 $1/(2v)$，代价 $O(vL)$。余下从 $v/2$ 起取倍比段 $T < k\le 2T$，每段再切成长度不超过 $v/2$ 的小段。每个小段至多一个最近点需使用 $2N/T$，其余按距离排序，合计给出

```math
\sum_{T < k\le2T}\min(2N/k,\Vert k\theta\Vert^{-1})
\ll(1+T/v)(N/T+vL).
```

所有倍比段之和为 $O((N/v)L+vL^2+KL)$。因为 $N/v,v\ll N^{2/3}$，这里 $vL^2\ll KL$，得到 (5)。直接在 $p,a$ 上作双线性柯西会放弃这个连续 $j$ 区间。

## 平方差与重数

把整数区间 $[N,2N]$ 递归平分到单点，两半的长度最多差一。树的深度为 $O(L)$。对每个结点 $I$，记 $I'$ 为父结点，根结点约定 $A_{I'}=0$。令

```math
D_I^*=A_I-A_{I'},\qquad G_I=D_I^*(A_I+A_{I'}).
```

沿含 $n$ 的路径求和，逐级消去中间平方，得 $S_{i,n}^2=\sum_{I\ni n}G_I$。关键在于

```math
\sum_I\int_0^1|D_I^*|^2\ll NL^6 .
\qquad (6)
```

每个三元组只在整个结点都有效、而在父结点并非处处有效时进入差。固定一层，除根外这样的父结点必须跨过有效区间的某个端点，最多有两个，每个至多一个子结点完全有效。因此每个三元组总共进入 $O(L)$ 次。

固定频率 $m$，全部可能三元组的绝对权之和至多

```math
\sum_{p\mid m}\Lambda(p)\tau(m/p)\le \tau(m)\log m.
```

故每个差在此处的系数模长至多 $L\tau(m)$，各差的系数模长之和至多 $O(L^2\tau(m))$。相乘控制平方和，再用 Parseval 即得 (6)，因为 $\sum_{m\le2N}\tau(m)^2\ll NL^3$。最后一个界可把两约数写成 $ga,gb$， $(a,b)=1$，再求和 $2N/(gab)$。

由 (5)、(6) 得

```math
\sum_I\int_\Omega |G_I|^2\ll N^{1+2(35/48)}L^{10}.
\qquad (7)
```

这种先对平方作差的写法让每个差只需与本结点及其父结点相乘。

## 移动的弧如何使用 Bessel 不等式

对固定 $G\in L^2(\Omega)$ 有

```math
\sum_{N\le n\le2N}
\left|\int_{[0,1]\setminus W_n}G(\theta)e(-n\theta)\,d\theta\right|^2
\ll L^4\int_\Omega |G|^2 .
\qquad (8)
```

先对整个 $\Omega$ 用 Bessel，余下只需处理 $\Omega\cap W_n$。考虑所有分母 $v\le B_{2N}$，半宽为 $H_{2N}/(vN)$ 的既约分数邻域。它们覆盖所需的全部宽弧，且由 $2B_{2N}H_{2N}/N<1$ 和不同分数的间距下界可知两两不交。端点 $0,1$ 各取半弧。

在这些邻域的并上，点 $\theta$ 有唯一对应的分数 $c/v$，因而有两个坐标 $v$ 与 $y=|v\theta-c|$。属于 $W_n$ 的条件正是

```math
v\le B_n,\qquad y\le H_n/n.
```

每个坐标分别按所有可能的阈值由小到大分成至多 $N+2$ 个格子，阈值归入左边格子。两个条件都只取前缀，无需 $H_n/n$ 随 $n$ 单调。把格子补空至二的幂，取两棵二进区间树。每个前缀可拆成 $O(L)$ 个不交结点，每个格子只属于 $O(L)$ 个结点，均由树深得到。

因此每个 $\Omega\cap W_n$ 都能拆成 $O(L^2)$ 个不交的矩形原像 $E$，各自与 $\Omega$ 相交。全体矩形原像中每个点至多属于 $O(L^2)$ 个。对所选积分之和平方用柯西，代价为 $O(L^2)$。放宽为全部矩形后，对每个固定的 $G\mathbf 1_E$ 用 Bessel，再由重叠次数最多损失 $O(L^2)$。这就证明了 (8)。

最后对 (3) 中每条路径的 $O(L)$ 个积分用柯西，交换结点与整数求和。每个结点的非负平方和可放宽到全部 $n$，用 (8) 及 (7)，总计 $O(L^{1+4+10} N^{59/24})$。两种 $i$ 的差再损失一个常数，得到 (1)。

## 严格核验的范围

[MovingCutoffs.lean](../lean/MovingCutoffs.lean) 中 `B33.row_interval` 核验 (4) 的共有条件，额外上截点用单调性。`B33.telescope_squares` 核验路径上的平方差。`B33.selected_bessel` 以每片的平方和界为假设，核验依频率选片时的求和不等式。`B33.increment_mass` 核验把非负质量合并后控制平方和的有限不等式，`B33.moving_cutoffs_budget` 核验三个幂指数。按[第 1 轮环境](001-signed-overlap.md)运行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/MovingCutoffs.lean
```

第一条无公理依赖，其余仅用 `propext`、`Classical.choice`、`Quot.sound`。树的覆盖计数、积分的 Bessel 不等式、几何和估计与完整归约尚未形式化。
