# 六次迹只需六个互异频率

**第 523 轮，2026-12-17。** 沿用[第 522 轮](522-variance-cut.md)的矩阵、平均与分离权。对每个原像写

```math
 U=\sum_{k_1,\ldots,k_6\ {\rm distinct}}
 \mathrm{tr}\,(A_{k_1}\cdots A_{k_6}),\qquad
 W_*=\frac{\mathbb A\,n |U|^{1/6}}{Kn_0^2}.
```

这里的频率为有符号整数，顺序保留。完整的六次迹目标 $`Y`$ 与 $`W_*`$ 满足

```math
 \boxed{Y\ll_\circ W_*+B^{-p-0.11},\qquad
 W_*\ll_\circ Y+B^{-p-0.11}.} \qquad (1)
```

估计逐组权成立，故也可在两边取相同的上确界。这是两个局部充分条件之间的比较。仍需证明其中一个有严格的幂节省。

## 符号矩的有限维证明

对任意一组厄米矩阵 $`A_k`$，令 $`S=\sum_k A_k^2`$。取独立的等概率符号 $`\epsilon_k`$，有

```math
 \mathbb E\left\|\sum_k\epsilon_k A_k\right\|_6^6
 \ll \mathrm{tr}\,S^3 . \qquad (2)
```

为核实不损失维数，先令 $`X=\sum_k g_k A_k`$，其中 $`g_k`$ 独立且为实标准正态。对正态密度分部积分，多项式项在无穷远消失，得到

```math
 m=\mathbb E\,\mathrm{tr}\,X^6
 =\sum_k\sum_{j=0}^4
 \mathbb E\,\mathrm{tr}\,(A_k X^j A_k X^{4-j}).
```

在 $`X`$ 的特征基下，每个迹是 $`|(A_k)_{ab}|^2`$ 乘 $`\lambda_b^j\lambda_a^{4-j}`$ 的和。取模后用加权算术几何平均，乘积至多 $`(j|\lambda_b|^4+(4-j)|\lambda_a|^4)/4`$。由厄米对称，合计至多 $`\mathrm{tr}\,(A_k^2 X^4)`$。用迹的赫尔德不等式及标量矩比较，

```math
 m\le 5\mathbb E\,\mathrm{tr}\,(S X^4)
 \le 5\|S\|_3 m^{2/3}.
```

所以 $`m\le125\,\mathrm{tr}\,S^3`$。固定正态变量的符号，对独立的模长取条件期望，由六范数六次方的凸性及 $`\mathbb E|g_k|=\sqrt{2/\pi}`$，得到 (2)。

## 不连续的重复位置

在固定原像内写 $`x=\|M\|_6`$、$`z=\|S\|_3^{1/2}`$。用十五个位置对的等号事件容斥。每个非空交集把六个位置分成若干组，组内要求频率相同，组间允许相同。单点位置仍给出矩阵 $`M`$。

对于大小 $`r\ge2`$ 的组，按位置顺序给前 $`r-1`$ 处各自安排独立的符号族 $`\epsilon_{a,k}`$，最后一处在频率 $`k`$ 上乘 $`\prod_{a< r}\epsilon_{a,k}`$。各组用不同的随机量。于是该组的期望因子为

```math
 \prod_{a< r}\mathbb E(\epsilon_{a,k_a}\epsilon_{a,k_r})
 =\prod_{a< r}\mathbf1_{k_a=k_r}.
```

最后一处用的乘积本身也是随 $`k`$ 独立的等概率符号。各处的矩阵不必独立。保持原次序，对六矩阵乘积的迹用 Schatten 赫尔德，再对期望用六因子赫尔德。若所有非单点组共有 $`t`$ 个位置，(2) 给出该交集至多为常数乘 $`x^{6-t}z^t`$。因 $`2\le t\le6`$，合计可得某个绝对常数 $`C`$ 满足

```math
 \left|x^6-U\right|\le C z^2(x+z)^4 . \qquad (3)
```

这一步中交错出现的频率与相邻出现的频率使用同一估计，没有调换乘法顺序。

## 在平均之前开根

当 $`x\ge z`$ 且 $`x^2\ge32Cz^2`$ 时，(3) 右端至多 $`x^6/2`$。否则 $`x\ll z`$，故 $`|U|^{1/6}\ll z`$。两种情况合并，

```math
 x\ll |U|^{1/6}+z,\qquad |U|^{1/6}\ll x+z .
```

乘 $`n`$ 后平均并归一，得 $`Y\ll W_*+Z`$ 及 $`W_*\ll Y+Z`$。第 522 轮式 (1) 允许把 $`Z`$ 界中的 $`K^{-1/2}Y^{2/5}`$ 吸收入任意固定小常数乘 $`Y`$ 加 $`O_\circ(K^{-5/6})`$，后者的指数比 $`-p`$ 小六以上。于是得到 (1)。

下一步检验能否把六个位置放入六个互斥集合，对所有原像及大素数共用一次划分。必须先处理六次根在平均以内的问题。

[DistinctWordB.lean](../lean/DistinctWordB.lean) 的 `B33.bdstwd_two`、`B33.bdstwd_middle`、`B33.bdstwd_gauss`、`B33.bdstwd_sign`、`B33.bdstwd_cost` 核验四次乘积比较、高斯矩的标量吸收、同指标筛选和六次幂比较。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/DistinctWordB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。矩阵与解析推导未形式化，完整命题未证。
