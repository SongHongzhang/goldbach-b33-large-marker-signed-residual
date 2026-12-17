# 六条边只用两个频率时的切换点

**第 521 轮，2026-12-17。** 沿用[第 520 轮](520-sixth-trace.md)的矩阵 $`M`$、原像 $`\mathcal R`$ 和归一平均 $`\mathbb A`$。把 $`\mathrm{tr}\, M^6`$ 展开为六个顶点的环，每条边带一个第一列频率 $`k`$。按环上频率相等的方式分类。记 $`U_{\le2}`$ 为至多两个不同频率的部分。下文证明

```math
 \boxed{\mathbb A\frac{|U_{\le2}|}{n^4}\ll_\circ
 K^2 n_0^2\left(\frac1L+\frac Q{HK}\right)
 \ll_\circ K^3 B^{12.71}.} \qquad (1)
```

空原像记零，略去可任意缩小的幂损失。所需指数上限是 $`13.7`$。直接数两个频率的组合，在中心只能给出 $`16`$。

## 选两个发生切换的顶点

同一频率的情形直接付 $`O(K n^6)`$，用上轮式 (1) 即够。两种频率 $`k,k'`$ 都出现时，环上至少有两处相邻边频率不同。固定相等方式，选定其中两处。

顶点用 $`(h,w,u,v)`$ 编号。相邻顶点之间的限制只看 $`u`$ 和整数 $`h^2w`$，所以在一处切换点可先做短和

```math
 S_{hwu}(k,k')=\sum_{v\in\mathcal V(h,w,u)}
 e_{qu}\left(\frac{bv}{gh}\left(\frac1k-\frac1{k'}\right)\right).
```

另一方向给共轭。集合含全部原互素、平方自由与范围条件，不随两频率变化。须有 $`(h,u)=1`$，两频率均与 $`gu`$ 互素。其余权 $`d_{u,k}`$ 等不含 $`v`$，可在求和后取模。两个顶点都做完短和才放宽相邻限制。其余四顶点至多给出常数乘 $`n^4`$，与分母抵消。

对两个切换点的模长合计相乘，用柯西，单个点的 $`(h,w,u)`$ 有 $`O(RL)`$ 种，故只需估计

```math
 \mathbb A \, RL\sum_{(h,w)\in\mathcal R}\sum_u
 \sum_{k,k'}|S_{hwu}(k,k')|^2 . \qquad (2)
```

这里可补入 $`k=k'`$，并保留这两个频率与本顶点有关的全部单位条件。相等方式只有常数种。

## 在原像权下做倒数差平均

写 $`R_q(\rho)=|\mathcal R|`$，$`r_0=HK/Q`$。令

```math
 A_q(h)=\sum_w R_q(h^2w\bmod q),\qquad
 \mathcal E=\frac1{QL}\sum_{q,u}.
```

由每个 $`w`$ 最多对应两个模 $`q`$ 的平方根且 $`H=o(Q)`$，有 $`A_q(h)\ll K^2`$。由上轮原像二矩，

```math
 \mathcal E\sum_h A_q(h)\ll_\circ Q r_0^2,\qquad
 \mathcal E\sum_h A_q(h)^2\ll_\circ K^2 Q r_0^2.
```

(2) 以 $`\mathcal E`$ 记时须带外因子 $`L^2/Q`$。展开模平方，$`v=v'`$ 至多给出 $`(L^2/Q)L K^2 Q r_0^2=K^2n_0^2/L`$。对 $`d=v-v'\ne0`$，每个差至多 $`O(L)`$ 对。先合计 $`k,k'`$，写

```math
 T(f)=\sum_{0<|k|\ll K,\ (k,gu)=1}e_{qu}(bf/(gk)),\qquad
 P(f)=\sum_{h,d:\ d/h=f\bmod qu} A_q(h).
```

后一个和取 $`(h,u)=1,0<|d|\ll L`$。取模后非对角至多为常数乘

```math
 \frac{L^3}Q
 \left(\mathcal E\sum_f P(f)^2\right)^{1/2}
 \left(\mathcal E\sum_f |T(f)|^4\right)^{1/2}. \qquad (3)
```

因 $`HL=o(Q)`$，频率碰撞要求整数等式 $`dh'=d'h`$。等号两侧互换分母后，碰撞权仍为 $`A_q(h)A_q(h')`$。故逐模有

```math
 \sum_f P(f)^2
 \le\sum_{z\ne0}\left(\sum_{dh=z} A_q(h)\right)^2
 \ll_\circ L\sum_h A_q(h)^2 ,
```

最后用每个整数的约数界。由[第 511 轮](511-shared-factor.md)的完整四次矩及大素数平均，(3) 第二个根号内至多 $`B^{o(1)}QLK^2`$。代入得 (3) 至多 $`B^{o(1)}L^4K^2r_0`$，即 (1) 的第二项。这里没有把原像大小当成均值。

## 合并指数

写 $`D=\log_B n_0`$。右端两项相对 $`K^3`$ 的指数分别为

```math
 2D-\kappa-\ell<7.71,\qquad
 2D-\kappa-\log_B r_0<12.71 .
```

同一频率部分因 $`L\ll K`$ 也被第一项吸收。剩下至少三个不同频率。下一步先考察每种频率连续出现两次的排列，此时内部顶点的相位恰好消掉。

[VertexTurnB.lean](../lean/VertexTurnB.lean) 的 `B33.bvtxtr_mean`、`B33.bvtxtr_product`、`B33.bvtxtr_cost`、`B33.bvtxtr_pair`、`B33.bvtxtr_domain` 核验两点平方平均、频率碰撞、原像权归一化和邻域指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/VertexTurnB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
