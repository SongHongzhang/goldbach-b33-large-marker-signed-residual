# 在两个素数处同时删去奇异向量

**第 341 轮，2026-12-16。** [上轮](340-slope-rectangle.md)固定一端时，可删去变模数矩阵的一段奇异值。在两端同时操作会多出两份投影的交叉项。这里用一个公共子空间控制交叉项。余下两族向量在两个方向的算子范数都变小，但单靠这些范数仍不能推出目标。以下为纸面推导。

## 把两端放入同一向量空间

用[第 338 轮](338-prime-triangle.md)式 (1) 的原坐标。回到完整双素数和，保留 $0 < |d|\le N=DB^{0.01}$。固定一个模 $j$ 的类， $u,v$ 都从其中允许的素数取值，每块大小为 $O(H)$。取以内积第一变量为线性的复向量空间，坐标为这些整数 $d$。记 $c=(u-v)/j$。对不同的 $u,v$ 置

```math
f_{uv}(d)=\gamma_u\overline{\gamma_v}\,D a_{uv}(d)\,
 \mathcal K_u(bc/(j^2d)),\qquad
g_{uv}(d)=\mathcal K_v(bc/(j^2d)).
```

两族在对角处都置零。各向量范数为 $O(\sqrt N)$。二阶核实值。故在[第 337 轮](337-prime-gap-trace.md)的 $E_j$ 中除以 $Q^3/j$ 后，非对角项在可忽略尾项外为

```math
\frac{1}{jH^2D}\sum_{e\bmod j}\sum_{u,v\equiv e\bmod j}
 \Re\langle f_{uv},g_{uv}\rangle .
\qquad (1)
```

用 $[f_{uv}]_{v}$ 表示固定 $u$ 而让 $v$ 作为列标。由上轮的乘法正交，

```math
\lVert [f_{uv}]_v\rVert_{\mathrm{op}},
\quad \lVert [g_{uv}]_u\rVert_{\mathrm{op}}
\ll\sqrt Q .
\qquad (2)
```

确实，固定端点后，另一端对应的非零 $c$ 在本地素数下互异， $d$ 也如此。对 $f$ 的权，把 $D a_{uv}(d)$ 在 $v/Q$ 上乘一个固定光滑窗后展开傅里叶级数。它是

```math
\frac Q{\sqrt{uv}}\widehat W\left(\frac{d}{D}\frac{Q^2}{uv}\right),
```

所有固定阶导数一致有界，由快速衰减吸收 $d/D$ 的幂。每一项给矩阵左右各乘一个对角阵，算子范数代价绝对可和。零列和任意有界的素数权不增加所需上界。

## 两个方向的投影

置 $r=\lfloor B^{13.1}\rfloor,\ \tau=B^{-23.5}$。固定 $u$，将 $g_{uv}$ 按 $v$ 排成列，取 $P_u$ 为前 $r$ 个左奇异向量所张成空间的正交投影。固定 $v$，将 $f_{uv}$ 按 $u$ 排成列，取 $Q_v$ 为对应投影。秩不够时只取非零奇异值。令

```math
S=H^{-1}\sum_u P_u,\qquad V=H^{-1}\sum_v Q_v.
```

两者的迹均为 $O(r)$。取 $W_0$ 为 $S+V$ 的特征值大于 $\tau$ 的子空间上的正交投影， $Z=I-W_0$。则

```math
\mathrm{rank}(W_0)\ll r/\tau,\qquad
ZSZ\le\tau I,\qquad ZVZ\le\tau I .
```

最后定义

```math
F_{uv}=Z(I-Q_v)f_{uv},\qquad G_{uv}=Z(I-P_u)g_{uv}.
```

公共投影放在最后。它无须和前面的投影交换。

## 交叉项的代价

在每一块，两个内积和之差的绝对值除以 $H^2 N$ 后至多为

```math
\boxed{O\left(\sqrt{\frac{Qr}{\tau HN}}+\sqrt{\tau r}\right).}
\qquad (3)
```

先看一侧作用的项。由 (2)，

```math
\sum_{u,v}\lVert W_0 f_{uv}\rVert^2
\ll H Q\,\mathrm{rank}(W_0),\qquad
\sum_{u,v}\lVert P_u f_{uv}\rVert^2
\ll H Q r .
```

对 $g$ 有同样的 $W_0,Q_v$ 估计。先用 $Z^2=Z$ 展开内积。只含 $Z$ 的项与原内积之差用 $W_0$ 界。单含 $P_u$ 的项把投影移到 $Z f_{uv}$，用 $\lVert P_u Z f\rVert\le\lVert P_u f\rVert+\lVert W_0 f\rVert$。单含 $Q_v$ 时交换两侧。用柯西即得 (3) 第一项。

剩余项为 $\langle ZQ_v f_{uv}, ZP_u g_{uv}\rangle$。按两向量范数及算子范数估计后，每对至多花 $O(N)\lVert Q_v Z P_u\rVert_F$。而

```math
\sum_{u,v}\lVert Q_v Z P_u\rVert_F^2
= H^2\mathrm{tr}(VZSZ)\le H^2\tau\,\mathrm{tr}(V)
\ll H^2\tau r .
```

这是对两端独立求和后的恒等式，包含对角，只用它上界非负项。于是得到 (3) 第二项。将 (3) 乘 $N/D$，仍为 $O(B^{-5.18})$。因此只需证明

```math
\boxed{\frac1{jH^2 N}\sum_e\sum_{u,v\equiv e\bmod j}
 \Re\langle F_{uv},G_{uv}\rangle\ll B^{-5.1}.}
\qquad (4)
```

## 保留下来的四组算子界

按 $r$ 之后的最大奇异值不超过 Frobenius 范数除以 $\sqrt r$，有

```math
\frac{\lVert [F_{uv}]_u\rVert_{\mathrm{op}}
+\lVert [G_{uv}]_v\rVert_{\mathrm{op}}}{\sqrt{HN}}
\ll r^{-1/2}.
```

这里两项分别对各自固定的另一端一致成立。相反方向也可控制。固定 $u$，令 $A$ 的列为 $ZQ_v f_{uv}$。按正半定序，

```math
AA^*\ll N\sum_v Z Q_v Z\le NH\tau I .
```

对 $G$ 交换端点可得同样估计。由 (2) 得

```math
\frac{\lVert [F_{uv}]_v\rVert_{\mathrm{op}}
+\lVert [G_{uv}]_u\rVert_{\mathrm{op}}}{\sqrt{HN}}
\ll \sqrt{\frac{Q}{HN}}+\sqrt\tau\ll B^{-11.75}.
```

## 为什么还要用到模数

若只保留向量长度和这四个算子界，就无法推出 (4)。在一个抽象块中取 $\lfloor H\rfloor$ 个标号，选一个 $2H < p < 5H$ 的素数，对不同标号 $u,v$ 直接令两族均为 $e_p(uvd)$，对角置零。标号用从一开始的连续整数。固定任一标号时，矩阵都是模 $p$ 的傅里叶矩阵的一部分，再把一列置零。因 $2N < p$，算子范数至多为 $\sqrt p$。除以 $\sqrt{HN}$ 后约至多为 $N^{-1/2}$，强于上述四界，但两族完全对齐。若以这两族为输入实际执行两次投影与公共投影，(3) 仍成立，内积仍保留主量。

这只排除了由四个范数直接推出抵消的做法。实际两侧的素数不同。下一步检查各核按 $1/d$ 变换后，两处不同模数给出的相位之差，保留相同的整数 $d$，不把两边的逆元当作同一实数。

[DoubleCompression.lean](../lean/DoubleCompression.lean) 的 `B33.dc_expansion`、`B33.dc_weighted`、`B33.dc_heavy`、`B33.dc_overlap`、`B33.dc_budget` 核验双加法展开、加权和、重特征值计数、交叉项柯西和指数余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/DoubleCompression.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。谱投影与解析归约未形式化，完整命题未证。
