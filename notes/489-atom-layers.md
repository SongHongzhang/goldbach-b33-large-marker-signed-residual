# 按投影和局部标签的共同重数分列

**第 489 轮，2026-12-17。** [上轮](488-projection-grid.md)允许每组三行任取 $B^{30.5}$ 个大素数相位值。现在允许选取的集合随两列在小素数处的全部坐标变化。为此先按相同列的重数分层，再取四次方。只在四次方展开后分组会丢掉两次实际列数。

## 分层后的充分条件

沿用[第 487 轮](487-phase-levels.md)的同对正频率满盒、预处理与 $M,P$。每列的标签 $\lambda$ 由两个小素数处各两个局部坐标组成，标签数至多 $C=(uv)^2\asymp B^{44}$。局部坐标取逆及固定的单位缩放都是双射，故可用原四余类。以 $r(x,\lambda)$ 计 $X=x$ 且标签为 $\lambda$ 的列数。写

```math
 D_0=\sum_{x,\lambda} r(x,\lambda)^2,\qquad
 \mathbb E D_0\ll B^{-22+o(1)}P^{3/2}.
```

后式来自[第 480 轮](480-dual-triples.md)，删除列只会降低计数。在原矩阵中按 $j\le r(x,\lambda)<2j$ 分层， $j$ 遍历二的非负整数次幂。记层内列数为 $m_j$，置 $\theta_j=m_j/P$。

每层单独应用[第 486 轮](486-scalar-mean.md)的限制。对每组三行 $T$ 与每对有序标签 $\lambda,\mu$，再移出

```math
 a_T X_1+c_T X_2\in E_{T,\lambda,\mu},\qquad
 |E_{T,\lambda,\mu}|\le Z=B^{5.5}
```

的两列， $X_1,X_2$ 分别来自标签为 $\lambda,\mu$ 的列。每层可同时移出上轮允许的、不分标签的 $B^{30.5}$ 个值。两类集合都允许在选择局部标量和行权后决定。记余和按第 486 轮取最大值为 $W_j$，空层为零。则

```math
 \boxed{G(N)\ll B^{-5.0625+o(1)}
   + B^{o(1)}\left(\frac{\mathbb E\max_j\theta_j^2 W_j}{M^3P^2}\right)^{1/4}
   + B^{-321/64+o(1)} .} \qquad (1)
```

若不移出上轮的集合，可去掉末项。目标仍为 $\mathbb E\max_j\theta_j^2 W_j\ll B^{517-6s-\delta}$， $\delta>0$。即使将选择限制为只依赖两个局部总相位，上轮直接取并集已允许 $B^{8.5}$ 个值。这里新增的是两列的全部标签可分别使用。

## 先保留实际列数

设层内局部单位上的最大算子范数为 $\Lambda_j$，原矩阵和的上确界在该层为 $L_j$。只取列子集，第 486 轮所用的各个计数上界仍成立，且分层不随两个局部标量而变。若移出新增条件的代价以绝对值计为 $H_j$，则

```math
 L_j^2\ll M m_j\Lambda_j,\qquad
 M\Lambda_j^2\ll W_j+H_j+M^3P^2 B^{-22}.
```

因此在 $(L_j/(MP))^4$ 的上界中， $H_j/(M^3P^2)$ 前面有因子 $\theta_j^2$。原上确界至多是各层上确界之和，只有对数个层。上轮不分标签的代价逐层照用，因 $\theta_j\ll1$，给出 (1) 的末项。

## 逐标签作点线关联

固定层 $j$，写 $N_\lambda$ 为该标签下不同 $X$ 的个数。于是 $\sum N_\lambda\le m_j/j$。沿用第 487 轮的行差比重数平方和 $\mathcal E$， $\mathbb E\mathcal E\ll B^{o(1)} M^3$。对每对标签，直线权的 $4/3$ 范数至多常数乘 $Z^{3/4} M^{3/2}\mathcal E^{1/4}$，一范数至多常数乘 $ZM^3$。两者不要求各标签共用一套直线。

在这两个标签的网格上照用[第 487 轮的关联估计](487-phase-levels.md)，小边长乘直线数至多 $O(PM^3 Z)\ll q^2$。若原来第一条边更大，交换后第一项只会更小。故按所有标签相加，除去对数损失，新增代价至多

```math
 j^2 \left(\sum_{\lambda,\mu}N_\lambda^{3/4}N_\mu^{1/2}\right)
 Z^{3/4} M^{3/2}\mathcal E^{1/4}
 + j^2 C^2 Z M^3 . \qquad (2)
```

这里对每对标签乘回两次重数，极小线权如第 487 轮直接对全部列对计费。对第一项用 Hölder，

```math
 j^2 \sum_{\lambda,\mu}N_\lambda^{3/4}N_\mu^{1/2}
 \le m_j^{1/2}(Cjm_j)^{3/4}
 \ll P^{1/2}(C D_0)^{3/4},
```

其中 $jm_j\le D_0$。这项只需 $\theta_j\ll1$。除以 $M^3P^2$ 并在全部组上取平均，按 Hölder 分开 $\mathcal E^{1/4} D_0^{3/4}$，得到

```math
 \ll B^{o(1)}
 \left(\frac{Z B^{22}}{M\sqrt P}\right)^{3/4}
 = B^{-20.25+o(1)} .
```

## 一条直线只有一个点时

(2) 的第二项没有点集大小的因子。此时用回实际列数，

```math
 \theta_j^2\frac{j^2 C^2 Z}{P^2}
 =Z\left(\frac{Cjm_j}{P^2}\right)^2
 \le Z\left(\frac{C D_0}{P^2}\right)^2 .
```

先开四次方再平均，只需 $\mathbb E D_0$。所得代价至多 $B^{o(1)}Z^{1/4}(B^{22}/\sqrt P)^{1/2}\ll B^{-6}$。这样无需对 $D_0$ 取二次矩。合并各项得到 (1)。

下一步只让选取随两个局部总相位变化。此时可先沿每个行差合并局部列坐标，再检查对称矩阵的行和能否替代最坏方向的重数。

[AtomLayersB.lean](../lean/AtomLayersB.lean) 的 `B33.bladz_split`、`B33.bladz_power`、`B33.bladz_grid`、`B33.bladz_square`、`B33.bladz_budget` 核验按实际列数计重、四次方代价、两个标签集的尺度、稀疏列层的补偿与指数余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/AtomLayersB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
