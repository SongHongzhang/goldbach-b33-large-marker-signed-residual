# 把基准移到同一个右商上

**第 169 轮，2026-12-16。** [第 161 轮](161-short-modulus.md)在模 $b$ 的计数中除以 $qW$。可以改在模 $qb$ 的计数中除以 $W$。这样两次计数都先固定右标记 $q$，其余部分只需在同一个商上计算。

## 商上的公式

采用[第 164 轮](164-signed-endpoint.md)的合并版， $m=pVt$， $0 < m < n$， $h=(n-m)/q$。取[第 160 轮](160-switch-left.md)的非负左列 $C$ 和四种右行 $c_q$。对正整数 $h$ 记

```math
C_X(h)=\sum_{b\mid h,\ b\le X}\mu(b),\qquad
K(h)=\sum_W\left(\mathbf1_{W\mid h}-\frac1W\right)C_{U/W}(h).
```

$K$ 也依赖外参数。 $W$ 遍历原条件下的素数，特别是保留两条带。此处的 $K(h)$ 与[第 149 轮](149-prime-center.md)的两素数比较权不同。于是

```math
\boxed{\displaystyle
S_1=\sum_{pVt+qh=n}(\log p)(\log q)C(p)c_q K(h)+o(n).}
```

仍取 $V\le U/T$ 的素数及 $n^{0.0355}$ 粗数 $t$。也可以用 $-P(p)$ 代替 $C(p)$，其中 $P$ 为单素数列。对[第 168 轮](168-pair-gate.md)的 $S_E$ 单独用此式时，左列换为该支的 $Z^2$，右系数为负一，所有新增条件都要保留。没有改变 $S_0$。

## 短模之间的比较

令 $L=\log n$。需要在原权下证明

```math
\sum \frac{(\log p)(\log q)C(p)c_q\mu(b)}{W}
\left(\mathbf1_{qb\mid n-m}-\frac{\mathbf1_{b\mid n-m}}q\right)
\ll_K nL^{-K}
\qquad (1)
```

对每个固定 $K>0$ 成立。左列可用同范围内的任意约数级权，允许固定个关于标记位置、 $V,W,b$ 的有理幂乘积比较。将 $W$ 上的条件先分离，再用 $\sum_W1/W\ll1$。其余右侧模数只到

```math
y=[qb]\le0.511475+0.00995=0.521425 .
```

实际上由[第 159 轮式 (2)](159-projected-bands.md)， $[b]\le e < 0.004975$，故以下统一用 $y\le0.51645$。

按第 161 轮的方法，在括号两项上一起重展左商。小模投影的证明只需将该轮式 (2) 的 $qW$ 改成 $q$，因 $q$ 的每枚素因子都超过 $n^{0.05255}$。短模权仍为对数幂量级，两份密度在共同截距的平方中仍逐项抵消小模，大模尾不变。有模 $b$ 的混合项对每对伸缩素数可按同余直接估计，模数对至多 $n^{0.51645+0.00995+o(1)}$。

两份模 $qb$ 的计数减密度只需[第 156 轮](156-same-difference.md)的同差合计。写 $a,y$ 为两份原模数的指数， $\lambda$ 为伸缩素数段的指数， $\beta$ 为非零移位指数。第二侧内组只取右标记去掉长素数后的余因子，指数记为 $s$，两带都这样取。两外组的原指数大于 $0.507$ 及 $0.507-0.21055$。移位中的固定差值、外变量支集和频率分离照旧。这里 $0.1381 < s < 0.21055$， $\lambda\le0.0355$， $1\le\beta\le1+\lambda$，忽略小损失。写 $h_0=a+y+\lambda-1$，三个相对指数含同差合计代价后满足

```math
\begin{aligned}
h_0-s+\lambda &\le-0.0342,\\ 2h_0-y &\le-0.379,\\  \frac{\max(a,y)+y}2+1.5s-1+\frac{7\beta}{128}
+\frac{(\beta/2-2s)_+}{4}
+\frac{7(1+\lambda-\beta)}{64}+\lambda
&\le-0.0514 .
\end{aligned}
```

原来较高的内组下限只用于碰撞，仍有 $h_0 < s$。外组长度均为正幂，移位与内组的大公因子仍按第 154 轮先删。这些余量足以沿用同差的平方和证明。故可按[第 155 轮](155-rough-left.md)的首枚中等素数与光滑尾，在 (1) 中把粗数指示换成 $C_T(t)$。

写 $t=a_0k$， $a_0\le T$， $D=[a_0V]$。再次逐项消小模密度，短支直接估同余。对长支，两模数指数为 $x=\alpha+D\le0.641$ 与 $y$，均超过 $0.507$。在 $X$ 带取余因子和 $a_0V$，在 $Y$ 带只取余因子。内组总指数 $u$ 满足

```math
x+y-1+0.00005 < u < 0.21055,\qquad 3u+x+y-1 < 0.79 .
```

由[第 114 轮](114-retained-root.md)即得 (1)。

## 合并短因子

用 (1) 换去原基准，两项都要求 $q\mid n-m$。约去 $q$ 后，因 $b\le n^{0.004975} < W$ 且 $W$ 为素数，有

```math
\mathbf1_{Wb\mid h}-\frac{\mathbf1_{b\mid h}}W
=\left(\mathbf1_{W\mid h}-\frac1W\right)\mathbf1_{b\mid h}.
```

即使 $W$ 也整除 $q$，约去 $q$ 仍然合法。最后按 $bW\le U$ 求和。使用合并版带的原因正是其余条件不看 $b$。这证明开头的公式。

对每个固定的 $W,b$，上述差在模 $Wb$ 的完整周期上均值为零。实际商由 $pVt+qh=n$ 决定，仍然缺少对这种取样的估计。

## 核验范围

[WCenter.lean](../lean/WCenter.lean) 核验同差合计的三个预算、最终窗口、整除分解、有限和提取、约去公共因子及比较误差。按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/WCenter.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化，完整冻结命题未证。
