# 用判别式的波动方程估计近重根质量

**第 374 轮，2026-12-17。** [上轮](373-wall-pair.md)得到单位尺度的谱定位。现在区分根间距为常数量级与真正趋于零两种情形。固定 $n$、指标 $U$ 和对数坐标下的光滑紧支函数 $f$，写 $T=T_{\tau,U}$。记

```math
p=a/\tau,\quad q=c/(i\tau),\quad
\Delta=p^2+4q+\frac{4p^3+18pq}{\tau}-\frac{27q^2}{\tau^2}.
```

存在足够小的固定 $\kappa>0$，取 $L=\kappa\log\tau$。当 $\tau$ 足够大时，

```math
\boxed{\int_{\Delta\le L^{-2}}|Tf|^2\,d\varpi\ll_{n,f} L^{-1}.}
\qquad (1)
```

## 判别式是实数

置 $\mu_j+k=i\theta_j$， $3k=i\tau$。由[幺正谱的参数形式](https://arxiv.org/pdf/1410.5106#page=9)（BBM 式 (3.1)），三个 $\theta$ 为实数，或一实数与一对共轭复数。它们是实多项式

```math
z^3/\tau-z^2-pz+q
```

的根，判别式正是 $\Delta=\tau^{-4}\prod_{j < l}(\theta_j-\theta_l)^2$。所以 (1) 包含所有非温参数及所有重根。若两根为 $x\pm iy$，第三根为实数 $z$，则分子为 $-4y^2((x-z)^2+y^2)^2$。在上轮三个根均离相应中心至多 $\sqrt\tau$ 的集合上，温谱中两近根的间距至多 $1/(2L)$ 时也落在 (1) 中。其余集合已有任意次幂衰减。

## 移动支集的代价

令 $b=e^L$。下文所用的 $g$ 支集在 $|x_j|\le L+C_f$，各个所需固定阶导数均为 $O_f(b^{C})$， $C$ 可随阶数改变。对这类函数有

```math
\|Tg\|_2^2=\|g\|_2^2+O_{n,f}(\tau^{-1}b^{C_1}).\qquad (2)
```

这里右端常数也依赖有限个导数界。说明一致性的理由如下。

* 恢复未扭曲的 BBM 输入时多乘 $y_1y_2$，它和逆均至多是 $b$ 的固定幂。由[第 368 轮](368-ratio-probe.md)，长元 $D_1D_2,\sqrt{PQ}\ll_n b^4$。故模数个数、有限和长度、两参数和逆、原积分变量绝对值均有固定幂界，正的尺度变量亦有逆界。在[第 366 轮](366-twisted-kernel.md)的坐标中， $1+r^2=(1+y^2)P/Q\le P$。故 $e^{X^2},e^{Y^2}$ 均有固定幂界。逆变换在零附近光滑，在其外由显式根式和有理运算可见有限阶导数仍有固定幂界。紧支振幅和所需有限阶导数的积分因而也有此界。由二次相位公式，每一长元花费至多 $\tau^{-1}$ 乘固定幂。这里傅里叶绝对矩只需再作有限次分部积分。
* 支集平移后不能继续丢掉短元。由[第 365 轮](365-weyl-sign.md)，短元参数满足 $A^2\gg_f b^{-3}$，而两处的参数平方均为常数乘正整数的负三次幂。因此只剩固定幂个模数。按 [BBM 式 (2.4)](https://arxiv.org/pdf/1410.5106#page=4)，记 $P=1+x_1^2$， $Q=P+x_2^2$。由 $Ay_1,y_2$ 的范围及第二组的第二坐标得 $Q\ll b^{C}\sqrt P$，故两实变量也有固定幂界。取共轭的那一组的坐标比除以另一组的坐标比，得到 $A^2 y_2^{-3}(P/Q)^{3/2}$。扭曲相位对 $\log y_2$ 的导数恒为 $-\tau$，交换输入坐标时反号。分部一次即够，其余相位的导数只花固定幂。

加上原样保留的对角，得到 (2)。

## 先积分再限制谱区

上轮的两个测试端算子除以相应常数后为

```math
P_\tau=-i(\partial_1-\partial_2)+A(\partial)/\tau,\quad
Q_\tau=-\partial_1\partial_2+B(\partial)/(i\tau).
```

把判别式中的 $p,q$ 换成这两个算子，按原顺序复合。得到

```math
\Delta Tg=T\left[-(\partial_1+\partial_2)^2g+\tau^{-1}R_\tau g\right],
```

其中 $R_\tau$ 是有限个固定微分算子的有界线性组合，系数为势函数的多项式。只需展开第一项平方并加四倍第二项，余下每项至少带一个 $\tau^{-1}$。

写 $e=(1,1)$， $g_s(x)=(f(x+se)+f(x-se))/2$， $u(s)=Tg_s$。逐谱在有限时间内微分，得到

```math
u''+\Delta u=r_s,\qquad u'(0)=0,\qquad
\sup_{0\le s\le L}\|r_s\|_2\ll_{n,f}\tau^{-1}e^{C_2 L}
```

因为 $r_s=\tau^{-1}T R_\tau g_s$，适用 (2)。用核 $K(s)=(1-\cos((L-s)\sqrt\Delta))/\Delta$，满足 $K''+\Delta K=1$，且右端点函数值与导数均为零。负参数用双曲函数，零点用连续值。积分 $(u'K-uK')'=r_sK-u$ 即得

```math
T\bar g=\frac{\sin(L\sqrt\Delta)}{L\sqrt\Delta}\,Tf
 +\frac1L\int_0^L K(s)r_s\,ds,\qquad
\bar g=\frac1L\int_0^L g_s\,ds.
```

只在 $\Delta\le L^{-2}$ 上除以 $Tf$ 前面的标量 $S$。这里 $S\ge\sin 1$，且 $|K(s)/(LS)|\ll L$。非负参数用 $1-\cos v\le v^2/2$。负参数令 $v=L\sqrt{-\Delta}$，用 $\cosh v-1\le v\sinh v$。因而无需在全谱上估计增长的双曲函数。

由平移重叠， $\lVert\bar g\rVert_2^2\ll_f1/L$，因为两次平移的参数之差有界时才可能相交。用 (2) 和积分三角不等式，(1) 左边的平方根至多为

```math
O_{n,f}\left(L^{-1/2}+\tau^{-1/2}e^{C_1 L/2}
 +L^2\tau^{-1}e^{C_2 L}\right).
```

取 $\kappa$ 足够小即证。甚至在 $\Delta\le-\epsilon^2$ 上， $S^{-1}\ll_\epsilon L e^{-L\epsilon}$，对每个固定 $\epsilon>0$ 有幂次节省。

本结果控制未放大的同端平方。仅有对数节省，不能直接在[三个中心的公式](372-probe-norm.md)中删掉这个集合。下一步扣除精确对角，检查能否利用实际平移向量，在单一中心就消去低阶非对角项。

[WallLimit.lean](../lean/WallLimit.lean) 的 `B33.wl_disc`、`B33.wl_scaled`、`B33.wl_wave`、`B33.wl_pair`、`B33.wl_wr`、`B33.wl_kernel`、`B33.wl_short` 核验判别式、尺度、波动主项、共轭根、分部代数、双曲函数不等式与短元比值。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/WallLimit.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
