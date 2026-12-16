# 把目标权合成为归一化测试函数的谱平均

**第 371 轮，2026-12-16。** [第 369 轮](369-sign-window.md)已把四种有限和分开，[第 370 轮](370-abel-angle.md)给出了需要的二维输入。下面把输入落实为同一个测试函数出现在迹公式两处的线性组合，并在原参数范围内合计。得到的是纸面充分条件，**谱估计仍待证**。

## 要估计的量

沿用[第 359 轮](359-ratio-cutoff.md)的 $Q,H,j,M,P,J,Z,X$ 和[第 360 轮](360-character-window.md)中同一单位类内两组不交素数。 $T_0$ 表示当时的长度 $T$，与射线变换 $T$ 区分。取

```math
B^{-0.02}\le Y\le B^{17},\qquad
F(u_0,v_0)=Y\,f_0(u_0/\sqrt Y,v_0/\sqrt Y).
```

$f_0$ 光滑，支集在固定的正象限紧集内。BBM 的测度为 $du_0 dv_0/(u_0v_0)^3$，故此缩放保持平方范数。记 $\mathcal A_m^{a,b}(u,p;F)$ 为第 369 轮定义的平移和，使用[第 368 轮](368-ratio-probe.md)的整条迹公式极限。对 $\chi=1,s,t,st$ 分别取 $m=0,1,1,2$。定义

```math
\mathfrak P_\chi(F)=\sum_{u,p}\alpha_u\beta_p
 \frac14\sum_{a,b=\pm1}\chi(b,a)\mathcal A_m^{a,b}(u,p;F).
```

两端权模长至多一，均可任取。以下是一个足够的估计，要求存在固定的有限阶 $d$，对上述数据一致有

```math
\boxed{|\mathfrak P_\chi(F)|
\ll \|f_0\|_{C^d}^2 B^{0.14}\frac{QH}{X}.}\qquad (1)
```

紧集可以预先固定得足够大。只涉及四种指定的窗组合。右边允许固定有限阶导数，因而对下文的傅里叶频率只产生多项式代价。

## 在射线坐标上写出目标

记 $\xi=u/Q,\eta=p/Q$，在第 369 轮的 $U_\circ,V_\circ$ 处有

```math
r=\sqrt{U_\circ V_\circ}=\frac n{Mh\sqrt{up}},
\qquad q=\sqrt{U_\circ/V_\circ}=(u/p)^{3/2},
\qquad R_0=\frac n{MQJ}=\frac{nT_0}{wj^3Q^3}.
```

于是 $S=R_0/(r\sqrt{\xi\eta})=h/J$。所需的第 359 轮权正是

```math
G=S\widehat W\left(\frac{\pm S}{\xi\eta}\right)\lambda(JS),
```

其中 $\lambda$ 为该轮的上下端截断。给 $q,\xi,\eta$ 加上固定光滑截断，在实际取值处恒为一，支集远离零。将 $r$ 光滑切成 $r\asymp R$ 的倍比段。写 $x=R_0/R$，在每一片上全部固定阶对数导数都是

```math
O_{d,N}(A_R),\qquad A_R=x(1+x)^{-N}.
```

这是因为 $\lambda$ 的每端都在自己的倍比区间内过渡， $\widehat W$ 快速衰减。按[第 338 轮](338-prime-triangle.md)的参数误差， $B^{-0.001}\le R_0\le B^{0.0009}$。在支集上 $1/2\le JS\le 2Z$，所以只需要 $R\gg B^{-0.011}$。所有实际 $h\ge1$ 处都有 $r\ll B^{16.301}$，故可在其上方固定倍数处截断反演输入，不改变所需值。

## 合成二维输入

四个投影的目标依次用 $G,G/(4\pi^2 i U),-G/(4\pi^2 i V),G/(2\pi)^4$ 作反演，前三个用 $H_c$，最后一个用 $H_g$。此处 $U=rq,V=r/q$。把输入按 $y\asymp Y$ 再光滑分片， $Y\gg R$，可取在 (1) 的范围内。第 370 轮说明，各输入片除以 $Y^2$ 后，任意固定阶对数导数分别至多为常数乘

```math
A_R\frac RY,\qquad
A_R\frac1Y,\qquad
A_R\frac1Y,\qquad
A_R\frac R{Y^3}. \qquad (2)
```

写 $w'=(\log U,\log V)$， $L=(\log Y,\log Y)$， $v=w'-L$。在这一片里 $v$ 在固定紧集内。先在 $\log\xi,\log\eta$ 上分别展开傅里叶级数，相位并入两端权。再对 $v$ 展开。下面解释为什么最后这个级数可以直接用于迹公式。

令 $\iota$ 交换两坐标。把[第 367 轮](367-sign-product.md)中 $H$ 的两处测试函数暂时分别记为 $F_1,F_2$，第一处取共轭。在上述归一化下，换元 $z=(\log u_0,\log v_0)-L/2$，得到

```math
\frac{H(U,V)}{Y^2}
=\int_{\mathbb R^2}\overline{f_1(e^z)}
 f_2(e^{\iota(v-z)})\,dz .
```

指数按坐标取。取实光滑紧支 $\rho$，积分为一，另取光滑紧支 $\rho_1$ 在所需的 $v$ 支集减去 $\rho$ 支集的差集上恒一。对于模式 $e(\nu\cdot v)$，取

```math
f_1(e^z)=\rho(z)e(-\nu\cdot z),\qquad
f_2(e^{\iota z})=\rho_1(z)e(\nu\cdot z).
```

所得模式乘上 $(\rho*\rho_1)(v)$，它在目标支集上为一。展开用的周期盒预先取得包含整个卷积支集，故在目标支集外不会产生周期副本。对任意共轭线性、线性两变量式 $B_0$，置 $Q_0(f)=B_0(f,f)$，则

```math
B_0(f_1,f_2)=\frac14\sum_{c\in\{1,-1,i,-i\}}\overline c\,Q_0(f_1+cf_2).
```

由此每一项都只需同一个测试函数。平滑性使级数系数带任意固定次频率幂仍绝对可和，总量受 (2) 控制。这里先取有限傅里叶和，对每项取第 368 轮的极限，最后才放宽傅里叶截断。第 369 轮的几何侧误差仍可合计。具体地，先除去归一化因子 $Y$，横向导数与泰勒余项只花固定次频率幂，恢复后另付 $Y^2\le B^{34}$，可由任选的负幂吸收。对固定 $n$，有限模数上的积分和导数均由光滑收敛恢复。整个过程不需要逐谱项取极限。

## 总量与结论

按 $Y$ 再按 $R$ 合计 (2)，取 $N>3$，得到

```math
\sum_R O\left(A_R(1+R^{-1}+R^{-2})\right)
\ll 1+R_0^{-1}+R_0^{-2}\ll B^{0.002}.
```

因为 $x=R_0/R$ 走倍比段，三项的分子分别是 $x,x^2,x^3$。若 (1) 成立，则对每个指定符号对，利用第 369 轮的四项反演，每类得到 $O(B^{0.142}QH/X)$。按第 360 轮随机二分恢复互异有序对，再合计至多 $j$ 类，已在第 359 轮式 (1) 的预算内。这里把原实权的合成归结到 (1)，没有证明 (1)。下一步核算谱侧直接用柯西时同端的对角是否抵消得掉。

[PolarSlice.lean](../lean/PolarSlice.lean) 的 `B33.ps_polar`、`B33.ps_log`、`B33.ps_scale`、`B33.ps_radial`、`B33.ps_weight`、`B33.ps_cancel`、`B33.ps_cost`、`B33.ps_budget` 核验极化、相位、范数缩放、两个坐标平方、目标自变量、参数消去、合计及预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/PolarSlice.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
