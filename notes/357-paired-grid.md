# 两端同时保留既约分母的近邻

**第 357 轮，2026-12-16。** [上轮](356-grid-barrier.md)的单端检验只要求近邻的既约分母足够大。要在[完整长元和](354-grid-filter.md)中让两端同时出现，约去的因子必须相同。下面使这个因子恒为一。结论为纸面推导。

## 给步数留出选择余地

仍取素数 $j$， $w=1$， $P=j^3$， $M=j^6$， $L=QD/P$， $h$ 如上轮。设 $K=\lfloor B^{175.9}\rfloor$。对一个允许素数 $u$ 及 $x=y/u$， $1\le y < u$，写 $V=hu$。使用下列两组选项中的任一组， $m$ 是每端的近邻数。

```math
(R,\theta,m)=(j^3,0.2,5)\quad\text{或}\quad(j^4,0.005,700).
```

令 $T_0=\lceil B^\theta\rceil$， $N=\lfloor V/(20mT_0R)\rfloor$。在[第 338 轮](338-prime-triangle.md)的参数范围有 $1\le N < u$。用抽屉原理取 $1\le l\le N$ 与整数 $b$，使 $|lRx-b|\le 1/N$。把 $l,b$ 除以公因子，仍保留上界。写

```math
a=Rl,\qquad E=ub-ya,\qquad
v_s=hu+sa,\quad c_s=hy+sb .
```

因 $u\nmid Rl$，有 $E\ne0$。对每个 $0\le i < m$，在整数区间 $[(2i+1)T_0,(2i+2)T_0)$ 选一个 $s$ 使 $(v_s,c_s)=1$。理由如下。

任何公共素因子都整除 $bv_s-ac_s=hE$。素数 $j$ 不整除 $v_s$。其他素数处 $a,b$ 至少有一个可逆，故至多禁掉一个剩余类。以 $D_0$ 表示实际有禁类的不同素数的积。中国剩余定理与容斥给出每区间内可用步数

```math
T_0\prod_{\ell\mid D_0}\left(1-\frac1\ell\right)
+O(2^{\omega(D_0)})=B^{\theta+o(1)},
```

乘积只取素数。确实 $D_0\le |hE|\le B^{O(1)}$，不同素因子的积至少为其个数的阶乘，故 $2^{\omega(D_0)}=B^{o(1)}$，乘积至少为 $2^{-\omega(D_0)}$。

## 两组分母能同时出现

各 $v_s$ 位于 $[V,1.1V]$，与 $V$ 模 $R$ 同余，且 $x_s=c_s/v_s$ 的既约分母恰为 $v_s>2Q$。由上轮的差公式，

```math
0 < |x_s-x|\le\frac{2mT_0}{NV}
\ll_m\Delta,\qquad
\Delta=T_0^2R/L^2 .
```

各点在圆周上仍互异。插值权的每个因子绝对值是 $t v_s/(|s-t|V)$，这里 $t$ 表示另一个选中的步数。间隔至少 $T_0$，故所有权均为 $O_m(1)$。中心处两组选项的 $(K\Delta)^m$ 指数分别为 $-53.5,-63$。在整个上述范围内分别小于 $-4\log_B j,-5\log_B j$。第二组点多，但只需固定阶数。

对同类的另一素数 $p$ 和 $z=y'/p$ 独立做一次。两端任意配对得到分母 $v,v'$，网格处在 $[0.95L,2.25L]^2$。可令第 354 轮的截断在此方块上为一，仍在允许支集内。两分母都是模 $M$ 单位。取正模数 $Mv,Mv'$ 和层 $f=M$。按 [Kıral 与 Nakasuji 推论 5.8 及定理 5.10 的证明](https://arxiv.org/pdf/2001.01936#page=21)，两个小指标为一时，辅助单位的唯一解是

```math
y_3=-v'/v,\qquad x_3=-v/v'\pmod M .
```

这给出因子 $M$。两端的大指标坐标为 $y_1/v,x_2/v'$，分子独立地走过各自的单位类。若代表元还须与 $vv'M$ 互素，只要在未整除自身分母的其余素数处指定为一即可。因此每个近邻对都在该层出现。这里不要求 $(v,v')=1$，也未把大指标乘进分子，故不需 $(n,vv')=1$。只移一端则不同。若第二端仍为 $z$，同层与模数比限制会迫使第一端既约分母至多 $3p$，无法容纳上述近邻。

下一步检验允许两个剩余类同时进入矩阵系数时，能否低代价地区分目标和这些近邻。本轮没有估计近邻相位求和后的贡献。

[PairedGrid.lean](../lean/PairedGrid.lean) 的 `B33.pg_det`、`B33.pg_divides`、`B33.pg_unique`、`B33.pg_step`、`B33.pg_layer`、`B33.pg_density`、`B33.pg_budget` 核验行列式、公共因子、局部唯一性、步长、辅助解、计数正性及指数不等式。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/PairedGrid.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。容斥、分层与解析归约未形式化，完整命题未证。
