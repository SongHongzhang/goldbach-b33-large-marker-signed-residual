# 负段在每个充分大偶数上的对数指数

**第 183 轮，2026-12-16。** 将[上一轮](182-isolated-cut.md)的调和下界移回原来的偶数移位。沿用[第 180 轮](180-smooth-balance.md)的计数 $S_1=N_+-N_-+o(n)$。记 $L=\log(2n)$， $\lambda=\log L$， $y=n^{1/\lambda^3}$， $b=1/\log 2$， $\delta=1-b+b\log b$。存在固定 $C>0$，使每个充分大的偶数 $n$ 都满足

```math
\boxed{\displaystyle
nL^{1-\delta}\lambda^{-C}\ll N_-\ll nL^{1-\delta}\lambda^C.}
\qquad (1)
```

上界是[第 181 轮](181-tilted-moment.md)的结果。下面纸面证明下界。它直接约束负段，未断定两段之差为负。

## 先换成短支，再取子集

第 180 轮证明整个下段的长短差有任意次对数节省。先作此替换，再在非负短支内取子集。只取 $a=1$、右行 $ZX$、左列 $P$。所以 $c_q=1$， $p$ 是素数， $q=rR$，其中 $r,R$ 都是素数。用 $s_y(m)$ 表示 $m$ 的最大 $y$ 光滑因子，保留 $m=pVt < n$。下段权在所有下段素数上合计后恰为

```math
\frac1q A_-(s_y(n-m)),
\qquad
A_-(s)=\sum_{\substack{n^{0.057525}< W\le U\\W\ {\rm prime}}}
\frac{\max(-C_{U/W}(s),0)}W .
```

因为左列 $P$ 接收 $w_W$ 的负部，且下段倒数和约去定义中的 $v_0$。两个标记对数仍在。取下面的参数盒，方括号表示以 $n$ 为底的对数。

```math
\begin{aligned}
0.5739\le[p]\le0.5741,\quad &0.36695\le[r]\le0.36705,\\  0.14295\le[R]\le0.14305,\quad &0.0609\le[V]\le0.0611.
\end{aligned}
```

它满足 $\Omega$ 的全部长度限制，尤其 $[p]-[q]\ge0.06255$， $[pq]\le1.0855$。素数 $V$ 满足原上端。将 $p$ 置于盒内互不重叠的完整倍比段 $(X,2X]$，共 $\gg L$ 段。固定 $X,V$，只取

```math
\frac{n}{4XV}< t\le\frac{n}{3XV},\qquad t\ {\rm prime}.
```

于是 $n/4 < m\le2n/3$， $t$ 满足粗数条件。所有后加限制只用于短支。

## 在一枚素数上筛出恰好的光滑部分

只保留上一轮构造的 $s\in\mathcal S$。固定 $X,V,t$，写

```math
B_s=\sum_{\substack{X < p\le2X,\ p\ {\rm prime}\\s_y(n-pVt)=s}}\log p .
```

精确条件为 $s\mid n-pVt$ 并且商没有 $\ell\le y$ 的素因子。对不同 $s$，这些事件互斥。 $\mathcal S$ 中的 $s$ 均与 $n$ 互素。因 $p,V,t>y$，整除 $n$ 的小素数自动被排除，其中包括二。

对其余小素数用容斥的奇数阶下界，取 $J$ 为不小于 $60\lambda$ 的最小奇数。每一项是 $sj\mid n-pVt$，其中 $j$ 平方自由，至多有 $J$ 枚素因子，均不超过 $y$ 且不整除 $n$。允许 $(j,s)>1$。模数指数至多为

```math
2/\lambda^2+(60\lambda+2)/\lambda^3 < 0.00995 .
```

剩余类 $p\equiv n\overline{Vt}\pmod {sj}$ 是单位类。按[第 162 轮的 Bombieri–Vinogradov 估计](162-baseline-size.md)，可将每个这样的素数和换为 $X/\varphi(sj)$，在 $s,j$ 合计并乘 $A_-(s)$ 后，总代价为 $O_K(XL^{-K})$，任意固定 $K>0$。说明重数。每个出现的模数至多有 $k+J$ 枚不同素因子，其中 $k$ 是上一轮的格数。 $s$ 平方自由，所以给定模数时至多有 $2^{k+J}$ 种分配。另有 $A_-(s)\ll 2^k$。两者均只花固定对数幂，故可以使用取最大剩余类的模平均。删去素数幂的代价也同第 162 轮。

从主项提出 $X/\varphi(s)$。若 $\ell\mid s$，再要求商被 $\ell$ 整除，模数中就多出一个 $\ell$ 的幂次。相应局部比例为

```math
\beta_\ell(s)=\frac{\varphi(s)}{\varphi(s\ell)}
=\begin{cases}
1/\ell,&\ell\mid s,\\  1/(\ell-1),&\ell\nmid s .
\end{cases}
```

因 $j$ 平方自由，各位置的比例相乘。 $\sum_{\ell\le y,\ \ell\nmid n}\beta_\ell(s)\le 2\lambda$ 对充分大的 $n$ 成立。补成完整乘积时的尾至多为 $\sum_{i>J}(2\lambda)^i/i!\ll L^{-10}$。对每个 $s$ 一致有

```math
\prod_{\ell\le y,\ \ell\nmid n}(1-\beta_\ell(s))
\ge\prod_{3\le\ell\le y,\ \ell\ {\rm prime}}
 (1-1/\ell)(1-1/(\ell-1)^2)
\gg 1/\log y .
```

第一因子用[第 29 轮](029-narrow-band.md)的素数倒数和，第二因子有正的绝对收敛乘积。尾部可直接吸收。由此

```math
\sum_{s\in\mathcal S}A_-(s) B_s
\ge \frac{cX}{\log y}\sum_{s\in\mathcal S}\frac{A_-(s)}{\varphi(s)}
-O_K(XL^{-K})
\gg \frac XL L^{1-\delta}\lambda^{-O(1)}.
\qquad (2)
```

这里 $c>0$ 固定，最后一步只用 $\varphi(s)\le s$ 和上一轮式 (1)。

## 把所有尺度乘回去

固定 $X,V$，可取的 $t$ 至少有常数倍的 $n/(XVL)$ 个。两枚右标记素数各在固定正宽度的指数区间内，故 $\sum_q(\log q)/q\gg L$，同样 $\sum_V1/V\gg1$。再计入 $p$ 的倍比段个数，(2) 右边除公共因子 $L^{1-\delta}\lambda^{-O(1)}$ 外给出

```math
\frac XL\cdot\frac n{XVL}\cdot L\cdot L=\frac nV .
```

各段都用同一组一致估计。对 $V$ 求和，再扣除最初的长短差误差，就得到 (1)。

因此只用 $N_+\ge0$ 得出的下界比 $-n$ 还低，差距随 $n$ 增大。即使在较远区的这一项，也必须保留某种比较或抵消才能沿这条路前进。这里没有给 $N_+$ 证明同样的下界，也不排除与 $S_0$ 或其它区域合计。

## 核验范围

[NegativeMass.lean](../lean/NegativeMass.lean) 核验参数盒、左加数范围、精确整除、局部比例、筛模数余量、各尺度乘积及误差传递。按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/NegativeMass.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化，完整冻结命题未证。
