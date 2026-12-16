# 三个光滑因子的共同例外集与合并权的下界

**第 299 轮，2026-12-16。** 对[上轮](298-unit-boxes.md)的三重和 (U)，先在单位参数上做均方。所有允许的光滑权和长度可以共用一个例外集。如果把前两边的乘积赋予任意有界权，第三边也任意选符号，则即使在窗口正中心，正比例的单位参数也会给出过大的和。以下是纸面推导。

## 单位参数的共同例外集

沿用上轮的 $n,\varepsilon,r,K_r$。令 $L=\log(2n)$，取三段最大长度

```math
X_1=X_2=2n^{5/22+300\varepsilon},\qquad
X_3=2n^{2/11+300\varepsilon},\qquad Y=X_1X_2X_3 .
```

任取三组固定权 $|a_i(t)|\le1$。对单位 $b\bmod r$ 定义

```math
D(b)=\sup_{I_1,I_2,I_3}
\left|\sum_{\substack{t_i\in I_i\\ (t_1t_2t_3,r)=1}}
K_r(bt_1t_2t_3)\prod_i a_i(t_i)\right|
```

其中 $I_i$ 是 $[1,X_i]$ 中任意区间。则

```math
\boxed{\sum_{b\bmod r}^{*}D(b)^2\ll Y^2 L^{O(1)}.} \qquad (1)
```

取固定权为一，再用三次分部求和。给定 $J>0,\sigma>0$，除去至多

```math
\ll_J n^{2/11+2124\varepsilon+2\sigma}L^{O_J(1)}
\qquad (2)
```

个单位 $b$ 后，上轮所有长度及每个 $V_i$ 的上确界加总变差不超过 $L^J$ 的所有权，同时满足 (U) 的 $rn^{-\sigma}$ 界。这里 $r\ge n^{6/11-162\varepsilon}$。例如取 $\varepsilon=10^{-5},\sigma=0.01$，例外指数小于 $0.224$，模数指数大于 $0.543$。不能据此排除指定的移位恰好给出例外。

## 乘法字符下的三个高斯和

在单位群上， $K_r$ 的乘法傅里叶变换为

```math
\sum_{x\bmod r}^{*}\chi(x)K_r(x)
=\frac1r\left(\sum_{u\bmod r}^{*}\chi(u)e_r(u)\right)^3 .
```

这是直接令 $x=uvw$。平方自由模下，由中国剩余定理，每个素模 $p$ 的局部高斯和模长为 $\sqrt p$ 或一，分别对应非主或主特征。前一项将模平方中两个单位改成比值和分母，再用正交即得。故变换模长至多 $\sqrt r$。

对一个直积盒，按 $t_1t_2t_3\bmod r$ 合并成系数 $A(x)$。由有限群 Parseval，盒和的平方对 $b$ 合计至多 $r\sum_x|A(x)|^2$。对每个剩余类，实际乘积至多有 $1+Y/r$ 个可能值。对这些整数用柯西，每个整数 $l$ 的系数至多为有序三因子表示数 $\tau_3(l)$。故对任意一族不相交的盒，平方合计至多

```math
r(1+Y/r)\sum_{l\le Y}\tau_3(l)^2\ll Y^2 L^8 .
```

这是因为各盒在同一 $l$ 上的表示数相加也不超过 $\tau_3(l)$，且 $\tau_3(l)^2\le\tau_9(l)$、 $Y\ge r$。用二进制区间分割各坐标，每个区间由 $O(L)$ 个标准段组成，同尺度三元组的盒互不相交。柯西后对尺度合计只花对数幂，即证 (1)。当权的总变差允许随 $b$ 改变时，只需对固定的全一权取 $D(b)$，所以 (2) 没有为三个长度各付一次例外数。

## 哪种合并会失效

取 $q$ 和 $j_0$ 为分别在 $[n^{85/176}/2,n^{85/176}]$ 与 $[n^{1/16}/2,n^{1/16}]$ 内的素数，令 $r=qj_0$。充分大时满足上轮的模数要求。置

```math
H=n^{5/22},\qquad N=n^{2/11}.
```

可以选一组共同的实符号 $\beta_l\in\lbrace-1,1\rbrace$，使至少固定正比例的单位 $b\bmod r$ 满足

```math
\boxed{
\max_{|\alpha_m|\le1}
\left|\sum_{\substack{H < u,v\le 2H,\ N < l\le2N\\ (uvl,r)=1}}
\alpha_{uv}\beta_l K_r(buvl)\right|
\gg \frac{r}{L^2}.} \qquad (3)
```

合并权 $\alpha$ 可依赖 $b$，只依赖于两个变量的乘积。故任意幂次节省都不可能对这种权一致成立。这里同时放宽了乘积权和第三边权，不能单凭 (3) 否定只放宽其中一项的估计。

## 二阶与四阶矩

对任意素数 $p$，上面的字符等式给出

```math
\frac1{p-1}\sum_{x\bmod p}^{*}|K_p(x)|^2
=\frac{(p-2)p+p^{-2}}{(p-1)^2}
=1-\frac{p+1}{p^2(p-1)}\ge\frac14 .
```

把 $|K_p(x)|^2$ 在零处延为零。其非零加法频率的未归一化变换由 [Maynard 引理 14.1](https://arxiv.org/pdf/2006.08250#page=69) 一致界为 $O(\sqrt p)$，即取两个相同核的带共轭相关。单位上该文的三变量乘积定义与这里相同。零频为 $O(p)$，所以加法 Parseval 给出 $\sum_x^*|K_p(x)|^4\ll p$。中国剩余定理使 $K_r(x)$ 分解为两个经单位缩放的局部核，故对均匀单位 $b$ 及任意固定单位 $m$，

```math
\mathbb E_b|K_r(bm)|^2\gg1,\qquad
\mathbb E_b|K_r(bm)|^4\ll1 .
```

这里特意只取两个素因子，常数为绝对常数。

在 $(N,2N]$ 的单位 $l$ 上取独立等概率符号 $\beta_l$。对任意单位 $m$ 设 $Z_m=\sum_l\beta_l K_r(bml)$，其中单位 $l$ 的个数为 $\asymp N$。则

```math
\mathbb E_{b,\beta}|Z_m|^2\asymp N,\qquad
\mathbb E_{b,\beta}|Z_m|^4\ll N^2,\qquad
\mathbb E_{b,\beta}|Z_m|\gg\sqrt N .
```

第一式用符号正交。第二式固定 $b$ 展开，只有成对的符号指标存活，故四次矩至多为 $3(\sum_l|K_r(bml)|^2)^2$，用柯西和单位四次矩即可。第三式由 Hölder 不等式 $(\mathbb E|Z|^2)^3\le(\mathbb E|Z|)^2\mathbb E|Z|^4$ 得到。

## 在真正的乘积支集上选相位

取 $u,v$ 分别为 $(H,5H/4]$ 和 $(3H/2,2H]$ 中的素数。按[第 9 轮式 (7)](009-balanced-cutoff.md)，乘积集合 $\mathcal M$ 有 $\gg H^2/L^2$ 个元素，且每个都是模 $r$ 单位。两个因子的大小次序已定。更重要的是，在 (3) 的完整范围内，每个这样的乘积恰有两种有序表示。

记 $Z=\sum_{m\in\mathcal M}|Z_m|$。其均值至少为常数乘 $|\mathcal M|\sqrt N$，二次矩按柯西至多为常数乘 $|\mathcal M|^2N$。因此 $Z$ 至少达到其均值一半的概率有绝对正下界。先平均掉符号选择，可固定一份 $\beta$，使正比例的 $b$ 达标。对这些 $b$ 取 $\alpha_m$ 使 $\alpha_m Z_m=|Z_m|$，集合外取零。实际得到 $2Z$，且 $H^2\sqrt N=n^{6/11}\ge r$，即证 (3)。

## 核验与边界

[MergedWeights.lean](../lean/MergedWeights.lean) 的 `B33.merged_moment`、`B33.merged_pair`、`B33.merged_first`、`B33.merged_length`、`B33.merged_exception` 核验素模均值的标量恒等式及下限、复数随机符号的单步四次不等式、矩比较和指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/MergedWeights.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计与原命题未形式化。下一步保留三份光滑权，检验能否从 (1) 的乘积能量中扣去均匀分布的部分，或在右模数变化时控制实际命中的例外。
