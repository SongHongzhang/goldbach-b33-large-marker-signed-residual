# 第一次平方中相同的小模数

**第 455 轮，2026-12-17。** [第 449 轮](449-mixed-pairs.md)把相同小模数的整组频率平凡估计。这里对它们做一次完整相关，得到一个可用于[上轮](454-split-factors.md)分子平均的稀疏集结论。不同小模数之间的两项仍超出预算。

## 一个改进的二阶和估计

取 $B^{84.99999}\le q\le B^{85.00001}$ 为素数， $1\le J\le B^{11}$， $B^{36}\ll D\ll B^{56.01}$， $1\le K\le B^{40.1}$。取 $j\asymp J$ 的平方自由数， $b$ 是共同单位， $|\beta_{jk}|\le1$。按第 449 轮的记号写

```math
 S=\sum_{d\asymp D}\alpha_d
 \sum_{j,k}\beta_{jk}\mathcal K_{qj}(bd/k),
 \qquad 0<|k|\ll K,\quad (k,qj)=1,
 \qquad E=D^{-1}\sum_d|\alpha_d|^2 .
```

二阶和在非单位处仍取通常的值。则

```math
 \boxed{\frac{|S|^2}{(DJK)^2}\ll B^{o(1)}E
 \left(\frac1{JK}+\frac1{qJ}+\frac{\sqrt q}{D\sqrt J}
 +\frac{\sqrt q}{D}+\frac{\sqrt{qB^{11}}}{D^{3/4}K^{1/2}}\right).}
 \qquad (1)
```

前三项只来自相同小模数。这里刻意不合并，以区分两次平方各自的损失。

先对 $d$ 用柯西，提出 $DE$，用光滑正权放宽另一份平方。不同小模数的估计正是第 449 轮的后两项。该轮截频和碰撞所需的两个比值都 $\ll J^2/D$，第一次截频长度 $\gg q/D$。在新范围内 $K^{3/2}/\sqrt q\le B^{17.66}$，故第二个公因子分段时开方仍可放宽到 $B^{11}$。单素数的倒数能量界仍适用，因 $K\ll B^{40.1}$。

## 模数相同，频率可以不同

固定 $j$，记 $N=qj$。在两个频率 $k,v$ 的相关中，对 $d$ 作模 $N$ 的泊松。对 $p\mid N$，局部参数为 $A=b/((N/p)^2k)$ 和 $C=b/((N/p)^2v)$，局部加性频率为 $t=h/(N/p)$。展开两个二阶和后，正交条件为

```math
 A/x-C/y+t=0,\qquad x,y\ne0 .
```

$t=0$ 时 $x-y=(1-C/A)x$，故局部完整相关为 $p-1$ 或 $-1$，前者恰当 $k\equiv v\bmod p$。 $t\ne0$ 时换成 $z=A+tx$，相位为 $(z-A-C+AC/z)/t$，去掉 $z=0,A$，按[第 441 轮](441-prime-pair-phase.md)至多为 $2\sqrt p+1$。所以非零整数 $h$ 的完整相关模长至多 $B^{o(1)}\sqrt N\sqrt{(h,N)}$。乘回变换权后由

```math
 \frac DN\sum_{h\ne0}\sqrt{(h,N)}(1+|h|D/N)^{-2}
 \ll\sum_{a\mid N}a^{-1/2}\ll B^{o(1)}
```

知非零频率每对至多花 $B^{o(1)}\sqrt N$。

整数零频在 $k=v$ 时至多花 $O(D)$。否则 $|k-v|< q$，所以大素数处只付一，小模数处至多付 $j$，整项至多花 $O(D/q)$。把 $JK$ 个相同频率和 $O(JK^2)$ 个一般频率对代入，除以 $(DJK)^2$ 前为

```math
 \ll B^{o(1)} DE\left(JKD+JK^2(D/q+\sqrt{qJ})\right).
```

这就得到 (1) 的前三项。

## 两次缩短之后的范围

回到[第 451 轮](451-neighbourhood-arcs.md)的邻域及其分子平均估计。写 $x,y,t_0$ 为大素数、小模数和乘积尺度的 $B$ 指数。先考虑 (1) 中 $E\ll B^{o(1)}$。令整除变量 $u\asymp U=B^s$， $47\le s\le56.01$，删点修正和容斥因子 $r\asymp B^a,m\asymp B^c$。代入 (1) 时

```math
 D=U/m,\quad J\asymp B^y/(rm),\quad
 \log_B K=s+x+y-t_0+\eta+o(1).
```

$\eta>0$ 可任意小。 $J$ 不足一按一计。因 $s\le56.01$ 有 $K\le B^{40.1}$。令 $p_0=s-(x+y)/2-3(a+c)/2$。与第 451 轮相同， $p_0$ 已计入所有缩短因子的数目。开方并乘回公共因子后，前三项的相对指数分别为

```math
 \begin{aligned}
 p_0-(y-a-c+s+x+y-t_0)/2 &< -16,
 \\ p_0-(x+y-a-c)/2 &< -39,
 \\ p_0+(x/2-(y-a-c)/2-s+c)/2 &< -1.49 .
 \end{aligned}
```

另两项分别小于

```math
 1.256-1.5a-c,\qquad 1.004-1.5a-9c/8. \qquad (2)
```

以上均略去 $O(\eta)+o(1)$。特别地，在中心 $s=56,a=c=0$ 时不同模数的两项指数为 $1.25,1$。相同模数不再是主要障碍。这个分项结论是平方上界中的贡献，未将原和分成五个独立的线性和。

## 可扣去的稀疏整除项

在第 454 轮式 (1) 中，任取固定的 $u$ 子集 $\mathcal U$，在每个倍比段内满足

```math
 \#\{u\asymp U:u\in\mathcal U\}\ll B^{o(1)} U B^{-2.6}.
```

只保留这些 $u$，其余 $x=t/u$ 不筛选，所得向量记为 $p_{\mathcal U}$。则在第 451 轮的加权平均下有

```math
 \boxed{\mathcal A(S(p_{\mathcal U}))\ll B^{-0.03}.} \qquad (3)
```

确实，先如第 451 轮分离逐模尺度与权。新窗宽度固定为 $1/T$，在实积分中改变 $T$ 时用 $T_0$ 作坐标，尺度比同时进入窗及 $a_d$ 的归一化。具体地， $T a_d(y)$ 是原三边和乘拉马努金和，令 $y=\lambda y_0$ 后相位为 $\mathrm e(y_0t/T_0)$，只须对 $\psi(\lambda y_0)$ 分离尺度。筛选 $u$ 与此交换。合并 $d=uv$ 的权及固定阶导数至多 $B^{o(1)}$，由 $a_d$ 的导数界与 $1/v$ 合计即可。 $u\le B^{47}$ 逐项估计。其余经[第 450 轮](450-squarefree-arcs.md)两次展开后， $u=md$。即使所有留下的 $u$ 都是 $m$ 的倍数，也有

```math
 E\ll B^{o(1)}\min(1,B^{c-2.6}).
```

这里只限制第一份柯西平方的支集，光滑放宽的是另一份。于是 (2) 还可减去 $(2.6-c)/2$，两项分别至多为 $-0.044,-0.296$。合计即得 (3)。例如可取含某个平方因子 $h^2$ 且 $h\ge B^{2.6}$ 的所有 $u$，只需合计 $O(U/h^2)$。

这里另从完整的 $p$ 出发，不预先筛掉 $t$ 有窗口约数的项。先去掉 $u\le B^{53.3}$ 的所有项，用第 451 轮相同的平均项证明即可。再去掉 $u$ 自身有窗口约数的项，使用上轮在 $u$ 上选约数而把 $|x|$ 整体留在外侧。最后在余下 $u$ 中按 (3) 去掉上述大平方因子。这个顺序始终保留对 $x$ 的完整平滑求和。尚未控制其余分子平均、新窗分子差及其他窗外点。下一步检验不同小模数处的第二次平方能否利用两对频率的共同乘积。

[EqualModuli.lean](../lean/EqualModuli.lean) 的 `B33.bemqz_zero`、`B33.bemqz_pole`、`B33.bemqz_count`、`B33.bemqz_equal`、`B33.bemqz_cross`、`B33.bemqz_sparse` 核验零频关系、换元、计数系数、相同及不同模数的预算与稀疏段余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/EqualModuli.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
