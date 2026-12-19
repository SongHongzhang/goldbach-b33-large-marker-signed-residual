# 任意余类分组的大特征值方向

**第 689 轮，2026-12-20。** [第 688 轮](688-mode-limit.md)按迹估计，中心最多留下 $`B^{27.1+o(1)}`$ 个大特征值方向。本轮先把整个正矩阵放宽，再分离同频率项。按小分母平均，大方向的数量上界降为 $`B^{9.2+o(1)}`$。即使逐模任意分组，再分别数各组的大方向，合计也有同一上界。

## 分组结论

沿用上轮余窗与记号，固定任一保留的素数。写

```math
 \tau=B^{-m_0},\qquad \Omega=\tau B^{c_0-2\gamma},
 \qquad \mathcal U=L^{-1}\sum_u .
```

对每个小分母 $`u`$ 将保留余类任意分组。记 $`T_i`$ 为限制到第 $`i`$ 组的 $`T_{qu}`$，即

```math
 T_i=Q^{-1}\sum_{z\in i,\ a\bmod g}D_{z,a}^*W_zD_{z,a},
 \qquad T_i\ge0,\qquad \sum_i T_i=T_{qu}.
```

令 $`\lambda_{ij}`$ 为各组特征值，按重数计。则

```math
 \boxed{\mathcal U\sum_{i,j:\lambda_{ij}>\tau}\lambda_{ij}^2
     \ll_\circ B^{2\delta'}\theta/g,\qquad
 \mathcal U\sum_i\#\{j:\lambda_{ij}>\tau\}\ll_\circ B^{c_0-\gamma}.} \qquad (1)
```

中心 $`\tau=B^{-14.1},\ \Omega=B^{-4.9}`$，两项上界的指数分别是 $`-19,9.2`$。以下先证 (1)，再对未分组矩阵说明剩余问题。

## 放宽整个矩阵

由 $`W_z\le G_z/\Lambda`$，先放宽全部保留余类到完整非零域。按[第 640 轮](640-row-lift.md)补齐分子。精确地，原分子权 $`1/L`$ 在原段被该轮非负列权乘固定常数再除以 $`L`$ 支配。故可逐行用常数倍的完整相位矩阵 $`V_h`$ 支配 $`Z_h Z_h^*`$。补列以后只要求行是模 $`qu`$ 的单位，第二频率取完整公共盒。这里使用半正定序，各步都在展开元素前完成。

以 $`P`$ 表示该轮有正有负的有限相位权。按[第 677 轮](677-residue-strips.md)写 $`T_h(r,r')=K^{-1}\sum_w F_{rw}F_{r'w}`$。放宽后有 $`T_{qu}\le C B_u`$，其中 $`C`$ 为固定常数，且

```math
 B_u(r,r')=\mathbf1_{r\equiv r'\bmod g}\,
 \frac{L B^{\delta'}}{K H}
 \sum_h P\left(\alpha(1/r-1/r')/h\right)T_h(r,r').
```

因为 $`K/(Q\Lambda)=L B^{\delta'}/(KH)`$。同频率给出的对角元至多 $`O_\circ(L B^{\delta'}/K)`$。除以 $`\tau`$ 后为 $`O_\circ(B^{p+0.10-\kappa})`$，指数小于 $`-12`$。于是对充分大的尺度有

```math
 T_{qu}\le(\tau/2)\mathrm{Id}+E_u,
```

其中 $`E_u`$ 是 $`CB_u`$ 的非对角部分，不要求它半正定。

## 非对角的平方和

给定不同的 $`r,r'`$ 和小分母，命中相位支撑的行数至多 $`O_\circ(H/L)`$。由[第 678 轮](678-row-cells.md)的整数提升，非零中心代表与行相乘，同余类固定，只有 $`O_\circ(H/L)`$ 个非零提升，每个按有符号约数计行。先保留这个数作柯西。

反过来，固定三元组 $`h,r,r'`$。用共同有理表示 $`b=A/C_1`$。第 640 轮的唯一中心代表表明，除非 $`h\mid A(r'-r)`$，命中的小分母只有约数级个。例外行对给定频率对也只有约数级个，直接用 $`T_h\ll_\circ1`$，故例外部分对 $`\mathcal U\|E_u\|_{\rm HS}^2`$ 贡献至多 $`O_\circ(L^2 B^{2\delta'}/H^2)`$。其余由第 677 轮式 (3) 得

```math
 \mathcal U\|E_u\|_{\rm HS}^2
 \ll_\circ B^{2\delta'}\left(
 \frac{L^2}{H^2}+\frac Q{K^3}+\frac{\theta}g\right)
 \ll_\circ B^{2\delta'}\frac{\theta}g . \qquad (2)
```

确实，非例外的系数是 $`(LB^{\delta'}/(KH))^2`$ 乘 $`H/L`$ 和 $`1/L`$，再乘该轮平方和的尺度 $`HK^2`$。全窗 $`2\ell-2d,\ x-3\kappa < \log_B\theta-\gamma`$，故两项可吸收。

## 为什么可以任意分组

固定 $`s\ge\tau/2`$。令 $`Q_i`$ 投到 $`T_i`$ 中特征值大于 $`s`$ 的方向，$`Q_*`$ 投到所有这些子空间的和。因 $`Q_i\le Q_*`$ 且总秩至少是和空间的维数，

```math
 \begin{aligned}
 \sum_{i,j}(\lambda_{ij}-s)_+
 &=\sum_i\mathrm{tr}(Q_i T_i)-s\sum_i\mathrm{rank}(Q_i)\\[2pt]
 &\le\mathrm{tr}(Q_* T_{qu})-s\,\mathrm{rank}(Q_*)\\[2pt]
 &\le\mathrm{tr}\big((E_u-(s-\tau/2)\mathrm{Id})_+\big).
 \end{aligned}
```

最后一步在 $`E_u`$ 的特征基中逐个用投影的对角元介于零和一之间。乘二再从 $`\tau/2`$ 积到无穷，得 $`\sum(\lambda_{ij}-\tau/2)_+^2\le\|E_u\|_{\rm HS}^2`$。超过 $`\tau`$ 的特征值至多为自身超额的两倍。代入 (2)，再用

```math
 2\delta'+\log_B\theta-\gamma+2m_0=c_0-\gamma
```

就得 (1)。这里没有逐组放宽带符号的核内积，也不要求各组的大方向互相正交。

## 只剩一段权重

现在只取一个组。选 $`T_{qu}`$ 的标准正交特征基 $`e_j`$，每个向量只支撑在模 $`g`$ 的一个余类，因原矩阵按这些余类分块。令 $`w_j=|\langle \xi_u,e_j\rangle|^2`$。原频率权逐项有界给 $`w_j\ll_\circ1/g`$，且 $`\sum_j w_j\ll_\circ1`$。特征值不超过 $`\tau`$ 的部分已达标。超过 $`\Omega`$ 的部分由 (1) 满足

```math
 \mathcal U\sum_{\lambda_j>\Omega}\lambda_j w_j
 \ll_\circ\frac{B^{2\delta'}\theta}{g^2\Omega}
 \ll_\circ\tau.
```

所以第 688 轮式 (2) 只需估计 $`\tau<\lambda_j\le\Omega`$ 的部分。另一项足够的检验是

```math
 \mathcal E_*\sum_{\tau<\lambda_j\le\Omega}
       |\langle \xi_u,e_j\rangle|^4
 \ll_\circ B^{\gamma-c_0}. \qquad (3)
```

由 (1) 和柯西即可。这项检验只需对一组选定的上述特征基成立。中心要求四次和至多 $`B^{-9.2+o(1)}`$。任意分组的秩界并不允许对所有组的小特征值只付一次 $`\tau`$ 的代价。

(3) 尚未证明。下一步保留实际向量，展开 $`T_{qu}^2`$ 的两个余类。在乘积前后各保留一个正平方根，检验能否移出每端至多 $`Q\tau`$ 个邻点的任意关系。

[MovingFrameB.lean](../lean/MovingFrameB.lean) 的 `B33.bmovingframe_excess`、`B33.bmovingframe_count`、`B33.bmovingframe_upper`、`B33.bmovingframe_collision`、`B33.bmovingframe_cost`、`B33.bmovingframe_window` 核验投影秩比较、超额计数、高端权重、内积四次和的柯西、尺度与全窗指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/MovingFrameB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
