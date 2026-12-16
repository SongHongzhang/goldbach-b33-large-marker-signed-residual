# 共同素因子带来的频率大筛增益

**第 316 轮，2026-12-16。** [上轮](315-ratio-moment-cut.md)分别处理每个模数。现在把同一素数 $q$ 下的导子合计。对每个固定 $n$ 和 $q$，可以在[第 314 轮](314-conductor-split.md)式 (1) 去掉下列项，总代价为 $O(YB^{-0.1})$。

- 无附加条件时，去掉 $|W_{jk}|\ge B^{-5.03}$。
- 若 $ge\le B^2$，可去掉 $|W_{jk}|\ge B^{-6.48}$。
- 若 $ge\le B^{1/4}$，可去掉 $|W_{jk}|\ge B^{-6.58}$。

这里的 $e$ 由特征商确定。下文还会说明，若只选 $T\le B^{0.05}$，最后一个截点在去掉大公因子后就已够用。以下为纸面估计。

## 同一个分母出现几次

按 $g\asymp G,\ e\asymp E$ 分层，写

```math
K=J^2/(GE),\qquad F=qK,\qquad f=qk',\qquad
k'=(g/e)j_1k_1\asymp K .
```

固定 $e,k'$ 后，把 $k'$ 分成三个因子就确定了 $g,j,k$。故每个导子的重数至多为约数级。这里没有先固定 $g$。只须为 $e$ 计入 $O(E)$ 种选择。

在所有 $f=qk'\asymp F$ 上，任意支于连续 $Z$ 个整数的固定系数 $a_m$ 满足

```math
\sum_{k'}\sum_{\xi\bmod qk'}^{\rm prim}
\left|\sum_m a_m\overline{\xi(m)}\right|^2
\ll (Z+FK\log(2F))\sum_m|a_m|^2 . \qquad (1)
```

本原高斯和公式把每个分母的左端控制为该分母下所有既约分数的加性平方和乘 $\varphi(f)/f$。具体地，把 $\overline{\xi(m)}$ 写成 $\sum_u^*\xi(u)e_f(um)/\tau_f(\xi)$，取平方后对特征作正交即可。不同既约分数 $u/(qk')$ 与 $v/(qk'')$ 在圆周上的距离至少为 $1/(qk'k'')\gg1/(FK)$，因为相减后分母只含一次共同的 $q$。加性矩阵乘其共轭转置，对角为 $Z$，其余项由几何级数界至多为距离的倒数。每行绝对和由间距按调和级数合计，即得 (1)。

## 如何处理随模数改变的光滑权

对任意固定正整数 $a$，有

```math
\sum_{j,k}\sum_{\substack{e\mid g\\e\asymp E}}
\sum_{\xi\bmod f}^{\rm prim}|W_{jk}(\xi,e)|^{2a}
\ll n^{o(1)} E\left(1+\frac{FK}{(F/M)^a}\right). \qquad (2)
```

第一层只取本层的模数对。固定 $e$ 及上轮展开所用的 $d\mid e$。因子 $P$ 的分布在本层共用，与 $e$ 的互素指示也不再依赖 $k'$。写 $H_0=qJ^2/(GMT)$， $H/H_0$ 落在固定紧正区间。取光滑紧支函数 $\rho$ 在该区间为一，支集远离零，令

```math
R(x,y)=\rho(x)x^{-1}\widehat\Psi(y/x).
```

在 $x$ 上做实傅里叶反演，记变换为 $\widetilde R(t,y)$。任意固定 $A>0$ 都有 $|\widetilde R(t,y)|\ll_A (1+|t|)^{-A}(1+|y|)^{-A}$，由分部积分即得。代入 $x=H/H_0,\ y=z/(H_0/d)$。由此可把原权换成

```math
\frac1{H_0/d}\widetilde R(t,z/(H_0/d)),
```

外面只乘模一相位并积分。用 $\ell^{2a}$ 的三角不等式先将积分移出。固定 $t$ 后，按上轮将 $Pz$ 的权合并再取 $a$ 次幂，整数长度为 $L^a n^{o(1)}$，系数平方和至多 $n^{o(1)}L^{-a}$，其中 $L=TH_0/d\ge F/M$。这里任意小的截断损失与上轮相同，另有关于 $t$ 的任意阶衰减。外面的 $\overline{\xi(d)}$ 取绝对值后消失。现在各导子用同一组系数，代入 (1)，再合计 $d,e$ 及分解重数，得到 (2)。

## 三个截点

相对上轮逐对使用矩估计，把 $J^2/G=EK$ 提出后，括号变成

```math
K^{-1}+\frac F{(F/M)^a}.
```

置 $u=\log_B(GE)$。中心尺度上，删去 $|W_{jk}|\ge B^{-\lambda}$ 的费用除以 $Y$ 后，指数至多为

```math
-37.5-u/2+(2a-1)\lambda+\max(u-22,107-u-a(27-u)).
```

对 $u\le8$ 用 $a=6,\lambda=5.03$。对 $u\le2$ 和 $u\le1/4$ 用 $a=5$，分别取 $\lambda=6.48,6.58$。允许指数偏差 $0.002$ 后，三项仍分别至多为 $-0.11,-0.13,-0.13$，足以吸收约数及分段。

## 若选择较短的伸缩

取 $T\le B^{0.05}$，例如只用一个尺度 $B^{0.04}$ 的因子。在第 314 轮删任何频率之前，先去掉整个 $g\ge B^{1/8}$ 的非对角模数对。确实，伸缩后可以对整行用[第 313 轮](313-primitive-rows.md)的行平方上界及柯西，费用至多

```math
n^{o(1)}J^2 B^{-1/8}(MTN+N^2\sqrt{qJ})\ll YB^{-0.05}.
```

剩下 $ge\le g^2 < B^{1/4}$，便可统一使用最小截点。此时删项总费用为 $O(YB^{-0.05})$，此界也计入整对删除。小频率权的带相位和仍待估计。下一步回到实际有理移位的加权平均，检验能否合计不同 $q$ 的导子。

[CommonRatioSieve.lean](../lean/CommonRatioSieve.lean) 的 `B33.common_spacing`、`B33.common_count`、`B33.common_moment`、`B33.common_small` 核验间距、导子分解、三个截点及短伸缩的指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/CommonRatioSieve.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析归约未形式化，完整命题未证。
