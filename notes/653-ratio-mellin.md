# 用一批乘法特征的差值扣除相同行

**第 653 轮，2026-12-19。** 沿用[第 652 轮](652-ratio-block.md)的全部记号。令 $`N=q-1`$，$`\mathcal J`$ 为该轮五个有序频率的集合，要求组号两两相差至少二。写

```math
 u_a(X)=\prod_{w\in a} F_{Xw},\qquad
 A_\chi=\frac1N\sum_{a,b\in\mathcal J}
 \left|\sum_{X\ne0}\chi(X)u_a(X)u_b(X)\right|^2 .
```

以 $`1`$ 表示主特征。差 $`\delta_\chi=A_1-A_\chi`$ 非负。将这些差从小到大排列，记最小 $`m=\lceil N/D^2\rceil`$ 个的平均为 $`\Delta_q`$，其中 $`D=\lceil B^{30.8}\rceil`$。则

```math
 \boxed{\mathbb E_q\Delta_q\ll_\circ QK^5
 \quad\Longrightarrow\quad
 \mathbb E_q A_{\rm orig}^2\ll_\circ B^{-p-0.08}.}
```

中心只取约 $`B^{23.4}`$ 个特征。差值上界尚未证明。

## 先交换两盒

对第一频率盒中的任意 $`O_\circ(KD)`$ 个有序异对 $`(k,k')`$，可在第 652 轮的四次迹里单独控制这些对的总贡献。选择可随素数改变，同一素数的所有行共用。确实，固定这些对后的分子是

```math
 \sum_{h,(k,k')} \left|\sum_{w\in S}
 F_{h^2 k,w} F_{h^2 k',w}\right|^2 .
```

由 $`F_{h^2 k,w}=F_{h^2 w,k}`$，把第一盒的已选异对改为无序列对，重数至多二。用第二盒定义[第 641 轮](641-column-trace.md)的行重数矩阵。其迹和平方范数仍分别至多 $`O_\circ(HK)`$ 和 $`O_\circ(\sqrt H K)`$。照第 652 轮式 (2) 的极分解，归一化后代价至多

```math
 O_\circ\left(Q/K^3+\sqrt{Q/H}\,D/K^2\right).
```

这一步允许所选第一频率对之间没有分组结构。余下位置用第 652 轮式 (3)，其中非负的组内平方项仍由整盒控制。

## 相同行在取差时消失

写 $`G(r)=\sum_{Y\ne0}|V_5(rY,Y)|^2`$。由 $`V_5(X,Y)=\sum_a u_a(X)u_a(Y)`$，展开模平方得

```math
 A_\chi=\frac1N\sum_{r\ne0}\chi(r)G(r),\qquad
 \delta_\chi=\frac1N\sum_{r\ne0}(1-\Re\chi(r))G(r)\ge0 .
```

这里 $`G(1)/N`$ 从每个特征中精确扣除。全体差的平均正好为 $`N^{-1}\sum_{r\ne0,1}G(r)`$。若给每个比值乘上第一盒中有序对的重数 $`n(r)`$，同一正交还给出

```math
 \sum_{r\ne0,1}n(r)G(r)
 =\sum_\chi \left(\left|\sum_{k\in\mathcal I}\chi(k)\right|^2-|\mathcal I|\right)A_\chi .
```

右侧系数之和为零。单独估计主特征时不能忽略其他特征中同一份对角。

## 只保留最小的一批

选取得到 $`\Delta_q`$ 的集合 $`\mathcal C`$，置 $`\phi(r)=m^{-1}\sum_{\chi\in\mathcal C}\chi(r)`$。正交给出 $`\sum_r|\phi(r)|^2=N/m`$。满足 $`\Re\phi(r)>1/2`$ 的比值不超过 $`4D^2`$ 个。由 $`K^2=o(Q)`$，两份比值相等可提升成整数交叉积相等，故 $`\sum_r n(r)^2\ll_\circ K^2`$。柯西给出落在上述比值的有序对至多 $`O_\circ(KD)`$ 个，异对先按首节处理。

余下比值上 $`1-\Re\phi(r)\ge1/2`$，所以这部分 $`\sum_r G(r)`$ 至多 $`2N\Delta_q`$。在第 652 轮最后一步保留这些比值，假设下二矩平均至多 $`O_\circ(Q^2K^5)`$。直接代入该轮的赫尔德不等式，开根除以 $`L`$ 再加回指数 $`p`$，得到

```math
 p-\ell-\kappa/2+(2x-d-2\kappa)/10 < -0.08 .
```

这里重新核算了全窗，未声称达到第 652 轮式 (1) 中的原上界。

取 $`q=23,31,41,53,71,101`$，$`c_0=1`$，第二盒取 1 至 11 的六个正奇数，实验组宽取一。每个五元组只取递增排列，相当于把 $`V_5`$ 除以 $`5!`$。对全部 314 个特征核对差值与比值和，最大浮点偏差小于 $`10^{-9}`$。这只检验有限恒等式。下一步在原有素数平均中直接估计 $`\sum_r n(r)|\phi(r)|^2`$，检验能否再减少所需的特征个数。

[RatioMellinB.lean](../lean/RatioMellinB.lean) 的 `B33.bratiomel_cancel`、`B33.bratiomel_weight`、`B33.bratiomel_bad`、`B33.bratiomel_mult`、`B33.bratiomel_scale`、`B33.bratiomel_window` 核验对角抵消、非负权下界、例外比值及重数、二矩归一化与全窗余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RatioMellinB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
