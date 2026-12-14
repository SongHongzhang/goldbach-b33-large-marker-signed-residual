# 先互反，再合乘两个谱系数和

**第 66 轮，2026-12-14。** 在[第 65 轮](065-row-spectrum.md)的第二类和里，完成另一端能改变短指标的长度。先交换模数，再把两个短谱系数和相乘。这样在较小的左模数上可以避免对固定大移位用逐点界。以下为纸面推导。

## 两个标记都可到 0.52

设 $B=\lfloor n^{1/3}\rfloor$， $U=\lfloor n^{1/16}\rfloor$， $D=\lfloor n^{0.0255}\rfloor$， $C_R(u)=\sum_{d\mid u,\ d\le R}\mu(d)$。定义

```math
Z_{pq}(R,S)=(\log p)(\log q)
\sum_{\substack{pu+qv=n\\u,v>B}} C_R(u)C_S(v).
```

不要求标记排序。在 $n^{7/16} < q\le n^{0.52}$、 $n^{7/16} < p\le n^{0.52}$ 的素数上，对任意 $1\le R\le D$ 和 $S=D$ 或 $S=U$，逐个充分大的整数有

```math
\sum_p\max_I\left|\sum_{q\in I}Z_{pq}(R,S)\right|
\ll_A n\log^{-A}(2n)
\qquad (1)
```

对任意固定 $A>0$ 成立。每个 $p$ 的区间独立选取。令 $C^\ast(u)=C_U(u)-C_D(u)$。在上述方形内，对行截面和列截面均为区间的任一区域，可把原来总和中的 $C_U(u)C_U(v)$ 换成 $C^\ast(u)C^\ast(v)$，误差仍有任意次对数节省。确实，差为

```math
C_D(u)C_U(v)+C_U(u)C_D(v)-C_D(u)C_D(v).
```

第二项交换角色后用 (1)。此结论可用于 $p>q$ 并附加乘积下限的区域。换完后的双尾结论针对总和，未在换向时保留任意行系数。特别地，两个标记都超过 $n^{0.51}$ 而不超过 $n^{0.52}$ 时，仍须处理两个除数同时大于 $D$ 的项。

## 一个不能直接用的全水平估计

曾考虑把短端的四次矩换成对水平平均的八次矩。若直接对全部旧形式使用如下猜测，则有反例。沿用[第 61 轮](061-spectral-average.md)的谱归一化，取含某个固定水平一 Maass 尖点形式 $f_0$ 的固定谱参数范围。考虑

```math
\sum_{F\sim R_0}\sum_{f\ {\rm at\ level}\ F}
\left|\sum_{m\sim Y} a_m c_f(m)\right|^2
\quad\stackrel{?}{\ll_\epsilon}\quad
(R_0 Y)^\epsilon(R_0+Y/R_0)\sum_m|a_m|^2 .
```

每个水平都可先把归一化的 $f_0$ 补成正交基。其系数比在水平一时缩小 $[\mathrm{SL}_2(\mathbb Z):\Gamma_0(F)]^{1/2}=F^{1/2+o(1)}$ 倍。取 $a_m$ 为 $f_0$ 的 Hecke 特征值的复共轭。由 [Rankin–Selberg 二阶矩](https://arxiv.org/pdf/2002.00591#page=1)， $\sum|a_m|^2\asymp Y$。仅此一项在所有水平合计就至少为 $Y^2 R_0^{-o(1)}$。取 $Y=R_0^2$ 即矛盾。这里只排除对任意系数包含全部旧形式的这个版本。

## 固定水平的乘积估计

在第 61 轮式 (1) 中，可将 $\mathcal P$ 换成

```math
\mathcal P_1=
\left(1+\frac{\sqrt{Gz}}F\right)^{1/2}
\left(1+\frac{GMN}F\right)^{1/2}.
\qquad (2)
```

符号均同该轮。Maass 尖点谱仍用旧形式分解，固定水平 $L\mid F$ 和两端的缩放 $d,e\mid F/L$。设 $e_0=(e,z),\ e'=e/e_0$。按该轮反演，提出 $\lambda_f(a)$，其中 $a\mid z$。剩下两端是

```math
A_f=\sqrt d\sum_i \alpha_{di}\lambda_f(i),\qquad
B_f=\sqrt e\sum_j\beta_{e'b_0j}\lambda_f(j)
```

和模长一的因子， $b_0\mid z/e_0$。在原区间外权取零。由 Hecke 关系

```math
A_f B_f=\sqrt e\sum_l t_l\lambda_f(l),\qquad
t_l=\sqrt d\sum_{uv=l}\sum_{(k,L)=1}
\alpha_{dku}\beta_{e'b_0kv}.
```

这里 $e l\le GMN$，因为 $euv\cdot db_0 k^2=e_0(dku)(e'b_0kv)$。用第 61 轮式 (3) 回插 $f_e$，才能在同一水平用短指标大筛。系数满足

```math
\begin{aligned}
\sum_l |t_l|^2
&\ll_\ast d\sum_{u\le M/d}\sum_v
\frac{M}{du}\sum_{k\le M/(du)}|\beta_{e'b_0kv}|^2\\ &\ll_\ast M\Vert\beta\Vert_2^2 .
\end{aligned}
```

先按 $uv=l$ 的约数个分解用柯西，再按 $k$ 用柯西和 $|\alpha_{dku}|\le1$。最后对 $u$ 作调和求和，每个 $kv$ 只有约数级重数。令 $w_f=|c_f(1)|^2$，谱参数上端为 $K\ge1$。故

```math
\begin{aligned}
\sum_f w_f|A_f B_f|^2&\ll_\ast M(K^2+GMN/F)\Vert\beta\Vert_2^2,\\ \sum_f w_f|\lambda_f(a)|^2&\ll_\ast K^2+\sqrt{Gz}/F .
\end{aligned}
```

两行相乘再开方即得所需界。全纯和连续谱用第 61 轮原来的两端柯西即可，因为 $(1+M/F)(1+GN/F)\le4(1+GMN/F)$。贝塞尔变换部分不变。这给出 (2)，未假设 Ramanujan 猜想。

## 交换完成求和的方向

回到第 65 轮式 (4)，沿用其 $P',W,V,H,T,h,\omega,v$ 的记号。该轮 $D$ 改记为 $D_1=V/c$，避免与本轮截点混淆。令 $F=cd_1d_2$， $\Delta=h_1d_2-h_2d_1$， $c=(b_1,b_2)$， $b_i=cd_i$。完全碰撞仍先按 $H/V$ 控制。对非零差值，在 $(x',Fw)=1$ 上用

```math
e_{Fw}(z\Delta\overline{x'})
=e_{x'}(-z\Delta\overline{Fw})\,
e\left(\frac{z\Delta}{x'Fw}\right).
```

新光滑相位的自变量绝对值 $\ll T/H$，故可一并分离。现在对 $w$ 泊松，保留 $(x',F)=1$，得到

```math
\frac W{x'} S(m,-z\Delta\overline F;x')
```

乘以光滑权，对 $x'\asymp P'$ 求和。零频相对代价 $\ll_\circ H^2/P'$，由 $\sum_{x'\asymp P'}(z\Delta,x')/x'\ll n^{o(1)}$ 即得。非零频取

```math
M\ll_\circ M_\ast=P'/W,\qquad N\ll_\circ N_\ast=HV/c .
```

用第 61 轮的 $r=F,\ s=1$，前因子提出 $W\sqrt F$，并用 (2)。这时

```math
X^2\asymp\frac{MN}{M_\ast N_\ast},\qquad
\frac{M_\ast N_\ast}{F}\asymp\frac{(P')^2}{z},\qquad
G=(F,z)\le n^{2\eta}.
```

最后一条仍由删去 $(b_0,n)>n^\eta$ 保证。第 65 轮式 (5) 的差值计数完全不变。按其后续的分离和柯西，把 $X^{-\theta}$ 在小参数时吸收到两个长度比中。对固定 $c$，除以 $P'WV^2$ 后的界为

```math
\ll_\circ \frac{\sqrt{F M_\ast} D_1^2 H}{P'V^2}
(1+H/D_1)
\left(1+\frac{c\sqrt n}{V^2}\right)^{1/2}
\left(1+\frac{(P')^2}{z}\right)^{1/2},
```

其中右端取 $F\asymp V^2/c$。在 $H\le V$ 时， $1+H/D_1\le2c$，故 $c$ 的代价至多 $c^{-1/2-2+1+1/2}=c^{-1}$，调和求和即可。总界为

```math
\ll_\circ \frac{HV}{\sqrt{P'W}}
\left(1+\frac{\sqrt n}{V^2}\right)^{1/2}
\left(1+\frac{(P')^2}{z}\right)^{1/2}.
\qquad (3)
```

## 代入方形的指数

取 $x=pd$， $d\le R$， $j\le S$。按第 65 轮删项，分离行区间和两个因子，最后恢复完整比较项。原来使用 $p>q$ 的大小信息在这里由下面的直接界替代。对 $x,q,j$ 的倍比段指数有

```math
a\le0.54551,\qquad 7/16\le\rho\le0.52,\qquad j_0\le1/16.
```

取 Vaughan 截点 $n^{0.066}$，有 $4(0.066) < 7/16$，且第一类的 $1.5a+0.066+j_0 < 0.95$。由 $a+\rho-0.066 < 1-0.0004$ 和 $a+\rho/2+2j_0 < 0.95$，第二类仍可按第 65 轮式 (3) 分组，故碰撞有幂次节省。新零频指数为 $2h-a < -0.25$。式 (3) 的指数为

```math
h+v-\frac{\omega+a}2+
\max(0,1/4-v)+\max(0,a-1/2)
\le-0.0004.
```

此处 $v=\rho+j_0-\omega$， $h=a+\rho+j_0-1$。最坏分组在 $\omega=\rho/2+j_0$。在 $a=0.5455,\ \rho=0.52,\ j_0=1/16$ 时，第 65 轮原界的指数为 $0.0271875$，改向后为 $-0.0005$。各段合计仍有幂次节省。比较项中 $q\mid x$ 时即便允许 $p=q$，也与 $(x,n)\le n^\eta$ 和 $(x,qj)\mid n$ 冲突。因 $S\ge D$，对受限莫比乌斯和仍有固定正幂的截点，从而得到 (1)。

## 核验范围

[ProductSpectrum.lean](../lean/ProductSpectrum.lean) 中 `B33.product_index`、`B33.product_cs` 核验旧指标和一次柯西，`B33.reciprocal_shape` 核验互反后的尺度，`B33.product_region`、`B33.product_gain` 核验指数上界与例子，`B33.tail_identity` 核验双尾恒等式。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ProductSpectrum.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。谱估计和渐近结论未形式化，双尾的单边下界未证。
