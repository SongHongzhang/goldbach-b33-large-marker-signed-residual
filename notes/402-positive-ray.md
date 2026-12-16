# 两端的微分因子消去正支极点

**第 402 轮，2026-12-17。** 定义 $\mathcal I$ 如下。在[第 390 轮](390-far-gamma.md)式 (1) 的左端，先取[本原部分](394-principal-window.md)，用[第 397 轮](397-dual-length.md)的两端对偶式，把 $D_\varpi(l)\overline{D_\varpi(l')} d\varpi$ 换为 $1_{l=l'}d\Pi$。这里 $d\Pi$ 为[上轮式 (1)](401-ray-density.md)，两个次序已合成有符号的 $y$， $x=\mathrm i y$，仍在第 389 轮的截断内。**这是定义的局部单位元积分**。本轮不假设其余谱项有收敛的几何展开。

取[第 399 轮](399-periodic-poles.md)中足够大的固定截断阶，再取充分小的固定 $\delta$，选 $2k\delta\ge450$ 并按[第 384 轮](384-disc-power.md)加长频率矩。所有输入的足够高阶范数归一。则 $\mathcal I$ 中正支所有保留的近极点项合计为 $O(B^{-280})$。第 399 轮的截断误差可先取 $O(B^{-600})$，乘外权并合计后也足够小。事实上在温谱上， $\cosh(\pi y)\Gamma(-x)^2$ 仅在零有二阶极点，与密度的二阶零相抵。两端显式放大至多 $O(B^{54})$，素数对数目至多 $O(B^{171})$，余下的频带积分用 $dT/T$，径向变换可积。

## 正支的通项

第一端令 $b=j+2h$， $h\ge0$。第二端用 $b'=i+2h'$。以 $\Gamma_{\mathbb R}(s)=\pi^{-s/2}\Gamma(s/2)$ 记实 Gamma 因子。取 $w=b+x$ 的负留数，并除以 $(2\pi)^{1/2+b+x}$，得

```math
\begin{aligned}
L^+_{j,h}(x,T)={}&
 \frac{2(-\pi)^h}{h!}\widehat f(1+b+2x)
 \left(\frac T{2\pi}\right)^{1/2+b+x}\\[2pt]
&\times\frac{\Gamma_{\mathbb R}(-2h-2x)\Gamma_{\mathbb R}(-2h-x+\mathrm i T)}
{\Gamma_{\mathbb R}(1+j+b+2x)\Gamma_{\mathbb R}(1+j+b)
 \Gamma_{\mathbb R}(1+j+b+x-\mathrm i T)} .
\end{aligned}
```

远分子中的 $-2h$ 来自 $j-w=-2h-x$。第二端用 $\overline{L^+_{i,h'}(\bar x,T)}$。按[第 400 轮式 (1)](400-dual-return.md)，置 $z=1+b+b'+2x$。除两个 $L^+$ 外，逐个 $d$ 的因子为

```math
\begin{aligned}
&\frac{C_{u,j}(np/(Md))C_{p,i}(nu/(Md))}{d}
 (-2)(-1)^{m+h+h'}\sin(\pi x)\Gamma(z)\\[2pt]
&\qquad\times(R/T)^{b+b'} V^b U^{b'}
 \left(2\pi^2 Y R^2r/T^2\right)^{2x}.
\end{aligned}
```

仍须乘 $1/(upMT)$、[第 390 轮](390-far-gamma.md)式 (1) 中的外权和 $\mathcal M_J$，并用上述密度。 $U,V,r$ 都含 $1/d$，故关于 $d$ 的级数正是中心化系数乘 $d^{-z}$，在 $(d,up)>1$ 时系数定义为零。它按[第 398 轮](398-periodic-diagonal.md)是均值零的周期列，模 $q=up$，系数为 $O(q)$。在 $\Re z\ge1$，级数为 $O(q(\log(2q)+|z|))$。前 $q$ 项直接估计，其后用部分和 $O(q^2)$ 作分部求和。

## 有限矩形内的解析性

在 $0\le\Re x\le12.25$， $|\Im x|\le B^{\delta/4}$ 上，用 $y=-\mathrm i x$ 延拓。密度与外部双曲余弦相乘后含 $-x\sin(\pi x)$。两个远差双曲正切有界且无极点。再乘周期变换的正弦，所得 $x\sin^2(\pi x)\Gamma(-x)^2$ 在右半平面全纯。两端近分子至多在非负整数各有一阶极点。两端的径向微分给

```math
\mathcal M_J(x,D_{up})=(-4x^2)^{2k} x^2 P(-x)^2\,\mathcal M_0(x,D_{up}),
\qquad P(v)=\prod_{a=1}^{19}(a+v),
```

其中 $\mathcal M_0$ 去掉这几组微分。因为 $D$ 是径向导数的一半，卷积两处各给 $-x$，交换坐标不影响它。故所有这些极点可去。远分子极点需 $\Im x=\pm T$，不在矩形内。

## 一致界

两端各自的远 Gamma 比乘上所示 $T$ 幂，在矩形中一致有界。用扇区 Stirling，虚部绝对值同为 $|T\mp\Im x|$，幂指数为 $-1/2-b-\Re x$ 或第二端对应值。两处近 Gamma 比只有多项式代价， $\sin(\pi x)\Gamma(z)$ 与 $x\sin(\pi x)\Gamma(-x)^2$ 的指数各自抵消。整数邻域可在固定小圆上估计后用最大模原理。 $\mathcal M_0$ 沿虚部有任选次幂衰减， $\widehat f$ 在所用带内一致有界，因 $f$ 的支集在固定正紧集。

从涉及 $d$ 的尺度提出其逆幂后，记 $r_1=dr$。由[第 359 轮](359-ratio-cutoff.md)与[第 378 轮](378-null-band.md)，

```math
\frac{YR^2 r_1}{T^2}\ll B^{20.8+16.301-54}=B^{-16.899},
\qquad \frac{Rr_1}T\ll B^{-0.289}.
```

这里 $dU,dV\asymp r_1$。 $(L/R_1)^m$ 与 $(R/T)^m$ 合并有界，高阶不再增加代价。去掉第一式的 $2\Re x$ 次幂，按素数对合计后，除虚部衰减外总界为

```math
\ll B^{2(85.0001)-74.6997+2(16.302)}\log(2B)\ll B^{130}.
```

在虚轴先补回 $|y| < B^{-\delta/2}$，误差 $O(B^{130-2k\delta})$，因为可保留 $x^{4k}$。两条横边用径向快速衰减。于是移至 $12.25$，该处级数绝对收敛，合计为 $O(B^{130-24.5(16.899)})$，如所需。正支无法以同阶大小抵消上轮主项。下一步在负支检验所有剩余阶和中心修正。

[PositiveRay.lean](../lean/PositiveRay.lean) 的 `B33.pyr_shift`、`B33.pyr_scale`、`B33.pyr_pair`、`B33.pyr_poles`、`B33.pyr_range`、`B33.pyr_hole` 核验近极点的三个参数、两个尺度恒等式、整数处的多项式零点、右移预算与补洞误差。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/PositiveRay.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
