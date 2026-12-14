# 两侧短除数一起放入平方

**第 12 轮，2026-12-14。** [第 11 轮](011-inverse-fourth-moment.md)把一侧短除数与泊松频率放在一起，得以消去整个中间标记相关。这一轮两侧都保留短除数，用经典 Weil 界控制模数变化。在靠近对角的区域，两个素数的共同上限可以推到 $n^{27/56-\varepsilon}$。离开对角还可向上延伸。

## 可删去的区域

记 $X=n^{7/16},U=\lfloor n^{1/16}\rfloor,B=\lfloor n^{1/3}\rfloor$， $C(a)=\sum_{d\mid a,\ d\le U}\mu(d)$。固定 $0<\delta<1/32$，对素数 $p,q$ 设

```math
\mathcal R_\delta=\{(p,q):p>q>X,\quad pq\le n^{1-\delta},
\quad pq^{5/2}\le n^{27/16-\delta}\}.
```

则任意联合权 $|\omega_{pq}|\le n^{o(1)}$ 都满足下列纸面估计

```math
\left|\sum_{(p,q)\in\mathcal R_\delta}\omega_{pq}
\left(\sum_{\substack{a,b>B\\pa+qb=n}}C(a)C(b)
-\frac n{pq}K(U,n)\right)\right|
\ll n^{1-c(\delta)},
\qquad (1)
```

其中 $c(\delta)>0$， $K(U,n)=\sum_{d,j\le U,\ (d,j)\mid n}\mu(d)\mu(j)(d,j)/(dj)$。因此可以逐对选择相位，控制括号内差值的绝对值之和。由[第 5 轮](005-kernel-decay.md)，即使乘以 $\log p\log q$，主项合计仍为 $o(n)$。

合并[第 11 轮式 (2)](011-inverse-fourth-moment.md)，将较大的标记放在左侧，得

```math
F(n)=2\sum_{\substack{p>q>X\\(p,q)\notin\mathcal R_\delta}}
\log p\log q
\sum_{\substack{a,b>B\\pa+qb=n}}C(a)C(b)+o(n).
\qquad (2)
```

相等标记需 $p\mid n$，按 $p\mid pa$ 计数，代价至多 $n^{1+o(1)}/X$。式 (2) 仍须在每个大偶数上证单边下界。第一条切线来自对角计数，第二条来自非对角估计。两者的交点在 $(\log_n p,\log_n q)=(13/24,11/24)$，这里指取 $\delta=0$ 的极限。两条边上均未宣称节省。

## 从两个除数到一个同余类

区域中 $p,q\le n^{9/16-\delta}$，删去 $a,b>B$ 的限制只改动 $pa$ 或 $qb$ 不超过 $n^{9/16+1/3}$ 的项。合并频率后各项由约数界控制。按[第 11 轮](011-inverse-fourth-moment.md)取 $\eta=\delta/100$，用相同的 $\psi(pa/n)$ 平滑两端，代价 $O(n^{1-\eta+o(1)})$。主项的同一改动由绝对调和和控制。

展开两侧 $C$，原除数写为 $gd,gj$，其中 $g$ 为其最大公因子。两素数互异且都大于 $U$，故 $(pd,qj)=1$，有解要求 $g\mid n$。置 $z=n/g$。余下正整数 $k,l$ 满足

```math
pd k+qj l=z,\qquad k\equiv z\overline{pd}\pmod{qj}.
```

在 $k$ 上作泊松求和，零频为 $z\widehat\psi(0)/(pdqj)$，乘两侧 $\mu$ 后求和给出 (1) 的光滑主项。傅里叶变换取负号。按上端点 $P,Q,D,J$ 分别对 $p,q,d,j$ 分倍比区间。只计与支集相交的块，因此

```math
PQ\ll n^{1-\delta},\qquad PQ^{5/2}\ll n^{27/16-\delta},
\qquad Q>X,\qquad D,J\le U/g.
\qquad (3)
```

标记对的区间和区域限制都保留在 $\omega_{pq}$ 上。记 $H=PQDJ/z$， $T=H n^{2\eta}$。由[第 7 轮的尾估计](007-dense-rectangle.md)，只计 $1\le |h|\le T$，不足一则跳过。非零频块为

```math
\frac1H\sum_{p,q}\omega_{pq}
\sum_{d,j,h}\mu(gd)\mu(gj) f_{d,j,h,q}(p)
e_{qj}(zh\overline d\,\overline p),
\qquad (4)
```

其中 $e_v(t)=\exp(2\pi i t/v)$， $(d,j)=1$，且

```math
f_{d,j,h,q}(x)=\frac{PQDJ}{xdqj}\widehat\psi\left(\frac{hz}{xdqj}\right).
```

这一权在 $[P/2,P]$ 上有界，总变差 $O(n^{2\eta})$，理由与第 11 轮相同。

## 两个不同模数下的相位差

对 (4) 的 $(p,q)$ 用柯西。外系数平方和至多 $PQ n^{o(1)}$。内和模平方求和中， $q$ 仍取素数，将 $p$ 放宽到区间内的整数 $x$，每个内项自带 $(x,qj)=1$ 限制。原有的 $p$ 都满足该限制，因此是非负放大。记所得平方和为 $\mathcal E$。

展开后令 $a_i$ 为 $d_i$ 模 $qj_i$ 的逆元，置

```math
v=qj_1j_2,\quad
A=z(h_1j_2a_1-h_2j_1a_2),\qquad
\Delta=h_1j_2d_2-h_2j_1d_1 .
```

两个单位条件等价于 $(x,v)=1$。相位差写成 $e_v(A\bar x)$，并且

```math
A d_1d_2\equiv z\Delta\pmod v.
\qquad (5)
```

这里第一个逆元只需模 $qj_1$，乘 $j_2$ 就可提升，另一个同理。两短除数不必在对方的模数下可逆。特别地 $(A,q)\mid(z\Delta,q)$。

若 $\Delta=0$，两个带符号的三因子乘积相等。固定乘积后，每侧前两个正因子可从它的绝对值的约数中选出，剩下的带符号因子随之确定。因此至多有 $DJT n^{o(1)}$ 对，贡献至多 $PQDJT n^{o(1)}$。

## 非对角与完成求和

若 $\Delta\ne0$，对 $x$ 作分部求和。用 [Pascadi 引理 3.7 中的 Weil 界和 Ramanujan 界](https://arxiv.org/pdf/2304.11696#page=10)，对区间 $I\subset[P/2,P]$ 有

```math
\left|\sum_{x\in I,\ (x,v)=1} e_v(A\bar x)\right|
\ll n^{o(1)}\left(\sqrt v+\frac{P}{v}(A,v)\right).
\qquad (6)
```

具体地，沿用[第 11 轮式 (5)](011-inverse-fourth-moment.md)的区间展开。非零频 $k$ 上完全和的模长至多 $\tau(v)\sqrt{v(k,A,v)}$，几何权给出 $1/|k|$。按 $(k,v)$ 分组，正频率的额外和至多 $\sum_{s\mid v}s^{-1/2}(1+\log v)$，负频率同样。零频用 $|K_v(0,A)|\le(A,v)$。此处不能将零频的公因子直接丢去。

因 $\sqrt v\le\sqrt Q J$，且由 (5)

```math
\frac{(A,v)}v\le\frac{(A,q)}q\le\frac{(z\Delta,q)}q,\qquad
\sum_{Q/2 < q\le Q}\frac{(z\Delta,q)}q
\ll\tau(|z\Delta|)\le n^{o(1)},
```

固定六个内变量后，(6) 可直接对 $q$ 求和。最后一个界即使将 $q$ 放宽到整数也成立。 $A$ 可以依赖 $q$，但 $z\Delta$ 与 $q$ 无关。计入变差及对角，得到

```math
\frac{\mathcal E}{PQ}
\le n^{2\eta+o(1)}
\left(DJT+(DJT)^2\left(\frac1Q+\frac{\sqrt Q J}P\right)\right).
```

## 三个指数和公因子

将柯西外因子与 $1/H$ 乘回，按原目标 $n$ 归一化。因 $PQDJ/H=n/g$，(4) 的模长除以 $n$ 再平方，至多为

```math
\frac{n^{6\eta+o(1)}}{g^2}
\left(\frac H{DJ}+\frac{H^2}Q+
\frac{H^2\sqrt Q J}P\right).
\qquad (7)
```

代入 (3)，三项分别满足

```math
\begin{aligned}
\frac H{g^2DJ}&=\frac{PQ}{gn}\ll g^{-1}n^{-\delta},\\ \frac{H^2}{g^2Q}&=\frac{(PQ)^2D^2J^2}{Qn^2}\ll g^{-4}n^{-3/16-2\delta},\\ \frac{H^2\sqrt Q J}{g^2P}&=\frac{PQ^{5/2}D^2J^3}{n^2}\ll g^{-5}n^{-\delta}.
\end{aligned}
```

特别地，若直接比较 $H/(DJ)$ 与一，会多出正因子 $g$，这不足以给出所需的逐块结论。按 $n$ 比较使该因子被 $g^{-2}$ 吸收。对 $g\mid n$ 与各倍比块求和只损失 $n^{o(1)}$，故 (1) 可取 $c(\delta)=\eta/2$。

## 严格核验的范围

[TwoMarkers.lean](../lean/TwoMarkers.lean) 中 `B33.lift_two_phases` 核验 (5)，`B33.triple_fiber` 核验给定正乘积的三元组数上界，`B33.two_marker_budget` 核验 (7) 的三组归一化指数。按[第 1 轮环境](001-signed-overlap.md)运行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/TwoMarkers.lean
```

三条定理只使用 `propext`、`Classical.choice`、`Quot.sound`。Weil 界仅用于纸面推导。解析组合和原命题仍未形式化。
