# 先对每个右除数取绝对值的移位估计

**第 289 轮，2026-12-16。** 在[上轮](288-band-circle.md)的范围内，可以同时缩小例外集、扩大左权，并在减平均之后让每个右除数独立选取符号。方法是把整个右除数留在[第 215 轮](215-sparse-shifts.md)的移位内和。以下是纸面估计。

## 逐除数的结论

记 $N\le n\le2N$， $L=\log(2N)$， $U=(2N)^{1/16}$，固定

```math
7/16 < s < 64/103-3/32,\qquad e_s=2s-15/16 .
```

标记 $q$ 为 $N^{7/16}< q\le (2N)^s$ 的素数。预给左权 $F_n(m)$、标记权 $\gamma_n(q)$，其关于 $n$ 的总变差（含首值）分别至多 $L^K\tau(m)^K,L^K$。给定任意区间 $J$，置

```math
D_j(n,J)=\sum_{1\le m < n}F_n(m)
 \sum_{q\in J}\gamma_n(q)
 \left(\mathbf1_{qj\mid n-m}-\frac1q\mathbf1_{j\mid n-m}\right).
```

对每个固定 $A,\epsilon>0$ 有

```math
\boxed{
\#\left\{n:\sup_J\sum_{j\le U}|D_j(n,J)|>NL^{-A}\right\}
\ll_{s,K,A,\epsilon}N^{\max(0,e_s)+\epsilon}.}
\qquad (1)
```

这里和下文只计 $[N,2N]$ 内的整数。 $e_s < 0$ 时右边可改为对数幂。 $s=0.510$ 给出 $0.0825+\epsilon$。由下文同一个证明，上轮式 (1) 的例外数也能改用这里的界。存在两个区别。

* (1) 中的左权可直接给在整数上，未要求分成标记和商。每个 $n$ 可对各 $j$ 任选相位，但 $J$ 对这些 $j$ 相同。
* 用真实计数时，必须补回所减的平均。上轮的两种右权都可以。一般不能在补回以后仍逐个 $j$ 取绝对值。

## 变化只留在内组

任取一批目标整数，对每个 $n$ 选好 $J$ 和 $|c_n(j)|\le1$。这包括取到 (1) 左边上确界的选择。对 $F_n(m)$ 和 $\gamma_n(q)$ 分别按时间 $n$ 作有限傅里叶展开。除去相应的变差上界后，第 $t$ 个系数有共同包络 $O(1/(1+|t|))$。事实上循环变差至多为原变差的两倍，乘 $1-e(t/(N+1))$ 后移一位求差即可，零频直接估计。用同样的区间展开把 $q\in J$ 的门槛留给 $n$，付出的总质量只是对数幂。故只须一致处理固定左权 $F(m)$ 和固定标记权 $\gamma(q)$，逐目标的标量相位可在外面保留。**不分离 $c_n(j)$。**

写正整数上的右列为

```math
B_n(v)=\sum_{q,j}\gamma(q)c_n(j)
 \left(\mathbf1_{qj\mid v}-q^{-1}\mathbf1_{j\mid v}\right),
\qquad 1\le v\le2N ,
```

其余取零。固定 $n_0$ 和 $R$ 个不同非零移位 $z=n-n_0$，取任意区间 $I_z$。若 $R\ge N^{e_s+\sigma}$，其中 $\sigma>0$ 固定，则有某个 $\delta>0$ 使

```math
\sum_z\left|\sum_{v\in I_z} B_{n_0+z}(v+z)
      \overline{B_{n_0}(v)}\right|
\ll RN^{1-\delta}.
\qquad (2)
```

当 $e_s < 0$ 时可取 $\sigma < -e_s$，因而单个非零移位也适用。

## 为什么所有小分母消失

对每个移位先交两列的正支集，在每对模数的计数中减去区间长度乘完整周期平均。按[第 69 轮](069-twin-marker.md)的有限展开，每个既约分母 $d$ 的系数是

```math
A_n(d)=\sum_{q,j}\frac{\gamma(q)c_n(j)}{qj}
       (\mathbf1_{d\mid qj}-\mathbf1_{d\mid j}).
```

若 $d\le N^{7/16}$，每个括号都为零。所有 $d$ 均有 $|A_n(d)|\ll L^{O_K(1)}/d$，按 $qj$ 的唯一表示、 $d\mid j$ 的调和和即得。因 $z\ne0$，平均的模长至多

```math
L^{O_K(1)}\sum_{d>N^{7/16}}\frac{(d,z)}{d^2}
\ll L^{O_K(1)}\tau(|z|)N^{-7/16}.
```

这是用 Ramanujan 和的界 $|c_d(z)|\le(d,z)$。四个乘积中只要有一侧是 $q^{-1}\mathbf1_{j\mid v}$，计数减密度逐对至多为常数，合计 $O(N^{s+1/8}L^{O_K(1)})$。只剩两侧都取 $qj$ 的计数减密度。

## 两个外变量仍可平滑放宽

取任意有界的移位相位。按第 215 轮用宽度 $N^{1-\eta}$ 平滑区间，删去两模公因子 $g>N^\eta$ 的贡献， $\eta$ 充分小。删去部分中 $g\mid z$，给定 $g$，实际项按 $g\mid v$ 与两侧约数界至多 $N^{1+o(1)}/g$，密度按最小公倍数求和有同一上界。两个端部用整数约数界和密度的绝对值和。小公因子只来自两短除数。

固定 $g$，移位模除以 $g$ 后写成 $qa$，固定模约成 $w$， $(qa,w)=1$。切倍比段 $q\asymp P,\ a\asymp D,\ w\asymp W$。记 $H=PDW/(N/g)$。泊松零频已扣，非零频 $0 < |k|\le HN^{2\eta}$ 的相位为

```math
e_w\big((z/g)k\overline{qa}\big),\qquad e_w(x)=\exp(2\pi i x/w).
```

若截点小于一就只需估计尾部。关键在于新系数 $c_{n_0+z}(ga)$ 只依赖 $z,a$，可放在内和。固定列的系数（含 $c_{n_0}$）合入 $w$，标记权只依赖 $q$。故以 $q,w$ 为外变量作柯西后，仍能将这两个变量平滑放宽到整数，平方预算为 $PWD^2 R^2$。无需给随 $z$ 变化的右除数权付出分离代价。

具体地，按[第 217 轮](217-above-root.md)第一行与第 215 轮，两个内变量 $a_i=c d_i$， $c=(a_1,a_2)$，通分后的差为

```math
\Delta=(z_1/g)k_1d_2-(z_2/g)k_2d_1.
```

完全碰撞用非零乘积的约数界，除以预算后为 $H/(DR)$ 乘可任意小的幂次损失。非零差完成外变量 $q$ 后的零频相对量为 $H^2/W$ 乘同类损失。其余逐对固定内变量，用该轮的单指标谱估计。设 $x,y,u$ 为 $PD,W,D$ 的指数， $h=x+y-1$，略去 $O(\eta+1/L)$ 偏差。只用

```math
x,y\le s+1/16,\qquad x-u\le s,\qquad u\le1/16 .
```

三项相对指数分别满足

```math
\begin{aligned}
 h-u-\log_N R &\le-\sigma,\\  2h-y &\le 3(s+1/16)-2 < 0,\\  2h+u-(x+y-u)/2+(y-x)_+/2+7(1+h+u)/64
 &\le (103/32)(s+3/32)-2 < 0 .
\end{aligned}
```

没有使用 $q>\sqrt n$。小损失与求和 $g\le N^\eta$ 的代价由严格余量支付，得到 (2)。

## 共同例外集与真实右权

令 $\mathcal E$ 是所考察的例外集， $R=|\mathcal E|-1$。若满足 (2) 的大小条件，所有向量 $m\mapsto B_n(n-m)$ 的内积矩阵每行绝对和至多 $NL^{O_K(1)}+O(RN^{1-\delta})$，对角用约数矩。按[第 214 轮](214-signed-exceptions.md)对同一个集合用此行和界，乘以 $\sum_m|F(m)|^2\ll NL^{O_K(1)}$，再按分离系数的总质量在平方和范数中合计，得到

```math
|\mathcal E| N^2 L^{-2A}\ll N^2 L^{O_K(1)}(1+R N^{-\delta}).
```

大 $N$ 时吸收含 $R$ 的项，便只有对数幂个例外。若大小条件不满足，直接用其门槛，取 $0 < \sigma < \epsilon$ 即得 (1)。

对上轮的 $S(n)$，仍先去 $v>B$，比较项逐目标消去。中心项按上轮把 $q\in H_p\cap D_a$ 提前分离， $p$ 区间也用有限傅里叶展开。每个固定频率的左权在 $pa=m$ 上合并后有要求的变差界。右侧两个参数再怎样随目标变化，也只改变 $c_n(j)$。在上面的共同集合论证中直接合计这些展开即可，不对各频率分别选择例外集。这样上轮两种真实右权都有 (1) 的例外数，且不必给斜率作网格。左商各值的绝对和同样先截尾再合并。若去掉真实计数的分离要求，则任意左整数权仍有中心项的结论。

## 严格核验范围

[ShiftBands.lean](../lean/ShiftBands.lean) 的 `B33.shift_vanish`、`B33.shift_expand`、`B33.shift_masses`、`B33.shift_fourier`、`B33.shift_small`、`B33.shift_band_nums` 核验小分母整除等价、展开、逐项平方合计、循环差分、短模误差和指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ShiftBands.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。谱估计与例外集结论未形式化。下一步检验固定列也移入部分因子时，完全碰撞与非零频能否同时省幂。尚不能指定某个偶数不在例外集中。
