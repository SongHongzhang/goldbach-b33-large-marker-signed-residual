# 独立随机相位的四次迹保留全部原始项

**第 430 轮，2026-12-17。** [上轮](429-vertex-atom.md)检验了共同伸缩。在[第 339 轮](339-prime-shear.md)式 (4) 取 $R=1$， $1\le P\le B^{41.9}$，在固定的模 $j$ 的素数类内，令每个 $f_u$ 独立均匀取模 $P$ 的值。下面计算原矩阵去对角后的四次迹期望。它和[第 424 轮](424-edge-rectangle.md)的顶点分块矩阵是不同的对象。

## 精确分解

按 $x\bmod P$ 将第 339 轮未加相位的矩阵拆开，记

```math
 (G_h)_{uv}=\frac1Q\sum_{x\equiv h\bmod P}
 W(x/(PT))K_u(bx/(j^3P))\overline{K_v(bx/(j^3P))}.
```

每个 $G_h$ 正半定。写 $C_h$ 为去掉对角后的矩阵， $D_h$ 为对角元 $e_P(h f_u)$ 的酉矩阵。加相位后的矩阵及其去对角版本满足

```math
 A(f)=\sum_h D_h G_h D_h^*,\qquad
 C(f)=\sum_h D_h C_h D_h^*.
```

$G_0$ 取 $x=Pt$，正是[第 338 轮](338-prime-triangle.md)原矩阵。因 $A(f)\ge D_h G_h D_h^*$，每一种选法都有 $\Vert A(f)\Vert\ge\max_h\Vert G_h\Vert$。下面把去对角的四次迹也作比较。

```math
 \boxed{\mathbb E_f\,\mathrm{tr}(C(f)^4)
 =\sum_{h\bmod P}\mathrm{tr}(C_h^4)+\Delta,
 \qquad 0\le\Delta\ll H^3.} \qquad (1)
```

取四个互异标号 $u,p,v,q$。沿环展开，四个相位的系数为相邻两个 $h$ 之差，独立正交恰要求四个 $h$ 全相等，因此这部分精确给出右侧对应的环。

若 $u=v$ 而 $p\ne q$，贡献是两个模平方的乘积。在给定 $f_u$ 后，两条边的差相位独立均匀，故期望为

```math
 \left(\sum_h|(C_h)_{up}|^2\right)
 \left(\sum_k|(C_k)_{uq}|^2\right)
 \ge\sum_h|(C_h)_{up}|^2 |(C_h)_{uq}|^2 .
```

$p=q$ 且 $u\ne v$ 同理。两对同时重复时，用四阶矩至少为二阶矩的平方，再展开这个平方，也支配右侧对应部分。相邻重合的项为零。因第 339 轮已得 $|C(f)_{up}|\ll1$，重复项对左边只花 $O(H^3)$，证得 (1)。各个 $C_h$ 是厄米矩阵，故右侧每个迹都非负。

## 环上少一条独立条件

对 $u\ne p$ 记 $b_{up}(r)=C(f)_{up}/P$，取 $f_p-f_u=r$，其他相位无关。上式给出

```math
 (C_h)_{up}=\sum_r b_{up}(r)e_P(hr).
```

第 339 轮式 (2) 将 $b_{up}(r)$ 写成原频率权与两核乘积在 $d/(up)\equiv r\bmod P$ 上的和，除一个任意次幂小的尾项。可一直用上面的精确定义。 $r=0$ 是 $P$ 整除 $d$ 的频率， $P b_{up}(0)$ 是所有 $f$ 为零时的边。与之不同， $h=0$ 保留全部 $r$。

固定四个互异顶点，给定四条边的 $r$，沿环相加为零时有 $P$ 种相位选法，否则无解。因此边乘积中的 $P^4$ 在平均后成为 $P$ 倍环条件。展开此条件正好给出 (1) 中对 $h$ 的**和**。若四个 $r$ 全为零，该项只占固定全零相位边乘积的 $P^{-3}$ 倍，不能将这个系数用到 $h=0$。

## 固定一对对顶点

令 $b_{uu}=0$。定义两步路径的和

```math
 Y_{uv}(r)=\sum_p\sum_s b_{up}(s)b_{pv}(r-s),\qquad
 \bar Y_{uv}=P^{-1}\sum_rY_{uv}(r).
```

由于 $C_h^2$ 的矩阵元就是 $Y$ 的正号变换，Parseval 给出

```math
 \sum_h\mathrm{tr}(C_h^4)=\mathrm{tr}(C_0^4)
   +P\sum_{u,v,r}|Y_{uv}(r)-\bar Y_{uv}|^2.
```

这也解释了为什么只压低路径按相位分组的波动仍不够，均值保留完整的原始四次迹。因此仅为第 339 轮式 (4) 选择相位时，用独立均匀选法的四次迹期望作上界，不会优于直接取 $P=1$。这里没有排除针对数据选择相位、先作更细的分块，或直接估计原权的二次型。

下一步回到正半定矩阵，比较所有选法中的最小算子范数与最坏剩余类的算子范数，检查对角尺度 $PL$ 是否只需再付对数因子。

[ShearCycle.lean](../lean/ShearCycle.lean) 的 `B33.shcy_phase`、`B33.shcy_flow`、`B33.shcy_overlap`、`B33.shcy_fourth`、`B33.shcy_var`、`B33.shcy_cost` 核验环相位重排、四处相等条件、交叠非负、四阶矩下界、复方差和指数预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ShearCycle.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
