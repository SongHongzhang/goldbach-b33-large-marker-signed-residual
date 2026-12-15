# 两个精确分母都集中在除数上端

**第 171 轮，2026-12-16。** 把[上一轮](170-full-center.md)的两个短截断和并入 Ramanujan 和。新的分母分别是 $pD,qJ$，其中 $D,J$ 可同时限在 $U$ 下方的窄区间内。新的两分母可能有公因子，以下也给出公因子的截断。

## 公式

沿用上一轮的 $C(p),c_q,R_d$ 与 $pVqW$ 平方自由条件。记 $L=\log n$， $T=\exp((\log L)^2)$，固定 $0 < \epsilon < 1$，置

```math
B=\exp(L^\epsilon),\qquad
M_d(x)=\sum_{\substack{k\le x\\(k,d)=1}}\frac{\mu(k)}k,\qquad
A_U(d)=\mu(d)M_d(U/d).
```

对每组标记和 $V,W$，再取平方自由整数 $D,J$，满足

```math
V\mid D,\quad W\mid J,\quad
U/B < D,J\le U,\qquad (D,J)\le B .
```

所指定的 $V,W$ 各自是对应整数中唯一超过 $\sqrt U$ 的素数，故也可以先取 $D,J$ 再读出这些位置，保留全部原限制。则

```math
\boxed{\displaystyle
S_1=\sum_{p,q,V,W,D,J}
(\log p)(\log q)C(p)c_q A_U(D)A_U(J)
\sum_{0 < m < n}\frac{R_{pD}(m)}{pD}\frac{R_{qJ}(n-m)}{qJ}
+o(n).}
```

每个分母仍是平方自由数，且 $(pD,qJ)=(D,J)$。这一步将两分母乘积限制在 $(pqU^2/B^2,pqU^2]$，不再需要对短因子作额外的整除检测。 $S_0$ 和其余区域不变。

## 恢复对称的两个截点

从[第 164 轮](164-signed-endpoint.md)的长短差开始，仍用 $V\le U/T$。在[第 161 轮](161-short-modulus.md)重展左商时，直接用 $C_{U/V}(t)$，代替上一轮的 $C_T(t)$。说明原因。

由[第 159 轮](159-projected-bands.md)的长度界，

```math
T\le U/V < n^{0.004265},\qquad 1\le U/W < n^{0.004975} .
```

若 $t$ 的最大 $n^{0.0355}$ 光滑约数不超过 $T$，两个左截点给同一个完整除数和。其余部分按[第 155 轮](155-rough-left.md)处理。光滑尾仍用 $T$，首枚中等素数 $\ell$ 的配对条件改为 $aV\le U < \ell aV$。这些比较可分离， $V$ 在移出 $\ell$ 后仍在剩余系数里。长短两支的右列没有改变。故这次替换也有任意次对数节省。

在上一轮的缺项估计中，完整左除数仍有 $aV\le U$。若 $V$ 被省去，新的 $[a]$ 上界为 $0.004265$。特别是两侧同时省去 $V,W$ 时，原来用到的 $h < 0.091$ 改成

```math
h\le0.0855+0.004265+0.004975=0.09474 < 0.1381-0.00005 .
```

故 $X$ 行的余量仍够。其余各行只用完整除数上界。固定已省去的素数后， $aV\le U$ 也仍可分离。于是上一轮公式中的 $C_T(m)$ 可以改成 $C_{U/V}(m)$。

## 合入分母

先不加 $B$ 的两个截断。用 $\sum_{d\mid a}R_d(m)=a\mathbf1_{a\mid m}$ 并交换有限和，得

```math
C_X(m)=\sum_{d\le X}\mu(d)M_d(X/d)\frac{R_d(m)}d .
```

取 $X=U/V$， $D=Vd$。 $D$ 中除 $V$ 外的全部因子都小于 $n^{0.004265}$，与 $pVqW$ 互素。因 $U/D < V$，在 $M_d(U/D)$ 中增加与 $V$ 互素的要求没有影响。于是

```math
C_{U/V}(m)\frac{R_{pV}(m)}{pV}
=-\sum_{\substack{D\le U\\ V\mid D}}A_U(D)\frac{R_{pD}(m)}{pD}.
```

右侧同理，两负号相消。 $D,J$ 的短部分可以重合。这个计算不要求它们互素。

## 离开上端的代价

对 $d\le n$ 和 $B\le x\le n$，一致有 $M_d(x)\ll_{\epsilon,K}L^{-K}$，其中 $K>0$ 任取。用[第 5 轮](005-kernel-decay.md)的互素卷积，

```math
M_d(x)=\sum_{\substack{v\le x\\ \ell\mid v\Rightarrow\ell\mid d\ (\ell\ {\rm prime})}}
\frac{M_1(x/v)}v .
```

当 $v\le\sqrt x$ 时，模一的任意次对数节省和 $\log x\ge L^\epsilon$ 足够，调和和至多 $1+L$。较大部分用 $\gamma=1/\log L$，由 $M_1$ 有界得到上界

```math
\ll x^{-\gamma/2}\prod_{\ell\mid d}(1-\ell^{-1+\gamma})^{-1}
\ll \exp(-L^\epsilon/(2\log L))(\log L)^C .
```

欧拉积中 $\ell\le L$ 用 $\ell^\gamma\le\exp(1)$，其余至多 $L/\log L$ 枚。此处及下文乘积均按素数取。

为合计这一小量，对 $1\le m < n$ 记

```math
H(m)=\sum_{d\le n}\frac{(d,m)}d\le(1+L)\tau(m).
```

这是先用 $(d,m)\le\sum_{j\mid d,\ j\mid m}j$。平方自由时 $|R_d(m)|\le(d,m)$。固定 $pD$ 后， $p$ 只使用指数大于 $0.05255$ 的素数，且 $V$ 由 $D$ 唯一确定，故表示数有界。右边同样。以 $|A_U|\le1+L$ 作粗界，用柯西和约数矩合计 $H(m)H(n-m)$，只需 $nL^{O(1)}$。所以任一 $D,J\le U/B$ 的部分有任意次对数节省。

## 两个分母的公因子

写 $m'=n-m$。公因子大于 $B$ 时，按公因子 $g$ 放大，利用 $(gd,m)\le(g,m)(d,m)$，两列的绝对和至多为

```math
L^{O(1)}H(m)H(m')\,Q(m),\qquad
Q(m)=\sum_{B < g\le n}\frac{(g,m)(g,m')}{g^2}.
```

有 $Q(m)\le H(m)$。再对 $m$ 求和。用 $r,s\mid g$ 分别展开两个公因子，系数至多为 $rs$。若 $r\mid m,s\mid m'$，则 $(r,s)\mid n$，且 $[r,s]\mid g\le n$，其中方括号在此表示最小公倍数。因此同余解数至多 $2n/[r,s]$。得

```math
\sum_m Q(m)
\le 2n\sum_{g>B}\frac{\tau(g)^2(g,n)}{g^2}
\le 2n B^{-\gamma}
\sum_{g\ge1}\frac{\tau(g)^2(g,n)}{g^{2-\gamma}} .
```

最后的欧拉积在 $\ell\nmid n$ 处为 $1+O(\ell^{-2+\gamma})$，在 $\ell\mid n$ 处至多为 $1+O(\ell^{-1+\gamma})$，后一项用 $(\ell^k,n)\le\ell^k$。仍只损失 $(\log L)^C$。将 $Q$ 分成两个平方根，一个随两份 $H$ 用约数矩，另一个用刚得到的总和界。柯西后仍有任意次对数节省，完成证明。

## 核验范围

[DenomLocalization.lean](../lean/DenomLocalization.lean) 核验有限换序、附加素数的互素条件、加权尾界、素数局部界、两个同余的必要条件和乘积区间的对数预算。按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/DenomLocalization.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化。仍须控制这两个精确分母在有限整数区间上的相关，完整冻结命题未证。
