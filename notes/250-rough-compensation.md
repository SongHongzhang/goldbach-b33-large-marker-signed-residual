# 改变近根标记的符号，消去粗数的三素因子正项

**第 250 轮，2026-12-16。** 沿用[上轮](249-short-interpolation.md)的记号。取 $\lambda=-1$，置 $W=D/B$，本篇不用上轮的任意附加权。称没有不超过 $U$ 的素因子的整数为粗数，称不超过 $W$ 的素因子为短素因子。

**结论。** 对充分大的 $n$，若 $D^2 < m < n$ 是无平方因子的粗数且 $H_{-1}(m)>0$，则它至少有四枚短素因子。四枚确实可能产生正值。取 $\lambda=0$ 则三枚就可能产生正值。

把两边的余权在 $m\le D^2$ 或含有素数平方 $p^2\mid m,\ p>U$ 处置零，只使反射改变 $o(n)$。前一集合大小至多 $nL^{-2H}$，后一集合大小 $O(n/U)$，余权受 $O(L\tau(m)^3)$ 控制。对指示函数用柯西，再对两权的平方用柯西和[第 8 轮](008-one-small-modulus.md)的固定阶约数矩，取 $H$ 充分大即可。

## 按短素因子分组

只需看无大于 $n/D$ 的素因子的点。交换反演和，有

```math
S(m)=\sum_{\substack{b\mid m\\ B < b\le D}} C(b)\log(m/b)C_{D/b}(m/b),\qquad
H_\lambda(m)=-S(m)+\sum_{\substack{q\mid m,\ \ell(q)=1\\qB < m}}\log q\,(C-C_{D/q})(m/q)+\lambda P_{(D,n/D]}(m).
```

对粗数， $D/q < U$ 使中间项为零，且 $C(b)=1$。若短素因子至多一枚， $C_{D/b}(m/b)$ 只能为零或一。若恰有两枚 $r < s$，负项必须满足 $rs\mid m/b$ 和 $bs\le D < brs$。配上 $br,bs$，二者的截断和均为一，三项净和为 $\log(m/(brs))\ge0$。由哪一枚整除配项可反求 $b$，不会重用。

以下设短素因子恰为 $r < s < t$。写 $R=rst,\ m=AR$。对每个 $a\mid A$，合计 $b=ad$、 $d\mid R$ 的贡献，记作 $S_a$，并置 $v=A/a$。因 $D/b < W$，余商中其余素因子都进不了截断和。

若 $B < a\le D$，换序得

```math
S_a=\sum_{e\mid R,\ ae\le D}\ \sum_{d\mid e}\mu(e/d)\log(m/(ad))
=\log(m/a)-\sum_{i\in\lbrace r,s,t\rbrace,\ ai\le D}\log i\ge0.
```

这里内和在 $e$ 有两个或更多不同素因子时为零。若 $a>D$ 则该组为空。

若 $a\le B$，负项只能来自 $b=ai>B$，其中 $\lbrace i,j,k\rbrace=\lbrace r,s,t\rbrace$，且 $aij,aik\le D < aR$。该项的系数为 $-1$，相邻两对的系数为一。合计所有负项与相邻两素数项，每对只用一次，得下表。

| 负项数 | 使用的两素数项数 | 净贡献 |
| --- | --- | --- |
| 一 | 二 | $\log v$ |
| 二，缺 $k$ | 三 | $\log(v/k)$ |
| 三 | 三 | $-\log R$ |

其余项非负。第二行用 $m>D^2>BW^3$ 得 $v>1$，故 $v>W\ge k$。下面只需补偿第三行。

## 互补除数及近根素数

第三行满足 $ar>B$， $ast\le D < aR$。于是 $v < n/D$，且对每个 $i$ 都有 $vi=m/(ajk)>D$。特别地 $v>D/r\ge B$。若 $v\le D$，则 $S_v=\log(m/v)=\log(aR)$，足以补偿。不同 $a$ 给出不同的 $v$，且被使用的组均在 $B$ 以上。

未补偿的组满足 $D < v < n/D$。此时

```math
1 < a<\frac{n}{DU^3} < W^2,\qquad
\frac{B^3}{a^2} < ar^3\le aR < n/D .
```

故 $a$ 为素数， $a\ge n^{1/4-o(1)}$， $R\le n^{1/4+o(1)}$。若 $v$ 也是素数， $A=av$ 只有一个未补偿组。因 $m/v=aR>D>B$，在 $H_{-1}$ 中恰有 $-\log v$，足以抵消 $\log R$。

## 近根除数是合数

令 $p$ 是 $v$ 的最小素因子。则 $W < p\le n^{1/4+o(1)} < B$。

**若 $pR\le D$。** 组 $p$ 中的 $pR>WU^3>B$。凡更小的子积通过下限，余下的完整莫比乌斯和都为零。故 $S_p=\log(A/p)$。这组尚未用过。只有一组待补时， $A/p\ge aW>R$。若还有别的未补偿组 $b$，它是整除 $v$ 的素数且 $b\ne p$，同样 $b\ge n^{1/4-o(1)}$。因 $bW^2>n/D$，必有 $v=pb$。至多这两组未补偿，且 $pb,pa>D\ge pR$，故 $A/p=ab>R^2$。

**若 $pR>D$。** 则 $p\ge n^{1/4-o(1)}$，所以 $v=pq$，其中 $p < q$， $a,p,q$ 均为 $n^{1/4+o(1)}$。由 $ar>B$ 及 $aR < n/D$，三枚短素因子均为 $n^{1/12+o(1)}$。对 $u=a,p,q$ 都有 $uR>D$， $B < uij < D$ 对每对不同的短素因子成立。这三个组尚未用来作互补配对，且

```math
S_u=-\log R+\sum_{i\in\lbrace r,s,t\rbrace,\ ui\le B}\log(m/(ui)).
```

因 $(ar)(ps)(qt)=m<(B+1)^3$， $ar>B$ 且 $qt\ge ps$，必有 $pr < ps\le B$。这两项至少补回 $2\log(m/B)>3\log R$。所有可能未补偿组都在这三组内。至此证明结论。

## 检验两道边界

下列各数均为互异素数的乘积。对给定指数 $\alpha$ 取素数渐近于 $N^\alpha$，同一指数取不同素数，这可由素数定理实现。各例均取 $n=2m$，让 $N$ 趋于无穷。等于 $1/2$ 的指数所对应的乘积与 $\sqrt n$ 同阶，落在 $(D,n/D)$。

* 三枚短素因子，指数依次为 $0.075,0.076,0.079$，另两枚为 $0.27,0.5$。只有 $0.27$ 一组给出第三行，近根素数本身大于 $D$。故 $H_0/L\to0.23$， $H_{-1}/L\to-0.27$。
* 四枚短素因子，指数均为 $0.095$，另两枚为 $0.18,0.44$。没有标记，也没有近根除数。通过窗口的 $b$ 分别是四枚短素数之积、 $0.18$ 对应素数乘两枚或三枚短素数，以及 $0.44$ 对应素数。于是 $S/L\to0.62-6(0.63)+4(0.535)+0.56=-0.46$，给出正值。
* 指数 $0.3,0.3,0.4$ 时只有最后一枚进入窗口， $H_{-1}/L\to-0.6$。

这几个例子只检验单点符号。仍需合计 $m$ 和 $n-m$ 的带符号乘积。下一步处理含有不超过 $U$ 的素因子的正项。

## 严格核验范围

[RoughCompensation.lean](../lean/RoughCompensation.lean) 中 `B33.triple_accounts`、`B33.complement_cost`、`B33.missed_cells`、`B33.rough_lengths`、`B33.rough_boundary` 核验三组对数收支、互补代数、整数截点、临界指数和例中的数值等式。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RoughCompensation.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。完整分组、渐近断言及原命题尚未形式化。
