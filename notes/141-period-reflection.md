# 和与差的周期投影只留下实际零差

**第 141 轮，2026-12-16。** 取[第 135 轮](135-matched-cuts.md)修正项的右权两份。写 $L=\log(2n)$。以下是逐个整数的纸面估计，所有常数允许依赖固定的 $J>0$。两份的标记区间 $I_i\subset(n^{0.507},n^{0.511475}]$ 可独立选择。写

```math
B_i(m)=\sum_{x\mid m}a_i(x),\qquad
a_i(x)=\sum_{\substack{x=tsbW,\ ts\in I_i\\ t,W\ {\rm prime},\ t>n^{0.2631},\ W>n^{0.05255}\\ bW\le n^{1/16}}}
(\log(ts)) f(s)\mu(b).
```

这里 $f$ 为第 135 轮相对截点表中的权。只在 $1\le m < n$ 上取值，其余为零。不加单位条件。设 $D=\sum_m B_1(m)B_2(m)$。对任意 $1\le M\le n$，记 $Z_i(b)=\sum_{m\equiv b\bmod M}B_i(m)$，则

```math
\begin{aligned}
\frac Mn\sum_{b\bmod M} Z_1(b)Z_2(-b)&\ll_J nL^{-J},\\ \frac Mn\sum_{b\bmod M} Z_1(b)Z_2(b)&=\frac Mn D+O_J(nL^{-J}).
\end{aligned}
\qquad (1)
```

特别地， $M=n$ 时第一行包括了移位 $n$，但两边都是修正项的右权。真正的修正项在左边还有另一种标记。

## 每个非零移位

置 $C_\pm(z)=\sum_{m\pm m'=z}B_1(m)B_2(m')$， $w_\pm(z)$ 为同一窗口内不带权的整数对数。对 $1\le |z|\le 2n$，存在固定 $\delta>0$ 使

```math
C_\pm(z)=w_\pm(z)\sum_{x,y}\frac{a_1(x)a_2(y)}{xy}
 (x,y)\mathbf1_{(x,y)\mid z}+O(n^{1-\delta}).
\qquad (2)
```

在差的情形， $m$ 的开区间是 $(\max(0,z),\min(n,n+z))$。在和的情形，改成 $(\max(0,z-n),\min(n,z))$。两者都是 $m=xk\equiv z\bmod y$。用宽度 $n^{1-\eta}$ 在端点内平滑，极短区间直接略去。窗长换成整数点数只差常数量，平滑与换长合计误差为 $O(n^{1-\eta+o(1)})$，由表示数的约数界及[第 137 轮式 (2)](137-shift-variance.md)即得。

按该轮及[第 71 轮](071-paired-factors.md)处理。删去 $(x,z)$ 或 $(y,z)$ 超过 $n^\eta$ 的部分时，固定 $x$ 的计数与密度各为 $O(n^{1+o(1)}/x)$，合计时用 $z\ne0$ 的约数界。对 $y$ 同理。再固定 $g=(x,y)\mid z$。内组只在第一份选， $X$ 带取 $sbW$， $Y$ 带取 $s$。第二份整个留在外组。限制 $ts\in I_i$ 可在计数减密度中分离， $f$ 始终完整留在一组内。模数指数 $a,y_0\le0.573975$，内组总指数 $0.19065 < u < 0.21055$。碰撞、第二次零频的相对指数分别至多 $-0.0427,-0.278075$。

这里要核对 $|z|$ 很小时第二次非零频的代价。第一泊松的频率尺度仍是 $xy/(ng)$，与 $z$ 无关。窗在除以 $n$ 后导数界一致，取相应的小幂次截频。沿用第 71 轮的 $M_\ast,N_\ast$，将谱求和变量的段长写为 $M',N'$。模逆相位中的整系数改为 $z/g$，符号可任选。贝塞尔参数满足

```math
X_{\rm Bes}^2\asymp\frac{M'N'}{M_\ast N_\ast}\frac{|z|}{n}.
```

因而[第 61 轮式 (1)](061-spectral-average.md)多付 $(n/|z|)^{7/64}$，两个段长比的负幂仍由平方根吸收。同时保留 $|z|^{7/128}$ 和 $(1+\sqrt{|z|}/n^{2u})^{1/4}$。这里已经像第 71 轮那样提出两个内公因子乘积的四次根，合计仍是调和和。与水平的公因子由前述删项控制。谱界中的任意小次幂可统一取，因为 $|z|\ge1$。

置 $\beta=\min(1,\log_n |z|)$，略去 $O(\eta)+o(1)$，相对指数至多

```math
\frac{\max(a,y_0)+y_0}2+\frac32u-1
+\frac{7\beta}{128}+\frac{(\beta/2-2u)_+}{4}
+\frac{7(1-\beta)}{64}\le -0.000825 .
```

确实上式随 $u$ 递增，对 $\beta$ 凸。两端的上界是 $-0.000825$ 和 $-0.0357875$。取小损失远小于余量便得到 (2)。

## 密度的消去与周期求和

设 $A_i(r)=\sum_{r\mid x}a_i(x)/x$。对 $r\le n^{10^{-8}}$， $r$ 与 $t,s,W$ 都互素，因而只要求 $r\mid b$。固定 $t,b,W$ 后，在 $s$ 上用第 135 轮式 (1)，再分部求和吸收 $\log(ts)$。余下三项调和和的代价至多 $O(L^3/r)$。所以

```math
|A_i(r)|\ll_J L^{-J}/r\quad (r\le n^{10^{-8}}),\qquad
|A_i(r)|\ll L^C\tau(r)^C/r\quad(r\ge1).
\qquad (3)
```

第二式只用表示数的约数矩。这里已回到原区间，不能把为分组而引入的任意虚幂留在第一式里。

由[第 69 轮](069-twin-marker.md)的 Ramanujan 展开，(2) 的密度系数是 $\sum_r c_r(z)A_1(r)A_2(r)$。对 $z\ne0$，大模尾省幂次，小模由 (3) 省任意次对数。故 $C_\pm(z)\ll_J nL^{-J}$。展开 (1) 只须合计 $O(n/M)$ 个非零倍数，前因子正好吸收。和为零无解，差为零给 $D$。这个处理没有将 $z=0$ 放进大模尾界。

## 核验范围

[PeriodReflection.lean](../lean/PeriodReflection.lean) 核验有限折叠求和、分离对角、两个开区间及全移位谱指数预算。

按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/PeriodReflection.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化，完整冻结命题未证。
