# 同行两列只取短整数的比值

**第 352 轮，2026-12-16。** [上轮](351-common-inverse.md)的整数矩形允许两端有公因子。先检查逆元的重数，再对原来的素数行作一次共同变换。以下为纸面推导。

## 逆元的重数

沿用上轮式 (1) 的 $L,Z,c=up$ 和 $(L,c)=1$。写 $uh=1+Lb$，令 $x=u+Lr$， $r\bmod c$。有

```math
(x,Lc)=1\quad\Longleftrightarrow\quad (r,u)=(u+Lr,p)=1.
```

满足条件的 $r$ 恰有 $\varphi(c)$ 个，因 $r\mapsto x\bmod c$ 为双射。写 $x^{-1}=h+Lz\bmod Lc$，则

```math
b+hr+(u+Lr)z\equiv0\pmod c .
```

这是把乘积减一后除以 $L$ 的等价式。系数为单位，故 $z\bmod c$ 唯一。相位为 $e_{Lc}(u+Zh)e_c(r+Zz)$。若 $h$ 增加 $Lk$，则 $z$ 减少 $k$，两项的变化相消。当 $(u,p)>1$ 时不能在两端独立选取两个解。

## 一行只做一次变换

从[第 338 轮](338-prime-triangle.md)式 (1) 取原来的素数对。固定 $u,d$，记 $A=-b_0/(j^3d)$， $b_0=\pm n/w$，分式在相应素数下计算。写

```math
f_p=\overline{\gamma_p}\,D a_{up}(d)\mathcal K_p(-Au),
\qquad S_{ud}=\sum_p f_p\mathcal K_u(Ap).
```

列仍是与 $u$ 不同、同属一个模 $j$ 剩余类的允许素数，故在模 $u$ 下互异，且 $|f_p|\ll1$。用 $0 < |d|\le DB^{0.01}$， $A$ 在模 $u$ 下非零。定义

```math
F(x)=\sum_p f_p e_u(x+Ap/x),\qquad x\in\mathbb F_u^\times.
```

于是 $S_{ud}=u^{-1/2}\sum_x F(x)$。取 $R=\lfloor B^{21.4}\rfloor$。对每个 $1\le r\le R$ 用 $x\mapsto rx$，先平均，再用柯西，得到

```math
|S_{ud}|^2\le\frac{u-1}u\frac1{R^2}
 \sum_{r,s\le R} T_{rs},\qquad
T_{rs}=\sum_x F(rx)\overline{F(sx)} . \qquad (1)
```

这里 $r,s$ 均为正整数。每项只依赖 $s/r$。若改用整个单位群平均，柯西是等号。保持短段时，对任意 $r,s$ 都有

```math
|T_{rs}|\le\sum_x |F(x)|^2
=u\sum_p |f_p|^2-\left|\sum_p f_p\right|^2\ll uH .
```

等式是对非零频率 $A/x$ 的正交。变换到 $F$ 的范数至多为 $\sqrt u$，故夹在两次变换之间的伸缩置换给出的列算子范数至多为 $u$。

## 哪些项可以舍去

令 $h=\max(r,s)/(r,s)$。对给定 $h$，至多 $2h$ 对约分后的整数，每对至多有 $R/h$ 个倍数。故 $h\le B^{0.1}$ 的全部项，包括 $r=s$，在 (1) 除以 $H^2$ 后至多花费

```math
O\left(\frac{u B^{0.1}}{HR}\right)\ll B^{-10.29}.
```

余下 $r\ne s$。展开两列 $p,p'$ 后，相位分子为 $(r-s)x+A(p/r-p'/s)/x$。换元为 $(r-s)x$，得到

```math
T_{rs}=\sqrt u\sum_{p,p'} f_p\overline{f_{p'}}
\mathcal K_u\left(A(r-s)(p/r-p'/s)\right).
```

其中 $p=p'$ 的贡献除以 $H^2$ 后为 $O(\sqrt u/H)\ll B^{-31.49}$，用的是素模 Weil 界。若 $sp=rp'\bmod u$，未归一化的内和为 $-1$，每个 $p$ 至多配一个 $p'$，代价为 $O(1/H)$。

去掉这两种列对后记为 $T^\circ_{rs}$。现在只须证明

```math
\boxed{\displaystyle
\frac1{QDB^{0.01}H^2R^2}
\Re\sum_{u,d}\ \sum_{\substack{1\le r,s\le R\\h>B^{0.1}}}
T^\circ_{rs}\ll B^{-10.2}.} \qquad (2)
```

确实，加回删项后完整平均非负，由 (1) 控制 $\sum_{u,d}|S_{ud}|^2$。再对 $u,d$ 用柯西，原和 $D^{-1}\sum_{u,d}\gamma_u S_{ud}$ 除以 $QH$ 后为 $O(B^{0.01-10.2/2})$，足够用于[第 337 轮](337-prime-gap-trace.md)。这里从原双素数和重新估计，无须对上轮的四边环作删项单调性的假设。

(2) 仍待证。同行的两个局部和已合成一个，但它带有 $\sqrt u$ 的系数。下一步检查同时使用两个模数的长 Weyl 和能否保留任意端点权。

[RowRatio.lean](../lean/RowRatio.lean) 的 `B33.rrw_lift`、`B33.rrw_iff`、`B33.rrw_unique`、`B33.rrw_phase`、`B33.rrw_pair`、`B33.rrw_scale`、`B33.rrw_average`、`B33.rrw_exponents` 核验逆元同余、唯一性、相位拆分、伸缩、有限和柯西与指数余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RowRatio.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化，完整命题未证。
