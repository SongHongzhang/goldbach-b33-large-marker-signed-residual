# 恢复二阶和符号后的窗口测试

**第 437 轮，2026-12-17。** [上轮](436-window-resonance.md)的下界用到测试函数 $G_e$。本轮证明，把 $\sqrt T\overline{G_e}$ 放在原来 $P_e$ 的位置并保留二阶和的符号，对小模数的合计就有固定幂次的节省。这里只控制测试本身。

## 结论

记 $J=B^{11}/2$， $Y=B^{25.25}$，固定 $q\sim Q=B^{85}$， $T=B^{112}$。令 $j$ 遍历 $(J,2J]$ 中任一批素数， $b_j$ 为任意模 $qj$ 的单位。记 $D_j=\sqrt{T/j}$， $K_e(t)=K_j^*(b_jt/q^3)$， $e=q\bmod j$。以下 $p,v$ 均为 $[Y,3Y]$ 中的素数， $p\ne v$。权为 $a_{jp}b'_v$，各因子模长至多一， $b'_v$ 不随 $j$ 变化。置

```math
 R_d(t)=\sum_{a\bmod d}^*\mathrm e(at/d),\qquad
 M_j(t)=\frac1{D_j}\sum_{p\ne v} a_{jp}b'_v R_{pv}(t).
```

令 $\psi$ 为固定实光滑权，紧支在正半轴。定义

```math
 P_j^0(\alpha)=\sum_t\psi(t/T)K_e(t) M_j(t)\mathrm e(t\alpha).
```

在两素数都限制到上轮区间、各给权一且总和除以二时，正好得到 $\sqrt T\overline{G_e(\alpha)}$。这里允许对 $v$ 加依赖于 $j$ 的区间限制，理由见下。有

```math
 \boxed{\sum_j\left|
 \frac1{\sqrt q}\sum_{h=1}^{q-1}
 \mathcal K_q\left(\frac{b_j}{j^3h}\right)P_j^0(h/q)
 \right|\ll qJ^2 B^{-0.61}.} \qquad (1)
```

## 先回到整数

由[第 337 轮](337-prime-gap-trace.md)的完整加性变换，绝对值内恰为

```math
 \sum_t\psi(t/T)M_j(t)K_e(t) K_q(b_jt/j^3).
```

这里 $q\mid t$ 时大素数核取 $1/q$。先给所有窗口素数独立作二染色，只让 $p$ 取第一色、 $v$ 取第二色。每对不同素数被选概率为 $1/4$，只要对任一固定染色证明上界即可。下文各和均限于相应的颜色。用 $R_p(t)=p{\bf1}_{p\mid t}-1$ 及乘性，把 $D_jM_j(t)$ 写成

```math
 \begin{aligned}
 &\left(\sum_p a_{jp}\right)\left(\sum_v b'_v\right)
 -\left(\sum_p a_{jp}\right)\sum_{v\mid t} v b'_v\\[2pt]
 &\qquad+\sum_{p\mid t} p a_{jp} \sum_v b'_v R_v(t/p).
 \end{aligned} \qquad (2)
```

最后一步用到两色互斥。由素因子个数， $|M_j(t)|\ll B^{o(1)}$ 在支集上成立。可先删 $q\mid t$，代价每个 $j$ 至多 $O(B^{o(1)}T\sqrt j/q^2)$。常数项单独补回这些点后，周期 $qj$ 上平均为零，因为大素数核零频消失。 $T/(qj)\asymp B^{16}$，泊松后该项小于任意固定负幂。

第二项取内变量 $v$、外变量 $m=t/v$，第三项取内变量 $p$、外变量 $m=t/p$。第三项的外权

```math
 Y^{-1}\sum_v b'_v R_v(m)
```

与 $j$ 无关，且模长至多 $B^{o(1)}$。两项的其余系数在除以 $D_j\asymp Y^2$ 并计入所提取的 $Y$ 后均有界。对权 $\psi$ 作分部求和，并按[第 302 轮的比较分离](302-divisor-window.md)分开乘积截点。 $v$ 上任何随 $j$ 变化的区间也可在最初按该法分开，只损失对数因子。

于是可直接用[第 301 轮式 (1)](301-mixed-moduli.md)，每个 $j$ 所需的相位放在内权中。其平方预算的三项指数为 $21-25.25,-10.5,25.25-26.5$。开方后可省 $B^{0.625-o(1)}$，得到 (1)。

## 在分数旁保留符号

令 $\widehat\psi$ 用负号变换。写 $d=pv$， $a$ 遍历模 $d$ 单位， $k$ 遍历模 $j$ 的全部类。沿上轮的 $\Delta$ 作泊松，在 $\alpha=h/q$ 时将整数平移也计入，得到

```math
 r=hdj-(aj+kd)q\pmod{qdj},\qquad
 \overline{\widehat\psi\left(\frac{Tr}{qdj}\right)}.
```

每个 $(r,qd)=1$ 的整数恰好对应一组 $h,a,k$ 和一个整数平移。大素数处的参数是 $b_jd/(j^2r)$。上轮的小模数系数 $\sqrt j\overline{v_{ek}}$ 在 $k\ne0$ 时为

```math
 \mathcal K_j\left(\frac{-b_j}{q^3k}\right)-j^{-3/2}
 =\mathcal K_j\left(\frac{b_jd}{q^2r}\right)-j^{-3/2},
```

因为 $r\equiv-kdq\bmod j$。 $k=0$ 时只剩修正项，正好对应 $j\mid r$。两个二阶和相乘就是 $\mathcal K_{qj}(b_jd/r)$。这是未将零处延为零的普通二阶和经中国剩余定理的分解。令

```math
 U_j=\sum_{p\ne v}a_{jp}b'_v
 \sum_{\substack{r\in\mathbb Z\\(r,qjpv)=1}}
 \overline{\widehat\psi\left(\frac{Tr}{qjpv}\right)}
 \mathcal K_{qj}(b_jpv/r).
```

由于每对素数的有效长度为 $qjpv/T\asymp B^{34.5}$，去掉小模数修正的代价在 $U_j$ 的尺度上为 $O(j^{-3/2}Q)$。因此 (1) 给出

```math
 \boxed{\sum_j |U_j|\ll J Q B^{-3.1}.} \qquad (3)
```

确实，(1) 中每个带符号量为 $\sqrt{T/q}$ 乘 $U_j$ 加同括号内的修正，且 $\sqrt{q/T} qJ^2 B^{-0.61}\ll JQ B^{-3.11}$。若先在 $d$ 上柯西，再以完整模数平方根的量级估计长度 $B^{50.5}$ 上的非对角相关，即使能用 $B^{48}$，开方也只省 $B^{1.25}$。式 (3) 利用素因子分离和小模数平均跨过了所需的 $B^{2.5}$。

另取 15 组小参数，按完整周期比较两处变换、修正项及反演出的整数和，最大绝对偏差小于 $6\cdot10^{-14}$。这项有限检查只核对恒等式。下一步考察原权在整组拉马努金方向上的正交投影，检查其系数能否按 (2) 分离。

[SignedWindow.lean](../lean/SignedWindow.lean) 的 `B33.bctw_left`、`B33.bctw_right`、`B33.bctw_shift`、`B33.bctw_factor`、`B33.bctw_color`、`B33.bctw_cost` 核验两处局部约分、频率分子的重排、分配律、染色系数和指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SignedWindow.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
