# 固定小模数的移位均方

**第 336 轮，2026-12-16。** [上轮](335-inverse-mask.md)式 (5) 把小模数坐标扩充到全部单位。这里将它固定，得到同一归一化下更强的均方估计。核心是一个带小模数权的加法大筛。以下为纸面证明。

## 结论和权的限制

仍取 $X,Y,N,Q,j$ 在 $B^{40},B^{40},B^{32},B^{85},B^{11}$ 附近，指数各差至多 $0.0001$。固定平方自由 $j$ 和模 $j$ 的单位 $b$，令 $T=XYN$， $q\sim Q$ 取素数， $r=qj$。对上轮的 $F$，有

```math
\boxed{\frac1Q\sum_q\frac1{q-1}\sum_{\xi\bmod q}^* |F(\xi)|^2
 \ll B^{o(1)}\frac T{(Qj)^2}\ll B^{-79.999}.}
\qquad (1)
```

大素数核中乘 $\xi$ 的单位可任取，小模数核仍是 $K_j^*(bt/q^3)$。三条边允许逐模选择光滑权，导数界如[第 303 轮](303-rational-residue.md)，尺度固定在共同倍比段内。固定 $q$ 时也可对各 $\xi$ 分别选择这种权。

先取与 $q,\xi$ 无关的权。写 $c_t$ 为 $t=xy l$ 的三边权合计，

```math
P_q(\alpha)=\sum_t c_t K_j^*(bt/q^3)e(\alpha t).
```

只需证明

```math
\boxed{\sum_q\sum_{h=1}^{q-1}|P_q(h/q)|^2\ll B^{o(1)} Q^2 T.}
\qquad (2)
```

确实，令 $C_z$ 为上式一次和在 $t\equiv z\bmod q$ 上去掉加性相位后的系数。各边小于 $q$，故 $C_0=0$。由[第 299 轮](299-merged-weights.md)的乘法变换及加法正交，

```math
\sum_\xi^*|rF(\xi)|^2
=q\sum_z|C_z|^2-\frac{q-q^{-2}}{q-1}|P_q(0)|^2
\le\sum_{h=1}^{q-1}|P_q(h/q)|^2.
```

主特征的变换模平方为 $q^{-2}$，其他均为 $q$。这里能扣去整个加性零频。

## 每个小区间上的格

把 $jh/q=k+u$，其中 $0\le k < j$ 为整数， $0\le u < 1$。分割单位区间为等长的 $\lceil T/j\rceil$ 段，长 $\asymp j/T$。对中心为 $u_0$ 的一段，置

```math
A=Q^2 j/T,\qquad
\Lambda=\left\{\left(\frac dQ,\frac{(v-u_0d)T}{jQ}\right):d,v\in\mathbb Z\right\}.
```

基本平行四边形面积为 $1/A$。每个采样点给出一个有界方框中的格点，取 $d=q,\ v=jh-kq$。令 $\lambda$ 为最大范数下非零格点的最短长度。抽屉原理给 $\lambda\ll A^{-1/2}$，只需在 $1\le d\ll Q/\sqrt A$ 中找 $\lVert u_0d\rVert_{\mathbb R/\mathbb Z}\ll\sqrt A/Q$。这里 $A/j^2>B^{46.99}$，故 $j\lambda\le1$。

## 没有过短格向量时

先看 $\lambda\ge j/A$。固定 $e_0=q\bmod j$ 和 $k$，则 $v\equiv-ke_0\bmod j$。这些格点在一个 $j\Lambda$ 的陪集中，每点至多给出一个 $h,q$，故个数至多为

```math
O\left(\left(1+\frac{A\lambda}j\right)
 \left(1+\frac1{j\lambda}\right)\right)\ll A/j^2 .
```

沿最短向量的平行线计数即可。最短向量是本原的，乘 $j$ 后相邻平行线相距 $\asymp j/(A\lambda)$，线上间距 $\asymp j\lambda$。

令 $a$ 遍历模 $j$ 的类，定义向量和线性形式

```math
Z_a(u)=\sum_{t\equiv a\bmod j}c_t e(ut/j),\qquad
L_{e_0,k}(Z)=\sum_a K_j^*(ba/e_0^3)e_j(ka) Z_a .
```

采样值即 $L_{e_0,k}(Z(u))$。对任意复向量 $Z$，

```math
\sum_{e_0}^*\sum_k |L_{e_0,k}(Z)|^2
=j\sum_a |Z_a|^2\sum_{e_0}^*|K_j^*(ba/e_0^3)|^2
\ll B^{o(1)}j^2\sum_a |Z_a|^2 .
```

对单位 $a$，立方映射的每个纤维至多有 $3^{\omega(j)}$ 个元素，且由乘法变换 $\sum_{z}^*|K_j(z)|^2\le j$。非单位 $a$ 的贡献为零。

在区间 $I$ 上用 $\sup_I|f|^2\ll |I|^{-1}\int_I|f|^2+|I|\int_I|f'|^2$，先对每个线性形式使用，再乘以对应的点数上界。此类区间总贡献至多

```math
B^{o(1)} A\int_0^1
\left(\frac Tj\|Z(u)\|_2^2+\frac jT\|Z'(u)\|_2^2\right)du
\ll B^{o(1)}Q^2 T .
```

因为同一 $a$ 内频率之差为整数，导数只付 $O(T/j)$，且 $\sum |c_t|^2\ll TB^{o(1)}$。

## 出现过短向量时，只完成一条边

若 $\lambda < j/A$，取最短向量，换号后

```math
1\le d\le T/Q,\qquad (v,d)=1,\qquad |v-u_0d|\le j/Q.
```

这里 $d=0$ 不可能，因为第二坐标的最小非零绝对值将是 $T/(jQ)$。令 $a=kd+v$。该段每个点都满足

```math
(a,d)=1,\qquad h/q=a/(jd)+\delta,\qquad
|\delta|\le 1/T+1/(Qd)\le 2/(Qd).
```

记 $s=yl$，只看 $(s,j)=1$。对 $x$ 按模 $jd$ 泊松，周期部分是

```math
K_j^*(bsx/q^3)e_{jd}(asx).
```

光滑部分为 $V_1(x/X)e(\delta sx)$。由于

```math
\frac{jd}X(1+T|\delta|)\ll\frac{jT}{QX}\ll B^{-1.99},
```

非零频可忽略。具体地，第 $m\ne0$ 个光滑变换至多为常数倍的 $X(1+X|m|/(jd))^{-D}$，因为 $|\delta|s\ll B^{-1.99}/(jd)$，任意固定阶 $D$ 可用。对周期部分用平凡的多项式上界即可。

零频的周期平均中写 $x=z+ji$。对 $i\bmod d$ 求和强迫 $d\mid as$，故 $d\mid s$，并有 $(d,j)=1$。所剩

```math
\frac1j\sum_{z\bmod j}K_j^*(bsz/q^3)e_j(a(s/d)z)
\ll j^{-1/2} B^{o(1)} .
```

在每个素因子上由[第 328 轮](328-dual-slope.md)的局部加法变换，未归一化的和是普通二阶 Kloosterman 和减去该素数的倒数，零频时只剩后一项。非零频用 [Weil 界，Harcos 讲义定理 1](https://users.renyi.hu/~gharcos/weil.pdf#page=1)，素数 2 直接计数，最后用中国剩余定理相乘。

光滑积分另给 $O(X(1+T|\delta|)^{-2})$。满足 $d\mid s$ 的 $y,l$ 对至多有 $B^{o(1)}YN/d$ 个，由整倍数计数及约数界即得。故忽略任意小的截尾后，

```math
|P_q(h/q)|\ll B^{o(1)}
\frac{T}{d\sqrt j}(1+T|\delta|)^{-2}.
```

每个 $d$ 只有 $O(jd)$ 个可能的 $a$。每个中心 $a/(jd)$ 处，不同既约点 $h/q$ 间距至少为 $1/(4Q^2)$，故衰减权的平方合计为 $O(1+Q^2/T)$。对这些段一起求和，上界为

```math
B^{o(1)}\sum_{d\le T/Q}jd\frac{T^2}{d^2j}\frac{Q^2}T
\ll B^{o(1)}Q^2T .
```

这证明了 (2)。实际上只用 $x$ 边的光滑性。其余两边可以合成任意与模数 $q$ 无关、支于 $s\asymp YN$ 且至多 $B^{o(1)}$ 的系数。这个范围内 $s < q$ 仍成立。

## 恢复逐模选择的权

在共同的正倍比区间外多留固定宽度，乘上在原支集恒为一的共同光滑窗。各边的变动权在一个更大的固定区间上展开为傅里叶级数，变换到该边的无量纲坐标后，系数统一为 $O_D((1+|m|)^{-D})$ 乘固定对数幂。对每组三个频率先用固定权证明 (1)。上述各界只涉及固定有限阶的窗导数，随三个频率至多多项式增长。选更大衰减阶后，用平方范数的三角不等式与统一系数上界，即可允许系数随 $q,\xi$ 变化。没有将逐模变化的 $c_t$ 直接放进向量正交。

回到上轮固定一组实际权的配对式 (4)，在该式的证明中用 (1) 代替上轮 (5)，便可把连续频率段放宽至 $B^{79.9}$，误差仍为 $O(B^{-0.046})$。直接对每个 $q$ 选定一个 $\xi$ 时，(1) 给出的平方平均预算却是 $B^{o(1)}T/(Qj^2)$，中心指数为正的 5。下一步回到加性频率，在平方平均之前去掉靠近小分母的点，检验剩下的局部线性形式需要多大抵消。

[FiberSieve.lean](../lean/FiberSieve.lean) 的 `B33.fiber_pack`、`B33.fiber_approx`、`B33.fiber_zero`、`B33.fiber_mass`、`B33.fiber_budget` 核验格点计数的乘积上界、有理逼近、零频的整除和互素条件、扣去加性零频的方向与指数余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/FiberSieve.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
