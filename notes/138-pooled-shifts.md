# 把非零移位与泊松频率合成一个整数

**第 138 轮，2026-12-16。** [第 136 轮式 (1)](136-right-conductor.md)中四素数项 $S_0$ 的导子截断可以提高到任意固定

```math
0 < c < 0.97705 .
```

以下仍为纸面推导，误差保持任意次对数节省。这里用到的是右标记 $q$ 的长度。两枚组成它的素数暂时可以合在一起。

## 把移位放到平方里面

按[第 137 轮](137-shift-variance.md)的记号取 $N=Q/d,\ M=f\mid N,\ R=N/M,\ \tau=\log_n R$。权改用 $S_0$ 的右侧， $x=qj'$， $j'=j/(j,e)$，限 $(x,Q)=1$。主特征和 $f\le n^{0.89}$ 的部分已由第 136 轮处理。大 $e,d$ 沿用之前的尾界。对 $n^{0.89} < M\le n^c$，取 $\eta$ 充分小，有

```math
0.02295 < 1-c-2\eta\le\tau\le0.11,
```

且下端与 $0.02295$ 有只依赖 $c$ 的正间距。只须证明对某个 $\delta>0$，

```math
\sum_{1\le l < R}\big(C(lM)-D(lM)\big)\ll NR n^{-\delta}.
\qquad (1)
```

负移位取共轭。恒等式、三角权、常数投影和恢复单位条件的论证均与第 137 轮相同。

固定 $l$ 后记 $g=(x,y)$，其中 $y$ 指第二份模数。因 $(g,M)=1$，两项都只在 $g\mid l$ 时出现。每个移位可先删 $g>n^\eta$，代价至多 $N n^{-\eta+o(1)}$。确实此时 $(x,lM)>n^\eta$，固定 $x$ 后对计数和密度的绝对权分别用 $N n^{o(1)}/x$，再按 $lM$ 的大约数求和。对其余项只固定 $g$，不对外变量附加依赖 $l$ 的公因子条件。

写 $l=g b$， $N_0=N/g,\ R_0=R/g=N_0/M$。两份模数各除以 $g$，按[第 71 轮](071-paired-factors.md)分配到内外两组。第一份外、内变量记作 $p,a'$，尺度 $P,A$，第二份记作 $w,b'$，尺度 $W,B$。外组各取标记，内组各取约化除数。设

```math
H=PAWB/N_0,\qquad T=HR_0=PAWB/M .
```

对 $(bM,N_0]$ 用相对 $N_0$ 宽度 $n^{-\eta}$ 的光滑窗。误差可在原尺度上逐移位控制，因为还原后端点宽为 $Nn^{-\eta}$，每对模数只属一个 $g$。泊松零频给光滑密度。第一频率 $k\ne0$ 截到 $|k|\ll H n^{2\eta}$。其相位为

```math
e_{wb'}(M b k\,\overline{pa'}).
```

在对两个外变量用柯西之前先合计 $1\le b < R_0$。以 $t=bk$ 合并，每个非零 $t$ 的表示至多约数级。窗虽依赖 $b$，但其变换自变量是 $kN_0/(pa'wb')$，对归一化外变量求固定阶导数仍只花 $n^{O(\eta)}$。因此合并后可以像[第 65 轮](065-row-spectrum.md)那样分离光滑权。截后 $|t|\ll T n^{2\eta}$。没有把新的 $t$ 直接代入旧窗的变换。

提出 $1/H$ 后，若内和平方对 $p,w$ 的合计比

```math
PW(AB)^2 R_0^2
\qquad (2)
```

省固定幂次，便得到比 $N_0 R_0$ 小一个幂次的界，因为 $PWAB/H=N_0$。固定 $g$ 的内外分配只有约数级，且 $\sum_g N_0R_0\ll NR$。这里积累了 $R_0^2$ 的预算。

## 核对两个会增长的因子

以下 $\ll_\circ$ 吸收 $n^{O(\eta)+\epsilon}$。沿用第 71 轮第二次完成的记号， $c_1,c_2$ 是两对内变量各自的公因子， $r,s$ 为相应最小公倍数， $L_0=c_1c_2,\ D=AB/L_0,\ F=rs$。先给两组内变量的素因子分色，分色补偿同该轮。因内变量与 $M$ 互素， $(F,M)=1$。这里共同移位就是 $M$。完全碰撞和第二次零频对 (2) 的相对代价分别为

```math
\ll_\circ \frac{T}{AB R_0^2},\qquad
\ll_\circ \frac{T^2}{W R_0^2}.
```

对非零差值，取 $M_\ast=Ws/P,\ N_\ast=TD$，仍有 $M_\ast N_\ast M\asymp (Ws)^2r$，故短差值代价仍能吸收。由第 65 轮式 (5) 的频率对平方和，出现 $1+T/D$。又 $N_\ast/F\asymp T/(AB)$，[第 61 轮式 (1)](061-spectral-average.md)的最后一个平方根必须保留。对固定 $c_1,c_2$，相对代价至多

```math
\begin{aligned}
&\frac{\sqrt{r M_\ast}D^2T}{W(AB)^2 R_0^2}
(1+T/D)(1+T/(AB))^{1/2}\\ &\qquad{}\times
\left(1+\left(\frac{WB}{PA}\right)^2\frac{c_1}{c_2}\right)^{1/4}
M^{7/128}\left(1+\frac{L_0\sqrt M}{(AB)^2}\right)^{1/4}.
\end{aligned}
```

用 $1+T/D\le L_0(1+T/(AB))$。按第 71 轮的两个四次根各提 $L_0^{1/4}$，剩余公因子权为 $L_0^{-1}$，可调和求和。于是相对代价至多

```math
\frac{TAB}{\sqrt{PW}R_0^2}
\left(1+(WB/(PA))^2\right)^{1/4}
M^{7/128}\left(1+\frac{\sqrt M}{(AB)^2}\right)^{1/4}
\left(1+\frac T{AB}\right)^{3/2}
\qquad (3)
```

乘以所容许的小损失。

## 代回四素数项

以 $a,y_0$ 记两份模数的原指数， $u$ 记内组总指数， $v$ 记第二份内组指数， $h=a+y_0-1$。约化和倍比分块的偏差为 $O(\eta+1/\log n)$。此处

```math
a,y_0\le0.573975,\quad v\le1/16,\quad
u\le1/8,\quad 0.014 < h-u=\log_n(q_1q_2)-1\le0.02295 .
```

碰撞相对指数为 $h-u-\tau < 0$，第二次零频为 $2h-y_0+v\le-0.215575$。式 (3) 中两个显式的 $M$ 都可以放大至 $n$。算入最后一个括号后，所需指数为

```math
\begin{aligned}
&h+u-(a+y_0-u)/2-\tau+(y_0-a)_+/2+7/128
 +(1/2-2u)_+/4+3(h+\tau-u)_+/2\\ &=\frac{\max(a,y_0)+y_0}2+u-0.8203125+1.5(h-u)+\tau/2
\le-0.0319125 .
\end{aligned}
```

先按余量选小损失，即得 (1)。到 $\tau=0.02295$ 时碰撞预算失去统一余量。这是本分组的边界。可以另取标记的一枚素数作为内组，此时要重新计算 (3) 的最后两个因子。

## 核验范围

[PooledShifts.lean](../lean/PooledShifts.lean) 核验移位整除、合并频率的重数上界、贝塞尔尺度、指数恒等式与覆盖范围。

按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/PooledShifts.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化，完整冻结命题未证。
