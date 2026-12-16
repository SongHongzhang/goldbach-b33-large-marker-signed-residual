# 周期级数的零点消去一半极点配对

**第 399 轮，2026-12-17。** 继续[上轮的算术检验](398-periodic-diagonal.md)，沿用 $F,q,g,m$。定义整函数

```math
Z_F(s)=\sum_{l\ge1}F(l)l^{-s}
=q^{-s}\sum_{b=1}^q F(b)\zeta(s,b/q).
```

第一式先在绝对收敛区，整性来自均值零。设 $c_{j,h}^\sigma(x,T)$ 是[第 397 轮式 (1)](397-dual-length.md)在 $w=j+\sigma x+2h$ 处留数的**负值**， $\sigma=\pm1$。移向右方时是这个符号。令 $a_h^\sigma=j+2h+\sigma x$， $b_k^\sigma=i+2k+\sigma x$。对给定 $A>0$，先取充分大的固定 $J$，再取充分小的固定 $\delta>0$，有

```math
\begin{aligned}
\sum_{l\ge1}F(l)g(l)
={}&\sum_{\sigma=\pm1}\sum_{0\le h,k < J}
 c_{j,h}^\sigma(x,T)\overline{c_{i,k}^\sigma(\bar x,T)}
 D_u^{-a_h^\sigma}D_p^{-b_k^\sigma}\\[2pt]
&\qquad\times Z_F(-m-2h-2k-2\sigma x)+O_A(B^{-A}).
\end{aligned}\qquad (1)
```

这里 $x$ 仍取[第 389 轮](389-angle-slice.md)区域内的一种选择。判别式幂在 $\delta$ 确定后选择。此结论不含谱系数。

## 零点

因 $F(0)=0$， $\widehat F$ 也均值零。由[Hurwitz 公式](https://dlmf.nist.gov/25.11#E9)，先在 $\Re z>1$ 上再延拓，

```math
Z_F(1-z)=q^{z-1}\frac{\Gamma(z)}{(2\pi)^z}
 \left(e^{i_{\rm c}\pi z/2}+(-1)^m e^{-i_{\rm c}\pi z/2}\right)
 Z_{\widehat F}(z),
```

其中 $i_{\rm c}$ 是虚数单位。取 $z=1+m+2r$， $r\ge0$ 为整数，括号为零。即使 $z=1$，末因子也整。故 $Z_F(-m-2r)=0$。

## 截断与移线

取固定光滑 $\theta$ 在 $[0,1]$ 为一，在 $[2,\infty)$ 为零。置 $Z=qB^{0.14}$，由上轮的倍比分片可在左侧插入 $\theta(l/Z)$，误差任意次幂小。每个 $v=l/D_u,l/D_p$ 均满足 $v\ll B^{-0.1494}$。两端各把 $w$ 线移至 $j+2J-1$ 或 $i+2J-1$，保留 $h,k < J$ 的近极点。两列互异，因为 $x\ne0$ 且 $|\Re x|\le1/2$。远极点可忽略。

在新线上余项为 $O_J(B^{C_J\delta}v^{j+2J-1})$，另一端同理。近留数系数至多 $O_J(B^{C_J\delta})$，因为远因子已归一，剩余近因子仅在 $x$ 接近零时需支付 $1/|x|$。每端未取高阶余项的贡献至多 $O_J(B^{C_J\delta}v^{-1/2})$。长度、周期函数平凡界及最小 $v$ 的倒数均为与 $J$ 无关的固定幂。故能先取 $J$ 再缩小 $\delta$，将所有含余项的和压到所需精度。

对每个产生的幂 $l^\lambda$，Mellin 反演给出

```math
\sum_l F(l)l^\lambda\theta(l/Z)=
 \int_{(4+|\Re\lambda|)}\widehat\theta(s)Z^s
 Z_F(s-\lambda)\frac{ds}{2\pi i_{\rm c}}.
```

移到 $-K$， $K>4J+10$。仅在零点取留数 $Z_F(-\lambda)$。新线用上节公式， $\widehat\theta$ 由分部快速衰减，Gamma 和括号的指数因子相抵。用 $|\widehat F(h)|\ll q$，余项至多

```math
O_{K,J}\left(q^{1+\Re\lambda}(q/Z)^K
 (1+|x|)^{K+4J+6}\right).
```

取充分大的 $K$ 后再约束 $\delta$ 即足够。横边可用 Hurwitz 级数的 Euler–Maclaurin 延拓在固定带内的多项式增长。两偏移相反时 $\lambda=m+2(h+k)$，刚好遇到零点。相同时得到 (1)。因此长段虽然消失，端点仍保留两种同向配对。下一步检查它们的实参数与原有理移位之间的关系。

[DualPoles.lean](../lean/DualPoles.lean) 的 `B33.po_pair`、`B33.po_same`、`B33.po_parity`、`B33.po_zero`、`B33.po_left`、`B33.po_tail` 核验两类幂、奇偶、零点的代数条件和移线尺度。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/DualPoles.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
