# 按整数乘积合并两行

**第 517 轮，2026-12-17。** [第 516 轮](516-project-test.md)的模型没有真实的乘积原像。现在利用 $`h^2w`$ 的约数个数，把[第 514 轮](514-scale-window.md)证明中的三频率估计用于另一种平方。沿用[第 513 轮](513-shift-range.md)的参数、局部平均与分离权，取 $`6a+4c+\gamma<5.1`$，记 $`N=HK^2L^2`$。

## 对整个和用柯西

固定权，保留全部互素条件。写

```math
 P_q(h,k,w)=\sum_{u,v}
 \gamma_{uvh}\beta_{u,k}\eta_{v,w}D_g
 e_{qu}(-bv/(ghk))e_{qv}(-bu/(ghw)).
```

固定 $`z=h^2kw\bmod q`$，仅在 $`k`$ 上用柯西，列权留在和内。用 $`k`$ 可逆，改以 $`z/k`$ 为坐标，得到[第 515 轮](515-four-colours.md)的 $`W`$ 满足

```math
 W\ll\sup V,\qquad
 V=\frac1Q\sum_q\frac{qK}{N^2}
 \sum_k\sum_{\rho\bmod q}
 \left|\sum_{h^2w\equiv\rho\bmod q}P_q(h,k,w)\right|^2 . \qquad (1)
```

$`k`$ 仍取原有符号短区间，项数为 $`O(K)`$，截频另许任意小幂损失。这里从全和出发，包含同一小模数对。对已经展开的四色交叉项不能直接指定两份 $`k`$ 相等。

## 整数等式与少量进位

展开 (1)，令 $`h^2w-h'^2w'=mq`$。先看 $`(h,w)=(h',w')`$。逐模恰有

```math
 \frac{qK}{N^2}\sum_{h,k,w}|P_q|^2
 =\frac q{HK}\cdot\frac1{HK^2L^4}\sum_{h,k,w}|P_q|^2 .
```

第 514 轮证明中直接估了右侧第二因子的平均，故上式的平均至多

```math
 B^{o(1)}\frac Q{HK}
 \left(\frac1{gL^2}+\frac{\sqrt{Q/H}}K\right)
 \ll B^{-p-0.97+o(1)}. \qquad (2)
```

两项指数加 $`p`$ 分别小于 $`-0.97,-1.98`$。中心 $`(s,a,c,\gamma)=(56,0,0,0)`$ 时分别为 $`-28,-29`$（未加 $`p`$）。这里保留了同对上的 $`|D_g|^2`$，也允许事先限制小模数集合。

固定 $`m,q,k,h,w`$，右侧的整数 $`h'^2w'=h^2w-mq`$ 如为零就无解，否则只有约数级个解，因 $`|h'|`$ 是该整数的正约数，符号选定后 $`w'`$ 唯一。反向同理。用两倍乘积至多为平方和，任取逐 $`q,k`$ 指定的至多 $`B^{0.9}`$ 个进位，所得

```math
 \frac1Q\sum_q\frac{qK}{N^2}
 \sum_{k,h,w,h',w'}^{\rm selected}
 |P_q(h,k,w) P_q(h',k,w')|
 \ll B^{-p-0.07+o(1)} .
```

尤其整数等式 $`m=0`$ 整体满足 (2)，不必单独付每个既约比的代价。两侧用不同的允许权也成立。绝对值在小模数合计之后。

## 两列何时同时重合

模 $`q`$ 置 $`X=v/(uh),Y=r/(ih'),\rho=h^2w=h'^2w'`$。两列相位差在大素数处的总参数为

```math
 -\frac bg\left(\frac{X-Y}{k}+\frac1{\rho X}-\frac1{\rho Y}\right)
 =-\frac bg(X-Y)\left(\frac1k-\frac1{\rho XY}\right).
```

若 $`X=Y`$，因 $`HL^2=o(Q)`$，有整数等式 $`vih'=ruh`$。又有 $`(vi)^2w=(ru)^2w'\bmod q`$，由 $`4\ell+\kappa\le84.011<x`$ 仍是整数等式。于是 $`m=0`$。

反查 $`m=0`$，写 $`h=At,h'=Ct`$，$`t>0`$，$`A,C`$ 互素，则 $`w=C^2j,w'=A^2j`$。两处分子为 $`Cvi-Aru`$ 和其相反数。前者为零时 $`A,C`$ 同号，由 $`(A,v)=(C,r)=1`$ 得 $`|A|\mid i,|C|\mid u`$。写 $`i=|A|I,u=|C|U`$，则 $`vI=rU`$。因 $`(v,U)=(r,I)=1`$，得 $`v=r,I=U`$。反之这些条件在原允许范围内足够。例如 $`A=2,C=3,t=j=k=1,u=3,i=2,v=r=5,g=1`$ 满足这些算术条件。这里没有在合数模上除以未核实的单位。

因此只须进一步估计 (1) 中 $`m\ne0`$ 的带符号部分。此时 $`X-Y\ne0`$，合相位仍可能因第二个因子而消失。下一步先保留第一列的短倒数和，检查在所有小模数上平均能省下多少。

[IntegerRowB.lean](../lean/IntegerRowB.lean) 的 `B33.bhwint_norm`、`B33.bhwint_pair`、`B33.bhwint_split`、`B33.bhwint_num`、`B33.bhwint_lift`、`B33.bhwint_window` 核验归一化、平方平均、整数等式代入、相反分子、整数提升恒等式和邻域余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/IntegerRowB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
