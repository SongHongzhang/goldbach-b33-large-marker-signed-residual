# 将公因子也放入平方

**第 44 轮，2026-12-14。** [上轮](043-modulus-average.md)的非对角在乘积边界尚有幂次余量。对角的困难在于逐个公因子开方后， $\sum_{g\mid n}g^{-1/2}$ 可能超过任意固定对数幂。把公因子放到柯西内层，利用四因子等积可以省掉这个和。

## 乘积上限

令 $L=\log(2n)$，沿用上轮的 $X,U,B,A_{pq}(b),K(b)$，其中 $|b_{i,j}|\le1$。对 $1\le Z\le n$ 和所有充分大的整数 $n$，存在绝对常数 $c>0$ 使

```math
\sum_{\substack{p>q>X\\pq\le Z}}
\left|A_{pq}(b)-\frac{nK(b)}{pq}\right|
\ll n^{1-c}+\sqrt{nZ}\,L^{45/2}.
\qquad (1)
```

这里 $p,q$ 取素数。因此对每个固定 $A>0$， $Z=n/L^{2A+45}$ 时右边为 $O_A(nL^{-A})$。对原莫比乌斯乘积权，完整密度可按[第 5 轮](005-kernel-decay.md)消去。在[第 11 轮式 (2)](011-inverse-fourth-moment.md)中例如可只留 $pq>n/L^{51}$，即

```math
\Re F(n)=2\sum_{\substack{p>q>X\\pq>n/L^{51}}}
(\log p)(\log q) A_{pq}(\mu\otimes\mu)+o(n).
\qquad (2)
```

这里用 $A=3$，允许两次对数， $p=q$ 由 $p\mid n$ 与约数界另删。剩余部分仍需逐点下界。

## 共同尺度与非对角

按上轮去掉商的下端点，平滑、分色并作泊松求和。现在将 $g\mid n$ 也分成倍比段 $g\asymp G$，与 $d,j,h$ 一起留在内层。统一使用

```math
H=PQDJG/n,\qquad T=Hn^{2\eta}.
```

上轮式 (2) 提出 $1/H$ 后，内振幅要多乘 $G/g$，傅里叶变换的自变量仍是 $hn/(gpqdj)$。这些比值均在固定倍比内，尾部与导数估计不变。只处理 $T\ge1$ 的段。染色施于约去公因子后的 $d,j$，所有 $g$ 共用同一次染色。

同样放宽两个外变量。展开平方后，对非对角才固定 $g_1,g_2$，记 $\ell=[g_1,g_2]$。两个相位之差变成

```math
e_{ys}\left(\frac n\ell\,\Delta\,\overline{rx}\right),
\quad
\Delta=\frac{\ell}{g_1}h_1j_2d_2-
       \frac{\ell}{g_2}h_2j_1d_1,
\quad r=d_1d_2,\quad s=j_1j_2.
```

其中 $\ell\mid n$。若 $\Delta\ne0$，固定 $r,s$ 的分解和第一个频率， $\Delta$ 仍唯一确定第二个频率。故[上轮式 (4)](043-modulus-average.md)的范数界原样保留。大参数改为 $n/\ell$，频率范围增至 $N\asymp TDJ\ell/G$。固定两份公因子只损失 $\tau(n)^2=n^{o(1)}$，这里有幂次余量。

具体地，在上轮式 (5) 中令 $\gamma=\log_n G$， $\lambda=\log_n\ell$，忽略有界倍数带来的 $O(1/\log n)$。以 $\gamma$ 代替原 $g_0$ 定义 $h,E$，以 $v=u+h+\lambda-\gamma$ 定义 $m=\max(v,2u)$，大参数处的 $1-g_0$ 换成 $1-\lambda$。于是

```math
1-\lambda+v=w+2u,\qquad
m\le2u+2\gamma,\qquad u\le1/8-2\gamma.
```

用 $\lambda\le2\gamma$，三行仍分别至多 $-13/128,-13/128,-3/8$。若某一短段只含一，上轮的逐模估计中，公因子比按非零整数 $(n/\ell)\Delta$ 的约数控制，仍有幂次节省。选取固定的充分小 $\eta$，这些项合计给出 (1) 的第一项。

## 等积计数

对角 $\Delta=0$ 等价于

```math
g_2h_1j_2d_2=g_1h_2j_1d_1.
\qquad (3)
```

两频率同号，且绝对值之比上下都有正常数界。按较大的绝对值分倍比段 $V$，记公共乘积的绝对值为 $k\ll GDJV$。计数时在 (3) 两侧分别保留 $d_i,j_i$ 的分色权上界 $\tau(d_i)\tau(j_i)$，放宽其他限制。每一侧的带权重数至多 $\tau_6(k)$，因为两个约数权各自把一个因子拆成了两个。这里 $\tau_r(k)$ 数 $r$ 个正整数的有序乘积表示。两种符号一并计入，得到

```math
\ll\sum_{k\ll GDJV}\tau_6(k)^2\ll GDJV L^{35}.
```

最后一步用 $\tau_6(k)^2\le\tau_{36}(k)$。在素数幂上比较从指数 $a$ 到 $a+1$ 的比值，由 $(a+6)^2\le(a+1)(a+36)$ 即得。其余用乘法性，再对前 35 个因子取调和和。

端点截断 $\psi$ 可选成总变差有界，故 $|\widehat\psi(t)|\ll\min(1,1/|t|)$，常数与平滑宽度无关。两项相乘给出 $O(\min(1,H/V)^2)$。对所有倍比段，

```math
\sum_V V\min(1,H/V)^2\ll H .
```

在 $V\le H$ 一侧累加 $V$，另一侧累加 $H^2/V$，各为几何级数。若 $H < 1$ 也成立。此处没有把截断高度 $T$ 当成有效长度。

## 归一化

于是内和平方的对角贡献至多 $PQ GDJH L^{35}$。乘上柯西外因子和 $1/H$，这一部分每块的代价为

```math
\frac{\sqrt{PQ}}H\sqrt{PQ\,GDJH L^{35}}
=\sqrt{nPQ}\,L^{35/2}.
```

只有 $P,Q,G,D,J$ 五个尺度要在开方之后相加。每个尺度至多 $O(L)$ 段，且 $PQ\ll Z$。由此得 (1)。若在展开平方之前就固定 $g$ 并逐个开方，上述四因子重数不能直接用于跨公因子的求和。

## 严格核验范围

[MixedDiagonal.lean](../lean/MixedDiagonal.lean) 的 `B33.common_scale` 核验通分和等积条件，`B33.pair_six_step` 核验素数幂比值的多项式不等式，`B33.diagonal_shell` 核验单段衰减上界，`B33.mixed_budget` 核验三项新指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/MixedDiagonal.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。计数、解析估计与 (2) 属于纸面推导。继续增加 $Z$ 时，逐行绝对值本身可能成为障碍。下一步检查超过乘积边界的实际标记对。
