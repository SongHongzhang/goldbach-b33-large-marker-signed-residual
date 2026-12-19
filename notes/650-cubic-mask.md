# 九边循环中分开九个曲线参数

**第 650 轮，2026-12-19。** 沿用[第 649 轮](649-cubic-joint.md)删去例外顶点后的实对称矩阵 $`E`$。对角与删边处为零，其余为 $`\eta(W_{ij})f_q(\lambda_{ij})`$。九边循环各位置的顶点为无序频率对。保留[第 645 轮](645-spectral-cover.md)的顶点限制，包括十八个短频率的绝对值两两相隔至少 $`B^{2.48}`$。

每个素数可另给曲线参数附上固定个数的标签。每栏每个值至多对应 $`J=\lceil B^{1.5}\rceil`$ 个参数。任选固定多个限制，每个禁止两个不同边位置的指定栏相等。记所有保留循环上的九个矩阵项乘积之和为 $`S`$。则在原参数窗内有纸面充分条件

```math
 \boxed{\mathbb E_q S\ll_\circ Q^8 K^4 B^{2.45}
 \quad\Longrightarrow\quad
 \mathbb E_q A_{\rm orig}^2\ll_\circ B^{-p-0.021}.}
```

其中 $`A_{\rm orig}`$ 是[第 514 轮](514-scale-window.md)的原量。左边只需上界，仍待证明。例如把每个 $`\lambda`$ 取为从 1 至 $`q-1`$ 的代表，标签取 $`\lfloor\lambda/J\rfloor`$ 和此数加一。跨边禁止相等后，九个代表两两相隔至少 $`J`$。这是普通区间距离。

## 一条边带上独立符号

固定素数。对任一栏，先给每个参数矩阵 $`T_z`$ 乘任意实符号，再按标签合并为 $`A_t`$。总平方和的迹 $`D=\sum_t\mathrm{tr}(A_t^2)=\mathrm{tr}(E^2)\ll_\circ QK^4`$，因为支集不交。由上轮的绝对行和与分组柯西，任意符号下都有

```math
 V=\left\|\sum_t A_t^2\right\|_{\rm op}\ll_\circ JQ^2 B^{-0.8}.
```

令 $`\epsilon_t`$ 为独立公平符号。我们要用的界为

```math
 \mathbb E\,\mathrm{tr}\left|\sum_t\epsilon_t A_t\right|^9
 \ll V^{7/2}D\ll_\circ Q^8K^4 B^{2.45}=:P. \qquad (1)
```

为说明第一步，取独立标准实高斯 $`g_t`$，令 $`\epsilon_t=\mathrm{sgn}(g_t)`$，写 $`X=\sum_t g_t A_t`$。给定符号后，$`X`$ 的条件均值是原符号矩阵乘常数 $`\mathbb E|g_1|>0`$。九次绝对迹是 Schatten 九范数的九次方，故由凸性只需对 $`X`$ 证明第一步。空和直接成立。

对 $`m\ge2`$，将 $`\mathrm{tr}(X^{2m})`$ 中第一个因子展开，对各实变量用高斯密度的导数为负自变量乘密度，分部积分无边界项，得

```math
 \mathbb E\,\mathrm{tr}(X^{2m})
 =\sum_t\sum_{r+s=2m-2}\mathbb E\,\mathrm{tr}(A_t X^r A_t X^s)
 \le (2m-1)V\,\mathbb E\,\mathrm{tr}(X^{2m-2}).
```

确实，在 $`X`$ 的特征基下先取特征值的绝对值，成对交换指标。对 $`x,y\ge0`$ 有 $`x^ry^s+y^rx^s\le x^{r+s}+y^{r+s}`$，因为两个幂差同号。用矩阵项的模平方加权，即逐项以 $`\mathrm{tr}(A_t^2 X^{2m-2})`$ 控制。合计后用 $`V`$。从二次迹期望 $`D`$ 开始，八次和十次分别至多常数倍的 $`V^3D,V^4D`$。对特征值和期望用柯西，得到 (1)。

## 交集内仍保留整段求和

写 $`T=\mathrm{tr}|E|^9`$。仅有顶点限制时，第 645 轮由负谱界和投影压缩给出 $`T/2\le S_{\rm vertex}+O_\circ(Q^8K^4)`$。这里的负谱界来自先分开整列，再作[第 646 轮](646-cubic-trace.md)的扰动。

从 $`S_{\rm vertex}`$ 再用容斥移出边标签相等，展开保留的顶点限制。每个新交集至少有一个边相等条件。给每个相等条件一套独立公平符号，两处各乘相应标签的符号，取期望实现相等。顶点上的符号是对角收缩。在每个受限边位置，选一个涉及该边的条件，固定其他各套符号。该位置剩下的矩阵正是 (1) 中的形式，因为其余边符号对本位置只依赖曲线参数。对不同位置可以选择不同条件来估计各自的矩。

若有 $`h`$ 个受限边位置，$`2\le h\le9`$，先对九因子用迹赫尔德，再对符号期望用赫尔德，交集的带符号贡献取模至多

```math
 O_\circ(P^{h/9}T^{1-h/9}).
```

不要求各位置的矩阵独立。交集个数有固定上界，因此可吸收到 $`T/4+O_\circ(P)`$，任意小幂损失并入后一项。于是 $`T/4\le S+O_\circ(P)`$。这个论证保留矩阵乘积中的相消，未对每个循环分别取模。

在开头假设下，前 $`H_0`$ 个正特征值的和按素数平均至多 $`O_\circ(H^{8/9}P^{1/9})`$。按[第 643 轮](643-spectral-tail.md)回代，相关上界项的指数加 $`p`$ 为

```math
 p+x/2-3\kappa/2-\ell+(4\kappa-x-d+2.45)/18 < -0.021 .
```

例外列由上轮另省 $`0.06`$，其余项沿用第 643 轮。至此无需假设真实伸缩参数可以平均。尚缺九个分离参数上原有符号与曲线值的联合估计。

[CubicMaskB.lean](../lean/CubicMaskB.lean) 的 `B33.bcubmask_pair`、`B33.bcubmask_moment`、`B33.bcubmask_absorb`、`B33.bcubmask_window` 核验非负幂差的配对不等式、相邻偶矩合并、两处受限时的吸收及全窗指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/CubicMaskB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
