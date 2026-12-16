# 保留同类素数的提升碰撞

**第 362 轮，2026-12-16。** 在[第 360 轮](360-character-window.md)式 (1) 的特征分离中，先把来自模 $j$ 的特征平均掉。对剩下的特征陪集和实频率一致，[上轮](361-layer-gap.md)大分母支中

```math
\max(s,s')\le B^{8.35}
\quad\Longrightarrow\quad
\left|\text{这部分的和}\right|\ll B^{0.14}QH/X .
```

这是部分平均后的纸面上界。上轮的 $B^{0.6}$ 范围仍可逐个特征使用。

## 先留下一个同余

因 $j\mid M$，单位群从模 $M$ 到模 $j$ 的约化满射，逐素数幂提升即可。把固定的 $\chi$ 乘以全部模 $j$ 特征的拉回，保留第 360 轮的 $\chi(-1)$ 和两端扭曲。素数 $u,p$ 在模 $j$ 下同属一个单位类，所以新的平均只留下 $\eta\equiv-1\bmod j$。其余端点权、实相位均可不动。完全特征平均可按这些陪集再平均。

沿用上轮的 $f=Mt,\ v=rs,\ v'=rs',\ d=(r,f),\ R=QY/t,\ E=CQR/X$。设

```math
F=f/d,\qquad g=(j,F),\qquad h=(j,d),\qquad S\asymp s\asymp s'.
```

由 $s'+s\eta\equiv0\bmod F$ 得 $g\mid s'-s$。当 $s=s'$ 时二者均为一，直接平均上轮该部分的估计。以下设 $s\ne s'$，每个 $s$ 只需计 $O(S/g)$ 个 $s'$，因为非零差是 $g$ 的倍数。另有

```math
(j/g)^3\mid d,\qquad (j/g)^2\mid d/h.
```

若某素数在 $j,F$ 中的次数为 $a,b$ 且 $b < a$，它在 $d$ 中至少有 $3a-b$ 次，在 $d/h$ 中至少有 $2a-b$ 次。这也覆盖非平方自由的 $j$。

## 在提升上同时保留素数和误差

先对两端在 $(r,\eta)$ 上作柯西。固定 $r$，第一端按上轮把 $\eta=\eta_0+kF$ 补成所有 $k\bmod d$。只在非负平方和上扩充。剩余特征相位放在平方外，第二端在逆单位上另行扩充。第一端关于 $k$ 的因子为 $e_d(ku/e)$，其余权有界且与 $k$ 无关。这里 $0 < |e|\le E$， $(e,d)=1$。

平方展开后，对固定 $(u,e)$，发生碰撞的 $(u',e')$ 满足

```math
ue'\equiv u'e\pmod d,\qquad e'\equiv e\pmod h .
```

第二式用到 $u,u'$ 在模 $j$ 下同属一个单位类。给定 $e'$ 后， $u'$ 限于模 $\mathrm{lcm}(d,j)$ 的一个类。故每端固定 $r$ 的平方和至多为

```math
O\left(dHE(1+E/h)(1+Hh/d)\right).
```

以 $dH^2E$ 为尺度，乘上 $s'$ 计数省下的 $1/g$，得

```math
\frac1g\left(\frac{1+E/h}{H}+\frac hd+\frac Ed\right)
\le \frac{1+E}{H}+\frac g{j^2}+\frac{E g^2}{j^3}.
\qquad (1)
```

当 $g\le B^{7.54}$，由 $E\ll B^{10.39}$ 和[参数邻域](338-prime-triangle.md)，右侧为 $O(B^{-7.52})$。这一段无须 $d\ge E$。

## 大公因子时的另一种平方和

当 $g>B^{7.54}$，只需把 $s'$ 的节省留下。对每个素数单独估计再用二范数三角不等式。若 $d\ge E$，上轮的提升正交已给出 $O(dE)$。若 $d < E$，写 $r=dm$，则

```math
m\asymp L=R/(sd)\gg X/(sQ)\gg B^{82}.
```

这里 $L$ 未必大于 $Q$。仍按上轮展开 $(e,m)=1$ 并对约数作柯西，代价 $B^{o(1)}$。固定 $\ell\mid e$，写 $m=\ell z$，先扩充到整个区间，保留 $u\nmid z$。若 $u\mid ds$ 则原端为零。否则平方展开后，相同误差贡献 $O((L/\ell+1)E/\ell)$。不同误差的逆元相位为

```math
e_u\left(\frac{a(e-e')}{ds\ell z}\right).
```

分子模 $u$ 非零，因 $2E < u$ 且 $u\nmid a$。每个完整周期和为 $-1$，不完整周期按加性频率完成，由 [Weil 界 (3.1)](https://arxiv.org/pdf/1609.06097#page=6) 及区间傅里叶系数的调和和，任一子区间的和为 $O(L/(\ell Q)+\sqrt Q\log Q)$。两份缓变权的乘积总变差为 $O(B^{0.07})$，直接分部求和即可。故交叉项至多为

```math
O\left(B^{0.07}(E/\ell)^2
 (L/(\ell Q)+\sqrt Q\log Q)\right)
\ll LE/\ell^2 .
```

这里用 $B^{0.07}E\sqrt Q\log Q=o(L)$。合计 $\ell$ 和至多 $d$ 个提升后，单素数平方和为 $O(B^{o(1)}(R/s)E)$。因此这段以同样尺度计，只付 $B^{o(1)}/g$。

## 合计

两种情况下，对 $r$ 的计数或估计均把 $d$ 换成 $R/s$。对每个 $t$ 仅有 $B^{o(1)}$ 个 $d\mid f$。由上轮的归一化，每个倍比段的非等比部分至多为

```math
B^{o(1)}\frac{QH}X\frac HM S B^{-7.52}.
```

对 $t$ 的权为 $1/t$，倍比段和仅付对数。中心的附加指数是 $-0.7+8.35-7.52=0.13$，整个邻域均小于 $0.14$。这证明了开头的界。

精确命中时 $\eta\equiv-p/u\bmod M$ 且 $V/W'=u/p$，原来的特征与实频率扭曲均逐项抵消。该支完全保留。下一步让投影模数包含 $j$ 之外的因子，比较它在素数端和提升端分别省下的计数。

[ClassLift.lean](../lean/ClassLift.lean) 的 `B33.cl_projection`、`B33.cl_common`、`B33.cl_split`、`B33.cl_collision`、`B33.cl_error`、`B33.cl_count`、`B33.cl_gain`、`B33.cl_size`、`B33.cl_budget` 核验同类投影、互素消去、提升、碰撞、计数恒等式、上界与指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ClassLift.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。正交、区间完成与解析估计未形式化，完整命题未证。
