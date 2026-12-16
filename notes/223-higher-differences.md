# 整个余项的例外子集与高阶加法关系

**第 223 轮，2026-12-16。** [上一轮](222-global-exception.md)的证明中可以保留目标整数的相位。这样能把[第 219 轮](219-common-differences.md)的共用差值集合扩到标记上端，并同时控制任意阶的加法关系。

## 结论

固定 $A>0$，置 $\mathcal L=\log(2N)$。在 $[N,2N]$ 内取满足 $|F(n)|>N\mathcal L^{-A}$ 的整数所成集合的任意子集 $E$，记 $R=|E|$。也可用上一轮的 $G(n)$。存在固定 $\delta>0$ 和常数 $C=C(A)$，令

```math
 H=N^{11/24-\delta},\qquad \lambda=\mathcal L^{-C}.
```

在选择 $E$ 之前即可确定一个偶函数 $W:\mathbb Z\to[0,1]$，满足

```math
 \sum_{z\in\mathbb Z}W(z)^2\le H,\qquad
 \sum_{\mathbf n,\mathbf m\in E^h} W\left(\sum_{i=1}^h(n_i-m_i)\right)
 \ge (\lambda R)^{2h}\quad(h=1,2,\ldots).
 \qquad (1)
```

对所有 $h$ 用同一函数。这里的 $C$ 也可依赖预定的比较形式。定义 $r_h(s)$ 为 $E^h$ 中和为 $s$ 的有序元组数，允许重复。则

```math
 \boxed{\displaystyle\sum_s r_h(s)^2\ge
 \frac{(\lambda R)^{2h}}{H}.}
 \qquad (2)
```

例如，若 $E$ 中两个三元组的和相同就必为同一个多重集，则 $R\le 6^{1/3}\mathcal L^{2C} N^{11/72-\delta/3}$。这些界仍容许单个整数出现例外。

## 对各分离项取正测度

使用上一轮共同弧、标记比较和固定盒。先令逐点误差小于 $N\mathcal L^{-A}/2$。取 $\kappa$ 如该轮，令 $\delta=\kappa$。剩余部分除以 $N$ 后可写成

```math
 \sum_i c_i u_i(n)\int_0^1 f_i(\alpha)\mathrm e(-n\alpha)\,d\alpha,
 \qquad c_i\ge0,\quad \sum_i c_i\le\mathcal L^{C_1},\quad |u_i(n)|\le1.
```

这里 $i$ 包括两个盒和标记分离指标， $u_i(n)$ 包含所有依赖于 $n$ 的系数及盒的取舍指示。函数 $f_i$ 是两个固定多项式在去掉大值集后的乘积除以 $N$，积分域外置零。由上一轮两处平方积分，

```math
 \int|f_i|\le\mathcal L^{C_2},\qquad
 \int|f_i|^2\le N^{11/24-2\kappa+o(1)}\le H.
```

取 $p_i=c_i/\mathcal L^{C_1}$ 和 $d\mu_i=|f_i|\mathcal L^{-C_2} d\alpha$，必要时增大两个非负常数。每个测度的总质量及 $\sum p_i$ 分别至多一。置

```math
 W(z)=\sum_i p_i|\widehat\mu_i(z)|,\qquad
 \widehat\mu_i(z)=\int\mathrm e(-z\alpha)\,d\mu_i(\alpha).
```

正测度保证 $W$ 为偶函数，柯西与 Parseval 给出

```math
 \sum_z W(z)^2\le\sum_i p_i\sum_z|\widehat\mu_i(z)|^2\le H.
```

## 保留目标整数的相位

对每个 $n\in E$ 选模为一的 $\gamma_n$，使近似式的值同向。令

```math
 P_i(\alpha)=\sum_{n\in E}\gamma_n u_i(n)\mathrm e(-n\alpha).
```

取 $C>A+C_1+C_2+1$。由门槛和三角不等式，

```math
 \lambda R\le\sum_i p_i\int |P_i|\,d\mu_i .
```

在指标和圆周的联合测度上使用 Hölder，因总质量至多一，有

```math
 (\lambda R)^{2h}\le\sum_i p_i\int |P_i|^{2h}\,d\mu_i .
```

展开右边，每个有序元组对所带系数的模至多一。先对该元组取傅里叶系数的模，再合计 $i$，就得到 (1)。若分离级数无限，绝对和及 $|P_i|\le R$ 保证每个固定阶都可这样求和。不需要各分离项的目标相位相同。

令 $b_h(z)=\sum_s r_h(s)r_h(s-z)$。由 (1) 对 $z$ 用柯西，得到 $\sum_z b_h(z)^2\ge(\lambda R)^{4h}/H$。此处左边是 **$2h$ 阶**的加性能量，不能直接把指标改作 $h$。为得到所有阶的 (2)，另用上一节的密度平方界。对同一联合积分在每个 $i$ 上用柯西，令 $t$ 为任意正整数，则

```math
 (\lambda R)^t
 \le\sum_i p_i\int |P_i|^t d\mu_i
 \le \sqrt H\sum_i p_i\left(\int_0^1 |P_i|^{2t}\,d\alpha\right)^{1/2}
 \le\sqrt{H\sum_s r_t(s)^2}.
```

最后一步由全圆正交， $P_i^t$ 在每个和处的系数模至多 $r_t(s)$。取 $t=h$ 即证 (2)。

## 可以限制哪类例外集

若 $r_h(s)\le B$，则由 $\sum_s r_h(s)=R^h$ 得 $\sum_s r_h(s)^2\le BR^h$。代回 (2)，在 $R>0$ 时约去 $R^h$，得 $R\le (BH)^{1/h}\lambda^{-2}$。特别是和确定多重集时可用 $B=h!$。

另取 $\mathcal D_h$ 为 $W(z)\ge\lambda^{2h}/2$ 的所有整数并补入零。由 (1)，大小至多 $1+4H\lambda^{-4h}$，且至少 $\lambda^{2h}R^{2h}/2$ 个元组对的和之差落在其中。对 $h=1$，可从整个例外集中取极大子集，使不同元素之差都避开 $\mathcal D_1$。该子集大小至多 $2\lambda^{-2}$，因为只有对角对贡献。由极大性，整个例外集被至多这么多个 $\mathcal D_1$ 的平移覆盖。此处没有证明 $\mathcal D_1$ 的倍增率小，不能直接从该覆盖推出短等差段结构。

## 核验范围

[HigherDifferences.lean](../lean/HigherDifferences.lean) 核验门槛、有限加权平方界、配对与重数预算、约去正因子及三元组的指数。测度论、解析估计和完整冻结命题未形式化。

按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/HigherDifferences.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。
