# 固定包络时扩大分母范围仍留下完整损失

**第 444 轮，2026-12-17。** [上轮](443-numerator-spread.md)可在配对之前扣去一批既约分数方向。本轮只研究这种投影的余项。即使把分母上限从 $9B^{50.5}$ 提高到 $9\sqrt T$，只要沿用同一带限范围，余项在真实加性频率上逐项取绝对值仍会超支。这里没有声称增加的投影都能低成本扣去。

## 结论

沿用[第 439 轮](439-outer-prime.md)的中心参数 $Q=B^{85},J=B^{11}/2,T=B^{112},b=n$。取未切窗口的三条固定非负光滑边，内段为一，记乘积权为 $c_t$。令 $P$ 为投到下列向量中任意一组所张空间的正交投影

```math
 w(t/T)e_d(-at),\qquad d\le 9\sqrt T,\quad (a,d)=1 .
```

$w$ 是[第 438 轮](438-window-projection.md)的固定包络，投影集合不依赖 $q,j$。不同中心间距至少 $1/(81T)$，仍然正交。令 $v=c-Pc$， $\mathcal L=\log B$。有

```math
 \boxed{\Vert v\Vert_2^2\gg T/\mathcal L.} \qquad (1)
```

令 $j\in(J,2J]$ 为不整除 $n$ 的素数， $e$ 为模 $j$ 单位， $K_e(t)=K_j^*(bt/e^3)$， $P_e^v(\alpha)=\sum_t v(t)K_e(t)\mathrm e(t\alpha)$。除至多 $O(\mathcal L^{12})$ 个这样的 $j$ 外，

```math
 \boxed{\frac1{Q^2j}\sum_q\frac1{\sqrt q}\sum_{h=1}^{q-1}
 |\mathcal K_q(b/(j^3h))P_{q\bmod j}^v(h/q)|
 \gg B^{2.5}\mathcal L^{-25}.} \qquad (2)
```

$q\in(Q,2Q]$ 遍历不整除 $n$ 的素数。

## 将测试的实频率稍微平移

记 $D=B^{50.5}$， $p$ 取 $[D,2D]$ 内的素数。设

```math
 w_1(x)=x^2 w(x)\cos(2\pi x/200),\qquad
 Y(t)=\frac{w_1(t/T)}D\sum_p R_p(t).
```

$w_1$ 在 $[1,8]$ 上有正常数下界，且 $w_1(0)=0$。其傅里叶支集在 $4/1000\le|\xi|\le6/1000$，因为乘以多项式只对变换求导。因此 $ww_1$ 的变换支于 $3/1000\le|\xi|\le7/1000$。测试和投影中的两个既约分数若不同，距离至少 $1/(2D\cdot 9\sqrt T)$，比 $1/T$ 大固定幂次。若相同，零频也因支集的空隙消失。故泊松给出 $PY=0$。

在 $c$ 的整个支集上，每个 $R_p(t)=-1$。由内段计数及素数定理，

```math
 -\langle Y,v\rangle=-\langle Y,c\rangle\gg T/\mathcal L .
```

另一方面按测试的各既约分数展开，带宽仍小于中心间距，故

```math
 \Vert Y\Vert_2^2=\frac{T}{D^2}\int w_1^2\sum_p(p-1)\ll T/\mathcal L .
```

由柯西得 (1)。又 $Y$ 一致有界，在 $|t|\le T^2$ 的非零整数上只可能有常数个 $p\mid t$，其余用快速衰减。零点的因子 $x^2$ 避免了全部素数同时整除零的问题。

## 乘小模数核后恢复配对

不直接要求 $Y K_e$ 与 $(Pc) K_e$ 正交。取 $T'=TB^{0.01}$，将 $Y,v$ 截至 $|t|\le T'$，尾部任意次幂小，因为投影系数、项数及周期权都只需多项式界。设 $z_t=\overline{Y(t)}v(t)$，有 $\sum|z_t|^2\ll T\mathcal L^8$，由正交收缩及三重约数二次矩即可。

令 $m_j$ 为 $|K_e|^2$ 的周期平均， $m_j\asymp1$。仿照[第 442 轮式 (2)](442-ramanujan-family.md)，用小模数核的四次矩和加法大筛，得

```math
 \sum_j\max_e\left|\sum_t z_t(|K_e(t)|^2-m_j)\right|^2
 \ll (T'+J^2)T\mathcal L^8 .
```

此处需要去掉 $T'/T$ 的幂次。把 $z_t$ 在 $|t|\le T$ 及 $2^{a-1}T < |t|\le 2^aT$ 分段。后者的平方和至多 $O(2^{-4a} T\mathcal L^8)$，由 $Y$ 的衰减及 $v$ 的全局平方和得到。各段分别应用同一估计后按平方根相加，上界改为 $O(T^2\mathcal L^8)$。最大值可在每个 $j$ 上单独取，因为非零频率的系数平方和一致有界。因此除至多 $O(\mathcal L^{12})$ 个 $j$ 外，误差不超过 $T/\mathcal L^2$，全部 $e$ 满足

```math
 -\Re\sum_t z_t |K_e(t)|^2\gg T/\mathcal L .
```

## 回到真实网格

取测试 $G_e$ 为 $Y K_e/\sqrt T$ 的正号加性变换。它一致有界。确实小模数加性系数为 $O(j^{-1/2})$，中心 $a/p+k/j$ 两两相距至少 $1/(4jD^2)\ge1/(4T)$，泊松后的峰值为 $O(\sqrt T/(D\sqrt j))$，频率半宽至多 $6/(1000T)$。截断只带来可忽略的尾部。

于是 $-\Re\int\overline{G_e}P_e^v\gg\sqrt T/\mathcal L$。又 $\sum_e\Vert vK_e\Vert_2^2\ll jT\mathcal L^8$，由立方重数及二阶矩得到。[第 439 轮的网格转移](439-outer-prime.md)原样适用。乘积次数 $O(T')< Q^2$，非零倍数频率与去掉 $h=0$ 的误差共为 $O(Q\sqrt{T'}\sqrt{jT}\mathcal L^4)$。因此未乘二阶和时，绝对和至少为常数乘 $Q^2\sqrt T/\mathcal L^2$。按该轮引用的定量分布和稀疏频率估计，删去 $|\mathcal K_q|\le\mathcal L^{-20}$ 的代价至多 $O(Q^2\sqrt T/\mathcal L^6)$。乘回二阶和下界并归一化即得 (2)，对数余量未用尽。

这个限制来自固定包络的频带。它没有排除在同一中心加入实频率平移，也没有给出带符号配对的下界。下一步检验连续平移能否在受控代价下同时扣去。

[BeyondBand.lean](../lean/BeyondBand.lean) 的 `B33.bbndz_spacing`、`B33.bbndz_gap`、`B33.bbndz_pair`、`B33.bbndz_count`、`B33.bbndz_budget` 核验整数间距、频带空隙、正交配对保留、例外计数以及支集和网格指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/BeyondBand.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
