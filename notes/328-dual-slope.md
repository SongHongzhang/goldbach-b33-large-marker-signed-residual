# 全长分组后的双频率与斜率碰撞

**第 328 轮，2026-12-16。** 从[上轮](327-ratio-steps.md)的原单位核出发。延长平移后，大素数处的同余不再强迫有理相等。不过即使逐个模数计算，偶发同余、真正相等以及更多短分数关系都可以删去。下面给出两种权下的纸面充分条件。

## 在小模数上分组

沿用上轮的尺度，指数偏差至多 $0.0001$。置 $r=qj,\ H=r/Y,\ b=\pm n/w$。设 $e(t)=\exp(2\pi\mathrm i t)$， $\widehat V(t)=\int V(u)e(-tu) du$。令

```math
S_q(z)=\sum_{u\bmod q}^* e_q(u+z/u),\qquad T(z)=S_q(z)/\sqrt q .
```

这里 $T$ 专指普通二阶和。用 $x\asymp X,\ (x,j)=1,\ N\le l\le4N$。在 $y\equiv a\bmod j$ 上对 $V_2(y/Y)K_r^*(blxy)$ 泊松，所得为

```math
\frac Yr K_j^*(blxa/q^3)
\sum_{h\in\mathbb Z}\widehat V_2(h/H)e_j(ha/q)
\left(\mathbf1_{q\nmid h} S_q(-blx/(j^2h))-1/q\right).
\qquad (1)
```

局部分式取模逆，当 $q\mid h$ 时不计算含 $1/h$ 的项。确实，局部有限变换是对 $z\bmod q$ 求 $K_q^*(blxz/j^3)e_q(hz/j)$ 的和。若加回 $z=0$，正交条件为 $uv=-blx/(j^2h)$，零频时无解，因为 $lx$ 是单位。减去原点的 $1/q$ 即得 (1)。这里没有作[第 307 轮](307-clean-kernel.md)的延拓。

令 $L$ 为频率上限，两种用法均取 $H\le L\le HB^{0.012}$，下文只对 $0 < |h|,|h'|\le L$ 求和。把 $a$ 换成 $a/x$ 后，小模数的共同权是

```math
A_x=\frac1j\sum_{a\bmod j}
 K_j^*(bla/q^3)\overline{K_j^*(bl'a/q^3)}
 e_j\left(\frac{(h-h')a}{qx}\right).
```

定义 $D(l,l')=4-\max(l,l')/N$， $Z_x(l,h)=T(-blx/(j^2h))$，以及

```math
\begin{aligned}
C&=\frac{(XjY)^2q}{r^4}=\frac{(XY)^2}{q r^2},\\ \mathcal B_r(U)&=C\frac1X\sum_{(x,j)=1}W(x/X)
\Re\sum_{l,l',h,h'} D(l,l')U(h,h') A_x
 Z_x(l,h)\overline{Z_x(l',h')}.
\end{aligned}
```

第一种权直接用 $L=HB^{0.001}$ 和

```math
U(h,h')=\widehat V_2(h/H)\overline{\widehat V_2(h'/H)}.
```

对 $x,a,s$ 用柯西， $s$ 是上轮的短边前缀参数，外层付 $O(Xj)$ 和对数幂。展开内层平方并积分得到 $D$。因此上轮完整三重和满足

```math
|S_r|^2/r^2\ll B^{o(1)}\mathcal B_r(U)+O(B^{-60}).
\qquad (2)
```

截尾用任意阶分部积分。以 $T$ 为单位，常数修正的大小为 $q^{-3/2}$，零频也包括在内。用二阶和的 Weil 界和三阶核的一致界，平方中含修正的总误差至多 $B^{o(1)}C(NL)^2 q^{-3/2}$，小于 $B^{-68}$。两种核的界见 [Polymath 备注 6.10](https://arxiv.org/pdf/1402.0811#page=69)。

## 接近全长的平移给另一种固定权

取 $P=Y/(jB^{0.01})$，固定非负光滑函数 $\phi$ 支于 $(1,2)$，积分为一。用 $p_u=\phi(u/P)/\sum_v\phi(v/P)$ 平移 $y\mapsto y+ju$。上轮式 (2) 的证明只用移动后仍在固定正倍比段，此处 $ju/Y\le2B^{-0.01}$。替换 $V_2$ 的误差为 $O(rB^{-0.009})$。改用上轮的 $x,y,s$ 柯西并取 $E_r=1$。平移对角仅占 $O(B^{0.001+o(1)}/P)$，这里保留它。

按模 $q$ 展开，在 $y\equiv a\bmod j$ 上，第 $h$ 个频率的因子为

```math
e_q(-hy/j)=e_j(ha/q)e(-hy/r),\qquad
M(h)=\sum_u p_u e_q(-hu).
```

左式中 $1/j$ 是模逆，右端最后一个分式为实数。取居中代表。对任意固定 $A>0$，有 $M(h)\ll_A(1+P|h|/q)^{-A}$，可截在 $L=HB^{0.011}$。展开平方后在该类合计 $y$，得到

```math
\sum_{y\equiv a\bmod j} W(y/Y)e(-(h-h')y/r)
=\frac Yj\widehat W((h-h')/H)+O_A(B^{-A}).
```

非零对偶项的变换自变量绝对值至少为其指标绝对值乘 $Y/(2j)$。因 $L=o(q)$，误差一致。于是取

```math
U(h,h')=M(h)\overline{M(h')}\widehat W((h-h')/H).
```

还可截到 $|h-h'|\le HB^{0.001}$。两频率可达 $HB^{0.011}$，差只须保留到较短的尺度。有限反演的系数为 $1/q$，提取两份 $\sqrt q$ 后为 $1/q$，故仍得到 (2) 的 $C$，但 (2) 的余项改为 $O(B^{-0.017})$。这一次不再有依赖实际 $V_2$ 的权。

## 碰撞的三个部分

记 $g=(j,h-h'),\ d=(g,l-l')$。由[第 306 轮](306-mixed-cuts.md)的零频恒等式，对 $p\mid g$ 的单位输入，局部平均恰为 $\mathbf1_{p\mid l-l'}-p^{-1}-p^{-2}-p^{-3}$。其余素数用 [Maynard 引理 14.1](https://arxiv.org/pdf/2006.08250#page=69) 的带扭转界。故

```math
|A_x|\ll B^{o(1)}d/\sqrt{jg}\le B^{o(1)}\sqrt{d/j}.
```

写 $lh'-l'h=kq$。在 $\mathcal B_r$ 内，各类碰撞的绝对代价依次如下，界中略去 $B^{o(1)}$。

1. 完全相同的 $(l,h)$ 至多花 $CNL$。
2. $k=0$ 但两对不同，写 $(l,h)=(au,cu)$， $(l',h')=(av,cv)$， $a,u,v>0,\ (a,c)=1$。则 $d=(j,u-v)$。按 $\max(u,v)\asymp R$ 切分。对 $d\mid j$， $d\mid u-v\ne0$ 的对数为 $O(R^2/d)$， $a,c$ 的选择为 $O(NL/R^2)$。合计至多花 $CNL/\sqrt j$。
3. $k\ne0$ 时 $d\mid k$，因为 $d\mid j$ 且 $d\mid l(h'-h)+(l-l')h$。固定 $l,h'$，非零 $k$ 只有 $O(NL/(qd))$ 种， $l'h=lh'-kq\ne0$ 只有约数级种分解。合计至多花 $C(NL)^2/(q\sqrt j)$。

中心取 $L=H$ 时，这三个上界的指数依次为 $-29,-34.5,-31.5$。即使取上述最大截点，也分别小于 $-28.98,-34.48,-31.47$，均指吸收 $o(1)$ 前的指数。

## 再删去一族斜率比

实际上任取至多 $B^{25.9}$ 个模 $q$ 单位比值，可把满足 $lh'/(l'h)$ 属于这批比值的项一起删去。固定一个比值和非零乘积 $lh'$， $l'h$ 在一个模 $q$ 的类里，长度为 $O(NL)$，每个乘积的分解均为约数级。因 $NL>q$，只用 $|A_x|\ll B^{o(1)}$ 就得到

```math
B^{o(1)} C B^{25.9}(NL)^2/q\ll B^{-0.07}.
```

同一估计允许多一个对数因子，故可取所有 $a/c\bmod q$， $0 < |ac|\le B^{25.9}$。比值集合可以随模数和 $x$ 改变。

对任一种权，记删去这些短分数后的量为 $\mathcal B_r^\circ(U)$。只需逐个目标整数在中心的某个邻域内证明

```math
\boxed{\frac1{QJ}\sum_{q,j}\mathcal B_{qj}^\circ(U)\ll B^{-\delta}}
\qquad(\delta>0).
```

第一种权须允许任意逐模选择的 $V_2$。由 (2) 和删项界可先恢复非负平方再合计，按上轮接回[实际移位条件](303-rational-residue.md)。此处没有证明剩余上界。下一步检查能否把实际权放宽到任意有界的二元系数，尤其检验单个 $(x,a)$ 是否足以耗尽平方预算。

[DualSlope.lean](../lean/DualSlope.lean) 的 `B33.dual_orth`、`B33.dual_factor`、`B33.dual_multiple`、`B33.dual_primitive`、`B33.dual_tally` 核验正交后方程、行列式分解、两个整除步骤及指数余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/DualSlope.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
