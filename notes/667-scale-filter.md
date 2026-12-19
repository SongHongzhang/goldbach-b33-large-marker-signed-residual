# 用非负平方移出两组乘积比值的循环区间

**第 667 轮，2026-12-19。** 在[第 666 轮](666-box-fibre.md)的实际行、原盒 $`I`$ 上，写

```math
 r=k/k',\quad u=w/v,\quad s_1=ru,\quad s_2=r/u,
 \qquad M_1=Q\sqrt{Q/H}\,B^{-27}.
```

逐素数选非零元群的生成元。循环区间按这个生成元的指数模 $`N=q-1`$ 排列。对 $`s_1,s_2`$ 分别指定一段长度至多 $`M_1`$ 的区间，中心可以逐行变动。只保留两者各自落在区间外的四元组，记剩余和为 $`V_h^*`$。中心尺度下，$`M_1=B^{75}`$。有纸面充分条件

```math
 \boxed{\mathbb E_q\sum_{h\ {\rm actual}} V_h^*
 \ll_\circ QK^3 B^{-27}
 \quad\Longrightarrow\quad
 \mathbb E_q A_{\rm orig}^2\ll_\circ B^{-p-0.10}.} \qquad (1)
```

左侧待证。还可在余集内移出上轮的两批任意值，因为上轮按绝对值计数。以下的区间估计依赖符号。

## 先对一边作平方

令 $`F_{kw}=\mathcal K_q(\alpha^2/(h^2kw))`$，这是实对称矩阵。定义

```math
 C_h(k,k')=\sum_w F_{kw}F_{k'w},\qquad
 H_h(\lambda)=\sum_{k,k'}\lambda(k/k')C_h(k,k')^2
 =\sum_{w,v}\left|\sum_k\lambda(k) F_{kw} F_{kv}\right|^2.
```

插入 $`\chi(s_1)\psi(s_2)`$ 的四核和记作 $`V_h(\chi,\psi)`$。相位为 $`(\chi\psi)(r)(\chi/\psi)(u)`$。先对 $`w,v`$ 求和得到模平方，去掉外层相位后用矩阵对称性。另一顺序也成立，所以

```math
 |V_h(\chi,\psi)|\le \min\{H_h(\chi\psi),H_h(\chi/\psi)\}.
```

## 同时支配所有平移

用 $`\chi_j`$ 表示在生成元上取 $`e^{2\pi i j/N}`$ 的特征。设区间的归一化展开系数为 $`b_j`$。令 $`M=\lfloor M_1\rfloor`$，$`d_0=\lceil N/M\rceil`$。令 $`d`$ 从 $`d_0`$ 开始倍增，直到首次达到或超过 $`2N`$。取

```math
 B_j=C\sum_d \frac1d\sum_{m\equiv j\bmod N}(1-|m|/d)_+,\qquad
 W(z)=\sum_j B_j\chi_j(z).
```

对最短代表 $`j`$，由几何级数 $`|b_j|\ll\min(M/N,1/|j|)`$，零频用第一项。取首个 $`d\ge2|j|`$，对应项至少 $`C/(2d)`$。故绝对常数 $`C`$ 充分大就有 $`B_j\ge|b_j|`$。每个尺度的系数总和为 $`C`$，最大值至多 $`O(1/d+1/N)`$。并且

```math
 W(z)=C\sum_d d^{-2}\left|\sum_{m=0}^{d-1}\chi_m(z)\right|^2,
 \qquad 0\le W(z)\ll\log q,\quad \max_j B_j\ll M/N .
```

单个区间的四核和的模长至多 $`\sum_j B_j H_h(\chi_j)`$。两个区间的交集用 $`H_h(\chi_i\chi_j)`$，系数为 $`B_i B_j`$。展开 $`H_h`$ 分别得到 $`W(r)`$ 与 $`W(r)^2`$。由非负性和上界，容斥后三项的总绝对代价至多对数倍的

```math
 \sum_h\sum_{k,k'} W(k/k') C_h(k,k')^2 . \qquad (2)
```

这里已消去逐行选区间的自由度。直接使用带平移的傅里叶系数无法保证逆变换在所需位置非负。

## 加权列对

写 $`P_q=\sum_{k,k'}W(k/k')`$。用[第 662 轮](662-two-box-truncation.md)原盒的八矩，得

```math
 P_q=\sum_j B_j|\widehat f(\chi_j)|^2
 \ll_\circ K^2 M/Q + K(D_q M)^{1/4}.
```

第一项来自主特征。其余用加权赫尔德，使用 $`\sum B_j\ll\log q`$ 和最大系数界。由 $`M_1^{1/4}\le K\sqrt{Q/H}\,B^{-27}`$ 及素数平均，

```math
 \mathbb E_q P_q\ll_\circ K^2\sqrt{Q/H}\,B^{-27}.
```

在[第 641 轮](641-column-trace.md)交换两盒，把无序异对列 $`\{k,k'\}`$ 乘以 $`\sqrt{W(k/k')}`$。权关于取逆对称。新的列格拉姆矩阵对角范数至多对数倍的 $`Q`$。非对角项的模至多常数乘 $`\sqrt{QW_i W_j}`$，故非对角矩阵的平方和开根至多 $`O(\sqrt Q P_q)`$。行矩阵的迹与平方和开根仍分别至多 $`O_\circ(HK),O_\circ(\sqrt H K)`$。加回 $`k=k'`$ 后，(2) 的素数平均至多

```math
 O_\circ\left(HK^3+QHK+\sqrt{QH}K\mathbb E_q P_q\right)
 \ll_\circ HK^3+QHK+QK^3 B^{-27}.
```

前两项独立回代。按上轮末节，在除以 $`HK^4`$ 后开根再除以 $`L`$，三项指数加回 $`p`$ 后分别为

```math
 p-\ell-\kappa/2,\quad p-\ell+(x-3\kappa)/2,\quad
 p-\ell+(x-d-27-\kappa)/2 .
```

全窗均小于 $`-0.10`$，得到 (1)。这里只控制移出的区间。下一步检验四个位置的指数不再成对相反时，能否只靠一个受控的扭曲平方和原四次迹吸收交项。

[ScaleFilterB.lean](../lean/ScaleFilterB.lean) 的 `B33.bscalefilter_product`、`B33.bscalefilter_square`、`B33.bscalefilter_kernel`、`B33.bscalefilter_major`、`B33.bscalefilter_cost`、`B33.bscalefilter_window` 核验双比值相位分解、模平方、双系数乘积、三角权下界、主项代价及全窗指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ScaleFilterB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
