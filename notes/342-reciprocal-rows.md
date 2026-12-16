# 先换元再互反，两端共用一个模数

**第 342 轮，2026-12-16。** 从[第 337 轮](337-prime-gap-trace.md)的双素数平均重新出发。将两处二阶和分别换元，再用模逆互反，能把相互依赖的部分写成同一单位群上互逆的两个元素。去掉实相位的合计代价在中心约为 $B^{-6}$。下面是纸面推导。

## 先核对整数行的预算

沿用[第 338 轮](338-prime-triangle.md)式 (1)，记 $H=Q/j,\ D=Q^2/T$， $b=\sigma n/w$。写 $u,p$ 为同类不同素数。令

```math
a=\sigma\,\mathrm{sgn}(d)n,\quad M=wj^3|d|,\qquad
C_{up}=\sum_{0 < |d|\le DB^{0.01}}a_{up}(d)
\mathcal K_u(-ap/M)\mathcal K_p(au/M).
```

带模数的分式取模逆。将左端 $u$ 扩充到正整数，逐项要求 $(u,npM)=1$，否则该项置零。右端仍为原素数。取固定非负光滑窗 $V$ 支于正倍比段，在原区间上至少为一。令

```math
\mathcal E=\sum_u V(u/Q)
\left|\sum_{p\equiv u\bmod j}\overline{\gamma_p} C_{up}\right|^2 .
```

原非对角合计在第 337 轮的 $E_j$ 中带有因子 $Q$，故柯西后绝对值至多为 $O(Q\sqrt{Q\mathcal E})$，忽略快速衰减尾项。只须 $\mathcal E\ll QH^2 B^{-10.1}$，开方后相对 $Q^3/j$ 省 $B^{5.05}$。由[一般模数的 Weil 界](https://arxiv.org/pdf/1609.06097#page=6)，每个 $C_{up}\ll \tau(u)$。所以平方中 $p=p'$ 的全部项，包括不同频率的交叉项，至多花 $QH B^{o(1)}$。

直接展开第一处二阶和，选 $x\asymp Q$ 代表模 $u$ 单位，可用一个支于 $(1,3)$、整数平移之和为一的光滑窗作用于 $x/u$。令 $m=Mx$，则

```math
e_u(x-ap/m)=e_u(x)e_m(ap/u)e(-ap/(um)). \qquad (1)
```

只需 $(u,m)=1$，取 $mv+uk=1$ 后用 $-v/u=k/m-1/(um)$。由[第 303 轮](303-rational-residue.md)式 (1)，实相位的大小至多为常数倍的 $n^\varepsilon D/|d|$。在 $|d|\asymp\Delta$ 上，对实相位指数函数作 $k$ 次尺度化微分，代价至多为 $O_k((1+n^\varepsilon D/\Delta)^k)$。小频率上不能据此取统一常数。

中心 $m$ 约为 $B^{176}$。固定两组 $x,d$ 与 $x',d'$，令 $u$ 按步长 $j$ 变动。两处互反后的模逆和右端两核可共用周期 $[m,m',p,p']/j$，方括号表示最小公倍数，另管与 $n$ 的互素限制。一般上界为 $wj^3|dd'|xx'pp'/j$，中心指数达 $478$，变量长度仅为 $H$。这项上界不足以支持直接完成，也不声称是最小周期。

## 让另一端素数乘进变量

回到 $C_{up}$。在模 $u$ 上改取 $x=py/M$，为单位间的双射。令 $s=p/u\bmod M$，则

```math
e_u(x-ap/(Mx))
=e_u(-a/y)e_M(-sy)e(py/(uM)). \qquad (2)
```

确实 $k=(p-su)/M$ 为整数且 $k\equiv p/M\bmod u$。在模 $p$ 处交换 $u,p$，同时换 $a$ 为 $-a$，故另一端只用 $s^{-1}$。定义

```math
F_{u,a}(\theta)=\frac1{\sqrt u}
\sum_{\substack{-u/2 < y\le u/2\\(y,u)=1}}
e_u(-a/y)e(-\theta y).
```

对 $(a,u)=1$，有

```math
\|F_{u,a}\|_\infty+u^{-1}\|F'_{u,a}\|_\infty
\ll \tau(u)\log(2u).
```

在 $h/u$ 上第一项由 Weil 界控制。一般点把 $e(-\theta y)$ 或 $(y/u)e(-\theta y)$ 在这段代表元上作模 $u$ 有限展开。由等比和及分部求和，第 $h$ 个归一化系数至多为常数倍的 $(1+u\lVert\theta-h/u\rVert)^{-1}$，合计仅付对数。此处 $\lVert\cdot\rVert$ 为到最近整数的距离。

## 合计实相位的误差

式 (2) 给出精确取样点 $s/M-p/(uM)$。改取 $s/M$，每项的误差至多为 $B^{o(1)}\min(1,Q/M)$，这里用的是完整变换的导数，逐项对 $y$ 取绝对值会多出平方根。另一端同理。令

```math
C^0_{up}=\sum_d a_{up}(d)
 F_{u,a}(s/M)F_{p,-a}(s^{-1}/M).
```

沿用原互素及截断条件。由 $a_{up}(d)\ll 1/D$ 及调和和，

```math
|C_{up}-C^0_{up}|
\ll B^{o(1)}\frac Q{wj^3D}\ll B^{-5.99} . \qquad (3)
```

这里 $Q,j,T$ 的指数偏差分别至多为 $0.0001,0.0001,0.0003$。因 $u\equiv p\bmod j$，写 $s=1+jr,\ s^{-1}=1+jr'$，则

```math
r+r'+jrr'\equiv0\pmod{M/j}.
```

两端的取样分别落在 $1/M+r/(M/j)$ 和 $1/M+r'/(M/j)$。无需假定 $j$ 与 $M/j$ 互素。

在原素数对上直接用 (3)，只需证明

```math
\boxed{\Re\sum_{u,p}\gamma_u\overline{\gamma_p} C^0_{up}
\ll QH B^{-5.05}.} \qquad (4)
```

也可在整数行内替换，原平方根的误差至多为 $O(\sqrt Q H B^{-5.99})$。这样只须对 $C^0$ 证明本轮开头的平方界。两项充分条件均未证。下一步考察 $M/j$ 上完整取样的相关，特别是同一频率在不同素数端点产生的重数，以及由完整群返回实际素数对的代价。

[ReciprocalRows.lean](../lean/ReciprocalRows.lean) 的 `B33.rr_bezout`、`B33.rr_split`、`B33.rr_change`、`B33.rr_ratio`、`B33.rr_grid`、`B33.rr_cost` 核验互反的整数与实数恒等式、域上换元、逆比值同余的整式、取样点与指数预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ReciprocalRows.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析归约未形式化，完整命题未证。
