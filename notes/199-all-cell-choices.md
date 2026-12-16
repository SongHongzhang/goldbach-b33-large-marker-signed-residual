# 逐行逐格任选比例仍有两种大质量

**第 199 轮，2026-12-16。** 令 $J_m$ 为[第 196 轮](196-shared-large-prime.md)定义的长支，取整个较远区、完整移动带和原粗数条件 $P^-(t)>n^{0.0355}$。同一左加数 $m$ 的全部表示先合计。对每个右行 $H$ 分别取任意实数 $0\le z_H(a,s)\le1$，其中 $a$ 是粗因子， $s=s_y(n-m)$ 是光滑部分。左列使用

```math
 z_H(a,s)C(p)-(1-z_H(a,s))P(p).
```

保留 $c_q\mu(a)C_{U/(aW)}(s)$、两标记对数和实际整除条件。对每个充分大偶数和每个 $\epsilon=\pm1$，一致地有

```math
 \boxed{\displaystyle
 nL^{1-\delta}\lambda^{-O(1)}
 \ll T_\epsilon:=\sum_{0 < m < n}\max(\epsilon J_m,0)
 \ll nL^{1-\delta}\lambda^{O(1)} .}
 \qquad (1)
```

这里 $1-\delta=0.913928\ldots$， $L=\log(2n)$， $\lambda=\log L$。特别包括[第 193 轮](193-section-decay.md)配平低三层、高阶完全用单素数列的版本。任意选列下 (1) 是关于长支的结论，若要用长支之和表示 $S_1$，还须消去对应的短支。

## 在同一光滑族中分两组

上界沿用第 196 轮的绝对权放大。下界两次都用[第 187 轮](187-inside-window.md)的 $\mathcal S$ 和 $A_\pm(s)$。写

```math
 b_s=z_{ZX}(1,s),\quad
 I=\{s\in\mathcal S:b_s\ge1/4\},\quad
 J=\mathcal S\setminus I,\quad
 Y_\epsilon(D)=n\sum_{s\in D} A_\epsilon(s)/s .
```

对任意固定 $K>0$，第 196 轮式 (2) 直接给出

```math
 T_\epsilon\ge c_1Y_\epsilon(I)-O_K(nL^{-K}).
 \qquad (2)
```

因原下界带非负权 $b_s$，直接保留 $I$ 并把四分之一并入常数即可。该证明靠合数列上的共享大素数保证所有非零项同号。

## 在第二组中反转截断和的符号

对 $J$ 用[上一轮](198-prime-test-box.md)式 (1) 的四素数加数，令 $f=\mathbf1_J$，**在该轮的计数中用符号 $-\epsilon$**，以下省略 $f$。只有单素数列可出现，它带有一个负号。取 $N_{ZX}$ 的每一项，要求整个 $v=n-m$ 只有一对有效因子 $(1,W)$，定义见[第 188 轮](188-unique-cut.md)。记删去的质量为 $D$。因 $[Q]>0.1381+d\ge0.1421$， $[Q] < 0.14405$， $0.507 < \rho\le0.50713$，右长素数满足

```math
 0.35 < [r]=\rho-[Q] < 0.36705.
```

故可用该轮式 (4)。左侧每个 $m$ 只有一个表示，且全部素因子都超过原粗数下端。保留 $f(s)$ 和第一枚 $W$ 上的实际权，得到

```math
 D\ll\lambda^{-5}Y_{-\epsilon}(J).
```

这里检查的是整个 $v$，否则另一个右标记可能使用另一对因子。

对每个留下的 $m$，所有非零项都用 $a=1$ 和同一枚 $W$。因 $-\epsilon C_{U/W}(s)>0$，在 $\epsilon J_m$ 中， $ZX$ 的贡献至少为该加数对应的无选权质量的 $3/4$。 $ZY$ 的贡献非负。 $ZG^3$ 不出现， $ZG^2$ 的系数绝对值为一，乘 $1-z_{ZG^2}(1,s)$ 后不会增加。即使同一 $m$ 有多个右标记，仍可在合计后用正部大于等于原值。再将扣除的两枚行放大到这一行的全部计数，得到

```math
 \begin{aligned}
 T_\epsilon&\ge \tfrac34(N_{ZX}-D)-N_{ZG^2}\\ &\ge 0.12 N_{ZX}-\tfrac34D-O_K(nL^{-K})\\ &\ge c_2Y_{-\epsilon}(J)-O_K(nL^{-K}).
 \end{aligned}
 \qquad (3)
```

第二步用上一轮式 (2) 的 $0.63$，最后用该轮的正下界并吸收 $\lambda^{-5}$。这里所有误差都是绝对的，对单个小集合没有声称相对精度。

## 两种下界共用同一光滑族

取 (2)、(3) 平均，再利用相同的光滑族，有

```math
 Y_\epsilon(I)+Y_{-\epsilon}(J)
 \ge n\sum_{s\in\mathcal S}\frac{\min(A_+(s),A_-(s))}s
 \gg nL^{1-\delta}\lambda^{-O(1)}
```

由第 187 轮式 (3) 即证 (1)。下界实际全部在 $\omega(s)\to\infty$ 的格上，因此低阶怎样配平都不影响结论。这里必须在每个 $s$ 上先取两种调和质量的最小值，仅有两份各自的总下界并不足够。

这排除了在该公式上只靠调整 $z_H(a,s)$ 将负部压到 $o(n)$。没有判断 $T_+-T_-$ 的符号，也没有覆盖依赖其它变量的选列。特别是上一轮四素数加数的长短差本来就可估计。下一步在取绝对值之前，依实际带宽删去带有较小素因子的左商。仍需保留 $S_0$ 和其它区域。

## 核验范围

[AllCellChoices.lean](../lean/AllCellChoices.lean) 核验长素数范围、两列符号、损失吸收、按格分配与下界合并。按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/AllCellChoices.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化，完整冻结命题未证。
