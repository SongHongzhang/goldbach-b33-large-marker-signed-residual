# 两次平方中的公因子

**第 449 轮，2026-12-17。** 这里把[第 441 轮](441-prime-pair-phase.md)的二阶和估计推广到平方自由小模数，并允许小模数和外变量的长度缩短。第一次平方取出共享的整个局部和。第二次平方则约去分数的公共分母因子。

## 可缩短的三组长度

令 $q\asymp B^{85}$ 为素数， $1\le J\le B^{11}$， $B^{36}\ll D\ll B^{53.3}$， $1\le K\le B^{37.4}$。取 $j\asymp J$ 的任意平方自由数， $b$ 为同一整数且与全部 $qj$ 互素。对任意模长至多一的权，设

```math
 S=\sum_{d\asymp D}\alpha_d
 \sum_{j,k}\beta_{jk}\mathcal K_{qj}(bd/k),
 \qquad 0 < |k|\ll K,\quad (k,qj)=1.
```

二阶和在非单位上仍按完整定义。用 $\ll_\circ$ 略去 $B^{o(1)}$。则有纸面上界

```math
 \boxed{\frac{|S|^2}{(DJK)^2}\ll_\circ
 \frac1J+\frac{\sqrt q}D+
 \frac{\sqrt{q B^{11}}}{D^{3/4}K^{1/2}}.} \qquad (1)
```

## 第一次平方

如第 441 轮，对 $d$ 用柯西及非负光滑窗。相同小模数平凡估计给出 $1/J$。不同的写成 $gu,gv$，其中 $g$ 是最大公因子， $g,u,v$ 两两互素。设

```math
 L=J/g,\quad u,v\asymp L,\qquad
 P=qguv,\qquad H=qJ^2/(gD).
```

$L$ 至少为正常数。第二频率记为 $w$。模 $P$ 泊松的正号完整和中， $uv>1$，单独出现的素因子迫使 $(h,uv)=1$。故 $h=0$ 消失。取 $0 < |h|\le HB^\eta < q$，极小 $\eta>0$ 的损失最后吸收。截尾如第 441 轮。

在 $q$ 处，两个参数是 $a=b/((gu)^2k)$、 $c=b/((gv)^2w)$，频率为 $t=h/(guv)$。因此 $ac/t^2=b^2/(g^2h^2kw)$。将第 441 轮式 (3) 的计算与模 $u,v$ 的单和变换合并，提出 $\sqrt{quv}$，得到

```math
 \mathcal K_q(b^2/(g^2h^2kw))
 e_{qu}(-bv/(ghk))e_{qv}(-bu/(ghw))
 +O(q^{-1/2}).
```

对合数 $u$ 同样成立，因为对 $\mathcal K_u(Ax)$ 的完整加法变换在单位频率 $s$ 处恰为 $\sqrt u e_u(-A/s)$，非单位频率处为零。模一因子按一处理。

还须乘回模 $g$ 的完整和，保留原始变量 $x\bmod g$。其每一项是

```math
 \mathcal K_g(bx/((qu)^2 k))
 \overline{\mathcal K_g(bx/((qv)^2 w))}
 e_g(hx/(quv)).
```

前两因子按素模 Weil 界和零参数值均为 $B^{o(1)}$，分别归入 $\beta_{gu,k}$ 和共轭的 $\beta_{gv,w}$。后一项与泊松光滑权都可放入允许依赖 $u,v,h$ 的权 $\gamma_{uvh}$，因为后面取模时已固定 $h$。无需假定 $(h,g)=1$。

故 (1) 左侧的非对角部分至多为

```math
 \ll_\circ \frac{\sqrt q J}D
 \sum_{g\ll J}\frac1{g^2}(A_g+q^{-1/2}), \qquad (2)
```

其中 $A_g$ 是对所有模长至多一的上述权，下式模长的上确界

```math
 \frac1{HK^2}\sum_{h,k,w}\mathcal K_q(b^2/(g^2h^2kw))
 \frac1{L^2}\sum_{u,v}\gamma_{uvh}\beta_{gu,k}\overline{\beta_{gv,w}}
 e_{qu}(-bv/(ghk))e_{qv}(-bu/(ghw)).
```

所有互素条件保留。确实每个 $g$ 的小模数对比例至多常数乘 $g^{-2}$。泊松前因子 $D/P$、提取的 $\sqrt{quv}$、 $g$ 个局部项和有效长度 $H$ 相乘为 $O(\sqrt q J)$。

## 第二次平方

对 $h,k,w$ 用柯西移去二阶和，内和平方后记第二对小因子为 $i,r$。同第 441 轮式 (4)，先分别求 $k,w$，对两者用两倍乘积不超过平方和。由对称性只需处理 $k$ 的平方。写

```math
 t=(u,i),\qquad N=qui/t,\qquad \Delta=(vi-ru)/t.
```

分数相减必须用最小公倍数。所得上界是

```math
 A_g^2\ll_\circ \frac1{H L^4 K^2}
 \sum_{u,v,i,r,h}
 \left|\sum_{(k,gui)=1}\beta_{gu,k}\overline{\beta_{gi,k}}
 e_N(-b\Delta/(ghk))\right|^2. \qquad (3)
```

取模后可令 $h$ 只须与 $N$ 互素。 $\Delta=0$ 时两对分别互素，故 $u=i,v=r$，贡献 $\ll_\circ L^{-2}$。

固定 $u,i$。非零 $\Delta$ 长度 $O(L^2/t)$，每个值至多有 $O(t)$ 份表示，因为可先模 $u/t$ 确定 $v$，再求 $r$。记 $R=L^2/t$。由 $HR/N\asymp J^2/(gD)$，有 $HRB^\eta=o(N)$。去掉表示重数后， $\Delta/h$ 模 $N$ 的碰撞至多 $\ll_\circ HR$，仍用整数交叉乘积和约数界。令 $E_K(N)$ 为倒数能量。固定 $u,i$，先按 $\Delta/h$ 分组，再用柯西与完整四次矩，按 $HL^2K^2$ 归一化后的贡献至多

```math
 \ll_\circ \frac{t\sqrt{HR}\sqrt{N E_K(N)}}{HL^2K^2}
 \ll_\circ \frac{\sqrt{gD}}{JK}
             \left(\frac{E_K(N)}{K^2}\right)^{1/2}. \qquad (4)
```

$g$ 与 $N$ 互素，即使它和 $h$ 不互素也不妨碍完整正交。

## 对第二个公因子分段

在 $t\asymp V$ 的段上， $(u,i)$ 至多 $O(L^2/V)$ 对。倒数和清分母后的整数差若为零，能量为约数级乘 $K^2$。否则 $u,i$ 都必须是该非零差的约数，且差被 $q$ 整除。因此由[第 440 轮的单素数能量界](440-double-inverse.md)，

```math
 \sum_{u,i: (u,i)\asymp V} E_K(qui/(u,i))
 \ll_\circ K^2(L^2/V+1+K^{3/2}/\sqrt q).
```

由于 $K^{3/2}/\sqrt q\ll B^{13.6}$，对 (4) 的末因子求和再除以 $L^2$，柯西给出

```math
 \ll_\circ \frac1V+\frac{B^{11}}{L\sqrt V}
 \ll_\circ \frac{B^{11}}{L\sqrt V}.
```

按段相加，得到

```math
 A_g^2\ll_\circ \frac{g^2}{J^2}
        +\frac{\sqrt D B^{11}}{J^2K}g^{3/2}.
```

开方代入 (2)，两项分别只需合计 $g^{-1}$ 与 $g^{-5/4}$，即得 (1)。这里的缩短参数留给下一步，从三阶核的一处单位限制返回二阶和时，还要处理每个小素因子上的删点修正。

[MixedPairs.lean](../lean/MixedPairs.lean) 的 `B33.bmpxz_crt`、`B33.bmpxz_gap`、`B33.bmpxz_diagonal`、`B33.bmpxz_collision`、`B33.bmpxz_cost`、`B33.bmpxz_range` 核验局部消去、差的整除、既约比值唯一、碰撞和合并指数及范围。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/MixedPairs.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
