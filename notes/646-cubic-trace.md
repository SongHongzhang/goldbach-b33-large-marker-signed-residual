# 四个标量的完整相关化为一个三次曲线参数

**第 646 轮，2026-12-19。** 在[第 643 轮](643-spectral-tail.md)的两个不同列对上取四个短频率的倒数 $`a,b,c,d`$，都在奇素域中。写 $`\eta`$ 为二次特征，在零处取零。令

```math
 W=\frac{(a+b+c+d)^2}4-(ab+ac+ad+bc+bd+cd),\qquad P=abcd .
```

则列非对角项有精确公式

```math
 \boxed{E_{ij}=\sum_u\eta\big(u((u-W)^2-4P)\big)-2-3/q-q^{-2}.} \qquad (1)
```

特别地，只要分对合法，如何将四个标量分成两列不影响右端。共同伸缩四个标量也不改变它。

## 在例外纤维上少一个点

置 $`p=ab,\ r=cd,\ t=(a+b-c-d)/2`$，于是 $`W=t^2-p-r`$。把第 643 轮末式中的求和变量平移为 $`x=s-(a+b+c+d)/2`$。设

```math
 L=x^2+t^2-2p-2r,\qquad \Delta=p-r.
```

原两个二次式的乘积为 $`L^2-4(tx+\Delta)^2`$。在仿射曲线 $`y^2=L^2-4(tx+\Delta)^2`$ 上令 $`u=(y+L)/2`$，得

```math
 u(L-u)=(tx+\Delta)^2,\qquad
 v=(u-t^2)x-t\Delta,\qquad
 v^2=u((u-W)^2-4pr).
```

最后的三次方程左右之差正是中间方程第一式左右之差乘 $`u-t^2`$。故 $`u\ne t^2`$ 时由 $`v`$ 唯一反解 $`x,y`$，两个点集一一对应。

在 $`u=t^2`$ 上，原方程变成 $`2t\Delta x+2t^2(p+r)+\Delta^2=0`$，三次方程给 $`v^2=t^2\Delta^2`$。若 $`t\Delta\ne0`$，点数分别为一和二。若其中一个为零而另一个非零，点数分别为零和一。这里在 $`\Delta=0`$ 时用到 $`4t^2p\ne0`$。二者同时为零会有相同的和与积，两个无序列对相同，已排除。

因此三次曲线总比原曲线多一个仿射点。两种点数均为 $`q`$ 加相应特征和，结合原式中已扣除的 $`1+3/q+q^{-2}`$，即得 (1)。

## 只保留非退化的一参数族

若 $`W\ne0`$，令 $`\lambda=4P/W^2`$，$`u=Ws`$，则 (1) 的和为

```math
 \eta(W)f_q(\lambda),\qquad
 f_q(\lambda)=\sum_{s\bmod q}\eta\big(s((s-1)^2-\lambda)\big).
```

因 $`P\ne0`$，三次多项式有重根当且仅当 $`W^2=4P`$。对 $`\lambda\ne0,1`$，$`-f_q(\lambda)`$ 正是相应光滑射影三次曲线的弗罗贝尼乌斯迹，点数计入唯一无穷远点。

在[第 645 轮](645-spectral-cover.md)的九次迹充分条件中，可以把 $`E`$ 换成下述实对称矩阵。对角为零，去掉 $`W=0`$ 和 $`\lambda=1`$ 的边，还可逐素数去掉总数至多 $`B^{2.48}`$ 的指定 $`W`$ 值或 $`\lambda`$ 值，其他边只用 $`\eta(W)f_q(\lambda)`$。

确实，固定 $`a,b,c`$，指定 $`W`$ 对 $`d`$ 给二次方程，指定非零 $`\lambda`$ 给首项系数非零的四次方程。每行删边至多 $`O_\circ(K B^{2.48})\ll_\circ\sqrt Q`$，这些项由[第 631 轮](631-dilation-moment.md)各为 $`O(\sqrt Q)`$。其余常数修正的绝对行和至多 $`O_\circ(K^2)`$。总改变量算子范数至多 $`O_\circ(Q)`$。

因此在[第 641 轮](641-column-trace.md)的极分解中把改变量同对角一起估计，仅付 $`O_\circ(Q/K^3)`$。新矩阵负谱的模长仍至多 $`O_\circ(Q)`$，逐项及平方和界不变，故第 645 轮对新矩阵仍成立。这里重新估计整份矩阵，不逐个比较新旧循环中的乘积。十八个短频率的间距限制可以保留。剩余九边循环的带符号上界尚未证明。

在 5 至 31 的九个素数上，从所有非零域元素组成的无序异对中任选两个不同的列对，共 214236 组，逐组核对原四次特征和加一等于三次特征和，且 $`W\ne0`$ 时核对缩放。包括 $`t\Delta=0`$ 的 14892 组、$`W=0`$ 的 7933 组和有重根的 6930 组。只核有限等式。下一步检验 $`f_q`$ 的完整乘法变换。

[CubicTraceB.lean](../lean/CubicTraceB.lean) 的 `B33.bcubtrace_sym`、`B33.bcubtrace_curve`、`B33.bcubtrace_mid`、`B33.bcubtrace_last`、`B33.bcubtrace_exception`、`B33.bcubtrace_scale` 核验四标量对称式、曲线换元、例外纤维的方程及缩放。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/CubicTraceB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
