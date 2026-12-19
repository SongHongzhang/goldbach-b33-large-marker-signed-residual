# 三个短平移的二矩可以移出全部重合项

**第 671 轮，2026-12-19。** 在[第 670 轮](670-grid-shift.md)的保留中心上，固定 $`k'`$，独立均匀平移 $`k,w,v`$。平方后只须估计两份平移在三个位置都不相同的部分。三个位置的作用不同。第一处重合要用短相关的六矩，后两处重合可用两种二矩，但须推迟一部分求和。

## 二矩的次序

沿用[第 668 轮](668-gram-mask.md)的记号。只考虑 $`c_0>0`$，否则第 641 轮已够。令

```math
 J=[-D,D]\cap\mathbb Z,\quad m=2D+1,\quad
 \theta=\sqrt{Q/H}/K,\qquad \tau=\mathcal B/(HK^4)\asymp\theta\rho .
```

写 $`b=k'`$，仅本篇用这个字母指第四个固定频率，核中公共单位不变。令 $`u=(i,j,l)\in J^3`$，$`S(u)=S_h(k+i,b,w+j,v+l)`$。用尖括号表示按尺度除的求和，$`q,h`$ 分别除以 $`Q,H`$，原盒中每个位置除以 $`K`$，平移用概率平均。让 $`k,w,v`$ 的中心各自限于 $`z+J\subset I`$，$`b\in I`$。定义

```math
 M(q,h,k)=\left\langle {\bf1}_G(\mathbb E_u S(u))^2\right\rangle_{b,w,v},
 \quad
 N(q,h,k)=\left\langle{\bf1}_G\mathbb E_{u,u'}
 {\bf1}_{i\ne i',\,j\ne j',\,l\ne l'}S(u)S(u')\right\rangle_{b,w,v}.
```

$`N`$ 是带符号量，指示限制后不重算概率。由柯西，
$`|T_\nu|/(HK^4)\ll_\circ\langle\sqrt M\rangle_{q,h,k}`$。以下证明

```math
 \boxed{\left\langle\sqrt{\max(N,0)}\right\rangle_{q,h,k}\ll_\circ\tau
 \quad\Longrightarrow\quad
 \mathbb E_q A_{\rm orig}^2\ll_\circ B^{-p-0.10}.} \qquad (1)
```

左侧待证。全局二矩的充分预算是 $`\tau^2`$，中心指数 $`-64.4`$。式 (1) 允许先在每个 $`q,h,k`$ 开根。特别地，只需 $`\langle\max(N,0)\rangle\ll_\circ\tau^2`$，但不能直接丢掉负部的影响而用 $`\langle N\rangle`$ 替换此条件。

记 $`M_i`$ 为二矩展开中要求 $`i=i'`$ 的部分，其余坐标不限。多下标表示同时要求。固定共用的平移后，其余平移独立，故每项都是非负条件平方乘相应概率。容斥给出

```math
 M\le\max(N,0)+M_i+M_j+M_l+M_{ijl},\qquad M_{ijl}\ll_\circ m^{-3}.
```

最后一项的中心指数是 $`-92.4`$。以下只在形成非负平方后放宽 $`G`$。

## 两种二矩

对 $`r,b\in I`$ 定义

```math
 C_z(r,b)=\mathbb E_{t\in J} F_{r,z+t}F_{b,z+t},\qquad
 R(r,b)=K^{-1}\sum_{a\in I} F_{ra}F_{ba}.
```

每个 $`q,h,k`$ 定义

```math
 U=\mathbb E_{i,i'} R(k+i,k+i')^2,\qquad
 V=\left\langle\mathbb E_i C_v(k+i,b)^2\right\rangle_{b,v}.
```

则 $`\langle U+V\rangle_{q,h,k}\ll_\circ\theta`$。事实上取滑动窗口向量 $`x_r(z)=m^{-1/2}{\bf1}_{r\in z+J}`$。范数至多一，内积总量至多 $`O_\circ(Km)`$。把[第 668 轮](668-gram-mask.md)的 $`E(x)`$ 除以 $`HK^3m`$，按两种展开分别得到 $`\langle U\rangle`$ 与 $`\langle C_v(r,b)^2\rangle_{q,h,r,b,v}`$。后一式支配 $`\langle V\rangle`$，因为 $`k+i=r`$ 的平均重数至多一。所用上界是 $`\mathcal B/(HK^3m)\ll_\circ\theta`$。同时重合两处时，余下一处给这样的短相关，另外两核有界。于是 $`\langle M_{ij}+M_{il}+M_{jl}\rangle\ll_\circ\theta/m^2`$，中心指数 $`-84.6`$。

## 第一处重合

此时条件平方是 $`C_w(r,b)^2 C_v(r,b)^2`$，其中 $`r=k+i`$。用两项四次幂的均值支配乘积，得到

```math
 \langle M_i\rangle\ll_\circ m^{-1}\langle C_v(r,b)^4\rangle_{q,h,r,b,v}
 \ll_\circ m^{-1}(\theta^{3/2}+H/Q). \qquad (2)
```

证明第二步。记 $`X=h^2r,Y=h^2b\bmod q`$。若有另一组 $`(h',r',b')`$ 映到同一对而 $`h^2r\ne(h')^2r'`$ 为整数不等，标记原组。按[第 643 轮](643-spectral-tail.md)的计数，$`rb'=r'b`$ 是整数等式，频率四元组有 $`O_\circ(K^2)`$ 个。两行确定后，非零差只有约数级个素因子。标记占比平均至多 $`O_\circ(H/Q)`$，直接用有界性。未标记处首坐标按整数分解只有约数级个原像，次坐标也随之确定。

固定窗口和素数，在完整非零 $`X,Y`$ 上展开 $`C_v^6`$，此时每个因子由 $`\mathcal K_q(\alpha^2/(X(v+t)))`$ 和对应的 $`Y`$ 因子组成。六个位置全部偶重至多 $`15m^3`$ 组。其余用 [Fouvry、Kowalski、Michel 推论 3.3](https://arxiv.org/pdf/1405.2293#page=18)，秩二、六个变换、加性频率零。上述分式变换只在零有极点，窗口中的非零频率模素数互异，故至少一个变换为奇重。每个完整和为 $`O(\sqrt Q)`$，文献的核符号在偶次积中消去。双坐标总六矩至多

```math
 O(Q^2/m^3+Q)\ll Q .
```

故未标记处的归一六矩至多 $`O_\circ(Q/(HK^2))=O_\circ(\theta^2)`$。与二矩插值得 (2)。标记部分直接计入四矩，若先并入六矩会损失余量。

## 第二或第三处重合

对 $`M_j`$，令 $`a=w+j`$。固定该平移后条件平均为

```math
 F_{ba}\,\mathbb E_i F_{k+i,a} C_v(k+i,b).
```

平方后用 $`F_{ba}^2\le4`$，合计 $`w,j`$ 并放宽到整个 $`a`$ 盒。写 $`c_i=C_v(k+i,b)`$，则

```math
 \left\langle(\mathbb E_i F_{k+i,a}c_i)^2\right\rangle_a
 =\mathbb E_{i,i'}R(k+i,k+i')c_i c_{i'}
 \le \sqrt U\,\mathbb E_i c_i^2.
```

因此 $`M_j\le4\sqrt U V/m`$。交换两列可得同样的 $`M_l`$ 上界。先开根，再用赫尔德，

```math
 \left\langle\sqrt{M_j}+\sqrt{M_l}\right\rangle_{q,h,k}
 \ll_\circ m^{-1/2}\langle U\rangle^{1/4}\langle V\rangle^{1/2}
 \ll_\circ m^{-1/2}\theta^{3/4}.
```

这一步没有断言 $`\langle\sqrt U V\rangle\ll_\circ\theta^{3/2}`$。

## 全窗余量

写 $`y_0=\log_B\theta,\ m_0=\kappa-c_0`$。[第 513 轮](513-shift-range.md)的参数窗取 $`6a+4c+\gamma < 5.1`$。有 $`3m_0>x`$，$`x-3\kappa,-\kappa < y_0-c_0`$，且

```math
 \max(3y_0/2-m_0,d-x-m_0)<2(y_0-c_0)-0.29 .
```

中心两项分别为 $`-65.3,-64.8`$。利用平方根次可加性和上轮式 (2) 即得 (1)。还没有控制三处平移都不同的部分。下一步把两个列中心先合计，检验能否只用四矩并放宽平移差的分离尺度。

[ShiftFaceB.lean](../lean/ShiftFaceB.lean) 的 `B33.bshiftface_square`、`B33.bshiftface_omit`、`B33.bshiftface_gram`、`B33.bshiftface_interp`、`B33.bshiftface_cross`、`B33.bshiftface_window` 核验条件平方展开、容斥上界、格拉姆展开、四矩插值的标量式、整数比例与全窗余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ShiftFaceB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
