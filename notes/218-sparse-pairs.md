# 短等差段中的稀疏频率对

**第 218 轮，2026-12-16。** [上一轮](217-above-root.md)在整个倍比段上估计例外数。限制到一个短等差段时，可以让两份短除数都进入内组。关键是对频率对的重数再平方一次，直接用实际出现的频率个数控制重复表示。

## 每段内的例外数

沿用上一轮的原素数计数 $G_s(n)$ 和允许的乘积比较。令 $N\le n\le2N$， $L=\log(2N)$。固定

```math
 \frac12 < s < \frac{93}{169},\qquad e=2s-1,\qquad
 e < r\le r_s=\min\left(\frac{73-128s}{25},\frac{145-256s}{41}\right).
```

对任意正整数 $M$ 和公差为 $M$、项数至多 $N^r$ 的等差段 $\mathcal A\subset[N,2N]$，任取固定 $J,\epsilon>0$，有

```math
 \boxed{\displaystyle
 \#\{n\in\mathcal A: |G_s(n)|>NL^{-J}\}\ll_{s,r,J,\epsilon} N^{e+\epsilon}.}
 \qquad (1)
```

| 区域 | $s$ | 最大项数指数 $r_s$ | 例外指数 $e$，略去 $\epsilon$ |
| --- | --- | --- | --- |
| [较远区](130-second-gap.md) | $0.511475$ | $0.301248$ | $0.02295$ |
| 整个第二块 | $0.5234$ | $0.240192$ | $0.0468$ |
| 第三块的一部分 | $0.55$ | $21/205$ | $0.1$ |

第一行也适用于该区的四素数项 $S_0$，因为[第 214 轮](214-signed-exceptions.md)已控制修正项。后两行允许按原区域裁剪。各段的例外可以不同，分割整个倍比段后相加不能直接得到同指数的全局界。

## 实际频率集上的计数

先给出一个整数计数。设 $\mathcal T$ 是至多 $K$ 个不同非零整数的集合，绝对值至多 $T$， $1\le K\le T$。取互素正整数 $d_1,d_2\asymp D$。记 $R_{d_1,d_2}(v)$ 为

```math
 t_1 d_2-t_2 d_1=v,\qquad t_1,t_2\in\mathcal T
```

的表示数。各参数至多为 $N$ 的固定次幂。以下 $\ll_\circ$ 允许任意小的幂次损失，在应用时也允许平滑损失 $N^{O(\eta)}$。对 $V\ge1$ 有

```math
 \sum_{d_1,d_2}\sum_{0 < |v|\le V} R_{d_1,d_2}(v)^2
 \ll_\circ D^2 K^2(1+K/D)\min\left(1,\frac V{KD}\right).
 \qquad (2)
```

同一表示和自身配对时，总数至多 $O(D^2 K^2)$。要计短差，固定 $t_1,t_2$，记 $l=(t_1,t_2)$、 $B=\max(|t_1|,|t_2|)$。非零差有至多 $2V/l$ 种，每种给 $O(1+Dl/B)$ 对 $d_1,d_2$。按绝对值从小到大排列 $\mathcal T$，第 $i$ 项至少为 $i/2$，故所有频率对的 $1/B$ 之和为 $O(K)$。得到 $O(V(K^2+DK))$。

两个表示不同时， $t_1\ne t_1'$，且

```math
 (t_1-t_1')d_2=(t_2-t_2')d_1,\qquad d_1\mid t_1-t_1' .
```

先选 $t_1,t_1'$，再选 $d_1$，只有约数级种选择。取 $t_2,d_2$ 后 $t_2'$ 唯一，总数 $\ll_\circ K^3D$。对短差，令 $b=(t_1,d_1)$。因 $b\mid v$ 且 $v\ne0$，有至多 $2V/b$ 种差。固定 $v$ 后， $d_2$ 在模 $d_1/b$ 的一个类内，只有 $O(b)$ 种选择。随后 $t_2,t_2'$ 都确定，故总数 $\ll_\circ K^2 V$。两部分合计即得 (2)。这里小差因子中的尺度是 $KD$，频率本身仍可远大于 $K$。

## 合并移位

取段内一个目标整数和其余 $R=N^\omega$ 个整数， $\omega\ge e+\sigma$， $\sigma>0$ 固定。为避免用虚设的段长，以下把 $r$ 暂取为实际项数的对数指数，可小于给定上限。于是 $m=\log_N M$ 满足 $0\le m\le1-r+O(1/L)$。

用[第 215 轮](215-sparse-shifts.md)的内积行和。对各移位 $z=Ml\ne0$ 分别先减去同余密度，再按上一轮分离右列的截点。密度仍对每个移位省任意对数幂。两个实际模数与 $M$ 的公因子若超过 $N^\eta$，逐移位按 $M$ 的大约数删去。固定模数 $x$，计数及绝对密度的合计都至多 $N^{1+o(1)}/x$。可分别要求标记不整除 $M$、短除数与 $M$ 的公因子至多 $N^\eta$。两模之间的公因子 $g>N^\eta$ 同样按 $z$ 的大约数删去。

固定其余 $g$，置 $g_1=(g,M)$、 $g_2=g/g_1$，只剩 $g_2\mid l$。按[第 138 轮](138-pooled-shifts.md)取两标记为外组，尺度 $P,W$，两份约化除数为内组，尺度 $A,B$。置

```math
 U=AB,\quad N_0=N/g,\quad H=PWU/N_0,\quad
 K=HR,\quad T=HN^r .
```

与该轮相同，先平滑两端，再泊松并截取非零频率 $k$。在对外组柯西前合并 $t=(l/g_2)k$，共同移位为 $M/g_1$。每个 $t$ 的重数为约数级，支集大小 $\ll_\circ K$，幅度 $\ll_\circ T$。窗可以随 $l$ 改变，按该轮对原来的 $k$ 作光滑分离。两标记均大于平方根，故 $U\ll_\circ K\le T$。以下尺度比较允许这些小损失。

内和平方的预算为 $PWU^2R^2$。记两实际模数的指数为 $x,y$， $h=x+y-1$， $u=\log_N U$， $b=\log_N B$。忽略 $O(\eta+1/L)$ 有

```math
 x,y\le s+1/16,\quad u\le1/8,\quad b\le1/16,\quad 0\le h-u\le e .
```

完全碰撞由 $t_1a_2b_2=t_2a_1b_1\ne0$ 的约数计数控制，其中 $a_i,b_i$ 为两内变量。只需先选左边，故碰撞指数为 $h-u-\omega\le-\sigma$。第二零频按实际频率对数 $O_\circ(K^2)$ 求和，指数 $2h-y+b < -0.099$。

## 短差与谱大筛

沿用[第 71 轮](071-paired-factors.md)内组分色和第二次完成。记两个内公因子为 $c,d$，最小公倍数分别为 $r_0,s_0$， $D=U/(cd)$， $F=r_0s_0\asymp UD$。给定 $c,d$ 后，式 (2) 中的 $d_i=(a_i/c)(b_i/d)$ 互素，恢复原变量只有约数级种选择。由删项， $(F,M/g_1)\le N^{4\eta}$。

取第二频率尺度 $M_*=Ws_0/P$，差值尺度 $TD$。当实际段长分别为 $M',V$，写 $w=V/(TD)$，则贝塞尔参数平方同阶于

```math
 \frac{M'}{M_*}\,w\,\frac{MN^r}{N}
```

乘以至多小幂次的修正。这里用 $M_*HDN_0\asymp (Ws_0)^2r_0$。按[第 61 轮式 (1)](061-spectral-average.md)， $M'$ 的平方根可吸收第一个长度比的负幂。式 (2) 和谱大筛末因子合并时，置 $k_0=K/U$、 $t_0=T/U$。对 $0 < w\le1$、 $1\le k_0\le t_0$ 有

```math
 \min(1,wt_0/k_0)(1+wt_0)\le2wt_0 .
```

故开平方后可吸收 $w^{-7/64}$，剩下 $O(\sqrt{T/U})$。超过标称尺度的小幂次仍可容许。由 (2) 还须付 $\sqrt{1+K/D}\ll_\circ\sqrt{cd}\sqrt{K/U}$。同第 138 轮，两个四次根各提出 $(cd)^{1/4}$，连同 $\sqrt{r_0M_*}/W\asymp U/\sqrt{PWcd}$ 及 $D^2/U^2$，总公因子权至多 $(cd)^{-3/2}$。

因此除以预算后的非零频贡献至多

```math
 \ll_\circ
 \frac{KU}{\sqrt{PW}R^2}\sqrt{\frac{KT}{U^2}}
 \left(1+\left(\frac{WB}{PA}\right)^2\right)^{1/4}
 M^{7/128}\left(1+\frac{\sqrt M}{U^2}\right)^{1/4}
 \left(\frac N{MN^r}\right)^{7/64}.
```

其指数为

```math
 \frac{\max(x,y)+y}2+\frac32u-1+h-u+\frac{r-\omega}2
 +\frac{7m}{128}+\frac{(m/2-2u)_+}4+\frac{7(1-m-r)}{64}.
```

按正部的两支分别取 $m=0,1-r$，用 $\omega\ge e+\sigma$，所得上界为

```math
 \max\left(2s-\frac{73}{64}+\frac{25r}{64},
           2s-\frac{145}{128}+\frac{41r}{128}\right)-\frac{\sigma}{2}
 \le -\frac{\sigma}{2}.
```

先按余量选小损失。于是任一行其余 $R$ 个内积的绝对和都为 $O_A(RNL^{-A})$， $A>0$ 任取。按上一轮在同一例外集上合计各分离项即可推出 (1)，取 $0 < \sigma < \epsilon$。

下一步检验能否让不同起点共用同一组大相关差值。例外数本身仍不能决定指定偶数的符号。

## 核验范围

[SparsePairs.lean](../lean/SparsePairs.lean) 核验重复表示的整除及唯一性、短差预算的代数、两种谱因子的吸收不等式、碰撞与第二零频、主指数和端点。解析推导未形式化，完整冻结命题未证。

按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SparsePairs.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。
