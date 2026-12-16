# 最优相位与最坏剩余类的谱比较

**第 431 轮，2026-12-17。** [上轮](430-shear-cycle.md)的结论针对四次迹期望。本轮允许根据全部数据挑选相位，比较整个正半定矩阵的谱。仍按一个模 $j$ 的类处理， $1\le P\le B^{41.9}$。令

```math
 \tau=H B^{-5.07},\qquad \eta=B^{-0.014},\qquad
 M=\bigoplus_{h\bmod P}G_h,\qquad \mu=\max_h\Vert G_h\Vert.
```

这里 $M$ 是直和矩阵， $G_h$ 的定义见上轮。结论为

```math
 \boxed{\mu\le \min_f\Vert A(f)\Vert
 \le (1+\eta)\mu+\eta\tau.} \qquad (1)
```

对某个共同选择 $f$，将 $A(f)$ 补零到与 $M$ 同阶，特征值按递减排序，有

```math
 (1-\eta)\lambda_i(M)-\eta\tau
 \le\lambda_i(A(f))\le
 (1+\eta)\lambda_i(M)+\eta\tau . \qquad (2)
```

只在充分大的参数上断言。空类直接略去。下面给出有限维证明。

## 用独立列表示

设本类有 $N$ 个素数。取 $Y_h=G_h^{1/2}$，令矩阵 $Y$ 由 $Y_h D_h^*$ 纵向叠成。于是 $Y^*Y=A(f)$。独立均匀选择 $f_u$ 时， $Y$ 的各列 $y_u$ 独立，且

```math
 S=YY^*=\sum_u y_u y_u^*,\qquad
 \mathbb E S=M,\qquad \Vert y_u\Vert^2\ll PL.
```

确实 $h,k$ 两块间的期望只在 $h=k$ 时保留。每列的平方长度是[第 339 轮](339-prime-shear.md)的对角元， $L=T/Q$。

令 $R=(M+\tau I)^{-1/2}$， $Z_u=R y_u y_u^*R$， $Z=\sum Z_u$。则

```math
 \Vert\mathbb E Z\Vert\le1,\qquad
 Z_u^2\le aZ_u,\qquad a\ll PL/\tau\ll B^{-0.0294}.
```

这是秩一矩阵的平方公式。最后一步用 $41.9+27.0004-73.9998+5.07=-0.0294$。

## 对称化和偶次矩

为自足起见，先取任意固定的 $d$ 阶厄米矩阵 $T_i$ 和独立标准实高斯变量 $g_i$。记 $X=\sum g_i T_i$， $V=\sum T_i^2$。对正整数 $k$，在 $\sum_i\mathbb E g_i\mathrm{tr}(T_iX^{2k-1})$ 中分部积分，得到

```math
 \mathbb E\mathrm{tr}(X^{2k})
 =\sum_i\sum_{r+s=2k-2}
 \mathbb E\mathrm{tr}(T_i X^r T_i X^s).
```

这里 $r,s$ 非负。对每次取值把 $X$ 对角化，单项迹的绝对值至多 $2\mathrm{tr}(T_i^2X^{2k-2})$。因为在该基下权为矩阵元的模平方，两个特征值的幂乘积的绝对值至多为它们各自绝对值的 $2k-2$ 次幂之和。于是每降两阶花费至多 $4k\Vert V\Vert$，零次迹是 $d$。取 $k=\lceil\log(2d)\rceil$ 后，

```math
 \mathbb E\Vert X\Vert\ll\sqrt{\log(2d)\Vert V\Vert}.
```

独立随机正负号替代高斯也成立到常数倍。给定高斯符号，对其绝对值取条件期望得到固定正数乘符号和，再用范数凸性。

回到 $Z$。令 $\delta=\mathbb E\Vert Z-\mathbb E Z\Vert$。引入各项的独立副本，先用凸性再利用差的独立对称性，插入独立随机符号 $\epsilon_u$，用三角不等式得

```math
 \begin{aligned}
 \delta&\le 2\mathbb E\left\Vert\sum_u\epsilon_u Z_u\right\Vert\\[2pt]
 &\ll\sqrt{\log(2d)}\,\mathbb E\sqrt{\left\Vert\sum_u Z_u^2\right\Vert}
 \ll\sqrt{a\log(2d)(1+\delta)} .
 \end{aligned}
```

此处 $d=PN$。最后用 $\sum Z_u^2\le a Z$ 和 $\mathbb E\Vert Z\Vert\le 1+\delta$。若 $\delta^2\le b^2(1+\delta)$ 且 $b\ge0$，则 $\delta\le b+b^2$。因 $d\ll B^{116}$，得 $\delta=o(\eta)$。

## 还原谱与适用范围

存在一组相位使 $\Vert R(S-M)R\Vert\le\eta$。于是按正半定序，

```math
 (1-\eta)M-\eta\tau I\le S\le(1+\eta)M+\eta\tau I.
```

由极小极大原理及 $S$ 和 $A(f)$ 具有相同的非零谱，得到 (2)。上轮的正半定下界给出 (1) 左侧。特别当 $\lambda_i(M)\ge\tau$，对应特征值的相对误差至多 $2\eta$。这个结论没有把两边的特征向量等同。

在本尺度，去对角只改变 $O(PL)=o(\tau)$ 的算子范数。因此存在一组相位使 $\Vert C(f)\Vert\ll\tau$ 等价于 $\max_h\Vert G_h\Vert\ll\tau$。后一个条件含原来的 $G_0$。同时，由上轮各边的 Parseval 和 $C(f)$ 的逐项界，

```math
 \sum_h\mathrm{tr}(C_h^2)=\mathbb E\,\mathrm{tr}(C(f)^2)\ll H^2.
```

各 $G_h$ 的对角不超过 $O(PL)$，故直和中达到 $\tau$ 的特征值个数至多 $O(B^{10.14})$。尚不能排除最坏方向就在 $h=0$，或原来的权与这些方向有很大内积。

下一步回到[第 337 轮](337-prime-gap-trace.md)式 (2) 之前，先保留小模数各类的权向量。合并大素数的列以后考察这些权对共同奇异方向的投影，检验有多少个最大的奇异值可以直接删去。

[RandomSlice.lean](../lean/RandomSlice.lean) 的 `B33.rnsl_gauss`、`B33.rnsl_rank`、`B33.rnsl_recursion`、`B33.rnsl_unweight`、`B33.rnsl_count`、`B33.rnsl_cost` 核验高斯矩中的幂乘积、秩一平方的标量界、二次递推、还原权重后的双侧界、大值下界和尺度预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RandomSlice.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
