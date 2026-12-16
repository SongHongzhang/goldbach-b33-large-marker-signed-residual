# 用乘法特征控制长指标矩阵的平方误差

**第 423 轮，2026-12-17。** [上轮](422-edge-covariance.md)按短指标方向投影。现在回到[第 339 轮](339-prime-shear.md)，直接在另一素数的坐标上投影。取 $R=1$，所有 $f_q=0$，令

```math
 1\le P\le B^{41.7},\quad H=Q/j,\quad U=Q^2/(PT),\quad
 C=b/(j^2P),\quad E=B^{-5.07}.
```

这里 $T$ 是原三边乘积， $B^{16.299}\le U\le B^{58.0005}$。在不伸缩时，[第 419 轮](419-gap-band.md)逐项控制矩阵元再按行求和会超出预算。以下改为估计所有矩阵元的平方和。

## 完整的乘法变换

模奇素数 $v$。对不同单位 $a,b'$ 及任意乘法特征 $\chi$，有

```math
 \left|\sum_{z\ne0}\chi(z)\mathcal K_v(az)\mathcal K_v(b'z)\right|\ll\sqrt v . \qquad (1)
```

平凡特征时补上零点得到负一，见[第 418 轮](418-reciprocal-shift.md)。其余将两个核内变量写成 $x,rx$，先对 $z$ 再对 $x$ 求和。令 $\tau(\chi)=\sum_{z\ne0}\chi(z)e_v(z)$，得到

```math
 \frac{\tau(\chi)^2}{v}
 \sum_{r\ne0}\chi(r)\overline{\chi}((ar+b')(1+r)).
```

特征零处取零，两个退化点在相应的原始求和中也消失。由正交， $|\tau(\chi)|^2=v$。若阶为 $l>1$，取多项式 $r(ar+b')^{l-1}(1+r)^{l-1}$，有三个不同根，零根为单根。提出首项系数后用[乘法特征的 Weil 界，附录定理 5](https://page.mi.fu-berlin.de/szabo/PDF/SubgraphsPNG.pdf#page=35)，上界为 $2\sqrt v$。

## 在短区间上合计整张矩阵

固定允许素数 $v$，令 $I$ 为 $|c|\le H$ 的全体整数， $L=|I|$。取 $0 < |m|\le U B^{0.01}$，列数为 $J$。构造

```math
 F(c,m)=\mathcal K_v(-Cc/m),\qquad
 \Delta=F^{\ast}F-L\,{\rm Id}.
```

断言

```math
 \boxed{\|\Delta\|_{\rm HS}^2
 \ll J^2 H+J Q^{3/2}\log^2 Q\ll H^2 U B^{-15.96}.} \qquad (2)
```

把 $I$ 的指示函数在模 $v$ 上写成 $\sum_h w_h e_v(-hc)$。于是 $\sum |w_h|^2=L/v$， $\sum |w_h|\ll\log v$。第 418 轮的乘积变换给出

```math
 \Delta_{mn}=-1+\sqrt v\sum_{h\ne0} w_h
 e_v\left(-\frac C h\left(\frac1m+\frac1n\right)\right)
 \mathcal K_v\left(\frac{C^2}{mn h^2}\right).
```

常数负一来自全部频率的共同减项，因 $0\in I$。它的平方和仅 $J^2$。其余展开平方，对 $k=h$ 或 $k=-h$ 用 Weil 界逐点控制，按 $v\sum |w_h|^2$ 合计得 $O(J^2 H)$。

若 $k\ne\pm h$，两个指数相除后分解为仅含 $m$ 和仅含 $n$ 的相位。二阶和的乘积只依赖 $1/(mn)$，参数 $C^2/h^2,C^2/k^2$ 不同。故对 $m,n$ 的双和至多 $O(J\sqrt v)$。确实把两份相位在非零域上零延拓，用乘法群的变换，乘积卷积的算子范数由 (1) 控制，两份向量的范数均为 $\sqrt J$，所用整数模 $v$ 互异。这部分合计至多 $O(Jv^{3/2}\log^2 v)$，得到 (2)。

## 另一素数坐标上的投影

对每个 $v$，允许按数据选定一个作用在 **行坐标** $c$ 上的秩至多 $d$ 的正交投影 $\Pi_v$。切到只保留另一素数的行也可以，把投影零延拓。对任意模长至多一的对角阵 $D$ 有

```math
 \|\Pi_v DF\|_{\rm HS}^2\le Ld+\sqrt d\,\|\Delta\|_{\rm HS}.
```

因为 $D^{\ast}\Pi_v D$ 是秩至多 $d$ 的正压缩，迹配对由 $FF^{\ast}$ 最大的至多 $d$ 个特征值之和控制，再用 $F^{\ast}F$ 和柯西。这里 $D$ 与投影均不随 $m$ 变化。

取任意权 $w(v/Q,p/Q,m/U)$，在前两个变量的固定邻域内光滑，所有固定阶导数在第三个变量上快速衰减。把 $F$ 的每项乘此权，其中 $p=v+jc$，只需保留允许的异素数行。上述投影界仍成立到常数倍。确实对第二变量作光滑延拓及傅里叶展开，每项给出行调制与列权，列权上界可对频率求和。原矩阵加权后的平方和也有 $O(HU)$ 上界，逐列用衰减即可。

## 两种可删除的项

记 $c=(p-u)/j$， $x=u/Q,\ y=p/Q,\ z=m/U$。用 $d_{\rm old}=Pm$ 代入第 339 轮式 (2)，取

```math
\begin{aligned}
 L_m(u,p)&=\gamma_u\,w_1(x,y,z)\mathcal K_u(-Cc/m),\\[2pt]
 R_m(p,u)&=\gamma_p\,w_2(y,x,z)\mathcal K_p(-Cc/m),\\[2pt]
 w_1(x,y,z)\overline{w_2(y,x,z)}
  &=(xy)^{-1/2}\widehat W(z/(xy)).
\end{aligned}
```

这里可把对 $z$ 的光滑单位分解按整数单位区间分段。也可令 $w_2=(1+z^2)^{-1}$，其余给 $w_1$。后者只需平方可积衰减和列权有界，已足够。第二端对应 $F$ 中差商 $-c$ 和列 $-m$。只在同类不同素数上定义，按行投影也只操作这些坐标。因[第 337 轮](337-prime-gap-trace.md)及第 339 轮，乘回 $Q/U$ 前需要控制

```math
 \Re\sum_{m,u,p}L_m(u,p)\overline{R_m(p,u)}
 \ll QHUE .\qquad (3)
```

这是充分条件，原对角相对代价 $1/U$，频率尾部仍可忽略。由 (2) 对所有行合计，得到两种删选。

- 若各行投影秩至多 $UE^2$，投影部分的总模平方为 $O(QHUE^2)$。可将任一端或两端替换为各自的正交补，改变 (3) 左边至多 $O(QHUE)$。这是分别用一次柯西。
- 若各行投影秩至多 $UE$，每端投影部分的总模平方为 $O(QHUE)$。此时只可直接删去两端**同时**投影的项，不能据此删去一端投影、另一端取补的交叉项。

在中心 $P=1$ 时两种维数的指数分别为 $47.86,52.93$，在最大伸缩时为 $6.16,11.23$。若把 $c$ 补到完整周期，只得 $O(Qd)$ 的单行投影界，对应的允许维数都要再除以 $j$ 的量级。

下一步把两端看成同类有序素数对上的两族向量，交换两个端点。用 (2) 先去掉使单行算子范数过大的列方向，再检验两族内积矩阵的四次迹，分开重复顶点与四个不同素数。

[PrimeProjection.lean](../lean/PrimeProjection.lean) 的 `B33.pmpr_ratio`、`B33.pmpr_char`、`B33.pmpr_pair`、`B33.pmpr_pm`、`B33.pmpr_off`、`B33.pmpr_cross`、`B33.pmpr_scales` 核验比值换元、特征参数、相位分离、相反频率、迹误差与两种投影预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/PrimeProjection.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
