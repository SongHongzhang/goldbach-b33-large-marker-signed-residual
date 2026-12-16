# 球谱密度补齐负支的射线常数

**第 401 轮，2026-12-17。** [上轮](400-dual-return.md)只比较了四个比例。本轮计算单位元内积所定义的局部谱测度，并在这份测度上检验对偶权。取 $x=\mathrm i y$，先限 $0 < c\le |y|\le C$。结果是四种投影共同的常数也吻合。这里没有把截断谱权代入未证明的全局迹公式。

## 单位元给哪一份测度

在[第 396 轮](396-dual-cusp.md)的尖点上，取两个紧支光滑高度函数，指标为 $(1,l),(1,l')$，分别乘 $\sqrt M/l,\sqrt M/l'$。单位元部分中，简单根正交要求 $l=l'$。对角符号矩阵中只有保持两正指标的恒等作用能通过正交。中心周期、两个因子和高度换元的乘积为 $M^{-1}(M/l^2)l^2=1$。因此余下的是测度 $dy_1 dy_2/(y_1y_2)^3$ 下原内积。谱端相应的系数是 $D_\varpi(l)$，不再另乘 $M$。

取 $\mu_j=\mathrm i t_j$，三者之和为零， $\Delta_{ab}=t_a-t_b$。比较 [BBM (2.6)](https://arxiv.org/pdf/1410.5106#page=5) 和 [Buttcane (11)、(12)](https://arxiv.org/pdf/1708.09685#page=6)，前者为后者 $W^{0*}(\cdot,-\mu)$ 乘 $\pi^{3/2}/D_\mu$， $D_\mu$ 见[第 385 轮](385-near-residues.md)。对几何输入用 [Buttcane 定理 9 的第二个反演式与 (18)](https://arxiv.org/pdf/1708.09685#page=11)。改用 BBM 的函数把密度乘 $D_\mu^2/\pi^3$。由 Gamma 反射公式，全平面测度为

```math
\frac{dt_1\,dt_2}{192\pi^5}
 \prod_{a < b}\Delta_{ab}\tanh(\pi\Delta_{ab}/2).
```

新尖点参数反号不改变密度。用[第 389 轮](389-angle-slice.md)的坐标 $t_1=-T/3+y,t_2=-T/3-y$，先取 $0 < y < T$。六个置换、雅可比 $2/3$ 和近差 $2y$ 给出

```math
d\Pi=\frac{y(T^2-y^2)\tanh(\pi y)}{24\pi^5}
  \prod_{\pm}\tanh\frac{\pi(T\pm y)}2\,dT\,dy .\qquad (1)
```

每个无序参数的两个匹配次序对应 $x$ 和 $-x$。故将 (1) 用于有符号的 $y$ 积分时，去掉内部两项求和，不再乘二。此后只对这份局部内积密度作积分。全局等式的其他部分能否在同一截断下分别展开，仍需证明。

## 首项合并

记 $A(x)=\sqrt\pi \Gamma(-x)/\Gamma(1/2-x)$。先抽出 $1/(upMd)$、两个中心化和、 $\mathcal M_J(x,D_{up})(Y/r)^{2x}$ 以及 $W(T/L)dT/T$。由[上轮](400-dual-return.md)的公式，成对的远因子用 Stirling 展开，得到

```math
L_0^-(x,T)\overline{L_0^-(\bar x,T)}
=4\pi^{1-4x}\frac{\Gamma(x)^2}{\Gamma(1/2-x)^2}
 (1+O_{c,C}(T^{-2})).
```

确实，两处远因子的分子为 $\Gamma_{\mathbb R}(x\pm\mathrm iT)$，分母为 $\Gamma_{\mathbb R}(1-x\pm\mathrm iT)$，首幂正好抵消 $(T/(2\pi))^{1-2x}$。现在把[第 390 轮式 (1)](390-far-gamma.md)、(1) 和负支的零阶系数相乘。用 $y\sinh(\pi y)=-x\sin(\pi x)$，主阶为

```math
\begin{aligned}
&\frac{12\pi^2}{24\pi^5}(-x\sin(\pi x))\Gamma(-x)^2
 \,2\sin(\pi x)\Gamma(1-2x)(2\pi^2)^{2x}
 \frac{4\pi^{1-4x}\Gamma(x)^2}{\Gamma(1/2-x)^2}\\[2pt]
&\hspace{25mm}=\frac4\pi A(x).
\end{aligned}
```

用倍角式 $2^{2x}\Gamma(1-2x)=\Gamma(1/2-x)\Gamma(1-x)/\sqrt\pi$，再用 $x\sin(\pi x)\Gamma(x)\Gamma(-x)=-\pi$ 即得。对符号指数 $(i,j)$，写 $m=i+j$。其余三个主阶再分别乘

```math
4\pi^2\mathrm i U,\qquad -4\pi^2\mathrm i V,\qquad
 (2\pi)^4r^2\frac{2-2x}{1-2x}.
```

这是因为外部 $(L/R_1)^m$ 与上轮比例合并后只多出 $(L/T)^m$，而[第 378 轮](378-null-band.md)给出 $\int W(T/L)(L/T)^m dT/T=1$。此处指主阶积分，未在求和后丢掉误差。

## 与实权比较

两个有限和未减中心修正的部分之积为 $\sum_{s,t}s^it^j S^*_{s,t}/(4Md)$。于是多出的四恰好消失，留下[第 369 轮](369-sign-window.md)的分母 $(Md)^2up$ 与公共径向核

```math
\int \mathcal M_J(\mathrm i y,D_{up}) (Y/r)^{2\mathrm i y}
 A(\mathrm i y)\,\frac{dy}{\pi} .\qquad (2)
```

这里 $D_{up}=\log(U/V)$。按[第 383 轮](383-ray-moments.md)， $H/(UV)$ 在对数坐标减去 $(\log Y,\log Y)$ 后是 $J_{\ast}$，第一输入含原测试的共轭，第二个对数输入再取共轭。对固定角变量的 $J_{\ast}$ 反演，频率是 $2y$，故测度是 $dy/\pi$。在 $\Re x < 0$ 上，[第 370 轮](370-abel-angle.md)的第一个积分给出 $2\int_0^{\pi/2}\sin^{-1-2x}\theta d\theta=A(x)$。第二个再多出上列的有理因子与 $r^2$。由径向导数， $\mathcal M_J$ 在零有零点，故完整径向反演可移至虚轴。

所以当前所得正是 (2) 的截断，含中心修正的部分也带相同乘子。这里比较各个频率的核，不能在虚轴逐项绝对求和。下一步检查另一支的右移极点，再处理负支的高阶项及截断。

[RayDensity.lean](../lean/RayDensity.lean) 的 `B33.rdy_jac`、`B33.rdy_chamber`、`B33.rdy_period`、`B33.rdy_reflection`、`B33.rdy_recover`、`B33.rdy_mass` 核验坐标行列式、谱室系数、中心周期、反射代数、反演常数与有限和分母。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RayDensity.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
