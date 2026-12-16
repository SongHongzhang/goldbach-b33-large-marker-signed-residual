# 用同一个径向导数筛出两种近根配对

**第 388 轮，2026-12-17。** [上轮](387-mellin-inverse.md)只留下两个零阶项。两端相乘共四项。下面利用几何侧同一个径向导数可以分到任一端的性质，删去其中两项。删去是在指定平均的精度内成立。

## 记号与投影

令 $D=(\partial_1+\partial_2)/2$，沿用上轮 $P$。两处输入允许不同，把式 (1) 两边按第一处线性、第二处共轭线性作复极化。两端的素数权、伸缩窗与符号投影先固定，故这一步对非厄米型也成立。使用相同紧集上的光滑输入，误差常数由两范数的乘积控制，可先分别归一化。

对固定谱参数，记远根对应的原参数为 $2iT/3$。两个近根对应的原参数为 $-iT/3\pm x$，其中 $x$ 的两种选取代表两个次序。写

```math
s=(\tau-T)/3,\qquad a=is+x,\quad b=is-x,\quad c=is+iT.
```

$x$ 为非零纯虚数或非零实数。第二端以 $x'$ 表示它的次序。第一端的 $D$ 在零阶变换上给 $-x$，第二端取共轭后给 $-\overline{x'}$。

先在两个输入 $h_j=P(D)f_j$ 上比较

```math
(D^2 h_1,h_2),\qquad (D h_1,D h_2).
```

几何侧完全相同。事实上[第 383 轮](383-ray-moments.md)中两个归一化输入先作卷积，交换第二输入的两坐标保持 $D$ 不变，分部即可把第一端的一个 $D$ 移到第二端。各端原有的 $\partial_e^{2k}$ 与此操作可交换。四种符号的射线权都只使用合成后的函数。

对两个式子取平均。在每个配对上得到因子

```math
\frac{x^2+x\overline{x'}}2=
\begin{cases}
x\overline{x'} & \overline{x'}=x,\\[2pt]
0 & \overline{x'}=-x.
\end{cases}
```

所以对 $g_j=D P(D)f_j$，上轮式 (1) 左边只需保留 $x'=\bar x$。温谱取相反次序，非温谱取相同次序。这里没有分别证明两个被删的项都小。所用新输入仍足以合成目标，因为[第 383 轮的原函数](383-ray-moments.md)可再多取两次，另计固定因子四，代价仍在该轮预留的对数幂内。

## 匹配项的精确表达式

为避免同名记号，把[第 385 轮](385-near-residues.md)的 Gamma 归一化分母写成 $D_\mu$。设

```math
\begin{aligned}
C_T(x)&=\frac{\pi^{3/2}}{D_\mu}\,
 \Gamma(-x)\Gamma((iT-x)/2)\Gamma((-iT-x)/2),\\[2pt]
J(b)&=\int_{\mathbb R^2}g_1(y)\overline{g_2(\iota(b-y))}\,dy,\\[2pt]
\mathcal J(x,s)&=\int_{\mathbb R^2}J(b)
 \exp(x(b_1+b_2)+is(b_1-b_2))\,db .
\end{aligned}
```

$\iota$ 交换两个坐标。 $D_\mu$ 只用根差，故与 $\tau$ 无关。对[第 377 轮](377-wide-shift.md)的权，设 $b_{u,j}=(b_u^++(-1)^j b_u^-)/2$，写

```math
X_{u,j}(x,T)=
 \sum_l b_{u,j}(l)\widetilde A_\varpi(1,n+l)
 (1+l/n)^{x+iT/3}.
```

则[第 384 轮](384-disc-power.md)定义的平均在作上述替换后，积分内两向量之积为

```math
\boxed{\begin{aligned}
\sum_{x}\ & C_T(x)^2(\pi\sqrt Y)^{4x}\mathcal J(x,s)\\[2pt]
 &\times\sum_{u,p}\alpha_u\beta_p(p/u)^{i\tau}
 X_{u,j}(x,T)\overline{X_{p,i}(\bar x,T)} .
\end{aligned}}\qquad (1)
```

下标 $i,j$ 仍为符号编号，幂上的 $i$ 为虚数单位。两端各有 $n^\lambda$，共轭相乘后相消。第二个 Gamma 系数共轭后两个远根因子互换，故给出 $C_T(x)^2$，温谱上一般不能改成模平方。两个对数积分分别有指数向量 $(x+is,x-is)$ 和 $(x-is,x+is)$，相乘正好合成 $\mathcal J$。若两端伸缩分别为 $r,r'$，其余实相位为

```math
\exp\left(iT\log\left(\frac pu (r/r')^{1/3}\right)+3is\log(p/u)\right).
```

最后由三个根差，

```math
\Delta=-4x^2(T^2+x^2)^2/\tau^4.
```

式 (1) 仍须乘 $\Delta^{2k}$，在 $\mathcal S_\tau$ 内对全谱和频率积分。尚未得到异端抵消。下一步把频率窗从 $\tau/L$ 移到 $T/L$，检验所有非恒定修正能否在平均后消失。若可行，角变量 $b_1-b_2$ 有望直接限定在 $3\log(u/p)$，这正是[原目标比值](371-polar-slice.md)。

[RadialMatch.lean](../lean/RadialMatch.lean) 的 `B33.ra_switch`、`B33.ra_project`、`B33.ra_pure`、`B33.ra_real`、`B33.ra_root`、`B33.ra_disc`、`B33.ra_conv`、`B33.ra_phase` 核验二阶微分投影中的代数、实根和纯虚根的共轭、根差、判别式、卷积变量与相位。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RadialMatch.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
