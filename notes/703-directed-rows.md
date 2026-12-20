# 每列都能指定自己的禁用频率

**第 703 轮，2026-12-20。** 在[第 702 轮](702-long-path.md)的乘积里，乘子两两不同。现在每列可以按自己的完整标签指定禁用的内部频率，每个内部频率也可对其他层作同样的指定。只限制每份名单的总质量。同一个频率可以出现在任意多份名单里。

## 保留的和与误差

仍记 $`S=FF^*,\ R=\|S\|_{\rm op},\ R_+=1+R`$。把 $`S^m`$ 展开为

```math
 F I F^* I F I F^*\cdots I F I F^* .
```

这里有 $`m`$ 个列层和 $`m-1`$ 个内部频率层，每个 $`I`$ 表示一层的坐标求和。列层的顶点是 $`(j,\eta)`$，$`\eta=(a,h,w,i,c)`$，频率层的顶点是 $`(l,r)`$。按[第 698 轮](698-base-gram.md)记

```math
 e_r=\sum_\eta|F(r,\eta)|^2\ll_\circ\epsilon,\qquad \epsilon=B^{p+0.10}/K .
```

每个顶点 $`v`$ 都能指定一个频率顶点集合 $`N_v`$，不能含本层的点。要求

```math
 \max_v\sum_{(l,r)\in N_v} e_r\ll_\circ1 . \qquad (1)
```

只保留乘子全异、每个顶点的名单都没有命中所选频率的项，按原权求和，得到矩阵 $`D_m^\circ`$。则对任意固定 $`m\ge2`$，

```math
 \boxed{\|S^m-D_m^\circ\|_{\rm op}\ll_\circ R_+^{m-1/2}.} \qquad (2)
```

中心可逐点任意禁用 $`\lfloor B^{12.9}\rfloor`$ 个频率。包括把每对内部频率强制分离，或让每个相位列指定一份不同的名单。第 700 轮的指数 $`6.125`$ 用于另一种估计，那里控制八次迹。

## 不用插值的随机权

先去掉零行。取 $`H\ge1`$ 为最大名单质量与最大单行质量的共同上界，$`H\ll_\circ1`$。对每个频率顶点 $`s=(l,r)`$ 独立取一对随机变量 $`(X_s,Z_s)`$。略去下标，令

```math
 p_s=e_r/(4H),\quad p=p_s,\quad \rho=(1-p)/(1+p).
```

以概率 $`p`$ 取 $`(1,0)`$。其余质量在 $`(0,\rho^{-1}e^{i\theta})`$ 上，相对 $`d\theta/(2\pi)`$ 的未归一化密度为

```math
 \frac{1-\rho^2}{1-2\rho\cos\theta+\rho^2}-p .
```

分式最小值为 $`(1-\rho)/(1+\rho)=p`$。分母拆成一对共轭因子，各展绝对收敛的几何级数。乘回分子，第 $`k`$ 个傅里叶系数为 $`\rho^{|k|}`$。故密度积分为 $`1-p`$，且

```math
 XZ=0,\qquad \mathbb E(X/p)=1,\qquad
 \mathbb E Z^k=1\quad(k=1,2,\ldots),\qquad |Z|\le1+4p .
```

取 $`G_v=\prod_{s\in N_v} Z_s`$。由 (1) 及 $`H`$ 的选法，$`|G_v|\le e`$。在每个列层插入对角权 $`G_v`$，频率层插入 $`G_s X_s/p_s`$。所有权都插在乘积中的单位矩阵处，不对其中任何权取复共轭。

若先限定乘子全异，所得随机和的期望恰是 $`D_m^\circ`$。命中时有 $`XZ=0`$，未命中时即使多个名单共有同一个邻点，期望仍由正整数次矩给出一。第二个随机和保留全部 $`G`$，把每一处 $`X_s/p_s`$ 换为一。其期望是上轮的 $`D_m`$。因此只需估计同一组随机变量下两个乘积的差，无须估计 $`G_v-1`$。

## 一个频率层的误差

条件于该层以外的所有变量。设 $`P_r=F^*E_{rr}F`$ 为第 $`r`$ 行的外积，满足 $`P_r^2=e_r P_r`$，$`\|\sum_rP_r\|_{\rm op}=R`$。对任意固定 $`j\ge1`$，有

```math
 \left(\mathbb E\left\|\sum_r G_{(l,r)}(X_{(l,r)}/p_{(l,r)}-1)P_r
 \right\|_{\rm op}^j\right)^{1/j}\ll_\circ R_+^{1/2}. \qquad (3)
```

这里 $`G_{(l,r)}`$ 已固定。先证明对任意固定实系数 $`|g_r|\le e`$ 的版本。记 $`U=\sum_r (X_r/p_r)P_r`$。取任意足够大的固定整数 $`k`$，使 $`2k\ge j`$。用独立副本、凸性与符号对称化，照[第 699 轮](699-clean-walk.md)的非交换望远镜证明，任意厄米矩阵 $`A_i`$ 在 $`n`$ 维上满足

```math
 \mathbb E_\pm\left\|\sum_i\pm A_i\right\|_{\rm op}^{2k}
 \le n\,C_k\left\|\sum_i A_i^2\right\|_{\rm op}^k .
```

确实，该轮从 $`2h-2`$ 到 $`2h`$ 的递推对每个 $`h\ge2`$ 都成立，二次迹至多维数乘方差矩阵范数。对称化的差对应

```math
 \sum_r A_r^2=\sum_r g_r^2((X_r-X'_r)/p_r)^2 e_r P_r
 \le 4e^2 H(U+U').
```

令 $`h`$ 为 $`\|U-F^*F\|_{\rm op}`$ 的 $`2k`$ 次均值开根。先取 $`g_r=1`$，由上式和三角不等式

```math
 h^2\le C'_k n^{1/k} H (R+h).
```

因此 $`h\ll_k n^{1/k}H R_+^{1/2}`$。再代回有实权的估计也得到同一上界，分别用于实部、虚部即可。列数 $`n`$ 至多为 $`B`$ 的固定幂。给定任意允许的小幂损失，先选充分大的固定 $`k`$ 再降到 $`j`$ 次均值，即得 (3)。

## 合并各层

用容斥展开乘子全异限制。对每一条要求乘子相等的边取一张独立的乘子符号表，两端乘同一符号。对符号平均恰好实现该交集。固定这些符号，所有列层的对角矩阵范数至多 $`e`$。

把两个随机和的差按频率层作望远镜展开。整段写成首端 $`F`$、列权、各个 $`F^*(\text{频率权})F`$ 与列权交替、末端 $`F^*`$。首末范数之积为 $`R`$。在每一项中，差所在的一层按 (3) 付 $`O_\circ(R_+^{1/2})`$，其他 $`m-2`$ 层各付 $`O_\circ(R_+)`$，因为未抽取部分的范数至多 $`e R`$。对乘积用标量赫尔德，各层无须独立。取期望再合计容斥，得到 $`\|D_m-D_m^\circ\|_{\rm op}\ll_\circ R_+^{m-1/2}`$。加回第 702 轮式 (2) 得本轮 (2)。

取 $`v`$ 为 $`S`$ 的最大特征值单位向量。按第 702 轮的平均吸收，只需 $`\mathcal B\Re\langle v,D_m^\circ v\rangle\le O_\circ(1)`$，仍未证明。下一步考察同时反向禁用列时，相邻的两个随机因子会不会争用同一份矩阵范数估计。

[DirectedRowsB.lean](../lean/DirectedRowsB.lean) 的 `B33.bdirectedrows_density`、`B33.bdirectedrows_radius`、`B33.bdirectedrows_pole`、`B33.bdirectedrows_active`、`B33.bdirectedrows_absorb`、`B33.bdirectedrows_center` 核验圆周密度的非负性、半径、矩的尺度抵消、独立副本差的平方、二次不等式及中心指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/DirectedRowsB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
