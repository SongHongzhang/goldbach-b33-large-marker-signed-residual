# 保留小素因子段的截断积分，去掉近根条件

**第 268 轮，2026-12-16。** 写 $A=ab$， $m=AM$， $a$ 是整个 $Y$ 光滑部分， $A$ 是整个 $z$ 光滑部分，记号同[第 266 轮](266-moving-window.md)。当 $a>1$ 时，[第 260 轮式 (2)](260-smooth-cut.md)已经提供一个围绕 $U$ 的移动窗口。保留其中的一阶绝对值积分，只需对 $b$ 求二次矩。

## 删点范围

设 $0 < \xi < \delta < \eta/4$， $0\le \rho\le\xi$， $Y=\exp(L^\xi)$， $z=n^{1/(\log L)^2}$。取 $0 < t_1\le1/2$， $0 < t_2\le1/3$ 和非负 $c_1,c_2$，要求 $c_1+c_2\le0.18$ 且

```math
\sigma=\rho+2t_1(\xi-\rho)+c_1\log(1/t_1)
+2(1-\xi)t_2+c_2\log(1/t_2) < \epsilon_0=\eta/2.
\qquad (1)
```

令 $J$ 指示

```math
1 < a,\qquad P^-(a)\le\exp(L^\rho),\qquad
\omega(a)\le c_1\log L+O(1),\qquad
\omega(b)\le c_2\log L+O(1).
```

则逐个充分大的偶数有

```math
\Re F(n)=[(1-J)R^\sharp,(1-J)R^\sharp]+o(n).
```

取 $\rho=\xi=0.015$、 $\delta=0.0155$，可用 $t_1=1/2,t_2=0.0017$，取 $c_1=0.0035,c_2=0.0034$。由 $\log2 < 0.7$、 $\log(1/0.0017)<6.4$，式 (1) 左端小于 $0.043$。这时只要 $a>1$，最小素因子条件自动满足。与第 266 轮的例子相比，第二段上限升高，且无需任何近根条件。对于 $a=1$ 的点仍可按旧条件另行处理。

## 一阶积分

写 $x=P^-(a)$， $X=\exp(L^\xi(\log L)^2)$。按 $x$ 将平方自由约数配成 $d,xd$，其贡献只在 $d\le t < xd$ 上非零。对 $a>1$，

```math
H(a)=\int_1^X |C_t(a)|\frac{dt}t
\le 2^{\omega(a)-1}\log x.
```

因此对固定正整数 $K$，

```math
\sum_{\substack{1 < a\le X,\ P^+(a)\le Y\\ P^-(a)\le\exp(L^\rho)}}
\frac{\tau((a,n))^K t_1^{\omega(a)}}a H(a)
\ll L^{\rho+2t_1(\xi-\rho)+o(1)} .
\qquad (2)
```

确实按 $h\le\log x < 2h$ 分层， $h$ 从一开始翻倍，首层兼收二。每层用欧拉乘积，得到至多

```math
L^{o(1)}h\left(\frac{L^\xi}h\right)^{2t_1}.
```

此处不整除 $n$ 的素数的一次项为 $2t_1/p$，整除 $n$ 的合计只增加 $L^{o(1)}$。因 $2t_1\le1$ 且 $h\le L^\rho$，合计即得 (2)。特别是 $t_1=1/2$ 时每层代价相同。

## 反演中的另一段

记 $E=JR^\sharp$，照第 266 轮去掉任意省对数的两类尾部，另由第 260 轮限制 $a\le X$。现在 $l=bM$ 平方自由， $\omega(M)=o(\log L)$。第 260 轮式 (2) 的内和只用到 $l/d$ 的约数。因此[第 264 轮式 (3)](264-divisor-maximum.md)给出

```math
|M(m)-A(m,ad)|\ll L^{1+o(1)} Q(b)^2.
```

这里带括号的 $M(m),A(m,ad)$ 是该式中的标记和与内和。用到了 $Q(l/d)\le Q(l)\le 2^{\omega(M)}Q(b)$。写 $d=ev$， $e\mid b$， $v\mid M$，于是

```math
|E(m)|\ll L^{1+o(1)} Q(b)^2
\sum_{e\mid b}\ \sum_{\substack{v\mid M\\ U/(eX) < v\le U/e}}
 |C_{U/(ev)}(a)|.
\qquad (3)
```

对 $A=ab$ 和每个 $e$ 固定后， $v=n^{1/16+o(1)}$。沿[第 261 轮](261-rough-budget.md)按 $U/(ev)$ 跨过整数的位置细分成常值段，段数为 $n^{o(1)}$。和第 266 轮相同，主项按实际对数长度合计。换元 $t=U/(ev)$，每个 $e$ 的主项只付至多 $2H(a)$，单点纳入误差。

因此在第 266 轮的混合项和自反射证明中，将其式 (1) 的调和和换成

```math
\sum_{a,b}\frac{\tau((ab,n))^4}{ab}
 H(a)\tau(b)Q(b)^2 ,
\qquad (4)
```

求和保留两段种数及最小素因子条件。取整误差仍有幂次节省，因 $A$ 的个数、 $e$ 的个数、子段数及乘回的权均为 $n^{o(1)}$。小素数部分用 (2)。对 $b$ 乘入 $t_2^{\omega(b)}$，用[上轮式 (1)](267-sharp-moment.md)，取 $\theta=2$，素数权在第一段为零，第二段为 $2t_2\le2/3$，故只付 $L^{2(1-\xi)t_2+o(1)}$。还原两段种数后 (4) 至多 $L^{\sigma+o(1)}$。

第 266 轮的两种反射界随即成立。行变差只需核对最小素因子及两段种数的有限个阈值。与旧的受总种数限制的点交叉仍用其右侧筛。所举例子也能与[第 262 轮](262-two-prime-difference.md)不限小段种数的点取并集，按第 261 轮末节把后者放在左侧，右侧种数系数取 $0.0069+o(1)$ 即可。

下一步改进 (1) 右端。原来的 $\eta/2$ 来自对标记一侧截断和先估支集再用柯西。将二阶矩改用按素因子个数衰减的权，检验能否回收另一半。未满足删点条件的余权反射仍需逐偶数给出下界。

## 严格核验范围

[SmoothIntegral.lean](../lean/SmoothIntegral.lean) 中 `B33.paired_measure`、`B33.layer_growth`、`B33.split_shift`、`B33.integral_cost` 核验等长段的求和上界、分层指数、截点换元及例子的数值余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SmoothIntegral.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。完整的解析论证和原命题尚未形式化。
