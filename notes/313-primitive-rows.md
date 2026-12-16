# 把原来的混合平方归约到本原特征

**第 313 轮，2026-12-16。** [上轮](312-mellin-lines.md)在大素模上扣掉了三条乘法退化线。要把两个短变量和频率在全部素因子上分离，可以回到[第 306 轮](306-mixed-cuts.md)一开始的单位行。这里给出另一条纸面归约。

## 只保留各素数的非主特征

对素数 $p$ 定义

```math
T_p(x)=\mathbf1_{p\nmid x}\left(K_p(x)+\frac1{p(p-1)}\right),\qquad
T_r(x)=\prod_{p\mid r}T_p\left(\frac x{(r/p)^3}\right)
```

其中 $r$ 平方自由。由[第 299 轮](299-merged-weights.md)，单位上 $K_p$ 的平均为 $-1/(p(p-1))$。乘法反演遂给

```math
T_r(x)=\sum_{\chi\bmod r}^{\rm prim}
\frac{\tau_r(\chi)^3}{r\varphi(r)}\overline{\chi(x)} . \qquad (1)
```

确实，本原恰指每个局部特征均非主，减均值保留了这些特征的原系数。非单位上，两边都为零。特别地 $T_2=0$。

它与[第 307 轮](307-clean-kernel.md)的核满足

```math
U_p(z;l,m)=T_p(zlm)-\frac p{p-1}
(\mathbf1_{p\mid l}-1/p)(\mathbf1_{p\mid m}-1/p).
```

这是因为有一边被 $p$ 整除时 $K_p(zlm)=1/p$。下文从原单位行出发，以便让每个修正项都带上小系数。

## 需要证明的估计

仍记 $B=n^{1/176}$。在 $M,N,q,J$ 的指数与 $80,32,85,11$ 各相差至多 $0.002$ 的范围内，取 $w\le B^{0.004}$， $b=\pm n/w$， $j\sim J$ 且 $qj$ 平方自由， $(nw,qj)=1$。共同权 $W,V$ 沿用第 306 轮。只须对任意 $|\gamma_j|\le1$ 及某个统一的 $\sigma>0$ 证明

```math
\boxed{
\left(\sum_m W(m/M)\left|\sum_j\gamma_j\sum_l V(l) T_{qj}(blm)\right|^2\right)^{1/2}
\ll \frac{qJ^2}{\sqrt M}B^{-\sigma}.} \qquad (2)
```

该条件仍待证。以下说明它为何足够。

## 单行的上界不变

对 $r\mid qj$ 且 $q\mid r$， $z$ 为单位， $1\le X\le N$， $|v_l|\le1$，有

```math
\sum_m W(m/M)\left|\sum_{l\asymp X}v_l T_r(zlm)\right|^2
\ll n^{o(1)}(MX+X^2\sqrt r).
```

若局部短变量有一个不是单位，相关为零。否则在单位上各加 $1/(p(p-1))$ 只给完整相关带来 $O(1)$ 的误差，因原核一致有界。非零频仍可用第 306 轮的局部平方根界。零频则由该轮的单位正交公式扣去均值的平方乘 $p-1$，精确为

```math
\sum_x T_p(Ax)\overline{T_p(Cx)}=p(\mathbf1_{A=C}-1/(p-1))
\qquad(A,C\ne0).
```

故完整相关仍受 $n^{o(1)}\sqrt{r(r,h,l-v)}$ 控制。按第 307 轮式 (3) 对差和频率的约数求和即得，使用了 $X < \sqrt r$。

## 缩模时保住移位

在第 306 轮原行，先将初始四个指数及 $\log_B w$ 的偏差压到 $10^{-5}$，这可按第 307 轮首段选择参数。把大素数处的单位核换成 $T_q$，单行的平方范数开方误差至多 $n^{o(1)}\sqrt M N/q^2$，合计可忽略。

在 $j$ 的素因子上用 $\mathbf1_{p\nmid x}K_p(x)=T_p(x)-\mathbf1_{p\nmid x}/(p(p-1))$。令 $d\mid j$ 为取修正的素数之积，展开 $\mathbf1_{(lm,d)=1}$，得到每一项

```math
\frac{\mu(d)\mu(a)\mu(c)}{d\varphi(d)}\mathbf1_{c\mid m}
\sum_{a\mid l}V(l)\,T_{qj/d}(blm/d^3),
\qquad a,c\mid d .
```

这里 $a,c$ 可以有公共因子。对 $d\ge B^{0.001}$，去掉平方外的整除条件，取 $l=al'$ 并用单行上界。每项开方后至多

```math
n^{o(1)}d^{-2}\left(\sqrt{MN/a}+\frac Na(qj/d)^{1/4}\right)
\ll n^{o(1)}\frac{qJ}{\sqrt M} B^{-0.0019}.
```

每行仅有约数级项，故这部分可略。

对其余项固定 $d,a,c$，令 $l=al',m=cm'$，合并 $j'=j/d$。有

```math
M'=M/c,\quad N'=N/a,\quad J'=J/d,\qquad w'=wd^3/(ac).
```

分母是整数且与 $qj'$ 互素。新尺度及分母满足 (2) 的范围，原体积关系也保持，因为 $(qj')^3 w'=(qj)^3w/(ac)$。在 $j'$ 上的筛选并入系数。应用 (2) 后，乘回系数相对原目标只须支付

```math
\sum_d\sum_{a,c\mid d}\frac{\sqrt c}{d^3\varphi(d)}
\le \sum_d\frac{\tau(d)^3}{d^{7/2}} < \infty .
```

从而 (2) 推出第 306 轮式 (1)。下一步在 (2) 上进行[第 310 轮](310-product-frequency.md)的伸缩，核对交叉项中的导子及局部零频。

[PrimitiveRows.lean](../lean/PrimitiveRows.lean) 的 `B33.primitive_mask`、`B33.primitive_rank`、`B33.primitive_zero`、`B33.primitive_shift`、`B33.primitive_budget` 核验单位修正、两核关系、零频、体积与指数预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/PrimitiveRows.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析归约未形式化，完整命题未证。
