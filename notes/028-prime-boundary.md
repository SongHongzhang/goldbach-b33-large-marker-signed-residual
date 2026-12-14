# 交叉项一侧只留粗数商

**第 28 轮，2026-12-14。** 对[第 26 轮式 (2)](026-shift-divisor.md)的整块 $D\ast T$，可以保留左边原来的素数标记，把它的带符号商权换成只取零和一的权。用到的配对对有重复素因子的商也成立。

## 非负权

沿用[上轮](027-pooled-energy.md)的 $U,B,L$，记 $C_V(a)=\sum_{e\mid a,\ e\le V}\mu(e)$。称最小素因子 $P^-(a)>Z$ 的正整数为 $Z$ 粗数，约定 $P^-(1)=+\infty$。设 $n^{0.437}< q\le n^{0.455}$ 是右侧标记， $I'$ 是此范围内任意区间，右侧仍用完整的 $P_{I'}$。取任意固定 $0.0005\le\zeta\le0.112$ 和 $Z=n^\zeta$。若复系数 $|\lambda_p|\le L^K\tau(p)^K$，正整数 $p$ 可带任意支集，则对每个固定 $A,K>0$ 有纸面估计

```math
\sum_{\substack{pa< n\\a>B}}\lambda_p
\left(C_U(a)-\mathbf1_{P^-(a)>Z}\right)P_{I'}(n-pa)
\ll_{A,K} nL^{-A}.
\qquad (1)
```

特别地，令 $I'=(n^{7/16},n^{0.455}]$，取 $\lambda_p$ 为素数 $p>n^{0.5915}$ 上的 $\log p$，其余为零。置 $\zeta=0.112$，得到

```math
D\ast T=
\sum_{\substack{pa< n,\ p>n^{0.5915}\\p\ {\rm prime},\ a>B,\ P^-(a)>n^{0.112}}}
(\log p)D(n-pa)+O_A(nL^{-A}).
\qquad (2)
```

因 $a< n^{0.4085}$，商至多有三个素因子，计入重数。若 $p\ge n^{0.664}$，商就至多有两个。左频率 $pa$ 只有一个超过 $\sqrt n$ 的素因子，所以左权逐频率在 $[0,L]$ 内。右权 $D$ 仍有符号。

## 截点两侧的配对

给定素数 $r\mid a$ 和整数 $V\ge1$，有精确恒等式

```math
C_V(a)=\sum_{\substack{e\mid a,\ r\nmid e\\ e\le V< re}}\mu(e).
\qquad (3)
```

确实， $r\nmid e$ 时 $e\mid a$ 保证 $re\mid a$。若 $re\le V$，两项抵消。所有含 $r^2$ 的除数权为零。这证明了 (3)，也说明上端点等于 $re$ 时没有贡献。

令 $V=\lceil n^{0.0005}\rceil-1$，先用上轮式 (1) 将 $C_U$ 换成 $C_V$。展开差集后，每个 $d$ 满足 $n^{0.0005}\le d\le U$，取 $a=dk$，短变量 $t=d$，长变量 $m=pk$。条件 $dk>B$ 用[第 17 轮](017-right-cancellation.md)的区间分离，在合并 $pk$ 前把相位放到 $k$ 上即可。

若 $a$ 是 $Z$ 粗数，则 $C_V(a)=1$。余下取 $r=P^-(a)\le Z$，用 (3)，写

```math
t=re,\qquad k=a/t,\qquad m=pk.
```

因 $e\le V< re$，有 $n^{0.0005}\le t< n^{0.0005}Z\le n^{0.1125}$。反向给定 $t$，必取 $r=P^-(t)$、 $e=t/r$。在短变量端要求 $r\le Z$、 $r\nmid e$、 $e\le V< t$，权为 $\mu(e)$。对 $k$ 要求

```math
P^-(k)\ge r,\qquad tk>B .
```

这恰好恢复 $r=P^-(a)$ 与原来的每一项。允许 $P^-(k)=r$，否则会漏掉 $r^2\mid a$ 的项。

把 $P^-(1)$ 暂编码为整数 $n+1$。给定 $t$，这两个不等式分别限制 $P^-(k)$ 和 $k$ 落在一个整数区间。各自按第 17 轮的几何和积分分离，在长端保留相位，在短端保留归一化的区间和，总损失 $O(L^2)$。固定 $m$ 时只有 $\tau(m)$ 个 $pk$ 表示，合并后仍有固定次对数与约数界。再用上轮式 (1) 即得本轮 (1)。

同样的证明可将 $a>B$ 改成任意整数区间。若 $I'$ 的上端降到 $n^{0.438}$，由上轮的第二组参数，可取 $\zeta\le0.1355$。在 $p>n^{0.5935}$ 时有 $a< n^{0.4065}$，此时取 $\zeta=0.1355$，商至多为两个素数之积。

## 严格核验范围

[PrimeBoundary.lean](../lean/PrimeBoundary.lean) 中 `B33.prime_boundary` 在自然数除数集上核验 (3)，`B33.rough_sign` 核验粗数上的值，`B33.boundary_support` 给出非零时存在的平方自由端点除数，`B33.unique_large_prime` 核验大素因子的唯一性。按[第 1 轮环境](001-signed-overlap.md)运行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/PrimeBoundary.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。双线性估计和完整命题尚未形式化。
