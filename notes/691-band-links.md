# 余类分组后按两端谱段的乘积删边

**第 691 轮，2026-12-20。** 把[第 690 轮](690-sparse-links.md)的有向关系放到任意余类分组上。若只用组大小来估计范数，大组很难处理。这里改按每组的特征值分段。即使某一端较大，另一端足够小也能移出。

## 先按组截掉高端

沿用[第 689 轮](689-moving-frame.md)的 $`T_i,\tau,\Omega,\mathcal U`$。对任意分组，将各组中超过 $`\Omega`$ 的特征值及相应方向去掉，余下矩阵记为 $`S_i`$。则逐保留素数

```math
 \mathcal U\sum_i\langle\xi_u,(T_i-S_i)\xi_u\rangle
 \ll_\circ\frac{1}{g\Omega}\mathcal U\sum_{i,j:\lambda_{ij}>\Omega}\lambda_{ij}^2
 \ll_\circ\tau.
```

每一组仍按模 $`g`$ 的余类分块，可选单余类支撑的特征基，投影权至多 $`O_\circ(1/g)`$。用上上轮式 (1) 合计一次即可。这里没有先截总矩阵再假定各组与该截断交换。

## 关系的两端可以取不同谱段

取 $`1\le D\le B^{1.75}`$，设 $`\sigma=\tau^2/(D^2\Omega)`$。将 $`(0,\Omega]`$ 分成底段 $`(0,\sigma]`$ 及向上加倍的区间，最后一段截在上端。以 $`a,b`$ 记区间右端，写 $`S_{ia}`$ 为对应的谱部分。令

```math
 y_{ia}=S_{ia}\xi_u,\quad t_{ia}=\langle\xi_u,y_{ia}\rangle,\quad
 t=\sum_{i,a} t_{ia},\qquad \|y_{ia}\|^2\le a t_{ia}.
```

每对谱段单独给定组间有向关系 $`R_{ab}`$，出入次数上界为 $`d_1,d_2`$。若 $`ab d_1d_2\le \tau^2`$，则

```math
 \sum_{(i,j)\in R_{ab}}|\langle y_{ia},y_{jb}\rangle|
 \le\sqrt{ab d_1d_2\sum_i t_{ia}\sum_j t_{jb}}\le \tau t .
```

只须沿边用一次柯西。合计所有谱段只损对数幂。对剩下的有序项只需

```math
 \mathcal E_* \sum_{a,b}\sum_{(i,j)\notin R_{ab}}
       \Re\langle y_{ia},y_{jb}\rangle\ \le\ O_\circ(\tau^2).
```

确实，将上轮的平均平方论证用于 $`\sum_i S_i`$，先得到 $`\mathcal E_* t\ll_\circ\tau`$，再加回高端即可。此条件仍未证。各组低端的二次型没有逐组按 $`\tau`$ 计费。

## 一张指定关系中还要保留什么

例如给出一张出入次数都至多 $`D`$ 的关系。在其内部，保留 $`ab>\tau^2/D^2`$ 的部分，其余可移出。底段从不出现于保留部分。每个保留方向对的特征值乘积大于 $`\tau^2/(4D^2)`$。记这样的方向对数为 $`N_u`$，则

```math
 \boxed{\mathcal U\sqrt{N_u}\ll_\circ D^2 B^{c_0-\gamma}.}
```

为证此式，重看第 689 轮非对角界。原对角上界 $`O_\circ(L B^{\delta'}/K)`$ 除以 $`\sigma`$ 后的指数至多

```math
 p+0.10-\kappa+c_0-2\gamma+2(1.75)< -0.14.
```

故该轮超额积分可从 $`\sigma/2`$ 开始。由同一非对角矩阵 $`E_u`$ 得

```math
 \frac{\tau^2}{4D^2}\sqrt{N_u}
 \le\sum_{i,j:\lambda_{ij}>\sigma}\lambda_{ij}^2\le 4\|E_u\|_{\rm HS}^2.
```

第一步将每个方向对的乘积平方放到全部有序对的乘积平方和中，再开根。取平均并用该轮式 (2) 即得结论。中心取 $`D=B^{1.75}`$，底段上端为 $`B^{-26.8}`$，方向对数开根后的平均指数为 $`12.7`$。这里既没有估计方向对数本身的平均，也没有移出指定关系之外的项。

下一步回到未分组的完整平方，取平方乘子代替加法平移，检验能否在留下的短比中排除整数等式、同行与同列。

[BandLinksB.lean](../lean/BandLinksB.lean) 的 `B33.bbandlinks_trim`、`B33.bbandlinks_pairs`、`B33.bbandlinks_schur`、`B33.bbandlinks_window`、`B33.bbandlinks_center` 核验高端合计、方向对计数、两端乘积判据、全窗余量及中心指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/BandLinksB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
