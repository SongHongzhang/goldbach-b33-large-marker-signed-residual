# 对每个行差先取移位二次均值

**第 479 轮，2026-12-17。** [第 476 轮](476-trim-directions.md)先按方向重数筛去一批行差。现在保留这些行差，在取方向平均之前就对三个移位取二范数。只须按列数方差暂时去掉少数大素数。这样，三类列对中的前两类可以一共省 $22$ 个指数单位，最后一类用[上轮](478-cross-planes.md)的 $12.5$。

## 同对满盒上的结论

沿用[第 475 轮](475-mixed-shift.md)的全部记号与假设。特别地， $55.99\le s\le56$， $P=B^{4s-149}$， $Q=B^{85}$， $\mathcal I$ 内的正频率盒固定。假设全坐标碰撞有

```math
 \mathbb E_{q,\tau}D_0\ll B^{-\beta+o(1)}P^{3/2}
 \qquad (0\le\beta\le22)
```

且对每个 $R$ 一致。则对任意固定 $0<\kappa<8.5$，

```math
 \boxed{\#\{N\in\mathcal I:G(N)>B^{-\kappa}\}
 \ll B^{4\kappa-\beta+o(1)}P^{-1/2}(Y/Q+QB^{22}).} \qquad (1)
```

取 $Y\asymp B^{176}$， $\kappa=5+\delta$， $0<\delta<3.5$。上轮已证的 $\beta=12.5$ 给出 $B^{77.02+4\delta+o(1)}$。若能达到 $\beta=22$，则为 $B^{67.52+4\delta+o(1)}$。

## 只筛大素数

固定 $R$。令 $V_q$ 为[第 460 轮式 (1)](460-local-rank.md)中列数方差在 $\tau$ 上的均值。因为 $\mathbb E_q V_q\ll B^{o(1)}P$，可以先将 $V_q>P^2 B^{-44}$ 的 $q$ 移入确定项。它们只占 $B^{44+o(1)}/P\le B^{-30.96+o(1)}$。对每个 $q,R$，原归一化上确界为 $O(1)$ 加可忽略的短比值项，因为在长比值上行数为 $O(M)$ 且 $\mathbb E_\tau m\ll P$，短比值见[第 470 轮](470-slope-gram.md)。

对余下的 $q$，用全部实际列在删列前的四余类计数 $m_\lambda$，则

```math
 \mathbb E_\tau\sum_\lambda m_\lambda^2\ll P^2 B^{-44}.
```

把只固定 $u$ 处余类的计数记为 $m_{\lambda_u}$，此处仍限制 $v$ 处两个坐标都是单位。合并余类用柯西，右端只乘 $O(B^{22})$。按[第 473 轮](473-fiber-lines.md)已做的重线删列，每个 $\lambda_u$ 类每条保留的线至多有 $2\sqrt{d_{\lambda_u}}$ 列。这里 $d_{\lambda_u}$ 仍按放宽了 $v$ 处互素条件的全集计算，乘它的列数则可用上述实际计数。由 $\mathbb E_\tau\sum_{\lambda_u}d_{\lambda_u}\ll B^{o(1)}P$ 及柯西，交换两处也做一次，得到逐个保留的 $q$ 上

```math
 \mathbb E_\tau(D_u+D_v)\ll B^{-11+o(1)}P^{3/2},\qquad
 \mathbb E_\tau D\ll B^{o(1)}P^{3/2}. \qquad (2)
```

第二式是第 470 轮的轻线界。 $D$ 计投影相同， $D_u,D_v$ 另要求相应的两个局部坐标相同， $D_0$ 要求四个局部坐标全同。

## 换序

仍按第 475 轮移出整数共线及局部零差行对。对其余行对，用[第 474 轮](474-row-directions.md)的两个方向 $\sigma,\omega$。把方向重数除以 $M^2$ 记为 $p_{\sigma,\omega}$，设

```math
 w=\sum_{\sigma,\omega} p_{\sigma,\omega}^2,\qquad
 W_q=\mathbb E_\tau w,\qquad
 \mathbb E_q W_q\ll B^{-22+o(1)}.
```

一处方向的边际重数平方和至多 $O(B^{11}w)$。所有重数之和在归一化后为 $O(1)$。

把投影相同的列对分开。两处局部坐标均不同者，各指定唯一方向对，计数为 $A_{\sigma,\omega}$。仅 $u$ 处相同者指定 $\omega$，计 $C_\omega$。仅 $v$ 处相同者指定 $\sigma$，计 $E_\sigma$。于是

```math
 \sum A_{\sigma,\omega}\le D,\qquad
 \sum C_\omega\le D_u,\qquad \sum E_\sigma\le D_v .
```

固定一个行对，先用三个移位的正交，得

```math
 \Vert T_{il}\Vert_{2,*}^2\le A_{\sigma,\omega}+C_\omega+E_\sigma+D_0 .
```

现在开方拆开，按行对相加，**对方向重数与计数的平方根**用柯西，得到

```math
 \frac1{M^2}\sum_{i,l}\|T_{il}\|_{2,*}
 \ll \sqrt{wD}+\sqrt{B^{11}w(D_u+D_v)}+\sqrt{D_0}.
```

对 $Z$ 的二范数用三角不等式，再对 $\tau$ 作柯西。由 (2)，

```math
 P^2\|Z_{q,R}\|_{2,*}^2
 \ll B^{o(1)} W_q P^{3/2}+\mathbb E_\tau D_0 .
```

这里使用的是两个均值之积，不需要 $w$ 与列碰撞独立。移出的 $q$ 上置 $Z=0$。最后平均 $q$，便有

```math
 \mathbb E_q\mathbb E_* Z_{q,R}^2
 \ll B^{o(1)}P^{-1/2}(B^{-22}+B^{-\beta}).
```

第 475 轮的确定项只多付筛掉的大素数比例。固定两处局部余类后，大素数移位的二次均值仍由第 470 轮控制。故可原样使用第 475 轮沿进程减均值与对偶大筛的步骤，得到 (1)。

下一步回到交叉配对。不同平面的交线只在含很多点时昂贵，此时还须计算有多少平面经过这条线。将两侧都投影到原来的两个平面点集，检验能否按共线三元组的总数付费。

[DirectionNormB.lean](../lean/DirectionNormB.lean) 的 `B33.bdnmz_sum`、`B33.bdnmz_group`、`B33.bdnmz_channels`、`B33.bdnmz_triple`、`B33.bdnmz_tail` 核验方向柯西、筛选比例、三类合计、三项平方及例外指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/DirectionNormB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
