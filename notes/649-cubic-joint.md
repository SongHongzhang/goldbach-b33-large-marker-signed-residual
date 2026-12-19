# 从两端计数具有相同曲线参数的两步路径

**第 649 轮，2026-12-19。** 取[第 646 轮](646-cubic-trace.md)保留的无向边，顶点是无序频率对。参数记为 $`\lambda_{ij}`$，未保留的边不参与计数。写

```math
 n_i(z)=\#\{j:\lambda_{ij}=z\},\qquad
 C_i=\sum_z n_i(z)^2,\qquad
 D_i=\sum_{j:\,ij\ {\rm retained}} n_j(\lambda_{ij}).
```

一个计数指定两步路径的中点，另一个指定起点。都允许走原路返回。取 $`R=QB^{-0.8}`$。删去 $`C_i>R`$ 或 $`D_i>R`$ 的顶点，删去数记为 $`m_q`$。以下证明

```math
 \boxed{\mathbb E_q m_q\ll_\circ B^{0.8}K^6/Q^2,\qquad
 \mathbb E_q=Q^{-1}\sum_{q\asymp Q,\ q\ {\rm prime}}.}
```

这些顶点可以在[第 643 轮](643-spectral-tail.md)的归约里另行估计。参数窗和有理公共单位沿用该轮。这里完全不需要引入额外的伸缩平均。

## 有理相等与模相等

考察 $`\sum_i(C_i-\sum_z n_i(z))`$。这数的是同一个中点 $`i`$ 的两个不同邻点 $`j,k`$。取其短频率分别为 $`(A,B_0),(C,D),(E,F)`$。先放大至所有素数共用的整数盒。记 $`a,b,c,d,e,f`$ 为六个倒数，$`W_j=W(a,b,c,d)`$，$`W_k=W(a,b,e,f)`$。

参数在有理数上相等时，$`CD\,W_j^2=EF\,W_k^2`$，所以 $`CDEF`$ 为正平方。有 $`O_\circ(K^2)`$ 个可能的平方，每个只有约数级多种带符号分解。固定这四个整数和 $`B_0`$ 后，关系归结为两个关于 $`a`$ 的二次多项式之一为零，即 $`W_j=\pm\sqrt{EF/(CD)}\,W_k`$。这些多项式均不恒为零。否则比较最高次项得比例为一，而

```math
 4W_j=a^2-2(b+c+d)a+(b-c-d)^2-4cd .
```

再比较一次与常数项就有 $`c+d=e+f`$ 和 $`cd=ef`$，两邻点相同。因此有理异碰撞总数为 $`O_\circ(K^3)`$。

只在模意义下相等时，清掉分母后非零整数的高度仍为固定次幂，每组六元组命中有界多个素数。因而

```math
 \mathbb E_q\sum_i\Big(C_i-\sum_z n_i(z)\Big)
 \ll_\circ K^3+K^6/Q\ll_\circ K^6/Q .
```

按中点重排可见 $`\sum_i D_i=\sum_i C_i`$，且从任一端扣除原路返回的条数均为该顶点的度数。每点度数至多 $`O_\circ(K^2)=o(R)`$。所以任一计数超出 $`R`$ 都至少有 $`R/2`$ 条非返回路径。由此得到所述界。若连同返回一起付费，中心会额外出现 $`K^4/R=B^{75.8}`$，超过下面的预算。

## 先按列分开原矩阵

在[第 641 轮](641-column-trace.md)中按这些顶点把 $`U`$ 分成两组列。$`UU^*`$ 是两个正矩阵之和，没有交叉项。分别按第 643 轮作极分解。对例外列，用原始非对角矩阵的主子矩阵，平方范数开根至多 $`O_\circ(\sqrt Q m_q)`$。前 $`H_0`$ 个正特征值的和至多 $`O_\circ(\sqrt{HQ}m_q)`$。对角和行的非整数碰撞仍照旧估计。

所以例外列的非对角部分对四次迹平均的上界只增加

```math
 O_\circ\left(\frac{\sqrt{HQ}\,\mathbb E_q m_q}{HK^3}\right)
 \ll_\circ B^{0.8}K^3/(Q^{3/2}\sqrt H).
```

开根除以 $`L`$ 后，指数加 $`p`$ 为 $`p+3\kappa/2-3x/4-d_{\!H}/4-\ell+0.4 < -0.06`$，这里 $`d_{\!H}=\log_B H`$。用到了[第 513 轮](513-shift-range.md)中 $`111.9999\le t_0\le112.0001`$ 的两端。在余下主子矩阵内，仍可作第 646 轮的有界算子扰动，负谱绝对值仍为 $`O_\circ(Q)`$。两种计数都不会因删点增加。

## 曲线参数分组后的矩阵平方

在余下矩阵里，令 $`T_z`$ 只保留参数为 $`z`$ 的项，值为 $`\eta(W_{ij})f_q(z)`$。每项为 $`O(\sqrt Q)`$。则

```math
 \left\|\sum_z T_z^2\right\|_{\rm op}\ll Q\max_i D_i\le QR
 \quad\text{（常数因子略去）}.
```

因为绝对行和由从该点出发的两步路径数控制。若将参数任意分组，每组至多 $`J`$ 个，对每组先合成一个矩阵再平方，算子范数上界至多乘 $`J`$。这只需逐组对 $`T_z v`$ 用柯西再相加。下一步检验独立符号能否由此吸收九边循环中落在同组的两条边。

[CubicJointB.lean](../lean/CubicJointB.lean) 的 `B33.bcubjoint_square`、`B33.bcubjoint_coeff`、`B33.bcubjoint_return`、`B33.bcubjoint_clip`、`B33.bcubjoint_window` 核验有理重合的平方条件、系数比较、返回项、计数阈值及全窗余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/CubicJointB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
