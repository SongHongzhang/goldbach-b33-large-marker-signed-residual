# 大于三条边的单素数与投影后的余项

**第 439 轮，2026-12-17。** [第 436 轮](436-window-resonance.md)的绝对和下界利用了无窗口约数条件。[上轮](438-window-projection.md)已经把那一组窗口方向的投影合计掉了。现在取另一批与它们正交的方向，所得下界对**未切窗口的原三因子权**也成立。

## 三种权的共同下界

取第 436 轮的中心参数，固定好素数 $j$， $b=n$，仍用该轮固定非负内段权。记 $\mathcal L=\log B$。采用上轮的 $C_e,K_e,V_d,w,\Pi$，另令 $C_e^{\rm all}$ 为不去掉有窗口约数项的三因子系数乘 $K_e$。取下列任意一组 $F_e$，并写出其正号变换

```math
 F_e=C_e^{\rm all},\quad C_e,\quad\text{或}\quad C_e-\Pi C_e,
 \qquad P_e^F(\alpha)=\sum_t F_e(t)\mathrm e(t\alpha).
```

那么对 $e(q)=q\bmod j$，有

```math
 \boxed{
 \frac1{Q^2j}\sum_q\frac1{\sqrt q}
 \sum_{h=1}^{q-1}|\mathcal K_q(b/(j^3h))P_{e(q)}^F(h/q)|
 \gg B^{2.5}\mathcal L^{-25}.} \qquad (1)
```

大素数 $q$ 仍限于不整除 $n$ 的素数。结论只针对逐频率取绝对值的做法。

## 支集以外的素因子

取 $D=B^{50.5}$，令 $\mathcal P$ 为 $[D,2D]$ 内的全部素数。对 $r\in\mathcal P$，每条边都小于 $r$，所以在整个乘积支集上 $R_r(t)=-1$。同时 $r$ 和上轮集合 $\mathcal A$ 的全部分母不同，故 $V_r$ 与投影空间正交。三种情形都有

```math
 -\langle V_r,F_e\rangle\gg T/\mathcal L^3 . \qquad (2)
```

确实前两种的左边等于相应非负三因子系数对 $w(t/T)|K_e(t)|^2$ 的加权和。第 436 轮式 (2) 下方的内段计数正给出所需下界。第三种与第二种的内积完全相同。

写 $Z_e(\alpha)$ 为 $T^{-1/2}\sum_{r\in\mathcal P} V_r$ 的正号变换。将小模数核作加法展开，每个系数至多 $O(1/\sqrt j)$，再展开 $R_r$。各中心为 $a/r+k/j$， $a$ 取非零类，任意两个不同中心相距至少 $1/(4T)$。泊松后每个频率窗半宽 $1/(1000T)$，任何一点至多落在一个窗内，峰值为 $O(\sqrt{T/j})$。

这里还须归一化该峰值。具体地，置

```math
 G_e^\circ(\alpha)=\sqrt{j/T}\,Z_e(\alpha)
 =\frac{\sqrt j}{T}\sum_{r\in\mathcal P}\sum_t V_r(t)\mathrm e(t\alpha).
```

于是 $\Vert G_e^\circ\Vert_\infty\ll1$，且由 (2) 和 $|\mathcal P|\gg D/\mathcal L$，

```math
 -\int_0^1 \overline{G_e^\circ(\alpha)}P_e^F(\alpha)\,d\alpha
 \gg \sqrt T/\mathcal L^4. \qquad (3)
```

## 转回素数网格

对三组权均有 $\sum_e\Vert F_e\Vert_2^2\ll jT\mathcal L^8$，前两组用第 436 轮的约数界及立方重数，最后一组用正交投影。将 $F_e$ 及测试中的 $V_r$ 截在 $|t|\le T'=TB^{0.01}$。尾部任意次幂小，因为 $w$ 快速衰减，周期因子及投影系数只需平凡的多项式上界。截断后测试仍一致有界，(3) 保留。

同第 436 轮的网格计算，乘积次数为 $O(T')< Q^2$，在全部 $q$ 上合计的非零倍数频率误差以及删去 $h=0$ 的代价至多为

```math
 O(Q\sqrt{T'}\sqrt{jT}\mathcal L^4).
```

对 $h=0$ 也可按类计至多 $O(Q/j)$ 个素数，再对各类用柯西。误差相对 $Q^2\sqrt T$ 省超过 $B^{23.49}$。由 (3) 得频率绝对和至少为常数乘 $Q^2\sqrt T/\mathcal L^5$，这里尚未乘大素数处的二阶和。

每个素数上删去 $|\mathcal K_q|\le\mathcal L^{-20}$ 的频率。按[第 436 轮的定量分布界](436-window-resonance.md)，每处至多 $O(Q\mathcal L^{-20})$ 个。用[第 434 轮](434-sparse-class.md)式 (1)，窗取在截断段上为一，长度换成 $T'$，证明中格的参数仍大于 $B^{46.98}$。对每类取使所删频率同号的系数，用该类算子范数乘素数权长度及 $\Vert F_e\Vert_2$，再对各类用柯西，得到删项界

```math
 \ll Q\sqrt{(T'/Q+Q\mathcal L^{-20}/j)(Q/j)}
       \sqrt j\sqrt{jT}\,\mathcal L^4
 \ll Q^2\sqrt T\,\mathcal L^{-6}.
```

乘回剩余二阶和模长的下界，恢复尾部，便得 (1)。

## 另一个带符号目标

对 $C_e$，上述单素数方向的正交投影恰为

```math
 -a_e w(t/T)K_e(t)\sum_{r\in\mathcal P}\frac{R_r(t)}{r-1},
```

其中 $a_e$ 见上轮式 (2)。常数项与真实大素数核的配对为零，因为权带限且整周期均值为零。对余下的 $r\mid t$ 写 $t=rm$。若能对某个 $\delta>0$、每个固定允许的 $q$ 证明

```math
 \sum_j\left|\sum_{r\in\mathcal P}\frac r{r-1}
 \sum_{m\in\mathbb Z} w(rm/T) K_e(rm) K_q(brm/j^3)\right|
 \ll qJ^2B^{-\delta}, \qquad (4)
```

就能按上轮方法再减去这个投影。此处 $e=q\bmod j$， $j$ 可先限于好素数。 $m$ 的长度约 $B^{61.5}$。在[第 437 轮](437-signed-window.md)的对偶写法中，短分母的长度仍约 $B^{34.5}$，但前面的整数现在是一枚素数。下一步检验拆开这个素数权后的长自由变量。(4) 只是一项新的充分条件，用于删掉一个投影，尚未证明。

[OuterPrime.lean](../lean/OuterPrime.lean) 的 `B33.blft_product`、`B33.blft_persist`、`B33.blft_ortho`、`B33.blft_test`、`B33.blft_scale` 核验大素数不整除乘积、正交后的内积、能量单调性、测试下界换算与尺度。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/OuterPrime.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
