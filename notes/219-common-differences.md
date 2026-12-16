# 例外整数必须反复出现相同的差值

**第 219 轮，2026-12-16。** 在[上一轮](218-sparse-pairs.md)的短等差段或[第 217 轮](217-above-root.md)的整个倍比段内，可以先指定一组差值。任何足够大的例外子集都有不少数对之差落入这组差值。以下为纸面推导。

## 共用差值集合

用前两轮的 $G_s(n)$，固定 $J,\epsilon>0$，写 $L=\log(2N)$。取下表的一行，以 $\mathcal A$ 表示所考察的段。

| $\mathcal A$ | $s$ 的范围 | $e$ |
| --- | --- | --- |
| 公差任意，至多 $N^{r_s}$ 项的等差段 | $1/2 < s < 93/169$ | $2s-1$ |
| 整个 $[N,2N]$ | $1/2 < s < 64/103-3/32$ | $2s-15/16$ |
| 整个 $[N,2N]$ | $1/2 < s < 64/103-1/16$ | $2s-7/8$ |

第一行的 $r_s$ 见上一轮，等差段也限在 $[N,2N]$。在[较远区](215-sparse-shifts.md)取 $s=0.511475$，还可用四素数项 $S_0$ 代替 $G_s$。以下结论都允许常数依赖固定的区域和参数。

存在对称整数集合 $\mathcal D$，含零，大小至多 $O(N^{e+\epsilon})$。在 $\mathcal A$ 内取满足 $|G_s(n)|>NL^{-J}$ 的整数所成集合的**任意子集** $E$，令 $R=|E|$， $r_E(z)$ 为 $E^2$ 中满足 $a-b=z$ 的有序对数。则对某个固定 $C$ 有

```math
 \boxed{\displaystyle
 \sum_{z\in\mathcal D}r_E(z)\gg R^2 L^{-C}.}
 \qquad (1)
```

特别地，若 $E$ 的非零差都避开 $\mathcal D$，则 $R\ll L^C$。集合 $\mathcal D$ 可在选取 $E$ **之前**从右列相关及分离系数确定。

## 对每个差各选一对起点

按[第 214 轮](214-signed-exceptions.md)和第 217 轮先分离左权，写成

```math
 G_s(n)=\sum_\nu c_\nu u_\nu(n)\sum_m A_\nu(m) B_{\nu,n}(n-m)
 + O(N^{1-\delta}),\quad \sum_\nu |c_\nu|\ll L^{C_0}.
```

这里 $|u_\nu(n)|\le1$， $A_\nu$ 与 $n$ 无关， $B_{\nu,n}$ 在非正数处为零，二者平方和均为 $O(NL^{C_0})$，可增大 $C_0$。原素数计数的误差来自略去小标记的商下端。四素数项直接使用其原定义。记

```math
 K_\nu(z)=\frac1N\max_{\substack{a,b\in\mathcal A\\a-b=z}}
 \left|\sum_m B_{\nu,a}(a-m)\overline{B_{\nu,b}(b-m)}\right|.
```

内积只在左向量的固定定义域上取。空集的最大值约定为零。对任意固定 $P,\sigma>0$ 有

```math
 \#\{z\ne0:K_\nu(z)>L^{-P}\}\ll N^{e+\sigma}.
 \qquad (2)
```

确实，若有足够多的不同差，每差各选达到最大值的数对。令 $v=b-m$，得到 $v+z=a-m$，两个截点间仍为单个区间。与前两轮固定 $b$ 的行和相比，此处多了一份随 $z$ 改变的列。先在每一对上分别用完整短除数求密度。再将两列标记区间及短除数端点同时用[第 60 轮](060-swap-means.md)的公共基分开。给定两个展开指标后，**两边**外变量的权都不随 $z$ 改变，端点系数和预选的相位只落在 $z$ 上。总损失仍为对数幂。四素数情形可把两枚素数合成标记，固定限制留在标记上，含目标整数的门槛照此分离。

平滑窗只要求归一化导数一致，位置可以随数对变化。完全碰撞只用移位互异，非零频的计数也只涉及这些移位和相应的频率。故前两轮在外变量柯西前合并移位的论证不变。取任意至少 $N^{e+\sigma}$ 个满足条件的差，它们的 $K_\nu$ 平均值为 $O(L^{-P-1})$，矛盾。若实际等差段太短，本来就没有足够多的不同差。

## 合计分离项

不可直接对所有 $\nu$ 的异常集取并。令

```math
 W(z)=\sum_\nu |c_\nu|\mathbf1_{K_\nu(z)>L^{-P}},\qquad
 \mathcal D=\{0\}\cup\{z:W(z)\ge L^{-P}\}.
```

有 $\sum_z W(z)\ll L^{C_0}N^{e+\sigma}$，取 $\sigma < \epsilon$ 即得大小界。由共轭对称性 $\mathcal D=-\mathcal D$。对 $z\notin\mathcal D$，将指标按是否超过门槛分成两组。因 $K_\nu(z)\ll L^{C_0}$，有

```math
 \sum_\nu |c_\nu|K_\nu(z)\ll L^{C_0-P}.
```

其余 $z$ 一律用 $O(L^{2C_0})$。在 $E$ 上逐个取相位使 $G_s(n)$ 同向。对左向量柯西，展开右向量和的平方，再对分离项作带权柯西，得到

```math
 \begin{aligned}
 (RN L^{-J}/2)^2
 &\ll N^2 L^{2C_0}\sum_z r_E(z)\sum_\nu |c_\nu|K_\nu(z)\\ &\ll N^2 L^{4C_0}\sum_{z\in\mathcal D}r_E(z)
   +N^2 R^2 L^{3C_0-P}.
 \end{aligned}
```

第一行已吸收原式中的幂次误差。先取 $P>3C_0+2J+2$，第二行末项也可吸收，得到 (1)。

## 加性能量和差值不重复的子集

由柯西及 (1)，在大小界里先取一半的 $\epsilon$，可得

```math
 \sum_z r_E(z)^2\gg R^4 N^{-e-\epsilon}.
```

若每个非零差至多出现 $B$ 次，则右侧配对数的上界为 $R+B|\mathcal D|$。解二次不等式可得

```math
 R\ll L^C+\sqrt B\,N^{e/2+\epsilon}.
```

尤其对非零有向差不重复的 Sidon 子集，在第二块上全段及短段的指数分别为 $0.05465$ 和 $0.0234$，在较远区分别为 $0.042725$ 和 $0.011475$，均略去任意小量。若例外集本身是一整条更短的等差段，重复差的数量可能很大。因此上述减半不能直接用于任意例外集，单个指定整数也仍可属于例外集。

## 核验范围

[CommonDifferences.lean](../lean/CommonDifferences.lean) 核验移位差、加权集合质量、门槛、能量不等式、零差拆分、吸收和指数减半。解析部分未形式化，完整冻结命题未证。

按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/CommonDifferences.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。
