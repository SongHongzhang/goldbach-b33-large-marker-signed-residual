# 两条长边同余配对后的乘积比分布

**第 330 轮，2026-12-16。** [上轮](329-dual-spike.md)说明双频率上的任意二维权太宽。这里保留全部原权，同时对两条长边分组。允许先扔掉少数类，余下每个类内的乘积比接近均匀。由此可以从相关和中排除几乎达到大素数规模的比值集合。以下为纸面归约。

## 先在取平方之前删去少数取样

用[第 328 轮](328-dual-slope.md)的参数和原三重和。固定 $q,j$， $r=qj,\ b=\pm n/w$。写 $z=(x,y)$， $m_z=xy$，两边取 $[X,4X],[Y,4Y]$。定义

```math
f(z)=\frac{XY}{r}V_1(x/X)V_2(y/Y)
 \sum_l V_3(l/N)K_r^*(blm_z).
```

于是 $S_r/r=(XY)^{-1}\sum_z f(z)$，且由[第 327 轮式 (2)](327-ratio-steps.md)及短边分部求和

```math
\frac1{XY}\sum_z|f(z)|^2\ll B^{0.001+o(1)}. \qquad (1)
```

按模数以 $1/(QJ)$ 合计，仍有同一上界。因而在这份总测度下，占比 $\ll B^{-\theta}$ 的点对一次绝对平均至多贡献 $B^{(0.001-\theta)/2+o(1)}$。例如在第 328 轮全长分组后，归一化列值就是每个 $(x,a)$ 上对 $y$ 的类平均，另差有界倍数。对该平均也有 (1)，所以在平方前可任删 $B^{50.9}$ 个 $(x,a)$，因为 $Xj\ge B^{50.9998}$。这一步允许舍弃整列，没说这些列对平方的贡献小。

## 还可以细分两条边

对每个 $j$ 预先选一个与 $q$ 无关的整数 $1\le d\le B^7$，取 $D=jd$。按

```math
\mathcal C=\{(x,y):x\equiv c,\ y\equiv a\bmod D\}
```

分成 $D^2$ 个类，仍限在上述两段内。每类大小 $T\asymp XY/D^2$，所有乘积均为模 $q$ 单位。在模 $j$ 处同一类的输入 $xy$ 相同。令

```math
p_{\mathcal C,q}(\lambda)=T^{-2}
 \#\{z,z'\in\mathcal C:m_{z'}\equiv\lambda m_z\bmod q\},
\qquad
E_{\mathcal C,q}=\sum_{\lambda\ne0}
 |p_{\mathcal C,q}(\lambda)-1/(q-1)|.
```

固定 $j,c,a$，对所有 $q\sim Q$ 的素数有

```math
\boxed{\frac1Q\sum_q E_{\mathcal C,q}^2\ll
 B^{o(1)} Q/T^2 .} \qquad (2)
```

右侧指数在 $d=1$ 时小于 $-30.99$，即使用最大 $d$ 也小于 $-2.99$。这是对分布的估计，暂时没有放入 $f$。

## 为什么大筛可以用在这里

由乘法正交与柯西，有

```math
E_{\mathcal C,q}^2\le
 (q-1)\sum_{\lambda\ne0}|p_{\mathcal C,q}(\lambda)-1/(q-1)|^2
=\frac1{T^4}\sum_{\chi\ne1}\left|\sum_{z\in\mathcal C}\chi(m_z)\right|^4 .
```

在内和平方后，乘积 $m_z m_{z'}$ 的权 $a_t$ 与 $q$ 无关，支于 $t\le L\ll(XY)^2$。权之和为 $T^2$，每个至多为四重约数函数，故 $\sum_t a_t^2\le T^2 B^{o(1)}$。注意两条边都已限到指定同余类。用[第 300 轮](300-conductor-mean.md)的本原特征大筛，此处每个非主特征都是本原的，得

```math
\sum_q\sum_{\chi\ne1}\left|\sum_t a_t\chi(t)\right|^2
\ll (Q^2+L)\sum_t a_t^2.
```

也可直接证明。写 $A(u)=\sum_t a_t e(tu)$，用模 $q$ 高斯和及单位 Parseval，将该模的非主部分界为 $\sum_{v=1}^{q-1}|A(v/q)|^2$。不同既约点在圆上间距至少为 $1/(4Q^2)$。在这些点的等长不交小区间，用 $|A|^2$ 的平均加其总变差控制中心值。合计后由柯西和 Parseval，变差至多 $2\lVert A\rVert_2\lVert A'\rVert_2\le4\pi L\sum_t a_t^2$。这就给出所需大筛。由于 $(XY)^2\ll Q^2$，得到 (2)。

## 保留好类，逐类去掉指定比值

若 $E_{\mathcal C,q}>B^{-0.1}$，称为坏类。以 $T/(XY)$ 和 $1/(QJ)$ 加权，坏类总质量由 (2) 至多为 $O(B^{-2.78})$。用 (1) 在平方前舍弃，代价 $O(B^{-1.38})$。允许按实际需要限制模数，坏类的非负计数用全部素数上界。

在每个好类内任取至多 $B^{84.9}$ 个单位比值组成 $\Omega$，可随类与模数变化。被这批比值命中的有序对至多占

```math
\frac{B^{84.9}}{q-1}+B^{-0.1}\ll B^{-0.099}.
```

对命中的对集作一次柯西，利用全体有序对上 $|f(z)f(z')|^2$ 的和恰为单列平方和的平方，得到

```math
\frac1{T^2}\sum_{\rm hit}|f(z)f(z')|
 \ll B^{-0.0495}\frac1T\sum_{z\in\mathcal C}|f(z)|^2 .
```

故总损失为 $O(B^{-0.048})$。无需对 $f$ 作截断，也没有逐点限制每个 $z$ 的邻居数。对照[第 322 轮](322-long-columns.md)，这里可以一并排除所有

```math
\frac{m_{z'}}{m_z}=\frac{u l}{v l'}\pmod q,\qquad
0 < |uv|\le B^{20.8},\qquad N\le l,l'\le4N.
```

这批比值的个数至多 $O(N^2 B^{20.8}\log B)$，小于 $B^{84.9}$。同时可加上全部 $0 < |uv|\le B^{84.8}$ 的 $u/v$。这里两点的模数相同，不能照搬到不同 $j$ 间的配对。

## 余下的有符号合计

现在只须对某个这样的分组和比值选择证明

```math
\boxed{\frac1{QJ}\sum_{q,j}\sum_{\mathcal C\ {\rm good}}
 \frac1{XY T}
 \Re\sum_{\substack{z,z'\in\mathcal C\\m_{z'}/m_z\notin\Omega\bmod q}}
 f(z)\overline{f(z')}\ll B^{-\delta}.} \qquad (3)
```

要求某个 $\delta>0$，对中心某邻域内的全部实际权成立。确实，补回删掉的比值就恢复类平均的非负平方。取好类的一次绝对平均，只须对模数和类用柯西，因为总质量有界。再补回坏类的一次和，按[第 303 轮](303-rational-residue.md)恢复移位平均。这里没有把不带核的乘积比分布当作带核分布。式 (3) 仍待证。

下一步反向检验，能否用一批短乘子构造非负平方，只看集中在短分数上的配对，同时仍上界原和。要先核对相等项、非零整数差以及能否限制不同乘子之间的公因子。

[RatioSpread.lean](../lean/RatioSpread.lean) 的 `B33.spread_pairs`、`B33.spread_variance`、`B33.spread_support`、`B33.spread_scales` 核验任意对集的柯西界、方差展开、一次偏差和尺度预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RatioSpread.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
