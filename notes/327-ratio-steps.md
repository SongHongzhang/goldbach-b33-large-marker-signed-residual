# 沿小模数平移一条长边

**第 327 轮，2026-12-16。** [上轮](326-ratio-targets.md)只留下稀疏的例外整数。这里给出一条仍针对指定整数的充分条件。两条长边分开，沿其中一条作小模数的整数倍平移。这样在小模数上两个输入完全相同，在大素数上又能排除短分数重合。以下是纸面归约。

## 直接移动整条边的代价

在中心尺度 $B=n^{1/176}$ 上，三边长约为 $B^{40},B^{40},B^{32}$，模数约 $R=B^{96}$。把其中一条或两条边的乘积 $t$ 并到 $\pm nt/w$ 中，设移出长度积为 $T$，剩余长度积为 $Y$。只取单位， $T\ll B^{80}$，不同 $t$ 在固定模数下仍不同，表示数至多为约数级。剩余边的区间最大均方可在[第 300 轮](300-conductor-mean.md)中将空位设为一。于是对 $t$ 逐个取绝对值再用上轮式 (2)，界为

```math
B^{o(1)}\sqrt{YT/R}=B^{8+o(1)} .
```

与不移出变量得到的上界相同。即使只对任意选出的模数与 $t$ 的配对求和，若总对数至多 $R T_0$，直接用第 300 轮与柯西也只给 $B^{o(1)}\sqrt{YT_0/R}$。它能控制 $T_0/T\le B^{-16-\delta}$ 的稀疏部分。下面保留同一模数内的相位。

## 固定权的相关和

令 $r=qj$，仍取[第 303 轮](303-rational-residue.md)的模数、符号和真实分母， $b=\pm n/w$。按倍比段固定 $X,Y,N,Q,J$，这里 $Y$ 改指第二条长边。以 $B$ 为底的 $X,Y,N,q,j,r$ 指数分别与 $40,40,32,85,11,96$ 相差至多 $\eta\le0.0001$。取固定非负光滑窗 $W$ 支于 $[1/2,5]$，在 $[1,4]$ 上至少为一。设

```math
K^*_{r}(z)=\mathbf1_{(z,r)=1}K_r(z),\quad
P=\lfloor B^{0.03}\rfloor,\qquad
F_s(m)=\sum_{N\le l\le Ns} K^*_r(blm),\quad 1\le s\le4 .
```

令 $m_u=x(y+ju)$， $1\le u\le P$。先取 $E_r(y)=1$，也可用下面给出的删项。定义

```math
C_r=\frac1{P^2}\sum_{u\ne v}
\sum_{x,y} W(x/X)W(y/Y)E_r(y)
\int_1^4\Re\left(F_s(m_u)\overline{F_s(m_v)}\right)\,ds .
```

两短变量展开后的权恰为 $4-\max(l,l')/N$，其中 $N\le l,l'\le4N$。它不依赖于原来逐模选取的光滑权。只须对某个 $\delta>0$ 在可缩小的中心邻域证明

```math
\boxed{\frac1{QJ}\sum_{q,j}\frac{XY}{r^2} C_r\ll B^{-\delta}.} \qquad (1)
```

只需上界，求和取给定尺度的全部允许模数，可只限所需的模数集合。若用全体，下面的非负平方允许先加入其余模数，再扣除全体对角。

## 为什么能去掉逐模光滑权

先完整保留三个变量，不限制窗口约数。原来的三份光滑权改记为 $V_1(x/X),V_2(y/Y),V_3(l/N)$，支于 $[1,4]$，一阶导数和函数上界至多为固定对数幂。逐模选择支集长度时，先按三边的倍比段分组，常数倍变化已包含在这个区间内。写原和为 $S_r$。由

```math
V_3(l/N)=-\int_1^4 V_3'(s)\mathbf1_{l\le Ns}\,ds
\qquad(N\le l\le4N)
```

可以使用同一组前缀。由[第 306 轮](306-mixed-cuts.md)的原单位行上界，

```math
\sum_{x\asymp X,\,y\asymp Y}|F_s(x(y+ju))|^2
\ll B^{o(1)}(XYN+N^2\sqrt r)\le
 B^{0.001+o(1)}\frac{r^2}{XY}. \qquad (2)
```

这是因为乘积的表示数为约数级，且 $jP\ll Y B^{-28}$。单行估计中的 $XYN^2/\sqrt r$ 也被第一项吸收。式 (2) 可用在任一固定倍数的正支集上，包含 $u=0$。

对各 $u$ 在 $S_r$ 内把 $y$ 换成 $y+ju$，再平均。把 $V_2((y+ju)/Y)$ 换回 $V_2(y/Y)$，逐点误差至多为 $B^{-28+o(1)}$，用 (2) 和柯西，和的误差小于 $r B^{-27}$。若从平均里删去至多 $B^{35.1}$ 个 $y$，再用 (2)，损失至多为

```math
r B^{0.0005+o(1)}(B^{35.1}/Y)^{1/2}\ll rB^{-2}.
```

这两次估计都在对平均取平方之前。现在对 $x,y,s$ 用柯西，插入上界窗，得到

```math
|S_r|^2\ll r^2 B^{-4}+
B^{o(1)}XY\sum_{x,y}W(x/X)W(y/Y)E_r(y)
\int_1^4\left|\frac1P\sum_{u=1}^P F_s(m_u)\right|^2 ds.
```

平方的非对角就是 $C_r$。由 (2)，乘 $XY/r^2$ 后对角只花 $O(B^{-0.028})$。合计并用柯西，(1) 即给 $\sum_{q,j}|S_r|/r^2$ 固定幂次节省，因为 $r\asymp QJ$。选足够小的原始 $\varepsilon$ 使所有段落在邻域内。按第 303 轮合计分母，减去[第 302 轮](302-divisor-window.md)的窗口约数部分，就得到 (R)。

## 两个模数上的斜率

设 $v>u,\ z=y+ju,\ h=v-u$，于是 $y+jv=z+jh$。有贡献时 $(z,j)=1$。模 $j$ 两个长乘积都等于 $xy$，单位条件也相同。模 $q$ 则 $x$ 可逆。若两列短变量给出的斜率在乘上绝对值不超过 $B^7$ 的非零整数后重合，则有

```math
a l z\equiv c l'(z+jh)\pmod q,\qquad 0 < |a|,|c|\le B^7 .
```

两边绝对值之和小于 $q$，故为整数相等。于是 $z\mid c l'h$，与 $0 < |c l'h| < z$ 矛盾。这已经排除相反斜率。不同小模数间的斜率不在这个检验内。

还可选用以下 $E_r$。只要某对 $v>u$ 在 $(y,j)=1$ 时满足

```math
a z\equiv c(z+jh)\pmod q,\qquad 0 < |ac|\le B^{79.9},
```

就令 $E_r(y)=0$，其余取一。若为整数相等，则 $z\mid ch$，且 $|a|\ge|c|$，故 $z^2\le |ac|h^2$，不可能。此处约去 $j$ 直接影响指数。

若差为非零的 $kq$，按 $|a|\asymp A,|c|\asymp C$ 分段。设 $A\ge C$。则 $0 < |k|\ll AY/q$，固定 $c,k$ 后， $z$ 整除 $cjh+kq$。此数非零，否则 $q\mid cjh$，而所有因子均为模 $q$ 单位。故至多有约数级种 $z$。若 $C>A$，固定 $a,k$，改用 $z+jh\mid kq+ajh$。每对平移的总数至多为 $B^{79.9+o(1)}Y/q$，再乘 $P^2$ 仍小于 $B^{35.1}$。因此两种 $E_r$ 都可用于 (1)。不需要把粗糙的删项指示并入泊松光滑权。

下一步先取 $E_r=1$，令 $y$ 沿模 $j$ 的类变化，检查能否在模 $q$ 上同时利用两个变量 $x,y$ 与平移平均。特别要分别计算模 $j$ 的零频和非零频，不把共同坐标当作两份独立样本。

[RatioSteps.lean](../lean/RatioSteps.lean) 的 `B33.steps_short`、`B33.steps_cancel`、`B33.steps_coprime`、`B33.steps_expand`、`B33.steps_prefix`、`B33.steps_sign`、`B33.steps_ranges` 核验整除消元、约分后乘积下界、复数平方展开、前缀权、符号和尺度余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RatioSteps.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
