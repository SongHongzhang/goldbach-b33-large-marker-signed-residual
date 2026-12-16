# 本原特征商的频率大值可以整批去掉

**第 315 轮，2026-12-16。** [上轮](314-conductor-split.md)式 (2) 已把特征商与频率的乘积分离。本轮在固定 $q$ 和指定 $b$ 下，先去掉频率权绝对值较大的特征商。以下为纸面估计。

## 两侧只有共享特征可以自由选择

记 $g=(j,k)$， $Q=qg$， $j=gj_1,k=gk_1$。固定模 $D=q[j,k]$ 的商 $\theta=\overline\chi\psi$ 后， $\chi$ 在 $j_1$ 上的分量和 $\psi$ 在 $k_1$ 上的分量均已确定。 $\chi$ 在 $Q$ 上的分量还会唯一决定 $\psi$ 的相应分量。因此

```math
\boxed{|A_{jk}(\theta)|\ll n^{o(1)}
\frac{N}{\sqrt{j_1k_1}}\ll n^{o(1)}\frac{Ng}J.} \qquad (1)
```

事实上 $A_j$ 的高斯和系数模长为 $\sqrt{qj}/\varphi(qj)$。固定单侧分量，将其短和的模平方对全部模 $Q$ 特征求和，至多得到 $n^{o(1)}QN$，因为短边长度小于 $Q$，正交只留下相同整数。故该侧系数平方和至多为 $n^{o(1)}N/j_1$。另一侧同理，再对配对用柯西。这一步利用单侧在配对中没有自由度。

## 频率权的任意固定偶次矩

沿用上轮的 $e\mid g,\ f=D/e$， $S=D/M=TH$。对固定 $j,k,e$ 和任意固定正整数 $a$，有

```math
\boxed{
\sum_{\xi\bmod f}^{\rm prim}|W_{jk}(\xi,e)|^{2a}
\ll n^{o(1)}(1+f/(S/e)^a).} \qquad (2)
```

先用 $c_e(h)=\sum_{d\mid(e,h)}d\mu(e/d)$，令 $h=dz$。每个 $d\mid e$ 的分量除去模一因子 $\mu(e/d)\overline{\xi(d)}$ 后就是

```math
\mathbb E_P\mathbf1_{(P,e)=1}
\frac1{H/d}\sum_{z\ne0}
\widehat\Psi(z/(H/d))\overline{\xi(Pz)} .
```

这里 $H/d\gg B^{8}$，由 $ge\le B^8$ 和 $T\le B^{10.9}$ 可知。令 $L=S/d$。对任意足够小的固定 $\nu>0$，只留 $|z|\le (H/d)n^\nu$，由快速衰减可使总误差小于任意给定的负幂。按带符号整数 $Pz$ 合并，长度 $O(Ln^\nu)$，每个系数至多 $n^{o(1)}/L$，因为乘积分解只有约数级种。取 $a$ 次幂后，整数长度 $O_a(L^a n^{a\nu})$，系数仍至多 $n^{o(1)}/L^a$。

对所有模 $f$ 的特征作正交，每个剩余类含 $O_a(1+L^a n^{a\nu}/f)$ 个可能整数。于是平方和为 $O_a(n^{2a\nu+o(1)}(1+f/L^a))$。令 $\nu$ 任意小，再用 $L\ge S/e$ 和约数级个 $d$，得到 (2)。此处只在取绝对值后扩充特征集。

## 付回所有模数对

在上轮式 (1) 中可以去掉下列全部项，合计代价为 $O(Y B^{-0.1})$。

- 对所有 $g < B^4$，去掉 $|W_{jk}(\xi,e)|\ge B^{-4.14}$。
- 在 $ge\le B^{1/4}$ 时，进一步去掉 $|W_{jk}(\xi,e)|\ge B^{-5.34}$。

写 $g\asymp G,e\asymp E$，用各倍比段的左端点。模数对至多有 $O(J^2/G)$ 个，每对只需考虑约数级个 $e$。给定 $f$ 上的本原 $\xi$，在模 $D$ 上至多诱导出一个商。由 (1)、(2) 和 $|\tau_f(\xi)|=\sqrt f$，去掉 $|W_{jk}|\ge B^{-\lambda}$ 的代价除以 $Y$ 后，至多为

```math
n^{o(1)}\frac{J^2}{G Y}\frac{NG}J \sqrt F\,
 B^{(2a-1)\lambda}\left(1+\frac{F}{(F/M)^a}\right),
\qquad F=\frac{qJ^2}{GE}.
```

在中心尺度令 $u=\log_B(GE)$，则上界指数为

```math
-37.5-u/2+(2a-1)\lambda+\max(0,107-u-a(27-u)).
```

取 $a=5,\lambda=4.14$，在 $0\le u\le8$ 上，包含各长度指数偏差 $0.002$ 后仍至多为 $-0.19$。在 $u\le1/4$ 上取 $a=4,\lambda=5.34$，同样至多为 $-0.108$。这证明了所述删项界。

余下频率权虽小，数量可能很大，尚未获得全和的幂次节省。下一步检验能否让同一素数 $q$ 下的多对模数共用大筛估计。

[RatioMomentCut.lean](../lean/RatioMomentCut.lean) 的 `B33.ratio_slice`、`B33.ratio_tail`、`B33.ratio_ramanujan`、`B33.ratio_moment` 核验两侧平方根合并、大值截断、约数权缩放及两组指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RatioMomentCut.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析归约未形式化，完整命题未证。
