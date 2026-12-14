# 改在标记一侧消去裁剪后的密度

**第 81 轮，2026-12-15。** [第 80 轮](080-free-lengths.md)的自由整数权在除数下端靠近 $X$ 时会失去抵消。将最小标记因子固定，另一个因子仍能在足够长的区间上求和。利用这段长度，可以直接加上[第 77 轮](077-four-primes.md)的乘积限制。以下是纸面推导。

## 可加的条件

沿用第 80 轮式 (1) 的记号、范围与区域限制。记

```math
\begin{aligned}
w&=\min(u,v,u',v'),\qquad b=\log_n w,\\ (\alpha,\rho,\xi,i)&=(\log_n p,\log_n q,\log_n d,\log_n j),\\ S&=(\alpha+\rho+\xi+i)/2+b+\max(0,b-1/4)/2 .
\end{aligned}
```

在该式右边的计数里可以再要求 $S>0.820305$，即

```math
dj>n^{1.64061-\alpha-\rho-2b-\max(0,b-1/4)}.
\qquad (1)
```

误差仍为 $O_A(nL^{-A})$。更一般地，可以删去 $S\le0.820305$ 中由 $p,q,d,j,w$ 的固定有限个有理幂乘积比较确定的任一部分。例如把 (1) 的 $1.64061$ 改为 $1.64060$ 也成立。证明需要合计标记，未给出固定标记的逐行界。

## 偏差

用[第 69 轮](069-twin-marker.md)式 (2) 的平滑计数减密度。记 $a=\max(\alpha+\xi,\rho+i)$， $y=\min(\alpha+\xi,\rho+i)$。在删项中依第 77 轮选方向，四个长因子并列时取原序首个最小者。只将该因子放入内和，右内组的指数 $v_0$ 是 $b$ 或 $0$。由 $a\le0.5725$ 及 $b>0.2478$，令 $h=a+y-1$，有

```math
h-b < -0.10280,\qquad 2h-y+v_0\le-0.034695,\qquad
S-0.8203125\le-0.0000075 .
```

这正是碰撞、零频和非零频的三个相对指数。乘积比较按[第 60 轮](060-swap-means.md)分离，固定一组的乘积时权的总绝对值是约数级。[第 71 轮](071-paired-factors.md)的两内组证明在此保留 $b>1/4$ 时的附加项，见第 77 轮。因此平滑偏差省固定幂次。平滑撤除时用 $n^{1-\eta+o(1)}$ 的两端计数界。

## 哪一个变量还能消去密度

对删项有 $\xi+i>0.12050$， $\alpha+\rho>1.014$。因此

```math
2b+\max(0,b-1/4) < 0.50611,\qquad
2b < 0.50408,\qquad
\min(p,q)/w^2>n^{0.00292}.
\qquad (2)
```

按第 69 轮展开密度中的 Ramanujan 和，模数 $r>n^{0.001}$ 时放宽所有限制，直接用该轮的绝对尾界。以下固定 $r\le n^{0.001}$。设原序首个最小者在 $p$ 侧，记这侧的另一个长因子为 $v$，于是 $p=cwv$。固定 $w,d,j$ 和整个对侧，暂不合计 $c,v$。令

```math
a_0=\frac r{(r,wd)},\qquad m_c=\frac{a_0}{(a_0,c)} .
```

条件 $r\mid pd$ 恰为 $m_c\mid v$。除 $v\ge w$ 或 $v>w$ 外，余下全部条件给出 $p$ 的有界个区间的并 $I$，与 $c$ 无关。可显式加入 $p>n^{0.00292}w^2$。第 80 轮的短系数上限由乘积自动推出。对每个 $c$ 在步长 $m_c$ 上以积分替代调和和，再作换元 $z=cwv$，得到

```math
\begin{aligned}
&\sum_c\frac{\mu_2(c)}c
\sum_{\substack{v\ge w,\ cwv\in I\\m_c\mid v}}\frac{\log(cwv)}v\\ &=\frac1{a_0}\int_I \frac{\log z}{z}
\sum_{c\le z/w^2}\frac{\mu_2(c)(c,a_0)}c\,dz
+O(L^3/w).
\end{aligned}
\qquad (3)
```

若要严格不等号，左端换成 $v>w$，误差相同。端点及权的总变差给出每个 $c$ 的误差 $O(L/w)$，再用 $\sum_{c\le n}|\mu_2(c)|/c\ll L^2$。外层还有 $1/w$，未写入 (3)。

对 $D=z/w^2$ 用[第 42 轮](042-free-cofactor.md)式 (4) 证明中的双曲线分拆。将 $c=lm$ 展开，取两倍的 $l\le\sqrt D,\ m\le D/l$ 再减去正方形。固定 $l$，写 $(lm,a_0)=(l,a_0)(m,a_0/(l,a_0))$。对 $m$ 展开公因子后，每个莫比乌斯和的上限除以相应约数仍至少为 $\sqrt D/a_0>n^{0.00046}$。所以内层 $c$ 和为 $O_J(\tau(a_0)^2L^{-J})$，任意 $J$ 均可。积分只费固定次对数，误差也可吸收。最小者在 $q$ 侧时对调两侧即可。

最后恢复 $1/w$，按 $1/a_0=(r,wd)/r$ 对 $w,d$ 求和。具体地，写 $f$ 为第 80 轮的除数权，则

```math
\sum_{w,d\le n}\frac{|f(d)|(r,wd)}{wd}
\ll \tau(r)^C L^C .
```

合并 $wd$ 后用约数矩和 $(r,k)\le\sum_{e\mid r,\ e\mid k}e$ 即可。对侧保留 $r\mid qj$，同样合并 $qj$ 得 $\ll\tau(r)^C L^C/r$。故两侧给出 $1/r^2$，再按第 69 轮合计 $|c_r(n)|\tau(r)^{O(1)}/r^2$，删项密度也有任意次对数节省。加回偏差即证 (1)。

## 与除数下端的比较

令 $P$ 为 (1) 右边把 $1.64061$ 换成 $1.64060$ 后的下界。若 $P\le X^2$ 不动，若 $P>X^2$ 只留 $dj>Z=\max(P,X^2 n^{0.00001})$，也能直接估计新密度。因 $Z\le P n^{0.00001}$，多删的部分仍在上述三项预算内。把保留域分成 $d,j>\sqrt Z$ 的方形和两个侧区。固定 $d\le\sqrt Z$ 时只需 $j>Z/d$，另一侧对称。较大变量的下端 $W$ 至少为 $X n^{0.000005}$。区间为空则略去，否则对上端 $U$、下端 $W$ 分别用第 80 轮式 (3)，改取 $r\le n^{0.0000005}$，两次双曲线分界除以 $r$ 后都至少为 $n^{0.000002}$。方形包含所有满足条件的对角点，侧区互不相交。此法不适用于任意 $P$ 的原截取，(3) 则不需在临界区调整除数下端。

## 核验范围

[MarkerSlice.lean](../lean/MarkerSlice.lean) 的 `B33.slice_direction`、`B33.slice_room`、`B33.slice_cut`、`B33.slice_buffer` 核验三个指数、(2)、截点换算和侧区的长度余量，`B33.slice_progression`、`B33.slice_region` 核验 (3) 的整除条件与积分区域。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/MarkerSlice.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。谱估计与密度求和仍是纸面结果。保留计数仍有正负两种权，逐偶数下界未证。
