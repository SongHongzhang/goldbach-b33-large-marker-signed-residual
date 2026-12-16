# 筛去高重方向后，单列全坐标碰撞

**第 476 轮，2026-12-17。** [上轮式 (1)](475-mixed-shift.md)的三处移位估计还可分成三类。先去掉少量行差，可以让其中两类都再省一个固定幂。对余下一类，两个小素数处的行差条件自动成立。

## 一项条件性改进

沿用上轮的 $G,\mathcal I,Y,Q,P,M$ 与所有范围。取固定 $5\le\kappa<5.5$ 及 $0<\eta<11-2\kappa$。仍保留[第 470 轮](470-slope-gram.md)和[第 473 轮](473-fiber-lines.md)筛选后的长比值及列，短比值的列数置零。令 $D_0$ 为满足

```math
 X_j=X_{j'},\qquad \lambda_u(j)=\lambda_u(j'),\qquad
 \lambda_v(j)=\lambda_v(j') \qquad (1)
```

的有序列对数。这里 $X$ 是大素数投影，两个 $\lambda$ 各含两个小素数余类。若有

```math
 \boxed{\mathbb E_{R,q,\tau}D_0
 \ll B^{-11-\eta+o(1)} P^{3/2},} \qquad (2)
```

则可在上轮式 (1) 的右侧再乘 $B^{-\eta}$。在 $\kappa=5.1,\eta=0.75$ 时，对 $Y\asymp B^{176}$，例外数将由至多 $B^{78.92+o(1)}$ 降到至多 $B^{78.17+o(1)}$。**式 (2) 尚未证明。**

## 同时限制单个方向和一对方向

在[第 474 轮](474-row-directions.md)的行对中，记 $n_{\sigma,\omega}$ 为两处射影方向的重数， $a_\sigma=\sum_\omega n_{\sigma,\omega}$， $b_\omega=\sum_\sigma n_{\sigma,\omega}$。固定 $R$，用 $\mathbb E$ 表示对 $q,\tau$ 平均。该轮式 (1) 与柯西给出

```math
 \mathbb E\sum_{\sigma,\omega}n_{\sigma,\omega}^2
 \ll B^{o(1)} M^4 B^{-22},\qquad
 \mathbb E\left(\sum_\sigma a_\sigma^2+\sum_\omega b_\omega^2\right)
 \ll B^{o(1)}M^4 B^{-11}.
```

后式只用了另一方向至多有 $O(B^{11})$ 种。将满足下列任一条件的行对移入确定项，

```math
 n_{\sigma,\omega}> M^2 B^{-11-\eta},\qquad
 a_\sigma>M^2 B^{-\eta},\qquad b_\omega>M^2 B^{-\eta}.
```

设移出的行对数为 $J'$。每个高于门槛的重数至多为其平方除以门槛，故

```math
 \mathbb E J'\ll B^{o(1)} M^2 B^{-11+\eta},\qquad J'\ll M^2.
```

按上轮式 (2) 的实际列数 $m\le CP+e$ 和 $\mathbb E e^2\ll B^{44+o(1)}P$，得到

```math
 \frac{\mathbb E J'm}{M^2P}\ll B^{o(1)}
 \left(B^{-11+\eta}+B^{(-11+\eta)/2} B^{22}P^{-1/2}\right)
 \ll B^{-11+\eta+o(1)} .
```

于是上轮式 (3) 中新增的确定项在 $q,R$ 上的平均至多为 $B^{(-11+\eta)/2+o(1)}$，比 $B^{-\kappa}$ 小一个幂。例中省 $5.125$，刚超过 $5.1$。

## 三类列对

只数移位正交后 $X$ 相同的列对，用 $D$ 记它们的总数。用 $D_u,D_v$ 分别记相应 $\lambda$ 也相同的对数。第 470 轮与第 473 轮给出

```math
 \mathbb E D\ll B^{o(1)}P^{3/2},\qquad
 \mathbb E(D_u+D_v)\ll B^{-11+o(1)}P^{3/2}.
```

若两处局部坐标都不同，则必须指定两个行差方向，剩下的行对至多有 $M^2 B^{-11-\eta}$ 个。若恰有一处相同，则另一处仍指定一个方向，剩下至多有 $M^2B^{-\eta}$ 个。若两处都相同，只用 $O(M^2)$。所以正交后行对和列对的配对数至多为

```math
 \ll M^2\left(B^{-11-\eta}D+B^{-\eta}(D_u+D_v)+D_0\right).
```

前两项的平均都已满足要求。最后一项若有 (2)，则按上轮的行对柯西和比值平方均值，重新定义的 $Z$ 满足

```math
 \mathbb E_{R,q}\mathbb E_* Z^2
 \ll B^{-11-\eta+o(1)} P^{-1/2}.
```

沿进程时仍有逐局部余类的大素数移位二次均值上界 $B^{o(1)}P^{-1/2}$，因为只删去了非负的行差代价。对偶大筛可在最后对 $R$ 取平均，故 (2) 无需逐斜率成立。这样就得到所述条件性改进。

式 (2) 是继续使用这套上界的一项充分条件。下一步再按一个列坐标的短区间分组，检查能否先扣除近距离的全坐标碰撞。

[DirectionTrimB.lean](../lean/DirectionTrimB.lean) 的 `B33.bdtmz_tail`、`B33.bdtmz_margin`、`B33.bdtmz_fee`、`B33.bdtmz_split`、`B33.bdtmz_example` 核验高重尾部、单方向的平方和、删行开方、三类合并与条件指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/DirectionTrimB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
