# 合并光滑除数后在同一个商上比较两段素数

**第 180 轮，2026-12-16。** [上一轮](179-prime-balance.md)先固定短因子再换列。现在将它的小素数部分并入商，合并后才分正负。这样既能逐商消除短支，又能保留[第 163 轮](163-smooth-switch.md)的数量级。以下是纸面推导。

## 只用长模计数

沿用上一轮的标记、 $V,t,L,U,D,\delta$ 和两列 $P,C$，仍无联合带限制。置

```math
y=n^{1/(\log L)^3},\qquad E=n^{1/\log L},\qquad
s(h)=\prod_{\ell\le y,\ \ell\ {\rm prime}}\ell^{v_\ell(h)}.
```

取 $a\le n^\delta$ 且 $P^-(a)>y$，允许一。用两组素数

```math
I_a=\{W:D < [W]\le 1/16-[a]\},\qquad
J_0=\{W:0.05255 < [W]\le0.05752\},\qquad v_0=\sum_{W\in J_0}1/W .
```

固定右行和 $a$。对正整数 $s$ 定义

```math
\begin{aligned}
w_W(s)&=c_q\mu(a)\sum_{g\mid s,\ agW\le U}\mu(g),\\  f_{C,W}(s)&=\max(w_W(s),0),\qquad f_{P,W}(s)=\max(-w_W(s),0),\\  d_R(s)&=\frac1{v_0}\sum_{W\in I_a}\frac{f_{R,W}(s)}W,\qquad R=P,C .
\end{aligned}
```

对 $pVt+qah=n$ 的正整数解求和。两次都用系数 $(\log p)(\log q)$，再按以下规则乘权，所得计数记为 $N_+,N_-$。

```math
\begin{aligned}
N_+:\quad &\sum_{R=P,C}R(p)\sum_{W\in I_a,\ W\mid h} f_{R,W}(s(h)),\\  N_-:\quad &\sum_{R=P,C}R(p)d_R(s(h))\sum_{W\in J_0,\ W\mid h}1 .
\end{aligned}
```

则逐个充分大的整数有

```math
\boxed{\displaystyle S_1=N_+-N_-+o(n),\qquad
0\le N_+,N_-\ll nL^{0.99}(\log L)^{O(1)}.}
\qquad (1)
```

两段都在同一个 $h$ 上数素因子。计算下段的 $d_R$ 时，上段遍历全部指定素数，无须整除 $h$。由于这些素数都大于 $y$，若 $W\mid h$，则 $s(h/W)=s(h)$。仍保留 $S_0$ 和其它区域。

## 先在上段换列

以下每个长支都配一个短支。令 $m=pVt$。长支要求 $qaW\mid n-m$，在 $(n-m)/(qaW)$ 上取光滑部分。短支要求 $a\mid n-m$，在 $(n-m)/a$ 上取光滑部分，另除以 $qW$。

从[第 164 轮式 (1)](164-signed-endpoint.md)的合数列出发。先按上一轮的补带证明只补上段，保留 $c_q\mu(b)$， $[V]>0.0582357$。原合并带也满足相同的覆盖条件，未命中子积时用 $B\le e$ 即得合并带。写 $b=ag$， $g$ 的素因子均不超过 $y$。在长短两支各自的商内合并 $g$，就得到 $w_W(s)C(p)$。从这个权换到上段所列权，增加的是

```math
f_{P,W}(s)(P(p)+C(p)).
```

证明增量的长短差有任意次对数节省。对 $f=f_{P,W}$ 作除数反演

```math
f(s(h))=\sum_{j\mid h,\ P^+(j)\le y}\lambda_f(j),\qquad
\lambda_f(j)=\sum_{u\mid j}\mu(j/u)f(u).
```

有 $|\lambda_f(j)|\le2\tau(j)^2$，固定 $a,j$ 时关于 $W$ 的截点只来自 $agW\le U$ 且 $g\mid j$。由第 163 轮的光滑尾估计， $j>E$ 在两支合计都至多为 $nL^{O(1)}\exp(-(\log L)^2)$。余下用 $b'=aj$，则 $b'W\le UE$。按第 163 轮放宽模数的证明，复核撤带后的条件。记左重展后的完整除数指数为 $D_1$，右边为 $I=[b'W]$， $\eta=[E]$， $\alpha=[p],\rho=[q]$。有

```math
\alpha+\rho+D_1+I-1\le0.2105+\eta,\quad
\alpha+D_1-\rho-I>0.05823-\eta,\quad
\alpha-\rho-I\ge0.00005-\eta .
```

这里用到单独保留的 $[V]$ 下端。右标记余因子仍在原来的 $X,Y$ 区间内， $[W]>D$。第 163 轮的共同截距、换商和三个禁区只用这些长度及各位置的原始限制，联合带只提供额外比较。尤其在[第 160 轮](160-switch-left.md)的原位分组中， $D_1,I>0.05255$，增加至多 $\eta$ 的上端仍留固定余量。于是可用该证明删除增量。同理可删除 $|w_W(s)|(P+C)$ 的长短差。

## 再用下段代替整个短支

对 $d_R$ 作同一反演。反演是有限线性组合，所以其系数就是各 $\lambda_{f_{R,W}}(j)$ 按 $1/(Wv_0)$ 的加权和。因 $v_0$ 有固定正下界，该系数仍为 $O(\tau(j)^2)$，且不涉及下段的素数。先删同样的光滑尾。对 $j\le E$ 和下段素数 $W'$ 有

```math
[ajW']\le0.004975+1/\log L+0.05752\le1/16
```

对充分大的 $n$ 成立。这就是下段上端额外退让的原因。此时整个下段在[第 159 轮](159-projected-bands.md)的合并带外。用上一轮的补集估计删除每个左列的长短差。反演后 $aj$ 上的约数幂权只损失对数幂或任意小的幂次， $a,j$ 分解唯一。此步无需放宽子积窗口。

恢复光滑尾后，固定 $p,V,t,q,a$，两个短支共用 $s=s((n-m)/a)$。逐列恰有 $v_0d_R(s)=\sum_{W\in I_a} f_{R,W}(s)/W$。两短支相等，故只剩两长支。

## 同时控制两份质量

上段用 $|w_W|(P+C)$ 放大，下段按同样规则取放大后的调和质量。前两节证明这两份放大计数相差 $O_K(nL^{-K})$。因此只需估计放大后的上段。用第 163 轮式 (3) 恢复完整截断和。固定右长素数的倍比段 $(B,2B]$，写 $q=rR_0$，恢复时新加入的粗数为 $a'$。设

```math
H=\frac{n}{BR_0 Waa'},\qquad Y=\frac{U}{Waa'},\qquad
C_Y(k)=\sum_{d\mid k,\ d\le Y}\mu(d).
```

仍有 $H\ge n^{0.426}$， $Y\ge1$。同一双剩余类筛将这一段的贡献控制为 $B(\log L)^{O(1)}\sum_{k\le H}|C_Y(k)|$。这里可以放掉上段中的其它限制。 $\log Y\ge L^{0.9}$ 时由非零支集和二阶矩节省 $L^{0.01}$，否则对固定 $a,a'$ 的 $W$ 调和和节省 $L^{0.1}$。两个粗数的调和和均至多为 $(\log L)^{O(1)}$。合计 $O(L)$ 个倍比段即得 (1)。

下一步检查截断和的二阶矩能否按小素因子个数加权。现有上界仍高于线性尺度，没有给出两段之差的符号。

## 核验范围

[SmoothBalance.lean](../lean/SmoothBalance.lean) 核验下段退让、上段长度、按符号分解、非负放大、调和质量传递、反演与求和交换及误差传递。按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SmoothBalance.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化，完整冻结命题未证。
