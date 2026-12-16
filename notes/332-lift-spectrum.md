# 短乘子平方可以逼近原平方

**第 332 轮，2026-12-16。** 取[上轮](331-short-lift.md)的 $D=q$。乘子尺度为 $B^{5.1}$ 时，可以控制无核重数及实际和的每个非零加性频率。将尺度增至 $B^7$，乘法特征的高次矩还可以控制实际和的全部非主部分。因而新平方与原平方的差在模数平均下省幂。以下为纸面推导。

## 需要保留的主项

沿用 $z=(x,y),\ m_z=xy,\ M=XY,\ r=qj$ 和[第 330 轮](330-ratio-spread.md)的 $f(z)$。令 $U=B^u$， $u=5.1$ 或 $7$。以下以 $p$ 表示上轮的素数乘子， $P$ 为其个数。固定 $j$ 时乘子集合与 $q$ 无关。令

```math
G(t)=\frac1{PM}\sum_{p m_z\equiv t\bmod q} f(z),\qquad
s=\sum_t G(t)=S_r/r,\qquad
\mathcal E=q\sum_{t\bmod q}|G(t)|^2.
```

均无零点贡献，因为 $p,m_z$ 皆为模 $q$ 单位。先不删 $p\mid l$。以下平均用 $1/(QJ)$ 合计允许的 $q,j$，记作 $\mathbb E$。对 $u=7$ 有

```math
\boxed{\mathbb E\left(\mathcal E-\frac q{q-1}|s|^2\right)
=\mathbb E\ q\sum_{t\ne0}|G(t)-s/(q-1)|^2
\ll B^{-0.018}.} \qquad (1)
```

权可按实际模数选择。对所有 $f$ 的输入只用

```math
b_m=\sum_{m_z=m}f(z),\qquad
\sum_m |b_m|^2\ll M B^{0.001+o(1)},\qquad M\le m\le16M,
\qquad (2)
```

这由第 330 轮式 (1) 和约数界得到。因此上述结论也适用于任意满足 (2) 的逐模系数。式 (1) 左端扣掉的项本身还没有省幂。

## 短尺度下的两个检验

先取 $u=5.1$。用 $L=P\sum_z 1\asymp PM$，令 $d_t$ 是 $p m_z\equiv t$ 的表示数，不限与 $j$ 互素。则

```math
\mathbb E\ \frac q{L^2}\sum_t |d_t-L/q|^2
\ll B^{o(1)}Q/(PM)\ll B^{-0.099}.
```

固定 $j$，将 $p m_z$ 的整数重数合并，平方和至多为 $LB^{o(1)}$。加法正交扣去零频后，剩下的是在所有 $h/q$ 的非零既约点上的傅里叶平方。用第 330 轮的间距大筛，和长 $O(UM)$ 小于 $Q^2$，即得此式。若相对偏差超过 $B^{-0.02}$，则这批类的平均个数比例为 $O(B^{-0.059})$，由柯西其表示数占比也是 $O(B^{-0.059})$。故在上轮取平方之前可以去掉这批类，实际一次和的归一化损失按 (2) 或原点集的平方界至多为 $O(B^{-0.028})$。

实际 $G$ 的每个非零加性频率还有逐模上界。由 (2)、柯西和 $16M < q$，

```math
\left|\sum_t G(t)e_q(ht)\right|^2
\le\frac{\sum_m|b_m|^2}{P^2M^2}
 \sum_{m\bmod q}\left|\sum_p e_q(hpm)\right|^2
\ll B^{0.001+o(1)}\frac q{PM}\ll B^{-0.098}.
```

最后的完整平方和是 $qP$。这可以一次删掉 $B^{0.09}$ 个非零频率，但不能直接合计全体。

## 增大乘子后的高次矩

现在 $u=7$。对模 $q$ 的乘法特征置

```math
a_\chi=\left|\frac1P\sum_p\chi(p)\right|^2,\qquad
b_\chi=\frac1M\sum_m b_m\chi(m).
```

乘法 Parseval 给出 (1) 左侧括号内的差为 $\frac q{q-1}\sum_{\chi\ne1}a_\chi|b_\chi|^2$。固定 $j$，第 330 轮的本原大筛给

```math
\frac1Q\sum_q\sum_{\chi\ne1}a_\chi^{24}
\ll B^{o(1)}\frac{Q}{P^{24}}\ll B^{-82.99}. \qquad (3)
```

确实，先将乘子和取第 24 次幂。每个整数的表示数至多为 $24!$，长度至多为 $(2U)^{24}\ll Q^2$。素数模的非主特征全为本原。只有乘子集合进入这个大筛，没有把依赖 $q$ 的 $b_m$ 放进去。

## 大值部分还要用特征之间的内积

取 $\theta=B^{-5.02}$。对 $a_\chi\le\theta$ 的部分直接用 (2) 和正交，代价至多

```math
\theta\sum_\chi |b_\chi|^2
\ll B^{0.001+o(1)}\theta q/M \ll B^{-0.018}.
```

记其余非主特征组成的集合为 $E$。有逐模估计

```math
\sum_{\chi\in E}a_\chi|b_\chi|^2
\ll B^{0.001+o(1)}
 \left(\max_{\chi\ne1}a_\chi+
 \frac{\sqrt q}{M}\sum_{\chi\in E}a_\chi\right).
\qquad (4)
```

取支于 $[M,16M]$ 的向量 $\sqrt{a_\chi}\chi(m)$。同一向量的平方和至多为 $16M a_\chi$，两不同特征内积的模至多为 $O(\sqrt{q a_\chi a_\psi}\log q)$。后者由非主特征的高斯和经加法反演得到，区间变换系数的绝对和为 $O(\log q)$。任取平方和为一的系数 $c_\chi$，线性组合展开后的非对角由

```math
\left(\sum_{\chi\in E}|c_\chi|\sqrt{a_\chi}\right)^2
\le\sum_{\chi\in E}a_\chi
```

控制。与 $b_m/M$ 用柯西，取系数的上确界，得到 (4)。

最后用

```math
\max_{\chi\ne1}a_\chi\le B^{-3}+B^{69}\sum_{\chi\ne1}a_\chi^{24},
\qquad
\sum_{\chi\in E}a_\chi\le B^{23\cdot5.02}\sum_{\chi\ne1}a_\chi^{24}.
```

由 (3) 第一项的平均为 $O(B^{-3})$。第二项乘回 $\sqrt q/M$ 和 (4) 的损失，中心指数为 $42.5-80+23\cdot5.02-83+0.001=-5.039$。在整个窗口仍小于 $-4.99$。这证明了 (1)。

## 对极短差配对的含义

将上轮第一行的 $U$ 改为 $B^7$， $K=UM/q$ 约为 $B^2$。删去 $p\mid l$ 的平方误差按上轮至多为 $B^{-6.99}$，这里指对 $(p,z)$ 的平均。每个剩余类包含至多 $B^{o(1)}K$ 个 $(p,z)$，因为整数 $pm_z=t+kq$ 的每个提升只有约数级种分解。故在 $\mathcal E$ 所用的范数下，差的平方仍至多为 $B^{-6.99+o(1)}$。同理用 (2) 或原点集的平方界，原范数平方至多为 $B^{0.001+o(1)}$。两份平方的差由柯西可忽略。

再以 $B^{0.05}$ 为小差截点，用上轮式 (4) 删去小差。其余项同乘子不可能出现，短分数排除上限可取 $B^{13.9}$。记上轮式 (1) 左侧换参后的量为 $\mathcal H$，由 (1) 得

```math
\boxed{\mathcal H=\mathbb E|S_r/r|^2+O(B^{-0.018}).}
```

因此新参数下，只要这段非零差的带符号合计上界省幂，原平方平均就省幂，反向也成立。没有得到原平方的节省。这个等价只涉及完整三重和的平方，未把平方条件说成[第 303 轮](303-rational-residue.md)的必要条件。若回到 $u=5.1$，第 24 次幂的计数余量不再够用。下一步检验缩小乘子时，能否用更精细的特征内积或利用乘积支集缩小这个差距。

[LiftSpectrum.lean](../lean/LiftSpectrum.lean) 的 `B33.lift_split`、`B33.lift_gram`、`B33.lift_max`、`B33.lift_shift`、`B33.lift_margin` 核验高次矩截断、柯西、最大值分割、平方差及指数预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/LiftSpectrum.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
