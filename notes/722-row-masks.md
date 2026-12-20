# 随行变化的倒数相位与逐行频率投影

**第 722 轮，2026-12-20。** 回到[第 707 轮](707-smooth-lift.md)合并位置的循环。对实际的 $`\alpha=A/(Cg)`$，沿用[第 638 轮](638-packed-rows.md)的单位和多项式高度假设，允许逐素数选取，不加第 721 轮的小高度要求。写 $`m_*=qu,\ M=B^{p+0.10},\ \epsilon=M/K`$，在[第 688 轮](688-mode-limit.md)的余窗取

```math
 \eta=\max(\nu,\delta'),\qquad
 D_*=\left\lfloor m_* B^{-\eta}/M\right\rfloor .
```

可在原和中逐 $`q,u,h`$ 移出一批第一频率，使每个保留行上，$`\alpha/(hr)\bmod m_*`$ 在任意长度 $`D_*`$ 的循环区间内至多有 $`O_\circ(1/\epsilon)`$ 个保留频率。中心长度指数为 $`64.3`$。各位置现在有各自的坐标投影。下文证明可重选开根分母，保留原循环判据。

## 按行计数

固定 $`q,u`$ 和两个不同的短频率 $`r,x\in I_u`$。记 $`a`$ 为 $`\alpha(1/r-1/x)`$ 的整数代表。它模 $`q`$ 非零。若在可逆行上两点相距至多 $`D_*`$，必有

```math
 hv=a+m_* k,\qquad |v|\le D_* .
```

右边非零，$`k`$ 只有 $`O_\circ(1+HD_*/m_*)`$ 种。每个右端按有符号约数计行。记 $`E_h`$ 为同一行上异点邻居数超过 $`1/\epsilon`$ 的频率，允许再加固定次同类筛选。合计有向对得

```math
 \frac1{HK}\sum_h|E_h|
 \ll_\circ\frac{\epsilon K^2}{HK}(1+HD_*/m_*)
 \ll_\circ M/H+B^{-\eta}\ll_\circ B^{-\eta}. \qquad (1)
```

最后用 $`d>45.88,\ p+0.10<27.13,\ \nu<4.62,\ \delta'\le r_0/2<3.01`$。任意非空区间内固定一个保留点即可得到所述界。

先完成第 688 轮和[第 692](692-square-shifts.md)至[第 696 轮](696-shift-buckets.md)依赖 $`q,h,w`$ 的位置移出，以及[第 710 轮](710-common-lists.md)的行限制。此后按[第 720 轮](720-dense-residues.md)对 $`X'_h J_h`$ 与 $`M_h P_h Y_h`$ 作柯西，$`P_h`$ 为保留第二频率的坐标投影。前者的平方和除以 $`HgL^2`$ 后由 (1) 至多 $`O_\circ(B^{-\eta})`$。后者仍可用[第 677 轮](677-residue-strips.md)交换两盒的逐素数估计。确实 $`P_h`$ 仅在被平方的频率权上，和补齐的小分子无关，补齐后取绝对值即可去掉，另一完整盒上的核相关不变。因此移出部分的归一化平方至多 $`O_\circ(B^{-p-0.10+\nu-\eta})`$。

## 一个逐行投影估计

记 $`D_h`$ 为投到 **移出集** $`E_h`$ 的对角投影。固定乘积余类 $`z`$，以下对其中的各位置求和。设实对称矩阵

```math
 B_h=S_h+L^{-1}\mathbf1\mathbf1^*,\qquad S_h\ge0,
```

其中 $`S_h`$ 半正定，$`B_h`$ 逐项非负。则

```math
 \left\|\sum_{P=(h,w)\in z} D_h S_h D_h\right\|_{\rm op}
 \ll_\circ \left\|\sum_{P\in z} S_h\right\|_{\rm op}
             +L^{-1}\sum_{P\in z}|E_h| . \qquad (2)
```

先取任意频率集合的指示列 $`v`$，支撑大小为 $`n`$，写 $`y_h=D_hv`$。由 $`0\le y_h\le v`$ 逐坐标成立，

```math
 y_h^*S_h y_h\le y_h^*B_hv
 \le y_h^* S_h v+n|E_h|/L .
```

再用 $`(v-y_h)^*S_h(v-y_h)\ge0`$ 消去交叉项，得到

```math
 y_h^*S_h y_h\le v^*S_h v+2n|E_h|/L .
```

求和后得到指示列所需的估计。为说明任意复向量的情形，记左侧所用的正矩阵之和为 $`T`$，右侧两项之和为 $`C`$。对非负向量 $`x`$ 按坐标递减重排，并令 $`x_{k+1}=0`$，其中 $`k`$ 是维数。它是前 $`j`$ 个坐标指示列以 $`x_j-x_{j+1}`$ 为系数的和。故

```math
 \|T^{1/2}x\|_2
 \le \sqrt{2C}\sum_{j=1}^k x_j(\sqrt j-\sqrt{j-1})
 \le \sqrt{2C(1+\log k)}\,\|x\|_2 .
```

空盒单独略去。分开实虚部及正负部分即得 (2)。这里不能直接对依行变化的投影使用合并矩阵的收缩性。

## 应用在补齐的分子上

沿用第 707 轮的 $`D=\lfloor q/\sigma\rfloor`$，置

```math
 b_i=L^{-1}\left|D^{-1}\sum_{j=0}^{D-1}e_{m_*}(ji)\right|^4,\qquad
 v_{hi}(r)=e_{m_*}(\alpha i/(hr)),\qquad
 B_h=\sum_{i\bmod m_*} b_i v_{hi}v_{hi}^* .
```

零列给 $`L^{-1}\mathbf1\mathbf1^*`$。完整正交后每个元素是两份整数差的卷积计数乘正因子，故逐项实非负。去掉零列即得 $`S_h`$，并有 $`Z_hZ_h^*\le4C_* S_h`$，因为原平方权的额外因子在零处消失，其余处至多 $`4C_*`$。

令 $`J=K/L,\ \Lambda=R_0 J B^{-\delta'}`$。第 707 轮对未投影矩阵的平均范数证明也适用于 $`S_h`$。非零列有同一包络 $`O(\min(1/L,L^3/|i|^4))`$，行内的非零差卷积估计不变。长分子仍用迹，短分子同色异行没有零差，这里必须已经去掉零列。异行非零差的第二批例外素数可按两套包络取并，代价不变。因此逐保留素数，

```math
 \frac1{LQ}\sum_{u,z}^*\left\|\sum_{P\in z}S_h\right\|_{\rm op}
 \ll_\circ\Lambda .
```

式 (2) 的另一项按同样方式平均，每个行至多有 $`O_\circ(K)`$ 个第二频率，由 (1) 至多

```math
 O_\circ\left(\frac{K\cdot HK B^{-\eta}}{LQ}\right)
 =O_\circ(R_0 J B^{-\eta})\ll_\circ\Lambda .
```

于是取 $`\widehat Z_h=(1-D_h)Z_h`$，由两份平方和的上界

```math
 \sum_{P\in z}\widehat Z_h\widehat Z_h^*
 \le 8C_*\sum_{P\in z}(S_h+D_h S_h D_h)
```

得到所需平均范数。可以把原 $`\lambda'_z`$ 增加这份新格拉姆矩阵的范数，仍满足第 688 轮式 (3)。[第 706 轮](706-position-blocks.md)逐位置的附加权照用未投影的行内误差，单位置的范数由左投影收缩，迹和单行质量不增。同乘子块由新分母控制。

## 循环还缺什么

第 707 轮最后的元素公式只须使用新分母，并乘

```math
 \mathbf1_{r\notin E_h}\mathbf1_{x\notin E_h}.
```

因此固定位置和任一端后，实际中心代表 $`s`$ 在长度 $`D_*`$ 的一段内只有 $`O_\circ(1/\epsilon)`$ 种另一端。这可用于[第 716 轮](716-center-bands.md)的同位置方差。不同位置的标签含不同的 $`h`$，不能由此套用[第 719 轮](719-pair-labels.md)先合计位置的结论。带权循环平均仍未证明。下一步先在行平均中扣掉均匀项，检验能否放宽 (1) 的区间，再处理异位置碰撞。

[RowMasksB.lean](../lean/RowMasksB.lean) 的 `B33.browmask_lift`、`B33.browmask_rate`、`B33.browmask_centered`、`B33.browmask_sum`、`B33.browmask_price`、`B33.browmask_center` 核验非零提升、行平均归一化、指示列交叉项的吸收与合计、投影费用和中心指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RowMasksB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
