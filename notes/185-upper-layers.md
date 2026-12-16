# 上段短支可逐格删到哪一层

**第 185 轮，2026-12-16。** 保留[上一轮](184-smooth-projection.md)的 $L,\lambda,y,E,A$ 和每个右行。只考虑充分大的偶数。现在让右素数 $W$ 只取上段

```math
n^D < W\le n^{1/16}/(ag),\qquad D=0.0574.
```

在上一轮式 (1) 中改用此段，去掉归一化因子 $r_{ag}$。记两份和为 $N_R^H(z), M_R^H(z)$， $R=P,C$。令 $k=\omega(s)$ 为光滑部分中不同素因子的个数。固定一行，定义

```math
T_{R,k}=\sup_{|z(a,s)|\le1}
 \left| M_R^H(z\,\mathbf1_{\omega(s)=k})\right|,
 \qquad \sigma_n=n/\varphi(n).
```

即先在每个 $(a,s)$ 内作带符号和，再取绝对值相加。结论为

```math
\boxed{\displaystyle
\sum_{k\ge3}T_{R,k}\ll n\sigma_n/\lambda^3=o(n),\qquad
T_{R,k}\ll_k n\sigma_n\lambda^{6-3k}\quad(k\ge0\text{ 固定}).}
\qquad (1)
```

右行 $ZX$、左列 $P$ 时，对每个固定 $k$ 还有匹配的下界。因此在任意有界权下，不能把第一式的起点改为二。以下给出纸面证明。

## 留在上段的长短差

仍有

```math
S_1=\sum_{\rm rows}(N_C^H(1)-M_C^H(1))+o(n)
=\sum_{\rm rows}(M_P^H(1)-N_P^H(1))+o(n).
\qquad (2)
```

此外，对任意 $|z|\le1$，两列长短差之和为 $O_K(nL^{-K})$。说明下段删除所用的自由度。归一化的改动用上一轮的绝对误差。所有 $ag\le AE$ 下，原素数段都跨过 $n^D$。在下段 $X_{ag}^{11/12}< W\le n^D$ 上对 $s$ 作上一轮的反演。光滑 $j\le E$ 时，有

```math
[ajW]\le0.004975+1/\lambda+0.0574 < 1/16 .
```

区间下端仍高于 $n^{0.05255}$，上端低于[第 159 轮](159-projected-bands.md)合并带所要求的 $n^{0.057525}$。按[第 180 轮](180-smooth-balance.md)下段证明，可逐列删除这里的长短差。 $W$ 的区间依赖 $g\mid j$，用第 163 轮的分离，每个 $aj$ 只损失约数幂。反演尾部同上一轮。上段只需对 $P+C$ 换列，用上一轮式 (2) 第一式减去下段即可。

所以 (2) 可在每一格改用 $zC-(1-z)P$， $0\le z\le1$，**同时改变长短两支**。由 (1)，在 $k\ge3$ 的部分可再去掉整份短支。

## 先在素数段上求和

写 $B=1/16$， $x=[a]$， $h_\ell=[\ell]$。把 $M_R^H$ 中的 $W$ 倒数和换成对数积分，合计误差 $O_K(nL^{-K})$。因所有 $g\mid s$ 均有 $x+[g]\le0.004975+1/\lambda < B-D$，没有下端截断。定义

```math
F_s(x)=\sum_{g\mid s}\mu(g)\log\frac{B-x-[g]}D .
```

令 $H_R$ 表示固定右行的外和，保留 $m=pVt < n$、两个标记对数、 $c_q R(p)/q$，不涉及 $a,s,W$。由[第 162 轮](162-baseline-size.md)粗数商计数和各位置调和和有 $|H_R|\ll nL$。 $ZX,P$ 上由[第 183 轮参数盒](183-negative-mass.md)得 $H_P\gg nL$。上一轮式 (4) 给出

```math
M_R^H(z)=H_R\sum_{\substack{a\le A,\ P^-(a)>y\\(a,n)=1}}
 \frac{\mu(a)}{\varphi(a)}\sum_{\substack{s\le E\\P^+(s)\le y}}
 D_n(s) z(a,s) F_s([a])+O_K(nL^{-K}).
\qquad (3)
```

此误差对所有权一致，故亦控制各格误差的绝对值之和。若 $(s,n)=1$，有

```math
D_n(s)=\frac{C_y}{\varphi(s)}
 \prod_{\ell\mid s}\left(1+\frac1{\ell(\ell-2)}\right)
\asymp\frac{C_y}{\varphi(s)},\qquad
C_y=D_n(1)\asymp \frac{\sigma_n}{\log y}.
```

第一式取局部比例 $(1-1/\ell)/(1-1/(\ell-1))$。第二式用第 183 轮的收敛乘积和素数倒数和，补回 $\ell\mid n$ 时，大于 $y$ 的素数只给 $1+O(L/y)$ 的倍数。另有 $\sigma_n\ll\lambda$，将 $n$ 的素因子在 $L$ 处分段即可。

## 差分的阶乘和无序选择

当 $k\ge1$，记 $\ell_1,\ldots,\ell_k$ 为 $s$ 的不同素因子。对 $F_s$ 逐次用微积分基本定理，得

```math
F_s(x)=(-1)^{k+1}(k-1)!
\int_{\prod_i[0,h_{\ell_i}]}
 \frac{du_1\cdots du_k}{(B-x-\sum_i u_i)^k}.
\qquad (4)
```

故绝对值在 $(k-1)!\prod_i h_{\ell_i}$ 乘 $B^{-k}$ 与乘 $D^{-k}$ 之间。特别是两步长 $h,r$ 时，对 $b=B-x$，对数内的比为 $1-hr/((b-h)(b-r))$，严格小于一。 $k=0$ 时直接用 $0\le F_1\ll1$。

所有求和都可在非负上界中扩大。由素数调和和与分部求和，

```math
\sum_a\frac{|\mu(a)|}{\varphi(a)}\ll
 \prod_{y < \ell\le A}\left(1+\frac1{\ell-1}\right)\ll\lambda^3,
\qquad
\sum_{\ell\le y} h_\ell\sum_{j\ge1}\frac1{\varphi(\ell^j)}
=\sum_{\ell\le y} h_\ell\frac{\ell}{(\ell-1)^2}\ll\lambda^{-3}.
```

乘积及后两和中的 $\ell$ 均为素数。取 $k$ 个不同素数时无序和至多为后一上界的 $k$ 次方除以 $k!$。连同 (3)、(4)， $k\ge1$ 的主项绝对和至多为

```math
O\left(nL\frac{\sigma_n\lambda^3}{L}\lambda^3
             \frac1k\left(\frac{C}{\lambda^3}\right)^k\right)
```

其中 $C$ 固定。对 $k\ge3$ 用几何级数，得到 (1)。

## 两枚处的下界

取 $ZX,P$。限制 $A^{1/2}< a\le A^{3/4}$，要求平方自由、与 $n$ 互素且所有素因子超过 $y$。在此范围内

```math
\sum_a 1/\varphi(a)\gg\lambda^3 .
```

事实上每个完整倍比段 $(X,2X]$ 都有 $\gg X/\log y$ 个合格整数。对所有 $\ell\le y$ 用[第 183 轮](183-negative-mass.md)的奇阶容斥，这次在整数上局部比例为 $1/\ell$，取整误差至多 $y^{60\lambda+2}=n^{o(1)}$。再删去较大素数的平方倍数及整除 $n$ 的大素数的倍数，代价 $O(X(1+L)/y)$。合计 $\gg L$ 段即得结论。

固定 $k\ge1$，在 $(1/2,1)$ 内取 $k$ 个互不相交的正长度闭区间。每段取一枚不整除 $n$ 的素数，使 $\log\ell/\log y$ 在该段中。各段倒数和都有正下界， $s$ 取这些素数的积， $s\le y^k\le E$。于是 $\sum_s1/\varphi(s)\gg_k1$ 且 $|F_s|\gg_k\lambda^{-3k}$。当 $k=0$ 取 $s=1$，所选 $a$ 区间使 $F_1$ 也有固定正下界。在所选格上用 $z=\mu(a){\rm sgn} F_s([a])$，其余取零。(3) 给出

```math
T_{P,k}\gg_k n\sigma_n\lambda^{6-3k}.
```

特别地， $k=2$ 的短支可以达到 $n\sigma_n$ 的量级。这里使用的权消去了粗因子的符号。下一步保留 $\mu(a)$，只让权随 $s$ 改变，考察这两层能否随高阶一起消去。实际长支中的 $W\mid v$ 仍不允许直接作 (4) 的替换。

## 核验范围

[UpperLayers.lean](../lean/UpperLayers.lean) 核验局部比例、两步差分符号、去对角、几何尾、尺度合并与换列恒等式。按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/UpperLayers.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化，完整冻结命题未证。
