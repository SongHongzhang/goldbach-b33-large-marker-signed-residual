# 固定比值后完整正交的代价

**第 457 轮，2026-12-17。** [第 456 轮式 (1)](456-product-pair.md)的平方中，即使两份小模数对相同，按比值逐组做完整的二次正交也有障碍。这里给出这种上界的下限，允许把小模数相位任意分离。结论只涉及用非负计数控制碰撞的办法。

## 保留两份小模数相位

取未缩短的中心尺度及 $g=1$，

```math
 q\asymp B^{85},\quad L=B^{11},\quad H=B^{107-s},\quad
 K=B^{s-16},\quad 54.5\le s\le56 .
```

$q$ 为素数。固定相异素数 $u,v\asymp L$，取两份相同的小模数对。考虑正频率盒 $1\le h\le H$， $1\le k,w\le K$， $(h,uv)=(k,u)=(w,v)=1$，其余权取一。设 $\tau=h'/h\bmod q$，则两份大素数核参数相同等价于

```math
 kw=\tau^2 k'w'\pmod q .
```

记行集为比值取 $\tau$ 的 $(h,h')$，列集为满足上式的 $(k,w,k',w')$，大小各为 $n_\tau,m_\tau$。写 $M_\tau=n_\tau m_\tau$。由上轮相位及中国剩余定理，行列交点的权为

```math
 C_\tau\, e_q(b X/h),\qquad
 X=\frac vu\left(\frac1{\tau k'}-\frac1k\right)
   +\frac uv\left(\frac1{\tau w'}-\frac1w\right),
```

```math
 C_\tau=
 e_u\left(\frac{bv}q\left(\frac1{h'k'}-\frac1{hk}\right)\right)
 e_v\left(\frac{bu}q\left(\frac1{h'w'}-\frac1{hw}\right)\right).
```

各分式在相应的模数中求值。 $b$ 为公共单位。

## 要检验的估计

对每个 $\tau$，任取有限精确分离 $C_\tau(i,j)=\sum_\ell a_\ell(i)d_\ell(j)$， $i,j$ 为行列指标。分离后逐项取绝对值。对一项可付平凡界，也可对行用柯西后补全 $1/h$ 的全部剩余类，再对相同 $X$ 的碰撞取绝对值。行的 $1/h$ 互异。后一代价为

```math
 \sqrt q\,\|a_\ell\|_2
 \left(\sum_x\left(\sum_{j:X(j)=x}|d_\ell(j)|\right)^2\right)^{1/2}
 \ \ge\ \sqrt q\,\|a_\ell\|_2\|d_\ell\|_2 .
```

因此**即使只按对角付费**，逐项取两者之小，总代价 $P_\tau$ 仍满足

```math
 P_\tau=\sum_\ell\min\left(\|a_\ell\|_1\|d_\ell\|_1,
                  \sqrt q\,\|a_\ell\|_2\|d_\ell\|_2\right)\ge\min(M_\tau,\sqrt{qM_\tau}).
 \qquad (1)
```

确实两份一范数之积至多为二范数之积乘 $\sqrt{M_\tau}$，而对所有分离项合计一范数之积至少为 $\sum_{i,j}|C_\tau(i,j)|=M_\tau$。空集按零计。只计对角本身未必给出合法上界。

## 质量分布

只用高度大于 $B^{37}$ 的比值，记此集为 $G$。令 $T=H^2 K^4/q$。有

```math
 \sum_{\tau\in G} M_\tau\gg T,\qquad
 \sum_{\tau\in G} M_\tau^2\ll B^{o(1)} T^2/q. \qquad (2)
```

对第一式，先按 $z=h^2kw$ 分组。指标至少有常数乘 $HK^2$ 个，故对全部比值用柯西得到下界。由 $K^2=o(q)$ 及约数界， $m_\tau\le B^{o(1)} K^2$。上轮式 (3) 给出删去部分至多

```math
 B^{o(1)} K^2(H B^{37}+H^2 B^{74}/q)\ll T B^{-3+o(1)} .
```

对第二式，取最短既约表示，记高度为 $r$。只考虑 $n_\tau>0$，故 $r\le H$。上轮的直线计数给出 $n_\tau\ll(1+rH/q)(1+H/r)\ll H^2/q$，因 $r>B^{37}>q/H$。又有

```math
 \sum_\tau m_\tau^2\ll B^{o(1)} K^4(1+K^4/q).
```

事实上两列的 $kw/(k'w')$ 相同，给出两边各四个数的乘积同余。固定左边四个数后，右边乘积有 $O(1+K^4/q)$ 个整数代表，再用约数界，每组至多对应两个平方根。结合行数界即得 (2)。

## 仍超出多少

给定任意小的 $\eta>0$，丢掉 $M_\tau>B^\eta T/q$ 的组，按 (2) 损失至多 $B^{-\eta+o(1)}T$。其余组在 (1) 中至少付 $M_\tau/c$，其中 $c=B^{\eta/2}\sqrt T/q>1$。故 $\sum_{\tau\in G}P_\tau\gg B^{-\eta/2} q\sqrt T$。合计相异小素数对，数量 $L^{2-o(1)}$，乘回上轮 $q/(HK^2L^2)^2$，得到

```math
 \boxed{\frac q{(HK^2L^2)^2}\sum_{u,v}\sum_{\tau\in G}P_\tau
 \ \ge\ B^{-o(1)}\frac{q^{3/2}}{HK^2L^2}
 = B^{30.5-s-o(1)}.}
```

目标指数是 $85-2s$，相差 $s-54.5$。在新窗上端 $s=55.99$ 相差 $1.49$，在 $s=56$ 相差 $1.5$。若先固定 $(h,h')\bmod uv$，每个非空行类甚至只有一行。否则将两对相减再除以 $uv$，会得到高度 $O(H/(uv))< B^{37}$ 的比值。此时 $m_\tau< q$，只计对角再取小也只能给出平凡代价。

这里没有给出实际带符号和的下界，也未限制按多个比值联合取矩、使用同频抵消或利用具体光滑权。下一步在比值格上考察行倒数的四次矩。

[RatioCost.lean](../lean/RatioCost.lean) 的 `B33.brctz_phase`、`B33.brctz_product`、`B33.brctz_large`、`B33.brctz_min`、`B33.brctz_scale` 核验比值换元、差相位、截去大值、两项取小和各段指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RatioCost.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
