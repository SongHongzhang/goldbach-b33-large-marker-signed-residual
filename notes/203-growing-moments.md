# 把左商配平到对数阶矩

**第 203 轮，2026-12-16。** [上一轮](202-local-residues.md)的同一组小区间和双素数参考族，可以配平随 $n$ 增长的阶数。结果使一批**左商上的频率**能直接取绝对值后删除。频率须先乘左标记和左除数，不能把删除区域直接当成原题的宽弧。

## 正参考权与频率结论

固定 $A,B,K>0$。沿用上一轮 $L=\log(2n)$， $\eta=L^{-D}$， $I=(T,(1+\eta)T]$， $U_I,B_I$ 及完整区间条件。记 $m=\lfloor L\rfloor$， $x_t=(t-T)/(\eta T)$。可取充分大的固定 $D$ 和正参考权 $c_I(t)\asymp1$，使上一轮式 (2) 仍成立，且对

```math
 F_I(t)=\mathbf1_{U_I}(t)-c_I(t)\mathbf1_{B_I}(t)
```

同时有

```math
 \boxed{\displaystyle\sum_{\substack{t\in I\cap\mathbb N\\ t\equiv u\pmod h}}
 F_I(t)x_t^j=0,\quad
 1\le h\le L^A,\quad u\bmod h,\quad 0\le j\le m.}
 \qquad (1)
```

置 $\mathrm e(v)=\exp(2\pi i v)$。对任意固定 $H>0$，

```math
 \left|\sum_{t\in I\cap\mathbb N}F_I(t)\mathrm e(\beta t)\right|
 \ll_H n^{-H}
 \quad\text{若}\quad
 \left|\beta-\frac uh\right|\le\frac{L^B}{T},\qquad 1\le h\le L^A .
 \qquad (2)
```

这里 $u$ 可为任意整数。证明分三步。

## 两个经验分布

记 $N=|U_I|$， $M=|B_I|$。对任一族，把每个 $x_t$ 赋相同质量，总质量为一。对任意 $0\le x\le1$，两者在 $[0,x]$ 的质量均为

```math
 x+O(\eta),\qquad N\asymp M\asymp \eta T/L .
 \qquad (3)
```

对 $B_I$，固定 $\ell$，把 $b$ 的素数计数换成对数积分。长度为 $x\eta T/\ell$ 的前缀与全段用同一密度 $1/\log(T/\ell)$，相对全段的变化为 $O(\eta)$，端点误差可取任意次对数节省。

对 $U_I$，沿用[第 201 轮](201-rough-section.md)的 $D_\theta(v)$，但直接对短段作调和积分。对 $T\le X\le(1+\eta)T$，得到

```math
 \#\{T < t\le X:P^-(t)>n^\theta\}
 =\frac1{\log n}\int_T^X D_\theta([u])\,du+O_J(TL^{-J}).
```

确实，[第 164 轮](164-signed-endpoint.md)逐素数位置替换时，乘回整数大小的权在每个区间的变差为 $O(T)$，可取任意 $J$。重复素数用平方尾。此处 $0.35\le v\le0.38$，可跨第八项的起点，但每个能跨起点的项都含至少七次正部幂，仍一致 Lipschitz。由第 201 轮的积分递推，密度有一致正下界。以 $D_\theta([T])$ 替换后即得 (3)，其中先定 $D$ 再取 $J>2D+3$。

对模数不超过 $L^{2A}$ 的非主特征，两族任意前缀上的特征和除以**全段**族大小均为 $O_J(L^{-J})$。上一轮固定除最大素因子外所有位置的证明只需改变一个端点。于是对任一有界变差的检验函数 $f$，未扭曲平均与 $\int_0^1 f$ 的差为 $O(\eta V(f))$，非主扭曲平均为 $O_J(L^{-J}V(f))$，其中 $V(f)=\sup|f|+{\rm Var}(f)$。

## 用正交多项式避免高阶矩求逆的损失

令 $P_j$ 为勒让德多项式，取 $p_j(x)=\sqrt{2j+1}P_j(2x-1)$。给出所用界的推导。由

```math
 P_j(v)=\frac1{2^j j!}\frac{d^j}{dv^j}(v^2-1)^j
```

分部积分 $j$ 次，低阶矩为零。首项系数为 $(2j)!/(2^j(j!)^2)$，用 $\int_{-1}^1(1-v^2)^j dv=2^{2j+1}(j!)^2/(2j+1)!$ 得平方积分 $2/(2j+1)$。前一积分由一次分部积分递推，相邻比为 $2j/(2j+1)$。故 $p_j$ 在 $[0,1]$ 正交归一。

对 $j>0$，将 $f=(v^2-1)^j$ 的等式 $(v^2-1)f'=2jvf$ 求导 $j+1$ 次，得勒让德方程。于是

```math
 \frac{d}{dv}\left(P_j^2+\frac{1-v^2}{j(j+1)}(P_j')^2\right)
 =\frac{2v}{j(j+1)}(P_j')^2 .
```

两端的量均为一，故 $|P_j|\le1$。至多有 $j$ 段单调区间，常数项单计。对 $i,j\le m$，有 $\sup|p_j|\ll L^{1/2}$， $V(p_j)\ll L^{3/2}$， $V(p_i p_j)\ll L^2$。

取上一轮的本原特征族 $\mathcal X$，令向量 $v(t)$ 的坐标为 $\chi(t)p_j(x_t)$，共 $O(L^{2A+1})$ 个。用上一轮的

```math
 G=\frac1M\sum_{t\in B_I}v(t)v(t)^*,\qquad
 d=\frac1M\left(\sum_{t\in U_I}v(t)-\frac NM\sum_{t\in B_I}v(t)\right).
```

由 (3) 后的变差界和本原特征的唯一性， $G-{\rm Id}$ 与 $d$ 的每个元素均为 $O(\eta L^2)$。取 $D>2A+5$，矩阵最大绝对行和小于一半。解 $Gz=d$ 得 $\max |z_i|\ll\eta L^2$。因此共轭对称的实权

```math
 c_I(t)=N/M+v(t)^*z=N/M+O(\eta L^{2A+4})
```

一致为正。所有矩逐特征精确匹配。用单位群正交和多项式换基即得 (1)。把常数权修正成此权对实际长支只花 $O(nL^C\eta L^{2A+4})$，其中 $C$ 与 $D$ 无关，因为对固定外参数各段互不相交，按上一轮整段约数矩放大即可。故选 $D$ 足够大后仍有上一轮式 (2)。不需要把矩阵解分离后送入谱估计。

## 在真实整除展开中删除频率

写 $\gamma=\beta-u/h$。提出 $\mathrm e(\gamma T)$，对 $\mathrm e(\gamma(t-T))$ 作 $m$ 阶泰勒展开。每个多项式项乘 $\mathrm e(ut/h)$ 后都由 (1) 删除。因 $|\gamma(t-T)|\le L^{B-D}$，取 $D>B+3$，余项绝对值至多为

```math
 (2\pi L^{B-D})^{m+1}/(m+1)!\le L^{-2m}
```

对充分大 $n$ 成立。乘回 $O(T)$ 的绝对质量，得到 (2)。

对上一轮的 $N_R[F,z]$ 作[光滑反演](184-smooth-projection.md)。将光滑变量记为 $j_0$，其大于 $E$ 的尾仍可删除，因为权有界、完整段不重叠。此时实际模数为 $b_0=qWaj_0$，剩余截点和系数都不看段内的 $t$。使用精确恒等式

```math
 \mathbf1_{b_0\mid n-pVt}
 =\frac1{b_0}\sum_{k\bmod b_0}\mathrm e(-kn/b_0)\mathrm e(kpVt/b_0).
```

凡 $kpV/b_0$ 满足 (2) 的频率，全部合计仍有任意次幂节省，因为外参数个数及绝对权至多为 $n$ 的固定次幂。这个节省只指删除频率一步，原来的截段及反演误差仍按 $O_K(nL^{-K})$ 计。

余下必须在同一个 $n$ 上保留 $\mathrm e(-kn/b_0)$ 估计。不同右模数可能给出相同或相近的左商频率，下一步先检查这两种情况。原题的 $S_0$ 及其它区域仍在。

## 核验范围

[GrowingMoments.lean](../lean/GrowingMoments.lean) 核验勒让德能量的导数代数、变差所需乘积界、归一化、修正与正性、有限多项式消项、余项及频率尺度。按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/GrowingMoments.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化，完整冻结命题未证。
