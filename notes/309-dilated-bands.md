# 伸缩到大素数的尺度，分清新增的频带

**第 309 轮，2026-12-16。** [上轮](308-shift-average.md)允许移动每个单位类的代表元。用一组平滑系数同时取同一类的所有代表，能把伸缩因子提高到约 $B^5$，并且保持精确等式。代价是若用完整平方上界代替所需的短频平方，会加入其他频带。以下为纸面归约。

## 一个正性给出的充分条件

用上轮的无撇记号。原来要估计[第 307 轮](307-clean-kernel.md)式 (4)，记

```math
F_b(m)=\sum_j\gamma_j\sum_l V(l) U_{qj}(b;l,m),\qquad
Y=\frac{(qJ^2)^2}M.
```

取 $C\ge1$ 使 $W$ 支于 $[-C,C]$，令 $P$ 为区间 $[q/(16CM),q/(8CM)]$ 中的素数。因 $q/M$ 趋向无穷，这样的素数存在，且 $B^{4.99} < P < B^{5.01}$。用上标 $(P)$ 表示只取 $P\nmid j$ 的和。

取实光滑函数 $\Phi$，支于 $(-1/3,1/3)$ 且在 $[-1/8,1/8]$ 上等于一。则对下列量在上述素数上作算术平均，只需有某个 $\delta>0$ 使

```math
\boxed{\mathbb E_P\sum_{t\in\mathbb Z}
 |\Phi(t/q)|^2 |F_{b/P}^{(P)}(t)|^2
 \ll Y B^{-\delta}.} \qquad (1)
```

甚至只要能选出一个合适的 $P$。实际分母变成 $wP$。不再把它当作第 303 轮原窗口内的分母。

确实，对每个这样的 $P$ 都有 $F_{b/P}^{(P)}(Pm)=F_b^{(P)}(m)$，包括原点修正。支集上 $|Pm|\le q/8$，故取 (1) 中 $P\mid t$ 的部分就控制了所需的平方。被删的 $O(J/P)$ 行用第 307 轮式 (3) 和柯西，代价至多

```math
n^{o(1)}(J/P)^2(MN+N^2\sqrt{qJ})\ll Y B^{-9}.
```

系数可逐个 $P$ 保持原来的值。这证明 (1) 足够。反推需要处理 $P\nmid t$ 的附加项。

## 完整平均中的分数平移

令 $\phi$ 为 $\Phi$ 的逆傅里叶变换，正向变换用负号。沿用上轮的 $L_A$ 与 $S_j$，记

```math
\begin{aligned}
H_P(x)=\sum_{j:P\nmid j}\gamma_j\sqrt{J/j}
\sum_{\substack{u\in\mathbb Z\\(u,j)=1}}\phi(u/j)
\sum_l V(l)
\frac{S_j(-bl/(q^2Pu))}{\sqrt j}
L_{bl/j^3}(x+Pu/j).
\end{aligned}
```

这里 $u$ 取完整的整数集合，绝对收敛。各平移均为 $P$ 倍。若写 $x=Pz$，两份普通和的参数都从 $b$ 变成 $b/P$，平移回到 $u/j$。但对应的傅里叶频率也要乘 $P$。

给定 $m\bmod q$，令 $t$ 为 $Pm\bmod q$ 在 $(-q/2,q/2)$ 内的代表。精确地有

```math
\boxed{\mathcal F H_P(m)=\sqrt{J/q}
\Phi(t/q) F_{b/P}^{(P)}(t).} \qquad (2)
```

证明时先改变量 $x=Pz$，于是傅里叶因子是 $e_q(-tz)$。再按 $u=a+jv$ 分组，把 $z$ 换成 $z+v$，同一 $a$ 的额外权为

```math
\sum_{v\in\mathbb Z}\phi(v+a/j)e_q(tv)
=e_{qj}(-ta)\Phi(t/q).
```

等式由泊松求和得到。因为 $|t/q| < 1/2$，所有非零整数平移都落在 $\Phi$ 的支集外。剩下的 $e_{qj}(-ta)$ 正好是上轮反演时多出的实相位。代回便得 (2)，这里无须估计舍入误差。

所以 (1) 等价于

```math
\mathbb E_P\frac1q\sum_{x\bmod q}|H_P(x)|^2
\ll \frac{qJ^5}{M}B^{-\delta}. \qquad (3)
```

## 哪些频率实际对应原平方

按 $m$ 也取居中代表。写 $t=Pm-rq$，则 $\Phi(t/q)\ne0$ 要求

```math
|m-rq/P| < q/(3P).
```

各带互不相交， $r=0$ 的中心带包含原来需要的所有频率。对其他带， $P\nmid t$，因 $|r| < P$ 且 $(P,q)=1$。在模 $q$ 的核中， $(b/P)t=bm$。模 $j$ 的核看到的却是 $b(m-rq/P)$。因此一旦取完整平均，不能把所有频带替换为同一个原平方。另一方面，若只保留原来的支集，换 $P$ 得到的正是同一个值（除去 $P\mid j$），无法把这些值当作独立样本。

## 剩余目标的尺寸

在 (3) 中取 $|u|\le jB^{0.01}$，尾部因 $\phi$ 快速衰减可省任意固定幂。平移相同要求 $u/j=v/k$，因为 $P$ 是模 $q$ 的单位且 $|uk-vj| < q$。故必有 $j=k,u=v$。对每个 $j$ 有 $\sum_u |\phi(u/j)|\ll j$，平方绝对值也一样。用上轮同一平移的精确正交，合计只花 $n^{o(1)}J^2N$，相对于 (3) 的尺度省 $B^{5.98-o(1)}$。

若整个 $j=k$ 都合计，由 (2) 及第 307 轮式 (3)（外长现在为 $q$，可用任意固定光滑权），代价至多

```math
n^{o(1)}\frac Jq\cdot J(qN+N^2\sqrt{qJ})
\ll n^{o(1)}J^2N.
```

整个 (3) 直接用行间柯西至多给 $n^{o(1)}J^3N$，中心指数 $65$，仍比目标大 $5$。对不同的 $j,k$，平移差为

```math
P\frac{vj-uk}{jk}.
```

下一步把 $vj-uk$ 固定，计算所有解沿共同平移方向的权。检验对 $P$ 的平均能否保留在大素数的相关内，尤其要区分只来自小模数的权与真正随 $P$ 振荡的部分。

[DilatedBands.lean](../lean/DilatedBands.lean) 的 `B33.band_interpolation`、`B33.band_unique`、`B33.band_phase`、`B33.band_scale`、`B33.band_det`、`B33.band_budget` 核验中心支集、频带唯一性、相位、两处缩放、平移差和预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/DilatedBands.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。傅里叶推导未形式化，(1)、(3) 和完整命题未证。
