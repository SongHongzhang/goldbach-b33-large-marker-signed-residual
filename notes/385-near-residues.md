# 两个近根的双留数与平移相位

**第 385 轮，2026-12-17。** 在[上轮保留区](384-disc-power.md)内，给出每个谱参数下的展开。暂不乘傅里叶系数。取 $\lambda=i\tau/3$， $a,b,c$ 为三个 $\mu_j+\lambda$，其中 $c$ 在 $i\tau$ 附近。由 [BBM 式 (3.1)](https://arxiv.org/pdf/1410.5106#page=9)，远根纯虚，两近根或者都纯虚，或者虚部相同且实部互反，实部绝对值至多 $1/2$。又 $|a-b|\gg B^{-\delta/2}$。

## 伸缩与积分核

沿用[第 379 轮](379-common-height.md)的 $U=nr$ 和[第 381 轮](381-wall-moments.md)的 $g(x)$， $y=\sqrt Y e^{x_1},v=\sqrt Y e^{x_2}$。令 $w(y,h)=\widetilde W_\mu(y,h)/(yh)$，写

```math
T(g)=U^\lambda\int g(x)(y/(rv))^\lambda w(y,rv)\,dx.
```

这是对第一端的变换，第二端取整体共轭。定义 $D$ 为三个无序根对 $d,d'$ 的 $|\Gamma((1+i\Im(d-d'))/2)|$ 之积。按 [BBM 式 (2.6)](https://arxiv.org/pdf/1410.5106#page=5)，令 $s=s_1-\lambda,t=s_2+\lambda$。对 $g$ 积分前的核连同常数为

```math
\frac{\pi^{3/2}U^\lambda}{4D}
\frac{\prod_{d=a,b,c}\Gamma((s+d)/2)\Gamma((t-d)/2)}
 {\Gamma((s+t)/2)}
(\pi y)^{-s}(\pi rv)^{-t}.
```

两线实部起初均为一，测度为 $ds dt/(2\pi i)^2$。这里还保留 $U^\lambda$。

## 两个次序

给定整数 $J\ge1$，把两线都移至 $1-2J$。交点 $s=-d-2j,t=d'-2l$ 中 $0\le j,l < J$。同轴的极点互异，因为根差不在 $2\mathbb Z$ 内。当 $d=d'$ 时，倒 Gamma 在 $-j-l$ 为零，故所有同根双留数均为零。其余项中只需保留 $(a,b),(b,a)$。对前一个次序置

```math
\begin{gathered}
z=(b-a)/2,\quad w_1=(c-a)/2,\quad w_2=(b-c)/2,\\[2pt]
C_{ab}=\pi^{3/2}\Gamma(z)\Gamma(w_1)\Gamma(w_2)/D,\\[2pt]
H_{jl}^{ab}=
\frac{(1-z)_{j+l}}
 {j!l!(1-z)_j(1-z)_l(1-w_1)_j(1-w_2)_l}.
\end{gathered}
```

用升阶乘。两处留数各给因子二，恰好消去四。四个余下的 Gamma 因子自变量为 $z-j,w_1-j,z-l,w_2-l$，分母为 $\Gamma(z-j-l)$。降阶后符号与留数符号相消。于是

```math
\boxed{\begin{aligned}
T(g)={}&\sum_{(d,d')=(a,b),(b,a)}
 C_{dd'} U^\lambda \sum_{0\le j,l < J} H_{jl}^{dd'}
 \int g(x)(\pi y)^{d+2j}(\pi rv)^{-d'+2l}\,dx\\[2pt]
 &+O_J(\|g\|_{C^{m_J}}\tau^{-1} B^{11-6.2J}).
\end{aligned}}\qquad (1)
```

这里 $m_J$ 有限，支集固定。因 $|\Re z|\le1/2$，将分子升阶乘的后 $l$ 项与分母对应的 $l$ 项对比，得 $|H_{jl}^{ab}|\ll_J\tau^{-j-l}$。而由 Stirling 公式和零点附近的 Gamma 主部，

```math
|C_{ab}(\pi y)^a(\pi rv)^{-b}|
\asymp \tau^{-1}
\left(\frac{\tau}{rY}\right)^{\Re z}
\frac{\sqrt{1+|z|}}{|z|}.
```

此处非温代价取决于次序，不能把两个振幅都按纯虚情形估计。

## 余项的一致性

把三根虚部排序为 $h_1\le h_2\le h_3$。置 $u=-\Im s,v'=\Im t$。对任意实数 $x$ 有 $\sum_i|x-h_i|\ge h_3-h_1+|x-h_2|$。因此

```math
\sum_i(|u-h_i|+|v'-h_i|)-|u-v'|
\ge 2(h_3-h_1)=\sum_{i < j}|h_i-h_j|.
```

这同时补偿倒 Gamma 和 $D^{-1}$ 的全部指数增长。取留数时删去的那个距离正好为零。对固定参数先用紧支光滑输入的傅里叶衰减使移线合法。再作一致估计，线上离极点有固定距离，取留数后另一个近根因子最多多花 $O_J(B^{\delta/2})$。当 $|u|+|v'|\ge\tau/3$，各项除指数外只有固定阶多项式增长，沿对数变量分部得任意次幂衰减。这包括涉及远根的留数。

余下部分，设两实部为 $\sigma,\sigma'$，包括已取留数的情形。远根两因子分别给 $\tau^{(\sigma-1)/2}$ 和 $\tau^{(\sigma'-1)/2}$。其余在线的分子因子除指数后有界，倒 Gamma 的多项式由 $g$ 的变换吸收。至少有一条新线时，积分至多为常数乘相应光滑范数和

```math
\tau^{-1} B^{\delta/2}
(\sqrt Y/\sqrt\tau)^{-\sigma}
(r\sqrt Y/\sqrt\tau)^{-\sigma'}.
```

第一比值介于常数倍 $B^{-13.51}$ 和 $B^{-5}$ 之间，第二个与 $B^{-3.1}$ 可比。一处实部为 $1-2J$，另一处至多 $1/2$。因 $6.755+0.5+3.1 < 11$，得 (1)。若另取 $Y=r=1$，两比值都与 $B^{-13.5}$ 可比，同一余项界也成立。

## 固定谱参数后留下什么

写 $d'=\mu_{d'}+\lambda$，其中下标只标记对应的原参数。每项有

```math
U^\lambda r^{-d'+2l}=n^\lambda r^{-\mu_{d'}+2l}.
```

故两个端点共有的 $n^\lambda$ 在乘积中抵消。对固定谱参数，Gamma 系数和指标幂都不含 $\tau$。仍有 $u^{-i\tau}$ 的素数相位、对数输入变换以及谱区和频率窗的限制。不能据此在整个长频段上任意分部。下一步用两个独立输入控制未归一化系数的谱平方，再把 (1) 用于同端的完整平移和。[上轮式 (2)](384-disc-power.md) 仍待证。

[NearResidues.lean](../lean/NearResidues.lean) 的 `B33.nr_same`、`B33.nr_diff`、`B33.nr_exponent`、`B33.nr_shift`、`B33.nr_phase`、`B33.nr_ratio`、`B33.nr_tail` 核验Gamma 倒数在指定点的值、根差、指数比较、伸缩相位、两种递推次序和余项指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/NearResidues.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
