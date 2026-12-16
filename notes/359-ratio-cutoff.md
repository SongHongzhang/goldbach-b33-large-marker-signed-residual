# 用辅助单位和实比值窗选出目标层

**第 359 轮，2026-12-16。** [上轮](358-joint-orbit.md)的下界要求在一族矩阵上按两个模数剩余类实现权。这里让权依赖右下角。小指标求和后，它自动记录两模数的比值。再配合一个窄的实比值窗，所有误配可直接估计。以下为纸面归约。

## 参数与目标

用[第 339 轮](339-prime-shear.md)的 $R=1$ 与零附加相位，改取

```math
P=\lfloor B^{41.7}\rfloor,\quad M=wj^3P,\quad
J=D/P,\quad Z=JB^{0.01},\quad X=B^{175.93},\quad A=B^{36.4}.
```

沿用[第 338 轮](338-prime-triangle.md)的 $Q,j,T$ 邻域， $D=Q^2/T$， $H=Q/j$， $1\le w\le B^{0.0001}$。中心的 $M,J$ 指数是 $74.7,16.3$。对角相对代价 $j/J\ll B^{-5.29}$。两种符号分别固定，按[第 354 轮](354-grid-filter.md)式 (1)，仍只需对同类互异的允许素数对 $u,p$ 估计

```math
\Re\sum_{u,p}\gamma_u\overline{\gamma_p}
\sum_{h\ge1} F_{u,p}(h)
\frac{\mathcal S_a(u,p;Mh)}{M^2h^2up}
\ll \frac HM B^{-5.05}. \qquad (1)
```

这里 $F_{u,p}(b)=(b/J)\widehat W(\pm PbT/(up))$ 乘一个光滑截断，在 $[1,Z]$ 上截断为一，支集在 $[1/2,2Z]$。上端新增部分由快速衰减吸收。所有大素数与 $M$ 互素。不要求 $j$ 为素数。

## 在完整和上插入的权

取水平 $M$ 的[完整长元和](353-fine-weyl.md)，模数 $MV,MW'$，两个小指标均为一，大指标仍为 $-a,a$。令 $x,z$ 依次是这两个大指标所乘的圆周坐标， $\delta=g_{33}\bmod M$。设 $\psi,\omega$ 为固定光滑函数，支集在 $(-1,1)$，绝对值至多一，在零点取一。定义

```math
C_u(x)=\sum_{y=1}^{u-1}\psi_X(x-y/u),
```

其中 $\psi_X$ 是 $\psi(Xx)$ 的周期化。对每对 $u,p$ 插入

```math
\boxed{
F_{u,p}(V/u)\,
\omega\left(A\log\frac{pV}{uW'}\right)
1_{\delta\equiv-p/u\bmod M}\,C_u(x) C_p(z) .} \qquad (2)
```

把加权的完整和除以 $M^2VW'$，对 $V,W'\ge1$ 求和，再带原权 $\gamma_u\overline{\gamma_p}$ 合计。所得复数与 (1) 取实部前的差为 $O((H/M)B^{-5.30})$。

先看层 $f=Mt$，写 $V=tv,W'=tv'$。由 [Kıral 与 Nakasuji 式 (5.8) 及其矩阵乘积](https://arxiv.org/pdf/2001.01936#page=19)， $g_{33}$ 在该代表上等于 $y_3$。换代表不改变其模 $M$ 的值。[定理 5.10 的证明](https://arxiv.org/pdf/2001.01936#page=21)中， $x,z$ 的既约分母为 $v,v'$，两个分子与 $y_3$ 都独立于最后的求和变量。因此该求和仍给出因子 $Mt$ 并要求

```math
v'+v y_3\equiv0\pmod{Mt},\qquad
p+u y_3\equiv0\pmod M .
```

第二个条件来自 (2)。相减得到

```math
pV-uW'=Mk,\qquad t\mid k . \qquad (3)
```

事实上 $pv-uv'=v(p+uy_3)-u(v'+vy_3)$ 是 $M$ 的倍数。当 $k=0$，由 $u,p$ 互素得 $V=hu,W'=hp$。圆周窗要求两端分数与目标完全相等，因为它们各在同一网格上，网格长度远小于 $X$。于是 $t=h$。此时 $y_3\equiv-p/u\bmod Mh$ 唯一，(2) 中的两个圆周因子、比值窗和指示函数均为一，留下 (1) 的全部分子。

## 非零差只需数两次小误差

固定 $u,p$，在 $V/u\asymp Y$ 的一个倍比段上， $1\ll Y\ll Z$， $W'/p\asymp Y$。由实比值窗，

```math
0 < |k|\ll N_Y=\frac{Q^2Y}{MA},\qquad
E_Y=\frac{Q^2Y}{X}.
```

有 $N_Y=o(Q)$。对固定 $k$，(3) 中的网格对沿 $(u,p)$ 平移，至多 $O(Y)$ 对。给定网格对，层号 $t$ 只需取 $|k|$ 的约数。对命中的分子写 $x=c/v,z=c'/v'$，选择相距最近的实数代表，令

```math
e=u t c-yV,\qquad e'=p t c'-y'W' .
```

二者绝对值均为 $O(E_Y)$ 且都是 $t$ 的倍数。又有

```math
p e\equiv-yMk\pmod u,\qquad
u e'\equiv y'Mk\pmod p .
```

所以两个误差均非零，且各自确定目标分子，再由原式确定网格分子。每层至多 $O((E_Y/t)^2)$ 对。模 $Mt$ 的辅助单位至多有 $t$ 个，因为模 $M$ 已指定。每个带因子 $Mt$，这两个重数正好被误差的整除条件抵消。对所有层合计至多 $B^{o(1)} M E_Y^2$，即使 $v,v'$ 与 $Mt$ 有公因子也成立。

使用 $|F_{u,p}(V/u)|\ll Y/J$，合计至多 $O(QH)$ 个素数对，误配总量至多

```math
B^{o(1)}QH N_Y Y\cdot M E_Y^2
 \frac{Y/J}{(MQY)^2}
=B^{o(1)}\frac HM\frac{N_Y E_Y^2}{QJ}.
```

最大端的中心指数依次为 $75.21,10.38$，故最后的比值指数为 $75.21+2(10.38)-85-16.3=-5.33$。在给定邻域内仍小于 $-5.31$，足够吸收约数和倍比段损失。

## 仍需证明的估计

现在只需对插入 (2) 的完整和证明 (1) 的预算。右下角模 $M$ 在该群上乘法相容，指示函数可用一维特征平均。代价转到了实比值窗和两个圆周窗。下一步分离这些权并核对平移长度、系数范数和实频率。这里没有假设任何带这些权的谱界。

[RatioCutoff.lean](../lean/RatioCutoff.lean) 的 `B33.rc_line`、`B33.rc_multiple`、`B33.rc_error`、`B33.rc_unique`、`B33.rc_points`、`B33.rc_mass`、`B33.rc_total`、`B33.rc_budget` 核验比值直线、整除、两个误差的同余代数、唯一性、重数、归一化及指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RatioCutoff.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。分层、计数与解析归约未形式化，完整命题未证。
