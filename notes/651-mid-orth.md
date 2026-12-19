# 对两步路径共享的频率作完整正交

**第 651 轮，2026-12-19。** 从[第 641 轮](641-column-trace.md)未删边的无序列对矩阵 $`U`$ 开始。设 $`S`$ 为第二频率盒，$`m=|S|\ll_\circ K`$。用所有非零域元素作行和列，写

```math
 F_{xv}=\mathcal K_q(c_0/(xv)),\quad X=FF^*,\quad
 P=F_S F_S^*,\quad \alpha=m/(q-1),\quad Z=P-\alpha X .
```

下标 $`S`$ 只限制列。以 $`\Pi`$ 表示行空间上垂直于常数的正交投影，$`\circ`$ 表示逐项乘法，$`\mathrm{off}`$ 表示把对角置零。设 $`\nu_i`$ 为

```math
 N=\Pi\,\mathrm{off}(P\circ Z)\,\Pi
```

的正特征值，按降序排列并补零。[第 643 轮](643-spectral-tail.md)原非对角矩阵 $`E`$ 的正特征值也这样记为 $`\lambda_i`$。本轮得到逐素数双向比较

```math
 \boxed{|\nu_i-2\lambda_i|\ll_\circ Q.} \qquad (1)
```

所以在该轮的中段正谱条件中可以直接用 $`\nu_i`$。零均值权使问题转到行坐标，但还须估计这份谱。

## 中间列的两种取向

写 $`c=1+1/q`$。对 $`v`$ 作完整求和，得 $`X_{xy}=q{\bf1}_{x=y}-c`$。确实，用[第 631 轮](631-dilation-moment.md)的定义把第二个实核写成共轭。对 $`1/v`$ 求和，两个内部指标 $`a,b`$ 满足 $`xa=yb`$ 时得 $`q-1`$，其余得负一。限制等式时 $`e_q(a-b)`$ 的和为 $`q{\bf1}_{x=y}-1`$，无限制时为一。合并并除以 $`q`$ 即得公式。由对称性，$`F^*F`$ 也相同。

设 $`G=U^*U`$，$`Y_{xw}=F_{xw}^2`$，其中 $`w\in S`$。路径 $`G_{i,\{w,v\}}G_{\{w,v\},j}`$ 对所有中间列求和得到 $`(G^2)_{ij}`$。展开两个内积，固定 $`x,y,w`$，对 $`v`$ 的权取 $`\alpha+({\bf1}_S(v)-\alpha)`$，产生 $`\alpha X_{xy}+Z_{xy}`$。再对 $`w`$ 合计给出因子 $`P_{xy}`$。在有序和中减去 $`v=w`$，余下每个无序异对恰好出现两次。因此

```math
 \begin{aligned}
 2UU^*&=P\circ Z+\alpha q\,\mathrm{diag}(P)-\alpha cP-YY^*,\\[2pt]
 2G^2&=U^*(P\circ Z)U+\alpha q U^*\mathrm{diag}(P)U
          -\alpha c U^*PU-U^*YY^*U .
 \end{aligned} \qquad (2)
```

这里 $`\mathrm{diag}(P)`$ 仅保留原对角。末两项带负号，作上界时可以整块舍去。由 $`P_{xx}\le4m`$，在任意单位向量上令 $`t`$ 为 $`G`$ 的二次型值，$`u=\alpha qm`$，$`b`$ 为第二行首项的二次型值。则 $`2t^2\le b+4ut`$，故 $`t^2\le b+4u^2`$。均值给出的特征值尺度至多 $`O_\circ(K^2)`$，全窗 $`K^2/Q < B^{-4.97}`$。

## 相等频率项的反向代价

式 (2) 第一行中的 $`YY^*`$ 有大的常数方向。由[第 630 轮](630-kernel-isometry.md)式 (2) 及主特征计算，函数 $`\mathcal K_q(z)^2-1`$ 的全部未归一乘法变换模长至多 $`\sqrt q`$。用归一特征基，完整矩阵 $`(F_{xw}^2-1)_{x,w}`$ 将每个特征送到其共轭乘相应系数与单位相位。截列和投影都是收缩，故 $`\|\Pi Y\|_{\rm op}\le\sqrt q`$。

另有 $`\|P\|_{\rm op}\le q`$，$`|P_{xx}Z_{xx}|\ll m^2`$。因此 $`\|N-2\Pi UU^*\Pi\|_{\rm op}\ll_\circ Q`$。而每个无序异对的列和等于 $`-c`$，所以

```math
 \|G-U^*\Pi U\|_{\rm op}
 =c^2\binom m2/(q-1).
```

$`U^*\Pi U`$ 与 $`\Pi UU^*\Pi`$ 有相同的非零特征值。最后 $`G-E`$ 只是原格拉姆矩阵的对角，范数 $`O(Q)`$。依次用极小极大原理并取正部即得 (1)。全程无须把 $`E^2`$ 展成带非交换对角修正的乘积。

因此在第 643 轮指定的 $`B^{32.3}< i\le H_0`$ 上，替换误差合计至多 $`O_\circ(HQ)`$，低于该轮 $`HQB^{2.8}`$ 的预算。不能将这个完整化套在[第 650 轮](650-cubic-mask.md)筛过的九边循环上。下一步利用实际行对只取 $`x/y=k/k'`$ 这一限制，直接检查 $`P_{xy}`$ 在这些比值上的高矩。

取 $`q=11,17,29,43,71,101`$，$`c_0=1`$，$`S=\{\pm1,\pm2,\pm3\}`$，逐项浮点核对 $`X`$ 与 (2) 第二行，最大偏差分别小于 $`10^{-13}`$ 和 $`10^{-11}`$。有限检验只检查恒等式。

[MidOrthB.lean](../lean/MidOrthB.lean) 的 `B33.bmidorth_zero`、`B33.bmidorth_path`、`B33.bmidorth_absorb`、`B33.bmidorth_squeeze`、`B33.bmidorth_window` 核验完整求和系数、逐项分拆、均值吸收、双向误差合并及全窗尺度。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/MidOrthB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
