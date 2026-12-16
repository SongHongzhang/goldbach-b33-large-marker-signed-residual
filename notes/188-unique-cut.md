# 同一个右商上只有一对因子贡献时

**第 188 轮，2026-12-16。** 考察[第 186 轮式 (6)](186-rough-derivative.md)的默认选列，只在 $s=1,a\le A_0$ 处使用比例，其余用 $C$。固定 $p,V,t,q$，先合并全部 $a,W$，把此时所得的权连同两标记对数记为 $J(p,V,t,q)$。取整个较远区。逐个充分大偶数有

```math
\boxed{\displaystyle
nL^{1-\delta}\lambda^{-O(1)}
 \ll\sum_{p,V,t,q}\max(\pm J(p,V,t,q),0)
 \ll nL^{1-\delta}\lambda^{O(1)}.}
\qquad (1)
```

沿用[上一轮](187-inside-window.md)的 $L,\lambda,\delta,\mathcal S,A_\pm$。关键是下界在合并之后仍成立。这里给出纸面证明。

## 先在整个右加数上查第二对

记 $m=pVt$， $v=n-m$， $s=s_y(v)$。限定 $s\in\mathcal S$，故 $1 < s < y$。若 $q\mid v$，记 $h=v/q$。此时 $J$ 是 $(\log p)(\log q)C(p)c_q$ 乘

```math
\sum_{\substack{a\le A,\ P^-(a)>y\\ W\ {\rm prime},\ W>n^{0.0574}\\aW\mid h,\ aW\le U}}
 \mu(a) C_{U/(aW)}(s).
\qquad (2)
```

这里 $A=n^{0.004975}$， $U=\lfloor n^{1/16}\rfloor$。在整个 $v$ 上，把满足同样范围、 $aW\mid v$ 且 $C_{U/(aW)}(s)\ne0$ 的对称为有效对。忽略 $\mu(a)$ 是否为零只会增加候选数。任何有效对都满足

```math
 U/(as) < W\le U/a ,
```

因完整莫比乌斯和为零。

先看上一轮式 (2) 中有贡献的项。它给出有效对 $(1,W)$，且 $qW\mid v$， $q=rR$ 为 $ZX$。若另有 $(a',W')$，则 $W'\ne W$。否则 $a'>y>s$ 使 $a'W>U$。又因 $a'$ 与 $W'$ 均无小于等于 $y$ 的素因子， $a'\le A < W,W'$， $r,R$ 都大于 $U$，必有

```math
 v=rR W W' a's k,\qquad P^-(k)>y.
\qquad (3)
```

这里 $k$ 可含重复的大素因子。反过来不要求每个此类分解都有第二个非零项。

## 保留第一对的实际权

用 $D_\pm$ 表示从上一轮 $B_\pm$ 中删去的部分，即存在第二对的那些项。证明

```math
D_\pm\ll n\lambda^{-5}
 \sum_{s\in\mathcal S}\frac{A_\pm(s)}s .
\qquad (4)
```

证明也适用于放宽到 $0.35\le[r]\le0.36705$ 及整个 $X$ 区间的素数 $R$。左边只用每个 $m$ 的表示数有界且 $P^-(m)>n^{0.0355}$。保留第一对的 $\max(\pm C_{U/W}(s),0)$，对第二对只计存在性，用所有 (3) 作上界。

将 $r$ 分入倍比段 $(B,2B]$，固定 $R,W,W',a',s$。则

```math
 k\le H=\frac n{BRWW'a's},\qquad H\ge n^{0.35}.
```

用到了 $W'a'\le U$， $[s]\le 0.0001$。按[第 29 轮式 (3)](029-narrow-band.md)筛去 $k$ 的小素因子，至多有 $O(H\lambda^3/L)$ 个。固定 $k$，令 $M=RWW'a'sk$，在 $r$ 上同时筛 $r$ 和 $n-rM$。对每个 $\ell\le y$、 $\ell\nmid 2nM$ 的素数排除两个剩余类，故剩余候选至多

```math
\ll B(\log y)^{-2}
 \left(\frac{2nM}{\varphi(2nM)}\right)^2
 +BL^{-10}+n^{o(1)}
\ll B\lambda^8/L^2 .
```

这里 $1-2/\ell\le(1-1/\ell)^2$，对多项式大小的整数其自身除以欧拉函数至多为 $O(\lambda)$。所有素数及粗数限制仅在上界中放宽。

两标记对数花 $O(L^2)$，倍比段共 $O(L)$ 个。乘回 $BH$ 后总的额外因子为 $O(\lambda^{11})$。 $R$ 的倒数和有界， $a'$ 的至多为 $O(\lambda^3)$。固定 $a',s$，由[第 9 轮式 (7)](009-balanced-cutoff.md)分部求和，

```math
\sum_{U/(a's) < W'\le U/a',\ W'\ {\rm prime}}\frac1{W'}
\ll \frac{\log s}{L}+L^{-2}
\ll\lambda^{-19}.
```

两端都超过 $n^{0.0574}$，用到了 $[s]\le2/\lambda^{19}$。此时第一枚 $W$ 的和仍给出原来的 $A_\pm(s)$。合计指数为 $11+3-19=-5$，即得 (4)。不能先把第一枚的截断和放大成约数个数，否则失去与原下界同一份调和量的比较。

## 合并后的上下界

在 $B_\pm-D_\pm$ 的每项上，整个 $v$ 只有一个有效对，故 (2) 恰为 $C_{U/W}(s)$。固定 $p,V,t,q$ 不会重复计数。由上一轮式 (4) 和本轮式 (4)，得到 (1) 的下界。

上界先作三角不等式，再用 $(P+C)|c_q|$ 放大左列与行权。所得绝对值和由[第 180 轮](180-smooth-balance.md)最后一节与[第 181 轮](181-tilted-moment.md)的移动截点估计控制。说明范围。 $W$ 的下端从 $n^{0.057525}$ 降至 $n^{0.0574}$，仍为固定正指数。恢复完整截断和所加的粗因子记为 $a''$，有 $Waa''\le U$，所以用于矩估计的商长仍至少为 $n^{0.426}$。按 $\log(2U/(Waa''))$ 分段时素数倒数和的界也不变。这里不要求在新的下端重新证明两段之间的平衡。

(1) 只排除了在这一级合并后靠单边非负性完成下界的做法。产生下界的子集仍可由上一轮的跨侧子积估计其长短差。下一步检验先合并所有右标记是否足以避开这个障碍。

## 核验范围

[UniqueCut.lean](../lean/UniqueCut.lean) 核验同一素数的排除、短区间、商长、互素合并、单项求和及损失预算。按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/UniqueCut.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化，完整冻结命题未证。
