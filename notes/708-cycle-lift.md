# 固定中心代表后的频率对数

**第 708 轮，2026-12-20。** [第 707 轮](707-smooth-lift.md)的每条边留下一个中心代表 $`s`$。固定 $`q,h,s`$，记 $`N_u(s)`$ 为满足下列条件的有序对数，

```math
 0<|r|,|r'|\le K_*,\quad r\ne r',\quad r\equiv r'\pmod g,\quad
 (rr',gu)=1,\quad A(r'-r)\equiv Cghrr's\pmod{qu}.
```

沿用 $`b=A/C`$ 的共同有理表示，$`K_*\ll_\circ K`$ 为共用上限。分子、分母、行在模 $`qu`$ 下是单位，$`(g,qu)=1`$，$`u\asymp L`$。只看 $`|s|<q/2`$，故有解时 $`s\ne0`$。以下先移出少量行，得到

```math
 \boxed{
 N_u(s)\ll_\circ 1+\frac{K^{3/2}}{\sqrt{qug}},\qquad
 \frac1L\sum_u N_u(s)\ll_\circ
 \frac1L\left(1+\frac{K^{3/2}}{\sqrt{qg}}\right).
 } \qquad (1)
```

中心两式右端的指数分别为 $`12,6.5`$。第二式的 $`s`$ 与 $`h`$ 对所有 $`u`$ 共用。两式都允许再加原来对频率的限制。

## 从原和排除零商

若 $`n_h=(A(r'-r)-Cghrr's)/q=0`$，必有 $`h\mid A(r'-r)`$。在原和中先按每个素数移出

```math
 |h|/(h,A)\le 2K_* .
```

写 $`h`$ 为 $`A`$ 的正因子乘有符号短整数，故移出行数至多 $`O_\circ(K)`$。按[第 697 轮](697-phase-lens.md)原四元组的单侧柯西，移出项平方至多 $`O_\circ((K/H)B^{-p-0.10+\nu})`$。由第 513 轮参数及第 688 轮，$`d>45.88,\ \kappa\le40.02,\ \nu<4.62`$，因此达标。这里仅借用移出估计，仍用第 707 轮的位置表。若某一位置已由其他筛选移出，只计一次。保留子集不增加该轮的正矩阵上界。

第 705 轮可使全部频率不同。对每条保留边有 $`g\mid n_h`$，且 $`n_h`$ 为非零多项式高度整数。于是整圈的同一个 $`u`$ 必须满足

```math
 u\mid \gcd_j |n_{h_j}/g|.
```

给定任一条边的数据，只可能有约数级个 $`u`$。这一步对整圈只能计一次。再把相位同余除以 $`Cgr_jr_{j+1}`$ 后沿圈求和，倒数差相消，得 $`qu\mid\sum_j h_j s_j`$。没有声称后一个整数非零。

## 公因子与短有理逼近

令 $`d_1=(s,u),\ m=qu/d_1,\ c=gd_1`$。由同余与单位条件，$`c\mid r'-r`$。写 $`v=(r'-r)/c`$。先模 $`qu`$ 约掉单位 $`g`$，再约掉 $`d_1`$，得到

```math
 rr'\equiv z v\pmod m,\qquad z=A/(Ch(s/d_1)).
```

这里 $`s/d_1`$ 与 $`u/d_1`$ 互素，也与 $`q`$ 互素。取

```math
 T=\left\lfloor\frac1{d_1}\sqrt{\frac{qu}{Kg}}\right\rfloor .
```

由 $`x-\kappa-\ell-\gamma>33`$ 及 $`d_1\le u`$，有 $`1\le T<q`$，取整只损常数。将 $`0,z,\ldots,Tz`$ 的模代表放入 $`T`$ 个等长区间，取同区间两项之差，可取 $`1\le b_1\le T`$ 及 $`|a_1|\le m/T`$，使 $`a_1\equiv b_1z\bmod m`$。特别地 $`q\nmid a_1`$。

于是

```math
 b_1rr'-a_1v=m j,\qquad
 |j|\ll_\circ T K^2/m+K/(cT)\ll_\circ K^{3/2}/\sqrt{qug}.
```

$`d_1`$ 在两项中都消去。固定 $`j`$ 后，

```math
 (cb_1r-a_1)(cb_1r'+a_1)=c^2 b_1 m j-a_1^2 .
```

右端模 $`q`$ 非零，且有多项式高度。任取其一个有符号因子就确定两端，得到 (1) 第一式。对于第二式，仅保留模 $`q`$ 的同余和模 $`g`$ 的差条件，上述证明以 $`u=1`$ 进行。每个所得频率对再由非零商给出约数级个小分母，最后除以 $`L`$ 即得。

有限核对取 $`A=C=1`$，$`q=1009,2003,3001`$，$`(u,g)`$ 取 $`(5,2),(6,5),(7,3),(10,3),(15,2),(22,5)`$，$`h=53,59,61`$，$`K_*=K=24`$。按条件枚举 1,630 个合格元组，其中 492 个满足 $`d_1>1`$。逐一检查零商排除、整除、逼近及因式分解，仅核有限样本。下一步估计循环中每个位置落入指定中心代表集合的总费用。

[CycleLiftB.lean](../lean/CycleLiftB.lean) 的 `B33.bcyclelift_factor`、`B33.bcyclelift_edge`、`B33.bcyclelift_window`、`B33.bcyclelift_count`、`B33.bcyclelift_center` 核验两因子分拆、零商整除、全窗余量、逼近尺度与中心计数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/CycleLiftB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
