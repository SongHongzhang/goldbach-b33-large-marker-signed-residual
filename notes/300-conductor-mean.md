# 导子分组后的三重和最大均方

**第 300 轮，2026-12-16。** [第 299 轮](299-merged-weights.md)对每个模数分别估计乘积落入各剩余类的次数。当乘积长度超过模数时，这会多付一项。现在对模数一起求和。关键是把单位条件留到按导子分组之后再放进系数。以下为纸面推导。

## 共同例外对

设 $R\ge1$， $X_i\ge1$， $Y=X_1X_2X_3$， $L=\log(2RY)$。三组复权 $|a_i|\le1$ 固定，与模数和单位参数无关。对平方自由 $R < r\le2R$，用[第 298 轮](298-unit-boxes.md)的核，置

```math
D_r(b)=\sup_{I_i\subset[1,X_i]}
\left|\sum_{\substack{t_i\in I_i\\(t_1t_2t_3,r)=1}}
K_r(bt_1t_2t_3)\prod_i a_i(t_i)\right| .
```

上确界取所有整区间。则

```math
\boxed{\sum_{r}\sum_{b\bmod r}^{*}D_r(b)^2
\ll (R^2+Y)Y L^{14}.} \qquad (1)
```

星号表示只取单位。还可只保留乘法傅里叶展开中导子 $d$ 满足 $r/d\ge T$ 的特征， $1\le T\le 2R$。此时把 (1) 右端换为

```math
\ll (R^2/T^4+Y/T^2)Y L^{15}. \qquad (2)
```

若 $Y\le R^2$，固定 $J>0$，除至多 $O_J(Y n^{2\sigma} L^{14+6J})$ 个 $(r,b)$ 外，所有区间和每边上确界加总变差至多 $L^J$ 的三组权同时满足 $r n^{-\sigma}$ 的界。取 (1) 中三组固定权为一，分部求和三次，再用平方和计数即得。这里可令新权依赖于 $(r,b)$。

## 一个盒的导子分解

对固定直积盒 $I$，把权按整数乘积 $l$ 合计为 $A_I(l)$，暂不加互素条件。记盒和为 $S_{r,I}(b)$。取乘法变换约定为乘 $\chi$ 后对单位求和，特征在非单位上取零。按上轮的高斯和恒等式和 Parseval，

```math
\sum_b^*|S_{r,I}(b)|^2
=\frac{1}{\varphi(r)}\sum_{\chi\bmod r}
\frac{|\tau_r(\chi)|^6}{r^2}
\left|\sum_l A_I(l)\overline{\chi(l)}\right|^2 .
```

令 $r=de$，其中 $d$ 是局部非主特征所在素数的乘积， $\chi^\circ$ 是相应的模 $d$ 本原特征。局部主特征的高斯和模长为一，其余为素数的平方根。由 $(d,e)=1$，

```math
\frac{|\tau_r(\chi)|^6}{r^2\varphi(r)}
=\frac{d^3}{d^2e^2\varphi(d)\varphi(e)}
=\frac{d}{\varphi(d)}\frac{1}{e^2\varphi(e)},\qquad
\chi(l)=\chi^\circ(l)\mathbf1_{(l,e)=1}.
```

这包括 $d=1$。固定 $e$，序列 $A_I(l)\mathbf1_{(l,e)=1}$ 对所有 $d$ 相同。放宽至 $d\le 2R/e$ 的全部本原特征，按 [Kedlaya 的乘法大筛式 (16.2.1)](https://kskedlaya.org/ant/chap-largesieve2.html)，该组对总平方和的贡献至多为

```math
\frac{(2R/e)^2+Y}{e^2\varphi(e)}\sum_l |A_I(l)|^2 . \qquad (3)
```

大筛的权正是 $d/\varphi(d)$。本原模一也可单独用柯西付 $Y$，不必另加一个模数数目的因子。等价地，对模 $d$ 的加法傅里叶和作单位群 Parseval，只保留本原特征，变换带来的高斯和模平方为 $d$，给出相同的筛权。

对全部 $e$ 求和， $\varphi(e)\ge1$ 已足以给出 (1) 所需的常数。取尾部 $e\ge T$ 时，用 $e/\varphi(e)\le\tau(e)$，并在每个倍比段 $[E,2E]$ 用 $\sum_{e\le2E}\tau(e)\ll EL$，得到 (2) 中的两次衰减。保留指定导子时上述 Parseval 只删去了对应项。

## 三组区间同时取最大值

把每边的整数范围补零到二的幂。任意区间可分成 $O(L)$ 个标准二进制段。三边一起切分后，柯西付 $O(L^3)$，再放宽到所有标准盒的平方和。共有 $O(L^3)$ 组尺度，每组内各盒不交，故

```math
\sum_I\sum_l |A_I(l)|^2
\le\sum_{l\le Y}\tau_3(l)^2\ll Y L^8
```

其中第一重和只在同一组尺度内。这就给出 (1) 和 (2)。共同最大值没有付出按区间个数计的代价。

## 在临界窗内还差多少

取上轮的三个 $X_i$。第 298 轮所需的模数可分成对数多个倍比段， $Y=8n^{7/11+900\varepsilon}$， $R\gg n^{6/11-162\varepsilon}$，故 $Y < R^2$。临界中心略去窗口、阈值和对数损失，逐模合计给 $Y^2/R=n^{8/11}$，这里给 $Y=n^{7/11}$。

若每个模数指定一个单位 $b_r$，直接从 (1) 推得的只有

```math
\frac1{R^2}\sum_r D_r(b_r)\ll L^7\sqrt{Y/R}.
```

临界中心的右端仍有 $n^{1/22}$ 的损失。甚至 $Y$ 个例外对也足以每个模数放一个。因此不能把 (1) 当作对指定移位的节省。这些例外对也不能当作目标整数的例外集，后者另见[第 216 轮](216-below-root.md)。

[ConductorMean.lean](../lean/ConductorMean.lean) 的 `B33.conductor_weight`、`B33.conductor_decay`、`B33.conductor_count`、`B33.conductor_window`、`B33.conductor_point` 核验导子权恒等式、尾部单项衰减、平方和计数、窗口指数及指定参数的标量预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ConductorMean.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析论证与原命题未形式化。下一步固定大素数，保留小模数因子在柯西平方之内，检验乘积中哪些部分能借此得到节省。
