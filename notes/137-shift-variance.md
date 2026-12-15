# 用非零移位的密度控制修正项的周期方差

**第 137 轮，2026-12-16。** 在[上一轮式 (1)](136-right-conductor.md)中， $S_1$ 可取任意固定 $0 < c < 1$。仍逐个整数，仍有任意次对数节省。关键是先估右侧序列在每个周期上的方差。这个估计只用右侧内部的分解，不要求左侧也有合适的分组。

## 周期投影

沿用第 136 轮的 $Q=n/e$， $e\le n^\eta$。将 $\Omega$ 按[第 60 轮](060-swap-means.md)分离为虚幂，保留单边限制。写 $j'=j/(j,e)$， $x=tsj'$，先限 $(x,Q)=1$。记归并到 $x$ 的右权为 $a_x$。它可以是复数。 $q=ts$ 上分离出的虚幂分别落在 $t,s$ 上， $\log q$ 可相加拆开，实数相对截点只在 $s$ 内。给定 $j'$ 可选的 $j$ 至多 $\tau(e)$ 个。特别地， $|a_x|\le n^{o(1)}$。

对 $d\mid Q,\ d\le n^\eta$ 置 $N=Q/d$，任取 $M\mid N$。定义

```math
B(m)=\sum_{x\mid m}a_x,\qquad
Z_b=\sum_{\substack{1\le m\le N\\m\equiv b\bmod M}}B(m),\qquad
Z=\sum_{b\bmod M} Z_b.
```

此时还没有对 $m$ 加互素条件。因 $x>1$ 且与 $Q$ 互素， $B(N)=0$。对足够小的固定 $\eta>0$，存在 $\delta>0$ 使

```math
\boxed{\mathcal V_M=\frac M N\sum_{b\bmod M}|Z_b-Z/M|^2
\ll N n^{-\delta}+M n^{o(1)}.}
\qquad (1)
```

## 先处理每个非零差

展开平方。对 $0 < |z| < N$ 写

```math
C(z)=\sum_{\substack{1\le m,m'\le N\\m-m'=z}}B(m)\overline{B(m')},\qquad
D(z)=(N-|z|)\sum_{x,y}a_x\overline{a_y}
\frac{g\mathbf1_{g\mid z}}{xy},\quad g=(x,y).
```

若 $|z|\ge N n^{-\eta}$，有 $C(z)-D(z)\ll N n^{-\delta_0}$，其中 $\delta_0>0$。说明如何使用[第 71 轮](071-paired-factors.md)的分组估计。对正差， $m=xk$ 在 $(z,N]$， $m'=yl$ 在 $(0,N-z]$，同余条件是 $xk\equiv z\bmod y$。负差交换两份取共轭。将 $(z,N]$ 两端在宽度 $Nn^{-\eta}$ 内光滑化，窄于两倍宽度时可直接略去。计数损失用每个整数的约数界，密度用

```math
\sum_{x,y}\frac{|a_xa_y|(x,y)}{xy}\ll n^{o(1)} .
\qquad (2)
```

这由 $(x,y)\le\sum_{h\mid x,h\mid y}h$ 后两次调和求和得到。对与 $z$ 有大公因子的 $x$ 或 $y$ 仍按[第 69 轮](069-twin-marker.md)先删去，固定 $x$ 后用 $N/x$ 个商及另一侧正整数的约数界，密度同理。对内因子的公因子限制可单独保留，外因子的限制在柯西后放宽。

固定 $g\mid z$ 并分配到各因子。约化后写 $x=gx_1,\ y=gy_1$，则 $k\equiv (z/g)\overline{x_1}\bmod y_1$。对 $k$ 泊松的零频给光滑后的 $D(z)$，其余相位正是第 71 轮的相位。若把平滑窗写成 $w(m/N)$，变换自变量为 $k_0 N g/(xy)$， $k_0$ 是频率。尺度 $N$ 与 $z$ 之比至多 $n^\eta$。窗的归一化导数为 $O_i(n^{i\eta})$，故截频、两次完成中的分离及[第 61 轮](061-spectral-average.md)的贝塞尔参数只改变 $n^{O(\eta)}$ 因子。具体地，第一频率长度取 $xy/(Ng)$ 乘小幂次，谱相位中的整数仍为 $z/g$，贝塞尔参数平方相对同尺度情形多出 $z/N$。不需要关于两商交换的对称性。

两份的模数指数 $a,y_0$ 都在 $(0.55955,0.573975]$，因 $j'$ 仍含大素数。第一份在 $X$ 带取 $sj'$ 作内组，在 $Y$ 带取 $s$ 作内组，第二份不取因子。所有跨组的乘积区间仍用虚幂分离。原始内组指数 $u$ 满足

```math
0.19065 < u < 0.21055 .
```

所以第 71 轮的碰撞、零频、非零频相对指数依次至多

```math
a+y_0-1-u\le-0.0427,\quad
2(a+y_0-1)-y_0\le-0.278075,\quad
\frac{\max(a,y_0)+y_0}2+u-0.8203125\le-0.0357875.
```

选择小损失远小于这些余量。两份允许不同带，且无须把两组系数当作相同的实权。

## 三角权和常数投影

式 (1) 左边等于 $(M/N)\sum_{r} C(rM)-|Z|^2/N$，其中 $|rM| < N$， $C(0)=\sum_m|B(m)|^2\le N n^{o(1)}$。非零小差 $|rM| < Nn^{-\eta}$ 有至多 $2Nn^{-\eta}/M$ 个，各用 $N n^{o(1)}$ 控制计数和密度。余下非零差均可换成 $D(rM)$。

因 $(g,M)=1$，密度只要求 $g\mid r$。置 $h=gM,\ l=\lfloor N/h\rfloor$，有

```math
0\le N^2-2h\sum_{i=1}^l(N-ih)\le Nh.
```

中项恰是 $(N-lh)^2+lh^2$，包含 $h>N$ 的情形。由 (2) 得

```math
\frac M N\sum_{0 < |rM| < N}D(rM)
=N\left|\sum_x\frac{a_x}x\right|^2+O(M n^{o(1)}).
```

由取整 $Z=N\sum_x a_x/x+O(n^{0.573975+o(1)})$，故主项与 $|Z|^2/N$ 之差省固定幂次。这就证明了 (1)。

## 恢复单位条件

固定 $1 < f\mid Q$，把右侧模 $Q$ 的诱导特征和写为

```math
\sum_{d\mid Q}\mu(d)\chi(d)
\sum_{1\le m\le Q/d}B(m)\chi(m),
```

其中 $\chi$ 本原模 $f$。这里用到 $B(dm)=B(m)$，因为每个 $x$ 与 $Q$ 互素。只须考虑 $(d,f)=1$，故 $f\mid N$。对模 $f$ 全部非主特征正交求和，内和的平方和恰为

```math
\varphi(f)\sum_{b\in(\mathbb Z/f)^\times}|Z_b-\overline Z_{\rm unit}|^2
\le \varphi(f)\sum_{b\bmod f}|Z_b-Z/f|^2,
```

横杠表示单位类平均。用的是平均值最小化平方距离。除以 $\varphi(Q)$ 后，右边至多 $n^{o(1)}\mathcal V_f/d$。当 $d>n^\eta$ 时直接用 $\mathcal V_f\le\sum_{m\le N}|B(m)|^2\le N n^{o(1)}$。其余用 (1)。在二范数上合计 $d$，再合计 $e,f$，只花约数级代价。因此对 $f\le n^c$ 的非主部分有固定幂次节省。其余步骤沿用第 136 轮。

这里 $M$ 与 $N$ 同阶时，零差的代价仍可能是线性量。 $S_0$ 的右标记有两个指数大于 $0.24995$ 的素因子，以上内组选择不能照搬。

## 核验范围

[ShiftVariance.lean](../lean/ShiftVariance.lean) 核验三角和及其误差、复数平方与中心化恒等式、内组范围、三项谱预算和归一化等式。

按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ShiftVariance.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化，完整冻结命题未证。
