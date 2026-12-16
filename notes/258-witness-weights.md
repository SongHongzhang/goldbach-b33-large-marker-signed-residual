# 两种截点各自只在一边产生约数权

**第 258 轮，2026-12-16。** 沿用[第 249 轮](249-short-interpolation.md)的 $P=P^{-1}$、 $R=P-V$ 和 $\beta$。给定任一素数 $x\mid m$， $x\le U$。把 $P$ 中每个标记的 $C_U(m/q)$ 换成一，所得记为 $M(m)$，仍含原来的符号和商下限。对 $xd\mid m$ 记 $l=m/(xd)$，定义

```math
A(m,xd)=\sum_{\substack{j\mid l\\ B < xdj\le D}}
\log(l/j) C_{D/(xdj)}(l/j).
```

[第 255 轮](255-paired-edges.md)只定位了两种除数。现在把相同除数的系数合在一起，得到精确公式

```math
\boxed{\begin{aligned}
R(m)={}&\sum_{\substack{d\mid m,\ x\nmid d\\U/x < d\le U}}
\mu(d)\big(M(m)-A(m,xd)\big)\\ &-\sum_{\substack{v\mid m,\ x\nmid v\\D/x < v\le D}}\beta_v(m).
\end{aligned}}
\qquad (1)
```

证明如下。标记均为大于 $U$ 的素数，故 $C_U(m/q)=C_U(m)$。在 $V$ 的 $b$ 求和中，若 $x\mid b$，低素数标记项为零。对 $C_U(b)$ 作第 255 轮的配对，每个留下的 $d$ 都有 $xd\mid b$，故 $b=xdj$。给定这样的 $d$，合计所有 $j$ 正得 $A(m,xd)$。

若 $x\nmid b$，则对 $C_{D/b}(m/b)$ 配对。留下 $e$ 满足 $x\nmid e,\ D/x < be\le D$。固定 $v=be$，反过来 $v\mid m,\ x\nmid v$ 时每个 $b\mid v$ 都可用，因为 $xv\mid m$。故其系数恰为 $\sum_{b\mid v}\mu(v/b)T(m,b)=\beta_v(m)$。两次换序均允许 $x^2\mid m$。

## 哪个因子承担约数权

记 $\tau_3$ 为有序三因子分解数。由 $j\mid je\mid l$ 得 $|A(m,xd)|\le L\tau_3(l)$。由标记下限 $n^{0.4618}$ 得 $|M(m)|\le2L$。又由 $d\mid b\mid v$ 得 $|\beta_v(m)|\ll L\tau_3(v)$。若 $x\le Y=\exp(L^{0.015})$，则

```math
|R(m)|\ll L\sum_{\substack{uv=m\\ U/Y < v\le U}}\tau_3(u)
+L\sum_{\substack{uv=m\\ D/Y < v\le D}}\tau_3(v).
\qquad (2)
```

这里用 $l\mid m/d$。两段分别只有 $u$ 或 $v$ 承担约数权，且不用对 $x$ 求和。

## 两种命中给不同的权

对含有上述 $x$ 的点，把[上轮](257-tolerant-sieve.md)中不同小素因子数的上限从 $0.003\log L$ 提到 $0.0034\log L$。原来的近根删点仍可保留原上限。以下给出两类点能同时删去的证明。

令 $c=0.0034$， $r=c\log L+15$。沿用上轮的 $K(m)\le L^T$，对 $h\mid m$ 有

```math
\tau_3(h)\le3^{\omega(h)}\tau(K(m))^2\le3^{\omega(h)}L^{o(1)}.
```

这由 $(e+2)(e+3)/2\le3(e+1)^2$ 逐素数得出。与标记配对时，在 (2) 每段称承担约数权的一侧为 $h$。仍按上轮提出 $g=(n,y)=ab$，设 $h$ 去掉对应公因子后为 $i$，另一侧为 $j$，允许对调矩形的两条边。

取 $t=c/4$。对上轮的每个筛素数 $\ell$，若 $\ell\mid q$ 给零，若 $\ell\mid i$ 给 $3t$，若 $\ell\nmid i,\ell\mid j$ 给 $t$，否则给一。真解上 $q$ 为大素数。因 $3t\le1$，忽略未筛素数只增大乘积，所以

```math
3^{\omega(h)}\le t^{-r}\prod_\ell w_\ell .
```

确实若计入所有整除 $m$ 的素数，则按整除 $h$ 与否分别给 $3t,t$，总权为 $3^{\omega(h)}t^{\omega(m)}$。两侧同时被整除时只给一次 $3t$。筛素数不整除 $g$，因而在 $i$ 上判断即可。

用上轮的独立随机剔除与偶数阶容斥，每个素数的主项因子变为

```math
(1-1/\ell)(1-2/\ell)+3t/\ell+t(1/\ell-1/\ell^2)
=1-(3-4t)/\ell+(2-t)/\ell^2.
```

新分类仍由可除事件的有限容斥给出，矩形误差不变。令 $E$ 是只取这批含极小素因子的余权。由上轮的指定倍数和估计

```math
[|E|,|P|]\ll nL^{0.015-\eta/2+c(1+\log(4/c))+o(1)}=o(n),
```

因为 $\log(4/c)<7.2$， $\eta/2>0.043$。近根族的标记配对沿用上轮。两族取并集后，自反射可统一按上轮较粗的 $4^r$ 与 $y=1$ 估计，指数至多 $-1+0.015+2c(1+\log(6/c))+o(1)$，仍为负。并集指示满足[第 256 轮](256-short-rows.md)的行条件，故双侧删点成立。

式 (1) 的第二行保留了完整的反演系数。下一步检验把这一行单独加回余权，能否对所有含极小素因子的点去掉 $D$ 窗口，同时保留大素因子处的零值。此时必须另估新增权的自反射。

## 严格核验范围

[WitnessWeights.lean](../lean/WitnessWeights.lean) 中 `B33.upper_witness`、`B33.lower_witness`、`B33.edge_reindex`、`B33.triple_divisor`、`B33.tilted_cost`、`B33.tilted_log`、`B33.tilted_budget` 核验两支整除关系、有限换序、三因子局部界、加权筛的局部代数和指数余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/WitnessWeights.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。完整重排、解析估计与原命题尚未形式化。
