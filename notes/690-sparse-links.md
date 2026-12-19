# 乘积余类的有向配对和短平移

**第 690 轮，2026-12-20。** [第 688 轮](688-mode-limit.md)的实际矩阵按乘积余类分解。可以在完整平方中删去一批配对。也可以先平移再平方，只留下短距离的配对。两种操作的权不同，不能叠加删项。

## 逐余类的能量

取[第 689 轮](689-moving-frame.md)的余窗和保留集，$`\tau=B^{-m_0}`$。固定 $`q,u`$，写

```math
 T_z=Q^{-1}\sum_a D_{z,a}^*W_zD_{z,a},\quad T=\sum_z T_z,\quad
 y_z=T_z\xi_u,\quad t_z=\langle \xi_u,y_z\rangle,\quad t=\sum_z t_z .
```

在整个模素数的加法群上定义，未保留的余类及零处置零。按第 688 轮，$`W_z`$ 是收缩，核有界，各标签的支撑不交。因此 $`0\le T_z\le C Q^{-1}\mathrm{Id}`$，其中 $`C\ll_\circ1`$。保留一个正平方根，得

```math
 \|y_z\|^2\le\|T_z\|_{\rm op}\|T_z^{1/2}\xi_u\|^2\le C t_z/Q.
 \qquad (1)
```

不要求 $`\xi_u`$ 在不同素数间相同。以 $`\mathcal E_*`$ 表示除以 $`QL`$ 的保留模数组求和。写 $`X=\mathcal E_*t`$，则由两次柯西及原权上界，

```math
 X^2\ll_\circ\mathcal E_* t^2\ll_\circ
 \mathcal E_*\left\|\sum_z y_z\right\|^2.
```

## 完整平方中的删项

逐模任选非负矩阵 $`A`$，行和至多 $`D`$，列和至多 $`E`$。则

```math
 \sum_{z,w} A_{zw}|\langle y_z,y_w\rangle|
 \le \frac{C\sqrt{DE}}Q\,t . \qquad (2)
```

确实，用 (1) 后对 $`\sqrt{A_{zw}t_z}`$ 与 $`\sqrt{A_{zw}t_w}`$ 作柯西即可。对有向关系取指示矩阵，只需 $`\sqrt{DE}\ll_\circ Q\tau`$。中心两端均可取 $`B^{70.9}`$，或一端取整群，另一端取 $`B^{56.8}`$。

若该关系外的内积实部之和在 $`\mathcal E_*`$ 下至多 $`O_\circ(\tau^2)`$，便有 $`X^2\ll_\circ\tau X+\tau^2`$，即 $`X\ll_\circ\tau`$。最后一步可将两个系数同时吸收到 $`t_*=B^{o(1)}\tau`$ 中，解 $`X^2\le t_* X+t_*^2`$。这就给出第 688 轮式 (2)。

## 只保留短差的另一种检验

令 $`N=\lceil \tau^{-1}\rceil`$，逐模任选非零步长 $`d`$。写 $`C(j)=\sum_z\Re\langle y_z,y_{z+jd}\rangle`$。从未删项的平方出发，

```math
 \begin{aligned}
 \left\|\sum_z y_z\right\|^2
 &\le \frac q{N^2}\sum_z\left\|\sum_{a=1}^N y_{z+ad}\right\|^2\\[2pt]
 &=\frac qN C(0)+\frac{2q}N\sum_{j=1}^{N-1}(1-j/N) C(j).
 \end{aligned}
```

第一步只用每次平移都保持总和，再对基点作柯西。第二步按整数差分组，反向差给相同实部。由[第 513 轮](513-shift-range.md)参数，$`m_0\le p+0.10-\ell<28`$，故 $`N<q`$ 对充分大的尺度成立。由 (1)，零差至多 $`O_\circ(\tau t)`$。于是另一充分条件是

```math
 \boxed{\mathcal E_*\frac qN\sum_{j=1}^{N-1}(1-j/N) C(j)
             \ \le\ O_\circ(\tau^2).} \qquad (3)
```

中心只有约 $`B^{14.1}`$ 个正差，但每条边的权增加到约 $`B^{70.9}`$。不能用完整平方中未加权的次数把这些边一并移出。式 (3) 只用实部上界，尚未证明。即使它成立，也只接回第 514 轮的局部估计。

下一步按组看正矩阵的谱。先移出各组的高端，再检验小特征值在相邻组之间的总费用。

[SparseLinksB.lean](../lean/SparseLinksB.lean) 的 `B33.bsparselinks_directed`、`B33.bsparselinks_shift`、`B33.bsparselinks_close`、`B33.bsparselinks_center` 核验有向加权次数界、逐坐标平移柯西、平均二次不等式及中心指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SparseLinksB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
