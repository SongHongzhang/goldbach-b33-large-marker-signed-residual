# 公因子一起平方的任意非零移位估计

**第 292 轮，2026-12-16。** [第 216 轮](216-below-root.md)先固定公因子，对两枚标记的上端要留出超过任意固定对数幂的倍数。现在把[第 44 轮](044-mixed-diagonal.md)的四因子等积计数用于任意非零移位。碰撞只需对数幂，且可同时保留外标记对和内除数对的联合权。以下是纸面推导。

## 行绝对值估计

令 $L=\log(2N),\ U=(2N)^{1/16}$。取整数 $1\le |z|\le2N$，取任意实区间 $I$，只计 $v,v+z\in[1,2N]$ 的整数。对素数 $p>N^{7/16}$、正整数 $i\le U$ 写

```math
D_{p,i}(v)=\mathbf1_{pi\mid v}-p^{-1}\mathbf1_{i\mid v}.
```

任取 $|b_{ij}|\le1$，同一组权用于所有标记对。对 $1\le Z\le N$ 有绝对常数 $\delta>0$ 使

```math
\boxed{
\sum_{\substack{p,q>N^{7/16}\\ pq\le Z}}
\left|\sum_{i,j\le U} b_{ij}
\sum_{v\in I} D_{p,i}(v)D_{q,j}(v+z)\right|
\ll N^{1-\delta}+\sqrt{NZ}\,L^{45/2}.}
\qquad (1)
```

两个标记都是素数，可相等。主项已经在中心化中消去。与第 44 轮的反射计数相比，这里的移位可以远小于积分尺度，且允许任意子区间。

## 密度、删项和平滑

把 $I$ 先与两份正窗相交。对每对模数从计数中减去区间长度乘整周期密度。由[第 289 轮](289-shift-bands.md)的有限展开，单个 $D_{p,i}$ 在既约分母 $d$ 上的系数为

```math
\frac{\mathbf1_{d\mid pi}-\mathbf1_{d\mid i}}{pi}.
```

非零时 $p\mid d$。不同素数的分母集合不交，故密度为零。包括同素数在内，所有密度的绝对值合计也有界

```math
\sum_{d>N^{7/16}}(d,z)
 \left(\sum_{\substack{p,i\\ d\mid pi}}\frac1{pi}\right)^2
\ll L^2 \tau(|z|)N^{-7/16}.
```

这里 $p\le N^{9/16}$， $pi$ 唯一确定两因子，使用了 Ramanujan 和的绝对值界。展开后凡带一份标记倒数的项，计数减密度按每对模数至多为常数，代价合计 $\ll N^{11/16} L^2$。只需估计模数 $pi,qj$ 的计数减密度。

固定充分小的 $\eta>0$。删去 $(pi,z)>N^\eta$ 或 $(qj,z)>N^\eta$ 的部分，两侧分别处理。实际计数按 $v$ 或 $v+z$ 被 $z$ 的大约数整除，代价 $O(N^{1-\eta+o(1)})$。密度中固定 $x=pi$，对另一模数 $y$ 用 $\sum_y(x,y)/y\ll L\tau(x)$，再对 $x$ 合计得同样节省。现在 $p,q\nmid z$，故相同标记的两实际同余及密度都为零，可删。两模公因子 $g$ 必须整除 $z$，且 $g\le N^\eta$，只能来自 $i,j$。

选取模长一的外权 $\omega_{pq}$ 吸收绝对值，含乘积限制。用宽度 $N^{1-\eta}$ 在两端内平滑，过短区间直接估计。计数用两整数的约数界，密度用上述公因子和，误差省幂。平滑函数归一至 $v/N$ 后可取总变差有界，第 $k$ 阶导数 $O_k(N^{k\eta})$。因而傅里叶变换的 $O(\min(1,1/|\xi|))$ 界无小幂次损失。

## 同一长度的公因子共用外变量

写 $i=ga,\ j=gb$。对 $p,q,a,b,g$ 分倍比段，尺度为 $P,W,A,B,G$。令

```math
H=GPWAB/N.
```

在 $(pa,qb)=1$ 时对商作泊松，零频即为密度，非零频率 $k$ 的相位为

```math
e_{qb}\left((z/g)k\overline{pa}\right)
```

或其共轭，统一换号即可。提出 $1/H$ 后振幅有 $G/g$ 和各尺度与实际变量之比，均有界。变换自变量为 $kN/(gpqab)$，截至 $0 < |k|\le HN^{2\eta}$，高阶分部积分使尾部省幂。空段略去。

**对所有 $g$ 共用一次分色。** 依[第 71 轮](071-paired-factors.md)给 $a,b$ 的素因子分两色，补偿至多 $\tau(a)\tau(b)$，使任一份 $a$ 与另一份 $b$ 互素。 $p,q$ 的限制不依赖于 $g$， $g\mid z$、 $b_{ga,gb}$ 及短除数的公因子限制都留在内和。对 $p,q$ 用柯西，第二因子平滑放宽至整数，保留 $(pa,qb)=1$。平方预算为 $PW(GAB)^2$，因为 $PWGAB/H=N$。

## 完全碰撞只花对数幂

两份变量记为 $g_i,a_i,b_i,k_i$， $i=1,2$。置

```math
c=(a_1,a_2),\ d=(b_1,b_2),\ r=[a_1,a_2],\ s=[b_1,b_2],\quad
\ell=[g_1,g_2],\ D_i=(a_i/c)(b_i/d).
```

通分后的差为

```math
e_{sq}\left((z/\ell)\Delta\overline{rp}\right),\qquad
\Delta=(\ell/g_1)k_1 D_2-(\ell/g_2)k_2 D_1 .
```

因 $z\ne0$，零差恰为

```math
k_1 a_2 b_2 g_2 = k_2 a_1 b_1 g_1 .
```

两频率同号，模长可比。在 $\max(|k_1|,|k_2|)\asymp V$ 内，共同乘积的绝对值 $m\ll VABG$。按第 44 轮，计入分色补偿后，每一侧的表示数至多为 $\tau_6(m)$，即六个有序正因子的乘积表示数。因此组数至多

```math
2\sum_{m\ll VABG}\tau_6(m)^2\ll VABG L^{35}.
```

两份变换共给 $O(\min(1,H/V)^2)$。倍比合计 $V$ 得到 $O(HABG L^{35})$。这个上界直接用于平方的碰撞部分，没有按 $g_1,g_2$ 另付次数。计入两个外因子和 $1/H$ 后，每块的碰撞代价为

```math
\ll\frac{\sqrt{PW}}{H}\sqrt{PW\,HABG L^{35}}
=\sqrt{NPW}\,L^{35/2}.
```

五个尺度至多付 $O(L^5)$， $PW\ll Z$，得到 (1) 的第二项。

## 非碰撞保留真实移位的大小

此处才固定 $g_1,g_2$。用[第 141 轮](141-period-reflection.md)的任意移位尺度和第 71 轮的双内组估计。设

```math
H'=H\ell/G,\qquad D=AB/(cd),\qquad
M_{\ast}=Ws/P,\quad V_{\ast}=H'D.
```

计重时把频率改成 $(\ell/g_i)k_i$，放宽到长度 $O(H'N^{2\eta})$ 的整段。第 71 轮的短差平方界仍可用于这两段，因为是对非负表示数的上界，且改后的频率确定原频率。平滑权仍用原 $k_i$ 分离。这里 $(rs,z/\ell)\le N^{4\eta}$，由四个短因子的删项条件即得。又 $H'/(AB)=\ell PW/N\ll N^{2\eta}$，故短差计数的 $1+H'/D$ 至多损失 $O(cd N^{2\eta})$，谱大筛的长度比 $V_{\ast} /(rs)\ll N^{2\eta}$。

完成 $p$ 后的贝塞尔参数由

```math
M_{\ast}V_{\ast} |z|/\ell\asymp (Ws)^2r\, |z|/N
```

确定。两段缩短的负幂由第 71 轮的平方根吸收，余下小移位代价 $(2N/|z|)^{7/64}$。大移位矩中的 $|z|/\ell$ 可向上放宽至 $|z|$。固定 $g_1,g_2$ 的次数、 $H'$ 与 $H$ 的比及水平公因子都只费 $N^{O(\eta)+o(1)}$，仅在此处使用这种损失。

具体地，记 $x,y,u,v_0$ 为 $PA,WB,AB,B$ 的指数， $\beta=\min(1,\log_N|z|)$。忽略小损失后 $x,y\le5/8,\ x+y\le9/8,\ u\le1/8,\ v_0\le1/16$。由上述两轮，完成后的零频与其余谱项相对平方预算的指数至多

```math
\begin{aligned}
2(x+y-1)-y+v_0&\le-3/16,\\ \frac{\max(x,y)+y}{2}+\frac32u-1+
\frac{7\beta}{128}+\frac{(\beta/2-2u)_+}4+
\frac{7(1-\beta)}{64}&\le-9/128 .
\end{aligned}
```

取 $\eta$ 充分小，非碰撞省固定幂次，得 (1)。

## 平方根下方的共同例外集

给定[第 291 轮](291-short-bands.md)的左整数权 $F_n$，固定 $A,K>0$。存在 $D,C$，使除 $O(L^C)$ 个整数 $n\in[N,2N]$ 外，同时有

```math
\sup_{\gamma,c}
\left|\sum_{m < n}F_n(m)
\sum_{\substack{N^{7/16}< q\le\sqrt N/L^D\\j\le U}}
 \gamma(q)c(j)D_{q,j}(n-m)\right|\le NL^{-A}.
\qquad (2)
```

这里 $m\ge1$， $|\gamma(q)|,|c(j)|\le L^K$，两组都可逐目标任意选定，须保持乘积形式。对任意两目标的右列作内积，在 (1) 取 $Z=N/L^{2D}$，选相应的乘积权并归一化。非对角每项为 $O(N^{1-\delta}L^{4K}+NL^{45/2+4K-D})$。对角按约数矩。左权按第 289 轮的时间展开，选 $D$ 足够大后用同一集合的行和界，得到 (2)。第 291 轮的逐除数双区间同样可以分离。对第 288 轮的两种真实商权，仍须用该轮的分离左权逐点消去完整平均。

[PoolGcd.lean](../lean/PoolGcd.lean) 的 `B33.pool_identity`、`B33.pool_quad`、`B33.pool_ratio`、`B33.pool_spectrum`、`B33.pool_short` 核验碰撞交叉相乘、四元组的粗约数界、共同尺度、非碰撞指数及短模代价。精细六因子矩用第 44 轮的纸面证明。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/PoolGcd.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化。(2) 仍有对数幂个例外。下一步要检查原题给定目标上的左权能否通过变换产生多份不同移位。
