# 两列频率的分组与共同取样

**第 530 轮，2026-12-17。** [第 529 轮](529-row-rectangle.md)直接控制了同频率项。这里利用这一步削减需要同时考虑的频率对。固定分组和随机抽取给出不同的充分条件。以下只对第 529 轮的矩形目标作比较。

## 同频率项给出的误差预算

沿用上轮两段 $`i=s,b`$ 和 $`J_i,C`$。对每个频率 $`k`$，以有序组 $`(q,\rho,m,m')`$ 为坐标，取

```math
 z_k(q,\rho,m,m')=Q^{-1}\overline{y_m(k)}\,y_{m'}(k),
 \quad m\ne m',\qquad
 T_i=\frac{C^2 B^{-2p}}{J_i}.
```

只取本段的原像，区间不含的频率补零。于是

```math
 \left\|\sum_k z_k\right\|^2=\mathbb A_i(U+D),\qquad
 \sum_k\|z_k\|^2=\mathbb A_i D\ll_\circ T_i B^{-\beta_i},
 \quad(\beta_s,\beta_b)=(6.95,0.34).
```

这里用第 529 轮小原像的未取整预算 $`p+7-\kappa-0.97<-6.95`$。记 $`d_s=B^{6.9}`$，$`d_b=B^{0.33}`$。两段分别做以下测试，各自任选一种。

## 确定的分组

任给至多 $`d_i`$ 个组，对频率作划分。由柯西，

```math
 \left\|\sum_k z_k\right\|^2
 \le d_i\sum_G \left\|\sum_{k\in G}z_k\right\|^2.
```

因此只要同组异频率的矩形和乘 $`d_i`$ 以后，实部上界为 $`O_\circ(T_i B^{-\delta})`$，其中 $`\delta>0`$，即可。右侧的同频率成本至多 $`O_\circ(T_i B^{-0.01})`$。按坐标分别做柯西，允许每个坐标用不同划分。例如可强制 $`k,l`$ 在同一个指定模数下同余，模数不超过 $`d_i`$。

另一个用途是删去矩形的一部分。逐坐标对频率向量施加算子范数至多 $`d_i`$ 的矩阵权，所得二次型之和的模至多 $`d_i\mathbb A_i D`$。特别是每行每列非零项至多 $`d_i`$ 个、各项模长至多一的权，可直接移出。这一说法也适用于稠密的带符号权，只要确有相应的算子范数界。

设频率总数为 $`N`$。若试图对所有向量统一证明

```math
 \left\|\sum_k z_k\right\|^2
 \le d_i\sum_k\|z_k\|^2+
 \mathrm{Re}\sum_{k\ne l}w_{kl}\langle z_k,z_l\rangle ,
```

固定非零权的无向支集至少要有 $`(N^2/d_i-N)/2`$ 条边。因为把独立集内的向量全取同一个单位向量，其余置零，得独立数至多 $`d_i`$。随机排列顶点，选择比所有邻居都早的点，得到独立集，其大小均值为 $`\sum_v(1+\deg v)^{-1}\ge N^2/(N+2|E|)`$。均分为 $`\lfloor d_i\rfloor`$ 组在量级上达到此界。这个限制只适用于固定支集、固定权和全体向量。

## 只取两个互斥集合

还有一个只检验一对集合的办法。令 $`\theta=1/(2d_i)`$。给每个整数频率贴上在圆周上均匀的标签，任意两个不同频率的标签独立。在同一组标签下取两个不相交的长 $`\theta`$ 区间，入选的频率集合记为 $`A,B'`$。定义

```math
 X=\sum_k z_k,\quad X_A=\theta^{-1}\sum_{k\in A}z_k,\quad
 X_{B'}=\theta^{-1}\sum_{k\in B'}z_k,\qquad
 L=\sup_{\rm original\ weights}\mathrm{Re}\langle X_A,X_{B'}\rangle .
```

取权的范围含零，故 $`L\ge0`$。任一中位数均满足

```math
 \boxed{\sup_{\rm original\ weights}\|X\|^2
 \ll \mathrm{med}\, L+O_\circ(T_i B^{-0.01}).}
```

固定原权以后，两份偏差的均方各为 $`(\theta^{-1}-1)\mathbb A_i D`$。若两偏差的范数均不超过 $`\|X\|/8`$，则交叉实部至少为 $`\|X\|^2/2`$。否则 $`\|X\|^2`$ 至多为两偏差模平方和的 $`64`$ 倍。因此在 $`L`$ 不超过其中位数的事件上积分，利用事件概率至少一半，最后再对事先固定的权取上确界即得。这里没有把上确界与期望交换。两个集合不相交，补权为 $`\theta^{-2}`$。取样的结论只用作充分条件。

可取独立均匀圆周变量 $`a,b`$，把频率 $`k`$ 的标签设为 $`a k+b\bmod1`$。固定第一份标签后，$`a`$ 仍均匀，乘以非零整数 $`l-k`$ 后仍均匀，故两点独立。此时所有模数、原像和整数对可共用同一次取样。两集合的大小期望各为 $`\theta N`$，方差至多 $`\theta N`$，故同时不超过两倍期望的概率趋于一。若用相邻区间，所有入选差还满足 $`\|a(l-k)\|_{\mathbb R/\mathbb Z}\le2\theta`$。

固定分组的支集下限不约束这种先固定向量再平均的证明。两种办法都未证明所余矩形的抵消。下一步检查直接选取倒数差而不引入新的随机斜率时，能删去哪些特殊位置。

[PairSieveB.lean](../lean/PairSieveB.lean) 的 `B33.bpairsv_block`、`B33.bpairsv_second`、`B33.bpairsv_cross`、`B33.bpairsv_small`、`B33.bpairsv_support` 核验分组柯西的实数版、抽样偏差系数、两份扰动的比较、两段预算及支集下界的代数步骤。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/PairSieveB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。矩阵与解析推导未形式化，完整命题未证。
