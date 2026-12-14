# 两个自由整数与两次零频

**第 85 轮，2026-12-15。** 展开小标记时，若它有一个很长的自由整数，单独对它完成求和会受另一侧模数过大的限制。先保留大标记的一个自由因子，第二次完成后让它在克洛斯特曼和的模数中变化。这样两端的频率都可用谱平均。以下为纸面推导。

## 适用的第一类和

沿用[第 69 轮](069-twin-marker.md)式 (2) 的 $E$ 和对称光滑函数 $\psi$，平滑宽度 $n^{-\eta}$。取正整数

```math
p=p_0 w,\quad q=fR,\quad x=pd=s_0 w,\quad s_0=p_0d,\quad y=fj .
```

记 $\alpha,\rho,\xi,i,\omega,\ell$ 依次为 $p,q,d,j,w,f$ 以 $n$ 为底的对数。要求

```math
\begin{aligned}
1/2 < \rho\le\alpha,\qquad \alpha+\rho&\le1.0468,\qquad 0\le\xi,i\le1/16,\\ 0.23436\le\omega&\le\alpha-0.23436,\qquad 0\le\ell\le0.04685 .
\end{aligned}
\qquad (1)
```

在这些条件上可加固定有限个有理幂乘积比较的布尔组合。固定 $p_0,d,f,j$ 及其内部表示，系数只依赖这些固定变量，模长和每个 $(s_0,y)$ 的表示数均至多为 $n^{o(1)}$。允许每项再乘 $w,R$ 的对数的固定次多项式。只要 $w,R$ 是自由正整数，对充分小的固定 $\eta>0$，有某个 $\delta>0$ 使

```math
\sum_{p_0,d,f,j,w,R}\mathrm{weight}\ E(s_0w,yR)\ll n^{1-\delta}.
\qquad (2)
```

仅允许上述权和截点，不能在 $w,R$ 上另乘任意序列。

## 约去公因子

按第 69 轮，固定 $x$ 的计数及密度绝对贡献均为 $O(n^{1+o(1)}/x)$，固定 $yR$ 同理。可丢掉 $(s_0,n)$ 或 $(y,n)$ 超过 $n^\eta$ 的部分。再丢掉 $g=(x,yR)>n^\eta$ 的部分，因为非零项有 $g\mid n$，其代价同样至多 $n^{1-\eta+o(1)}$。对余下各 $g\mid n$ 分配

```math
\begin{aligned}
g_1&=(x,y),\quad g_2=g/g_1,\quad g_s=(s_0,g),\quad g_w=g/g_s,\\ s&=s_0/g_s,\quad t=y/g_1,\quad w=g_w W,\quad R=g_2 r,\quad z=n/g.
\end{aligned}
```

枚举 $g_1\mid(g,y)$ 和固定的 $g_s$。由 $(s,g_w)=1$ 有 $g_w\mid w$，由 $(x/g_1,y/g_1)=1$ 有 $g_2\mid R$。现在 $x/g=sW$， $yR/g=tr$。精确条件为

```math
(g_2s,t)=1,\qquad (W,t)=1,\qquad (sW,r)=1 .
```

前两条等价于 $(g_2sW,t)=1$，再用第三条便还原两个最大公因子。这里不限制 $(W,n)$。

## 先做光滑求和

各变量取与 (1) 相交的倍比块。记 $W\asymp B,\ r\asymp C,\ u=W/B,\ v=r/C$，暂取紧支光滑权 $\Phi(u,v)$，支集在固定正矩形中， $j$ 阶偏导数 $\ll_j n^{j\beta+o(1)}$，取 $\beta=5\eta$。对数因子可以并入。写

```math
c=sW,\qquad H=sBtC/z,\qquad M_\ast=sB/C.
```

方程 $c k+tr l=z$ 中， $l\equiv z\overline{tr}\bmod c$。用对称性把权写成 $\psi(trl/z)$，按 $l$ 泊松。频率零为 $z\int\psi/(ctr)$，恰是 (2) 内扣除的密度。以 $\widehat\psi(\tau)=\int\psi(x)e(-\tau x)dx$ 记傅里叶变换。非零频 $k'$ 有相位 $e_c(zk'\overline{tr})$，振幅为 $V/H$，其中

```math
V(k',u,v)=\frac{\Phi(u,v)}{uv}\widehat\psi\left(\frac{k'}{Huv}\right).
```

固定 $W$ 后对 $r$ 的单位剩余类再作泊松。所求成为

```math
\frac C H\sum_{(W,t)=1}\sum_{k'\ne0}\sum_{m'\in\mathbb Z}
\frac{S(m',zk'\bar t;sW)}{sW}
\int V(k',u,v)e\left(-\frac{m'v}{M_\ast u}\right)\,dv .
\qquad (3)
```

第一次在完成前截 $|k'|\le Hn^{2\eta}$，第二次截 $|m'|\le M_\ast n^{2\beta+3\eta}$。前者由 $\psi$ 的各阶导数界得任意幂次节省。截后 $V$ 的 $v$ 导数每阶至多损失 $O(n^\beta)$，故后者由分部积分同样得到。若相应非零频范围为空就省去该段。

第二次的零频 $m'=0$ 不能并入第一次的密度。用 Ramanujan 和上界 $(zk',c)$。固定 $y,k',g$，先合并 $x=s_0w$ 的约数级表示，则

```math
\sum_{g\mid x,\ x\le 2n}\frac{(zk',x/g)}{x/g}
\ll \tau(|zk'|)\log(2n).
```

这是把最大公因子放大为所有公因子的和。合计 $k'$ 抵消 $1/H$，再计 $y$ 与 $C$，所得至多 $n^{\rho+i+O(\eta)+o(1)}$，其中 $\rho+i\le0.5859$。倍比块内的尺度差只影响常数。

## 非零频的长度

设 $A=\alpha+\xi,\ Y=\ell+i,\ R_0=\rho-\ell$，并写

```math
m=A-R_0,\qquad h=A+\rho+i-1,\qquad \kappa=A-\omega+Y .
```

在 $n^{O(\eta)+o(1)}$ 因子内， $M_\ast,H,F=st$ 的尺度为 $n^m,n^h,n^\kappa$。又 $(F,z)\le n^{2\eta}$。式 (1) 给出

```math
\begin{aligned}
\kappa&\le0.48429,\qquad
m+h-\kappa=A+\omega-1\le-0.07826,\\ 2m-\kappa&\le-0.03141,\qquad 2h-\kappa\le-0.01576 .
\end{aligned}
```

例如 $2m-\kappa=A+\omega+\ell-2\rho-i$，此处用到 $i\ge0$。最后两个不等式表明分别用四次矩也够。实际直接用[第 84 轮](084-split-spectrum.md)式 (1) 的乘积界。由 $M_\ast H z=(sB)^2t$，在 $|m'|\sim M,\ |k'|\sim N$ 的块上取

```math
X=4\pi\sqrt{MN/(M_\ast H)},\qquad
x'=\frac{4\pi\sqrt{|m'k'|z}}{sW\sqrt t}.
```

对符号分别处理，同时反号用克洛斯特曼和的对称性。为分离 (3) 的振幅，令 $a=|m'|/M,\ b=|k'|/N,\ \lambda=x'/X$。代入 $u=\sqrt{ab}/\lambda$，把积分看作 $a,b,\lambda$ 的函数，乘固定光滑截断使其支于正紧盒。任意固定阶导数为 $O(n^{O_j(\beta+\eta)+o(1)})$，因为截频限制了两个相位的尺度。只对 $a,b$ 展开傅里叶级数，频率 $j_1,j_2$ 的系数在 $\lambda$ 上的任意固定阶导数再带 $(1+|j_1|+|j_2|)^{-4}$。这样两端各得独立的模一权，谱测试函数的有限阶导数代价可吸收。

提出 $C\sqrt t/H$ 后，(3) 每个非零块的上界为

```math
\ll \frac{C\sqrt t}H \sqrt{M_\ast H}
n^{(0.5-\kappa)/2+O(\beta+\eta)+\epsilon}.
```

这里 $MN/F$ 省固定幂次， $\sqrt{(F,z)z}/F$ 至多为 $n^{0.5-\kappa+O(\eta)}$。当 $X$ 很小时， $\sqrt{MN/(M_\ast H)}$ 吸收 $X^{-7/32}$，当 $X$ 大时它至多为 $n^{O(\beta+\eta)}$ 乘常数。最后计 $s_0,y$ 的表示，总数至多 $n^{\kappa+o(1)}$。与 $n$ 相比的指数在上述小损失外为

```math
\kappa+R_0-h+Y/2+(m+h)/2-1+(0.5-\kappa)/2
=(\kappa-0.5)/2\le-0.007855.
```

这个余量在截断和平滑损失之前计算。先固定足够小的 $\epsilon$，再取足够小的 $\eta$。

## 恢复硬截点

固定外部表示，涉及自由数的每个比较都形如 $a\log u+b\log v$ 与常数比较， $(a,b)\ne(0,0)$。其余比较直接判定。把每条边界以宽 $n^{-\beta}$ 光滑化，差由宽度为其固定倍数的非负光滑边带主控，包括相等和倍比块端点。对误差放掉外权，正计数加密度在边带上至多为该带中心化和的绝对值加两倍密度，前一项已估。后一项沿任一非零方向计点，长度 $D=B$ 或 $C$ 时至多 $O(1+Dn^{-\beta})$ 个。两者指数均至少为 $0.23436-O(\eta)$，故节省比例 $n^{-\beta}$。用 $g\le n^\eta$ 和约数界，边带密度合计至多 $n^{1-\beta+\eta+o(1)}$。由此得到 (2)。

## 核验范围

[DoubleCompletion.lean](../lean/DoubleCompletion.lean) 核验约去公因子后的条件及其还原、尺度恒等式、长度和相对指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/DoubleCompletion.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。两次泊松与谱平均未形式化。下一步检查换权所需的中间长度及其零频，完整下界仍未证。
