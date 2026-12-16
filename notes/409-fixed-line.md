# 固定一条素数直线后可独立删去许多频率

**第 409 轮，2026-12-17。** 用[上轮式 (1)](408-frame-average.md)，先取 $P=\lfloor B^{41.7}\rfloor$。记

```math
 K=\frac{Q}{ST}=\frac{L}{jQ},\qquad
 D_0=UVj^2 N^2=QST K N .
```

$K$ 的中心指数是 $57.7$。以下用 $e(z)=\exp(2\pi\mathrm i z)$。本轮的估计不要求不同素数权光滑。

## 直线与窗口

按每个允许的三元组 $\ell=(s,t,u)$，在长矩形上考察整数解 $as+bt=u$。只取非空的线。因 $(s,t)=1$，可写成

```math
 a=a_0+tk,\qquad b=b_0-sk.
```

这里 $k$ 属于某个整数区间。取 $a=0$ 或 $b=0$ 会要求素数 $u$ 分解为两个均小于 $u$ 的整数的乘积，不会发生。由 $u>Q$ 和长矩形的上界，必有 $|s|\gg S$ 或 $|t|\gg T$，故区间长 $O(K)$。移原点使区间从零开始，补零到公共整数长度 $K_0\asymp K$。定义两个序列，在原区间上为

```math
\begin{aligned}
f_\ell(k)&=\gamma_u e(\xi s+\eta t)
 \mathcal K_u(Aj(a_0/t+k)),\\[2pt]
g_\ell(k)&=R_{a_0+tk,b_0-sk}(s\bmod j,t\bmod j).
\end{aligned}
```

它们都在区间外取零。第二个包含整个同类短矩形。对每个长矩形位置和每个剩余类，前一项遍历组成 $R$ 的所有项，后一项相同。每个剩余类至多 $O(XY)=O(N)$ 个位置。因此

```math
\mathcal D=\sum_\ell\langle f_\ell,g_\ell\rangle,\qquad
 \sum_\ell\|g_\ell\|_2^2\ll N\mathcal D .\qquad (1)
```

内积在第一处线性。保留右边的实际 $\mathcal D$ 是后面提高删频数量的关键。

## 每条线都可独立选频

对两个序列用长度 $K_0$ 的酉离散傅里叶变换，指数取负号。逐个素数，未截断的 $k$ 核关于模 $u$ 的非归一化变换在零频为零，在非零频 $h$ 是

```math
 \sqrt u\,e_u(ha_0/t+Aj/h).
```

这是将二阶和展开为 $u^{-1/2}\sum_{x\ne0}e_u(x+Aj(a_0/t+k)/x)$ 后先求 $k$。因 $Aj$ 是单位，强制 $x=Aj/h$。故对任意实频率，截到本线区间后的指数和至多 $O(\sqrt Q\log Q)$。具体地，有限反演后内层几何和以区间长与到整数距离倒数的较小者控制。各个 $h/u$ 等距，近处用 $K_0\ll u$，其余求和为 $O(u\log u)$，再乘 $u^{-1/2}$。于是

```math
 \max_\nu|\widehat f_\ell(\nu)|\ll\sqrt{Q/K}\log Q .
```

对于任意逐线选定的频率子集 $E_\ell$， $|E_\ell|\le F=\lfloor B^{25.2}\rfloor$，写

```math
 \mathcal R=\sum_\ell\sum_{\nu\notin E_\ell}
 \widehat f_\ell(\nu)\overline{\widehat g_\ell(\nu)}.
```

由 (1)、酉性、柯西和至多 $O(QST)$ 条线，

```math
\begin{aligned}
 |\mathcal D-\mathcal R|
 &\ll \left(QST\frac{FQ}{K}N\mathcal D\right)^{1/2}\log Q\\[2pt]
 &\ll\left(D_0\mathcal D\,\frac{QF}{K^2}\right)^{1/2}\log Q .
\end{aligned}
```

因 $K\gg B^{57.6995}$， $85.0001+25.2-2(57.6995) < -5.19$。吸收半个 $\mathcal D$ 后，

```math
\boxed{\mathcal D\le 2\Re\mathcal R+O(D_0 B^{-5.18}).}\qquad (2)
```

可以在看到两份变换后再选集合，例如取每条线的 $|\widehat g_\ell|$ 最大的若干处。仍需对 $\Re\mathcal R$ 证明 $O(D_0 B^{-5.07})$ 的上界。

## 一条线为何不够

固定不同的第二个短向量 $(s',t')$。另一个素数在直线上是

```math
 p=(a_0s'+b_0t')-(st'-s't)k .
```

在有贡献的非对角配对中，斜率非零。所以若只看这一对短向量和一条线，所有出现的 $p$ 互异。允许的权可逐个选择相位，使该部分复数和达到逐项模长之和。这是对单线估计的限制，没有给出模长之和的下界，也不能在许多线同时这样选权。下一步应利用同一素数在不同线上的重用。

[FixedLine.lean](../lean/FixedLine.lean) 的 `B33.fxln_parallel`、`B33.fxln_slope`、`B33.fxln_param`、`B33.fxln_budget`、`B33.fxln_save`、`B33.fxln_absorb`、`B33.fxln_range` 核验直线、另一素数的斜率、有限域换元、长度和删频预算、平方根吸收及指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/FixedLine.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
