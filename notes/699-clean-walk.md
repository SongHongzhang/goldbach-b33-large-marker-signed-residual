# 八次迹中可以移出全部同组重复

**第 699 轮，2026-12-20。** [第 698 轮](698-base-gram.md)的中间频率有很小的行平方和。本轮用独立符号把这个性质用于八次迹，只留下八个不同组的频率。基点、两种模数和第 697 轮的乘子表均可先固定。

## 结论

写 $`P_r`$ 为 $`F`$ 的第 $`r`$ 行的外积，$`D_r`$ 为其同乘子块对角，$`W_r=P_r-D_r`$。沿用上轮的 $`W=\sum_r W_r,\ M=B^{p+0.10},\ \epsilon=M/K`$。将 $`I_u`$ 任意分组，每组至多 $`d_*`$ 个频率，只要求

```math
 d_*^4\epsilon^4 M\ll_\circ 1 .
```

记 $`C`$ 为展开 $`\mathrm{tr}(W^8)`$ 后八个下标分属不同组的项之和。则

```math
 \boxed{\mathcal B\,\Re C\ \le\ O_\circ(1)
    \quad\Longrightarrow\quad \mathcal B\,\mathrm{tr}(W^8)\ll_\circ1.}
```

中心 $`\epsilon^4 M=B^{-24.5}`$，故 $`d_*=B^{6.125}`$ 可用，非整数取下整。取单点组即可去掉全部频率重复。上式左端仍未证明。

## 矩阵符号的八次矩

先给出所需的有限维证明。令 $`Z=\sum_i s_i A_i`$，其中 $`s_i`$ 是独立均匀正负号，$`A_i`$ 为任意固定厄米矩阵。写 $`V=\sum_i A_i^2`$。有

```math
 \mathbb E\,\mathrm{tr}(Z^8)\le840\,\|V\|_{\rm op}^3\,\mathrm{tr}(V). \qquad (1)
```

对 $`k=2,3,4`$，把 $`\mathrm{tr}(Z^{2k})`$ 的首因子展开，固定除第 $`i`$ 个外的符号。以 $`X,Y`$ 分别表示该符号取正、负时的 $`Z`$。条件平均给出

```math
 \tfrac12\mathrm{tr}(A_i(X^{2k-1}-Y^{2k-1}))
 =\sum_{a+b=2k-2}\mathrm{tr}(A_i X^a A_i Y^b).
```

这是非交换望远镜恒等式，$`X-Y=2A_i`$。在两边各自的标准正交特征基下，右边每项是 $`x^a y^b`$ 乘相应的 $`A_i`$ 矩阵元的模平方再合计。以 $`|x|^{2k-2}+|y|^{2k-2}`$ 支配，得到每项至多 $`\mathrm{tr}(A_i^2(X^{2k-2}+Y^{2k-2}))`$。平均再合计，偶次迹均值从前一次至多乘 $`2(2k-1)\|V\|_{\rm op}`$。二次迹均值等于 $`\mathrm{tr}(V)`$，即得 (1)。

## 分组以后仍有小方差

写 $`T=\mathrm{tr}(W^8),\ L_*=1+T^{1/8}`$。对每组 $`J`$ 合计下标相应的 $`P_J,D_J,W_J`$。前两者半正定，迹至多 $`O_\circ(d_*\epsilon)`$。因此

```math
 \sum_J W_J^2\le 2\sum_J(P_J^2+D_J^2)
 \le O_\circ(d_*\epsilon)(F^*F+D).
```

末端括号内矩阵的算子范数至多 $`O_\circ(L_*)`$，迹至多 $`O_\circ(M)`$。应用 (1) 得

```math
 \mathbb E\,\mathrm{tr}\left[\left(\sum_J s_J W_J\right)^8\right]
 \ll_\circ (d_*\epsilon)^4 M L_*^3\ll_\circ L_*^3 .
```

这里及下文的八次迹都先取矩阵幂再取迹。

## 同时处理所有重合

在八个位置的所有两两相等事件上用容斥，检验的是组号。每个非空事件交集，为每条要求相等的边独立配置一张按组编号的符号表，把相应符号乘到两个端点。对符号取平均恰好实现所有等式。每个接触边的位置得到一份边际独立均匀的组符号，尽管不同位置之间有依赖。其余位置仍使用 $`W`$。

八个矩阵的乘积迹绝对值至多各自八次 Schatten 范数之积。简证如下。先对两段四因子用希尔伯特–施密特柯西，再用 $`\|AB\|_2\le\|A\|_4\|B\|_4`$。最后 $`\|AB\|_4^4=\mathrm{tr}(RSRS)`$，其中 $`R=A^*A,\ S=BB^*`$，由柯西至多 $`\mathrm{tr}(R^2S^2)\le\|R^2\|_2\|S^2\|_2`$。下标表示 Schatten 范数。

若有 $`j`$ 个位置接触边，按符号再用标量赫尔德，贡献绝对值至多

```math
 O_\circ\big(L_*^{3j/8} T^{1-j/8}\big)
 \ll_\circ (1+T)^{1-5j/64}.
```

因为 $`j\ge2`$，合计有限个交集后，$`T\le\Re C+O_\circ((1+T)^{27/32})`$。按上轮的 $`\mathcal B`$ 平均，用凹性或赫尔德吸收到左边，得到结论。被估计的是各交集内的带符号总和，不能任意缩小到单项。

下一步检验如何将同组关系放宽到不具有传递性的稀疏关系，同时明确余下项的权。

[CleanWalkB.lean](../lean/CleanWalkB.lean) 的 `B33.bcleanwalk_step`、`B33.bcleanwalk_trace`、`B33.bcleanwalk_eighth`、`B33.bcleanwalk_scale`、`B33.bcleanwalk_center` 核验非交换幂差递推、混合幂比较、八次迹递推常数、尺度及中心指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/CleanWalkB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
