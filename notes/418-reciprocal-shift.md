# 从实际斜率重构完整的逆元核

**第 418 轮，2026-12-17。** 取[第 408 轮](408-frame-average.md)的最大伸缩，令 $C=Aj$， $z=a/t\bmod u$。本轮用[上轮模型](417-flat-slope.md)未保留的相位，求出倒数平移的矩阵元，并检验只保留实际斜率的代价。

## 补一个坐标

用酉负号傅里叶变换，另加一个坐标 $\infty$，变换在该坐标上为恒等。对 $D\bmod u$ 定义

```math
 V_D(z)=u^{-1/2}\sum_{h\ne0} e_u(D/h+hz),\qquad V_D(\infty)=1 .
```

$D\ne0$ 时有限部分是 $\mathcal K_u(Dz)$。令 $\psi_D=V_D/\sqrt u$，再加上有限部分恒为 $1/\sqrt u$、额外坐标为零的 $\psi_\infty$。它们是标准正交基，因为频域内 $V_D$ 在 $h=0$ 为零，在 $h\ne0$ 为 $e_u(D/h)$，无穷远补上倒数零点。

令 $U_c$ 在频域用 $h\mapsto h/(1+ch)$ 拉回函数。零固定， $c\ne0$ 时 $-1/c$ 映至 $\infty$， $\infty$ 映至 $1/c$。故

```math
 U_c\psi_D=e_u(Dc)\psi_D,\qquad U_c\psi_\infty=\psi_\infty .
```

$c=0$ 时为恒等。若 $c\ne0$，对不同时为零的有限 $z,w$ 有

```math
\begin{aligned}
 U_c(z,w)&=u^{-1/2}e_u(-(z+w)/c)\mathcal K_u(zw/c^2),\\[2pt]
 U_c(z,\infty)&=u^{-1/2}e_u(-z/c),\quad
 U_c(\infty,w)=u^{-1/2}e_u(-w/c).
\end{aligned}
```

后两式也分别适用于零。有 $U_c(0,0)=(u-1)/u$， $U_c(\infty,\infty)=0$。确实有限部分的求和包含 $h=0$，删去极点后令 $y=1+ch$，相位为 $(yz+w/y-z-w)/c$。

## 支集上的不同参数

记 $\Omega$ 为本片实际出现的不同斜率， $P_\Omega$ 为投影。先取 $r=S/T$ 大于一个只依赖矩形常数的界。按[上轮](417-flat-slope.md)统一取 $a>0$ 后，本原 $(a,t)$ 对斜率单射。由上轮表示下界和[第 411 轮](411-slope-frames.md)的重数上界， $|\Omega|\asymp Q/r$。

记四边正上界为 $U_{\ast},V_{\ast},S_{\ast},T_{\ast}$，取相同的充分大固定倍数。固定带符号的 $t$ 及 $a\bmod |t|$ 的单位类。令 $s_{\ast}$ 是 $s\equiv u/a\bmod |t|$ 且 $s\le S_{\ast}$ 的最大整数，它为正。写 $W=V_{\ast}|t|$。可解恰要求 $a s_{\ast}\ge u-W$。必要性直接，充分时选该类使 $as\ge u-W$ 的最小正 $s$，则

```math
 u-W\le as\le\max(u-W,0)+a|t|\le u+W .
```

所得 $b$ 自动非零。所以每类只截一个等差区间，斜率步长为 $\pm1$，总计 $O(T^2)$ 段。

对非零 $C,D$， $V_C V_D$ 的非归一化负号变换在零处为 $u{\bf1}_{C=D}-1$。在 $m\ne0$ 处令 $v=h/(m-h)$，得

```math
 e_u((C+D)/m)\sum_{v\ne0}e_u((Dv+C/v)/m)-1 .
```

减一来自漏掉的 $v=-1$。由素模 Weil 界及[第 409 轮](409-fixed-line.md)的区间完成，每段偏离均值的和为 $O(\sqrt u\log u)$。这里 $V_D$ 为实值。对 $D=0$ 和 $\infty$ 两个基向量，在非零位置分别用 $V_0(z)=-1/\sqrt u$ 及常数，直接完成 $V_C$ 即可。

置 $\phi=P_\Omega\psi_C$。于是

```math
\begin{aligned}
 \delta&=\langle\phi,\psi_C\rangle=|\Omega|/u+O(\epsilon)\asymp 1/r,\\[2pt]
 \max_{D\ne C}|\langle\phi,\psi_D\rangle|&\ll\epsilon,\qquad
 \epsilon=T^2\log u/\sqrt u\ll B^{-15.19}/r .
\end{aligned}
```

最后一步用 $rT^2=ST$ 及 $Q/(ST)\gg B^{57.6995}$。在 $r$ 有界的片，改取 $\phi(z)=\mu_u(z)\psi_C(z)/r$，其中 $\mu_u$ 是实际表示重数，额外坐标取零。按 $O(ST)$ 条原直线计重，每条上斜率连续，故两个估计仍成立，只须将主项改为总表示数除以 $ru$，误差取 $ST\log u/(r\sqrt u)$。计重版本对所有片均成立。

## 用同一批小整数恢复

取 $J=\lfloor Q B^{-12}\rfloor$，定义

```math
 M_u=\frac1J\sum_{k=1}^J e_u(-k) U_{k/C}.
```

全向量在每次平移下只乘 $e_u(k)=1+O(B^{-12})$。对截断向量， $M_u$ 在 $\psi_C$ 上的乘子是一，其余乘子的模平方总和至多 $2u/J$，由完整正交得到，额外方向重复一次零标签。因此

```math
 \boxed{\|\delta^{-1}M_u\phi-\psi_C\|_2
 \ll \delta^{-1}\epsilon\sqrt{u/J}\ll B^{-9.18}.}
```

恢复时的 $\delta^{-1}\asymp r$ 不能丢。在不计重的片中，若不作这个补偿，再投回原支集所得向量与 $\delta\phi$ 相差至多 $O(\delta B^{-9.18})$。完整周期平均则恰为秩一投影。

把框中向量乘 $\sqrt u$ 后代替原核，每个素数上的误差平方和为 $O(Q B^{-18.36})$。按斜率最多重用 $O(r)$ 次、每行至多 $O(N)$ 项，所有误差行的模平方和为 $O(D_0 r B^{-18.36})$，在[第 412 轮](412-frame-multiplicity.md)的预算内。这只处理替换误差。下一步固定同一行的两素数，把两处斜率除以共同差商，比较短行列式支集和差商频带之间的变换。

[ReciprocalShift.lean](../lean/ReciprocalShift.lean) 的 `B33.rcsh_change`、`B33.rcsh_pole`、`B33.rcsh_matrix`、`B33.rcsh_mix`、`B33.rcsh_back`、`B33.rcsh_support`、`B33.rcsh_weight`、`B33.rcsh_scale` 核验倒数平移、极点、矩阵相位、乘积换元及其逆、区间端点、乘积界和指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ReciprocalShift.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
