# 短分数达到三比值计数上界

**第 244 轮，2026-12-16。** [上一轮](243-three-ratios.md)的三个比值必须属于同一个大小约 $q^{8/13}$ 的集合。这里只要求大小、反射和取逆对称时，确实有集合达到上界。即使把光滑傅里叶权和 Ramanujan 和放回去，一个满足两条矩约束的带符号模型也能达到所需量级。最后给出模型与真实特征组的差异。

## 共同分母

令 $q$ 趋于无穷且为素数， $B=\lfloor q^{4/13}\rfloor$， $M=q^{m+o(1)}$， $2/13 < m < 5/26$ 固定。取

```math
 A=\{\pm x/y\bmod q:1\le x,y\le B\}.
```

因为 $2B^2 < q$，相同剩余类对应同一个约化有理数。故 $A=-A=A^{-1}$， $|A|\asymp B^2$，最后一项用互素整数对计数。又因 $2B^3 < q$，若 $b,c,c/b\in A$，三者的模乘法关系就是有理数关系。

取素数 $B/2 < p\le B$， $1\le x < p$， $1\le r,s\le M/2$。有唯一的 $1\le y < p$ 使 $rx+sy\equiv0\bmod p$。写 $t=(rx+sy)/p$，则 $1\le t\le M$。于是

```math
 b=x/p,\qquad c=y/p,\qquad c/b=y/x,\qquad rb+sc-t=0.
```

有 $x\ne y$，否则 $p\mid r+s$ 而 $r+s < p$。给定 $b,c,r,s$ 可以恢复 $p,x,y$，故解不重复。由素数定理，这就给出 $\gg M^2 B^2/\log B$ 个解，三个比值全都在 $A$ 去掉 $\pm1$ 之后的集合中。同一集合对整个指数范围都有效。

## 还原带符号的核

写 $g=w^2$，其中 $w$ 是[第 241 轮](241-many-dilates.md)的非负光滑函数，在 $[6/5,9/5]$ 等于一。采用 $\widehat g(t)=\int g(x)\exp(-2\pi i tx) dx$。这次 $M$ 表示频率尺度，频率不作硬截断。考虑

```math
 \mathcal T(Z)=
 \sum_{b,c} Z(b) Z(c/b) Z(1/c)
 \sum_{rst\ne0}\widehat g(r/M)\widehat g(s/M)\widehat g(t/M)
 \left(\mathbf1_{rb+sc+t\equiv0\bmod q}-1/q\right).
 \qquad (1)
```

外层遍历单位，内层遍历整数。括号为素数模的 $c_q(rb+sc+t)/q$。这是上一轮补回全相同特征以后、尚未对三个变换取模的核，真实归一化输入为 $Z=F/\sqrt{\varphi(q)R}$。

取整数 $R=\lfloor q^{9/13}\rfloor$。构造实函数 $Z$，在 $A$ 外为零，在 $A$ 内取对应分数的符号，模长在 $\pm1$ 处为 $\sqrt{R/\varphi(q)}$，其余为共同的 $\lambda>0$，使 $\sum_b|Z(b)|^2=1$。于是

```math
 \lambda\asymp 1/B,\quad Z(-b)=-Z(b),\quad Z(1/b)=Z(b),
 \quad\sum_b|Z(b)|^4\asymp B^{-2}.
```

我们证明

```math
 \boxed{\quad\mathcal T(Z)\gg M^2/(B\log B).\quad}
 \qquad (2)
```

指数与上一轮的两层估计上界相同。先除以 $\lambda^3$。每个有贡献的三元组，其三个分数的符号乘积是正一。所得权通常为一，每有一个比值为 $\pm1$ 就多出一个 $O(\sqrt B)$ 因子。

## 保留完整频率得到下界

暂取括号的指示部分，并允许三个频率取零。记

```math
 G_M(\theta)=\sum_{r\in\mathbb Z}\widehat g(r/M)e^{2\pi i r\theta}
 =M\sum_{j\in\mathbb Z} g(M(\theta+j))\ge0 .
```

由加法正交，每对 $b,c$ 的完整核是

```math
 \frac1q\sum_{k\bmod q} G_M(kb/q)G_M(kc/q)G_M(k/q).
```

这一式逐项非负。仍取前述素数 $p$，改取 $0.9p\le x,y < p$， $x\ne y$。对 $b=x/p,\ c=y/p$，取 $k=lp$，其中整数 $l$ 满足 $7/5\le Mlp/q\le8/5$。有 $\gg q/(Mp)$ 个不同的 $k$。因 $x/p,y/p$ 在 $[0.9,1]$，三个因子均至少为 $M$。故每对的完整核至少为常数倍 $M^2/p$。对 $\gg B^3/\log B$ 个不同的有序对求和，得到 $\gg M^2B^2/\log B$。

## 去掉零频平面

先计算给定一个分数时可出现的另一个分数。对 $b=u/v$，取互素的正整数 $u,v$，令 $h=\max(u,v)$，忽略有界的符号选择。若 $c=d/e,\ c/b=i/j$，则 $v d j=u e i$。当 $h=v$，由 $v\mid ei$，可选的 $e,i\le B$ 至多 $B^2 q^{o(1)}/v$ 对，因为积为不超过 $B^2$ 的倍数。给定它们以后， $dj$ 确定。若 $h=u$ 则先计 $d,j$。故扩展数至多 $B^2 q^{o(1)}/h$。固定另外两个位置之一结论相同，由置换三个齐次坐标即可。

高度为 $h$ 的分数有 $O(h)$ 个。于是总对数至多 $B^3q^{o(1)}$。含一个特殊比值 $\pm1$ 的对有 $O(B^2)$ 个，含至少两个则只有 $O(1)$ 个，故带权总量仍至多 $B^3q^{o(1)}$。

三个频率全零最多花掉这一带权总量。若恰有一个频率为零，例如 $s=0$，则要求 $rb+t\equiv0\bmod q$，其中 $rt\ne0$。由快速衰减可截到 $|r|,|t|\le Mq^\epsilon$，取充分小的固定 $\epsilon$，使 $2BMq^\epsilon < q$，尾部任意幂小。因此 $ru+tv=0$，取负分数时相应改号。沿原始解的倍数加总变换绝对值，代价 $O(M/h)$，当 $h>M$ 时由快速衰减仍成立。另两种平面同理。普通对的总损失至多

```math
 q^{o(1)}\sum_{h\le B} h\,\frac{B^2}{h}\frac M h
 \le M B^2 q^{o(1)}.
```

含特殊比值的对只用 $O(M)$，总损失至多 $O(M B^{5/2})$。两频为零而另一频非零时只余 $q$ 的倍数，代价任意幂小。最后，式 (1) 的 $-1/q$ 部分总损失至多 $M^3 B^3 q^{-1+o(1)}$。以上都比 $M^2 B^2/\log B$ 小一个固定幂次，因为 $M$ 比 $\sqrt B$ 大一个固定幂次且 $MB$ 比 $q$ 小一个固定幂次。乘回 $\lambda^3$ 得 (2)。

## 真实特征不容许全部正短分数同相

若 $F(b)=\sum_{\chi\in W}\chi(b)$， $|W|=q^{9/13+o(1)}$，则任意 $|a_j|\le1$ 都有

```math
 \begin{aligned}
 \sum_{x,y\le B}a_x\overline{a_y} F(x/y)
 &=\sum_{\chi\in W}\left|\sum_{j\le B}a_j\chi(j)\right|^2\\[2pt]
 &\le |W|^{2/3}
 \left(\sum_{\chi\bmod q}\left|\sum_{j\le B}a_j\chi(j)\right|^6\right)^{1/3}
 \le q^{43/39+o(1)}.
 \end{aligned}
```

最后用 $B^3 < q$ 和[普通乘积矩](100-conductor-moments.md)。而模型 $\sqrt{\varphi(q)R} Z$ 在所有正短分数上至少为常数倍 $q^{7/13}$，取 $a_j=1$ 就达到 $q^{15/13+o(1)}$，超过上界。乘上任一乘法特征的相位也可由系数抵消。

这说明只靠奇性、取逆、二四次矩的量级和光滑核不能继续节省。模型没有来自真实特征组。要对原题使用最后的六次矩，还须在三份特征和相乘时保留它能识别的相位信息。

## 核验范围

[ShortFractions.lean](../lean/ShortFractions.lean) 核验整除提升、素数模的补元、商的范围、光滑平台和若干指数。计数、泊松求和、特征矩和完整命题未形式化。

按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ShortFractions.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。
