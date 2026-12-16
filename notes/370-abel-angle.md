# 用两次正弦代换反演两种射线积分

**第 370 轮，2026-12-16。** [上轮](369-sign-window.md)允许对每种符号组合单独选择测试函数。现在先把[第 367 轮](367-sign-product.md)的 $H$ 当作可选的光滑输入。沿每条射线，两种基本实权都可反演。还需实现这种输入。

## 两个逆公式

写 $U=rq,V=r/q$，其中 $r,q>0$，固定 $q$ 并略去，记 $H(y)=H(yq,y/q)$。把 $w\ge0$ 换成 $\cot\theta$，利用偶性，得到

```math
C_0(r)=\frac2{r^2}\int_0^{\pi/2}\frac{H(r\sin\theta)}{\sin^3\theta}\,d\theta,
\qquad
T(r)=2\int_0^{\pi/2}
 \frac{2-\sin^2\theta}{\sin^3\theta}H(r\sin\theta)\,d\theta .
```

设 $c,g$ 光滑且在零附近恒零，写 $D=r\partial_r$。分别取

```math
\boxed{\begin{aligned}
H_c(y)&=\frac{y^2}{\pi}\int_0^{\pi/2}(Dc)(y\sin\phi)\,d\phi,\\[2pt]
H_g(y)&=\frac{1}{\pi}\int_0^{\pi/2}((D-2)g)(y\sin\phi)\,d\phi.
\end{aligned}}
```

第一式给出 $C_0=c$，第二式给出 $T=g$。使用两份不同输入，因而与第 367 轮的微分关系相容。

## 验算合成核

代回后，提出 $2/\pi$，两个外层权变成 $1/\sin\theta$ 与 $(2-\sin^2\theta)/\sin^3\theta$。先置 $z=\sin\theta\sin\phi$，再交换积分。对固定 $r$，被积函数只在两个正弦都远离零时有贡献，根式端点可积。对 $0 < z < 1$，需要计算

```math
\int_{\arcsin z}^{\pi/2}
 \left(\frac1{\sin\theta},\frac{2-\sin^2\theta}{\sin^3\theta}\right)
 \frac{d\theta}{\sqrt{\sin^2\theta-z^2}} .
```

取 $\cos\theta=\sqrt{1-z^2}\cos\beta$，最后的微分变成 $d\beta/\sin\theta$。再置 $x=\tan\beta$，则 $\sin^2\theta=(z^2+x^2)/(1+x^2)$。上式等于

```math
\int_0^\infty\left(
 \frac1{z^2+x^2},\frac{2-z^2+x^2}{(z^2+x^2)^2}
\right)dx
=\left(\frac\pi{2z},\frac\pi{2z^3}\right).
```

第二项的原函数为

```math
z^{-3}\arctan(x/z)+(z^{-2}-1)\frac{x}{z^2+x^2}.
```

于是两个合成积分分别为

```math
\int_0^1\frac{(Dc)(rz)}z\,dz=c(r),
\qquad
\int_0^1\frac{((D-2)g)(rz)}{z^3}\,dz
=\left[\frac{g(rz)}{z^2}\right]_0^1=g(r).
```

## 尾部代价

若目标支集在 $R\le r\le2R$，各固定阶对数导数为 $O_j(A)$，两个输入在 $y < R$ 为零。对 $y\ge R$ 有

```math
\left|(y\partial_y)^j(H_c(y)/y^2)\right|\ll_j A R/y,
\qquad
\left|(y\partial_y)^j(H_g(y)/y^2)\right|\ll_j A R/y^3 .
```

只需把微分移进积分。 $y\ge4R$ 时角度区间长为 $O(R/y)$，其余区间直接估计。若目标还光滑依赖于 $q$，同样适用于这些参数的导数。因此按倍比片合计，分别为 $O(A)$ 和 $O(A/R^2)$。若只需 $r\le r_{\max}$，可在 $y>r_{\max}$ 作光滑截尾，因为原变换只用 $y\le r$。

为实现共同目标权 $G(U,V)$，上轮的前三种投影可对 $G,G/U,G/V$ 分别用第一式并补上常数，第四种对 $G$ 用第二式。下一步检验所造的二维输入能否由迹公式允许的测试函数合成，并把这一步的代价带回谱侧。

[AbelAngle.lean](../lean/AbelAngle.lean) 的 `B33.aa_compose`、`B33.aa_rational`、`B33.aa_arctan`、`B33.aa_correction`、`B33.aa_primitive`、`B33.aa_integral`、`B33.aa_final` 核验角核代数、两个原函数的导数、第二个有理核从零到任意有限上限的积分及末步商的导数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/AbelAngle.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
