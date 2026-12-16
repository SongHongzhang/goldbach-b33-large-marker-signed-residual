# 对偶长度与小指标端的两列极点

**第 397 轮，2026-12-17。** 使用[第 395 轮](395-dual-packet.md)的全谱等式。以下为任意固定谱参数上的变换估计，不对傅里叶系数作点态假设。令

```math
D_u=\frac{M u^3 T}{N},\qquad
V_j(v;x,T)=T^{-1/2-x}v^{-1-x}H_j(Tv;x,T),\qquad
P^*_{u,j}=P_{u,j}/u .
```

则该轮式 (1) 为

```math
\frac{i^{-3j}N^x}{u\sqrt{MT}}
\sum_{l\ge1}D_\varpi(l)
 P^*_{u,j}(nl\bar M)(M/l)^{iT/3}
 V_j(l/D_u;x,T).
```

这里 $D_u/(u^2MT)=u/N$，恰为原同端系数平方的量级。由[第 338 轮](338-prime-triangle.md)、[第 359 轮](359-ratio-cutoff.md)和[第 378 轮](378-null-band.md)的参数，任意两端满足

```math
\frac{D_u}{up}\gg B^{74.6997+2(84.9999)-85.0001+27-176-10.41}
=B^{0.2894},\qquad D_u/D_p=(u/p)^3.
```

## 变换两端

设 $a=\Re x$， $|a|\le1/2$。对任意固定 $b\ge0$ 为整数、 $A>0$ 及 $0<\epsilon<1/4$，存在固定 $C$ 使得

```math
|(v\partial_v)^bV_j|
\ll(1+|x|)^C
\begin{cases}
v^{-A},&v\ge1,\\[2pt]
v^{j-|a|-\epsilon},&0 < v\le1.
\end{cases}
```

令 $w=s-1-x$。去掉 $v^w$ 后的 Mellin 核为

```math
\widehat f(1+x+w)T^{1/2+w}
 \prod_{\xi=x,-x,-iT}
 \frac{\Gamma_{\mathbb R}(j-w-\xi)}
 {\Gamma_{\mathbb R}(1+j+w+\xi)}.
\qquad (1)
```

由[第 391 轮](391-cubic-twist.md)三个参数直接得到。大 $v$ 移到实部 $-A-2$，小 $v$ 移到 $j-|a|-\epsilon$，均不越过分子极点。用[扇区 Stirling 公式](https://dlmf.nist.gov/5.11#E1)，在 $|\Im w|\le T/2$ 上，远因子大小为 $O(T^{-1/2-\Re w})$，近因子在离极点固定距离处仅花 $1+|x|+|\Im w|$ 的固定次幂。在外部， $\widehat f$ 对 $|\Im w+\Im x|$ 快速衰减，因 $|x|\ll B^{\delta/4}$，足以吸收任意固定次的 $T$ 和导数代价。

再向右移动，近极点只可能在 $w=j\pm x+2h$，远极点在 $j+iT+2h$， $h\ge0$。在 $0 < v\le1$ 上，每个固定的远极点留数连同固定阶对数导数都是 $O_A(B^{-A})$，因为 $\widehat f$ 在那里快速衰减且两近因子只花多项式。对近极点不能推断同样的结论，尤其偶投影在温谱上的首对幂模长为一。下一步对不同素数的共同整数检验周期消去，区分主长度和靠近零的一段。

[DualLength.lean](../lean/DualLength.lean) 的 `B33.dl_norm`、`B33.dl_gap`、`B33.dl_small`、`B33.dl_pair`、`B33.dl_angles`、`B33.dl_power` 核验尺度替换、主长度间隔、小指标指数、两端比值和系数平方的量级。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/DualLength.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
