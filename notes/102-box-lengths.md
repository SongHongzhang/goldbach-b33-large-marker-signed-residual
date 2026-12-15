# 三变量估计中单独保留自由商的长度

**第 102 轮，2026-12-16。** 在[第 101 轮](101-staged-markers.md)的结论中， $1.115$ 可以换成任意固定的

```math
S < \frac{197}{176}=1.11931818\ldots .
```

这是纸面推导。仍要求 $0.4618 < \rho\le1/2$， $\rho < \alpha$， $\alpha+\rho\le S$，区域由固定有限个有理幂乘积比较的布尔组合给出。误差常数允许依赖 $S$。关键是针对长方形使用三变量估计，三条边中预先指定一条。

## 可指定任意一条边

沿用[第 75 轮](075-three-boxes.md)式 (1) 的三个光滑权、平方自由模数 $D$ 和单位移位。取第三条边为 $K=N_3$， $x=N_1N_2K$。若对固定 $\delta>0$ 有

```math
D^3 K\le x^{2-\delta},\qquad D^{5/2}\le x^{1-\delta}K,\qquad
D^{7/4}\le x^{1-\delta},
\qquad (1)
```

则该式仍有 $O(x^{1-\delta'}/D)$ 的误差，某个 $\delta'>0$。此处保留各边至少为 $x^{0.1}$ 的假设。

沿用该轮的三次泊松、减去单位平均及局部零指标分解。把对偶截频的伸长改为 $x^\epsilon$，其中 $\epsilon$ 比 $\delta$ 充分小。含全局零指标的项恰为零。其余平均项相对于 $x/D$ 只花 $x^{-1+O(\epsilon)}$。在局部修正中写

```math
D=r\ell v,\qquad E=e_1 e_2 e_3=\ell^2v^3,\qquad e_j\mid\ell v .
```

对偶频率是 $e_j t_j$，三个 $t_j$ 都非零。取第三个 $t_j$ 的倍比长度 $N$，另两者的长度积 $M$， $Y=MN$。允许 $x^{O(\epsilon)}$ 的因子，有

```math
N\ll \frac D{Ke_3},\quad M\ll\frac{D^2 K}{xe_1 e_2},\quad Y\ll\frac{D^3}{xE}.
```

若 $r=1$，则 $E\ge D^2$，由 (1) 知 $Y < 1$，没有非空段。其余把前两权按乘积合并为约数级系数。直接用该轮式 (3) 后的柯西估计，核和至多

```math
\ll x^{O(\epsilon)}(M\sqrt N+\sqrt{YN}\,r^{1/4}+Yr^{-1/4}).
```

该估计只计 $O(N(1+N/k))$ 个模 $k$ 同余对，不要求 $N$ 最短。旧证明在这一步之后才使用 $N^3\le Y$。除以局部分解要求的 $r\ell$，三项依次至多为下列三项乘 $x^{O(\epsilon)}$。

```math
\frac{D^{3/2}\sqrt K}x\frac{v\sqrt{e_3}}E,\quad
\frac{D^{5/4}}{\sqrt{xK}}\frac{v}{\sqrt{Ee_3}(\ell v)^{1/4}},\quad
\frac{D^{7/4}}x\frac{v(\ell v)^{1/4}}E .
```

每项第二个分式均不超过一。每项第一个分式由 (1) 至少给出 $x^{-\delta/2}$。取 $\epsilon$ 充分小，合计分解与倍比段，得到所述估计。这个版本只用第 75 轮的相关界。

## 如何选择三变量分支

只需考虑有理 $1.119\le S < 197/176$，其余上限放到稍大的有理上限中，区域限制照旧保留。写

```math
t=197/176-S,\quad \varepsilon=t/100,\quad
T=S-1+2\varepsilon,\quad \lambda_0=7/16-T-2\varepsilon .
```

沿第 101 轮把左除数缩至 $\xi\le\varepsilon$，因 $\alpha < 0.65752$，去商下端仍有余量，八阶展开短端改为 $n^{0.083}$。子积指数取 $[T,0.2501]$，在不超过 $T+1/16$ 时把右除数也放入内组。允许提出平方约数时下降 $\varepsilon/2$，有

```math
h < 0.182,\quad h+\varepsilon/2\le u\le0.2501,\quad
v>0.0065,\qquad 2h-y < -0.0978.
```

因 $2T < 0.2501$，合选与首次过界照旧。仍有 $C_0\le-0.00305$。未命中时，先看左边。记短因子总指数为 $b$，若有两个长因子，记较小的指数为 $\lambda$。恰在双长且 $\lambda>\lambda_0$ 时保留右标记的素性。于是

```math
\alpha>2\lambda_0+b,\qquad \rho < S-2\lambda_0-b.
```

分配公因子、切成小盒和恢复密度照第 101 轮。取第三边为自由商 $k$ 缩放后的长度，令

```math
d_\ast=\rho+i,\quad k_\ast=1-\alpha-\xi,\quad c_\ast=1-b-\xi .
```

实际 $\log_n D\le d_\ast$， $\log_n K,\log_n x$ 分别为 $k_\ast,c_\ast$ 加 $O(\eta+1/\log n)$。这是因为 $Xk$ 在 $n^{1-\eta}$ 与 $n$ 之间，且公因子分配只缩短各边 $n^{O(\eta)}$ 倍。由上述两条限制，

```math
3d_\ast+k_\ast-2c_\ast < -10t-2b,\quad
2.5d_\ast-c_\ast-k_\ast < -5t-b/2,\quad
1.75d_\ast-c_\ast < -0.045 .
```

第一项用 $3S-8\lambda_0+3/16-1+\xi-2b$，第二项先用 $\alpha+\rho\le S$，再代入 $\rho$ 上界。取 $\eta$ 比 $t$ 充分小，(1) 成立。

## 展开另一侧及临界点

余下才展开 $q$。两侧仍未命中时，令 $\omega$ 为最大左自由因子指数， $\ell$ 为右短因子总指数。右边只有一个长因子， $\rho-\ell>0.3424$。有

```math
\alpha-\omega-b\le\lambda_0,\qquad \ell+b < T .
```

左边只有一个长因子时第一式左端为零。因此

```math
\kappa=\alpha+\xi-\omega+\ell+i < 1/2-\varepsilon,\qquad
2(\alpha+\xi)+\ell+i-1 < 0.497 .
```

两次完成与硬边界按第 101 轮，得到结论。若想直接取极限，可以检验

```math
\alpha=7/11,\quad \rho=85/176,\quad \xi=b=0,\quad
i=1/16,\quad \lambda=\omega=7/22 .
```

此时 $d_\ast=6/11,\ k_\ast=4/11,\ c_\ast=1$。式 (1) 的前两项同时失去余量。若再令右短积指数从下方趋于 $\alpha+\rho-1$， $\kappa$ 也趋于 $1/2$。这只限制本轮的统一幂次估计，未推翻端点结论。

## 核验范围

[BoxLengths.lean](../lean/BoxLengths.lean) 核验三项局部修正、对偶矩形的指数、三变量门槛、合选与两次完成的余量及临界等式。相关估计与泊松求和仍为纸面推导。更高乘积及三块合计的逐偶数下界未证。

按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/BoxLengths.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计尚未形式化，完整命题未证。
