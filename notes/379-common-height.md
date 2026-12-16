# 长平移在同一高度上的傅里叶投影

**第 379 轮，2026-12-17。** [第 378 轮式 (2)](378-null-band.md)中的两端测试随各自指标改变。固定谱向量，合计同端平移，可以精确消去指标幂相位。再移到有理点对应的坐标，计算新特征。下述公式不作截尾，也不逐个谱向量取极限。

## 从未归一化的系数开始

用 [BBM 第 4 至 6 页](https://arxiv.org/pdf/1410.5106#page=4)的坐标和第一变量线性的内积。写 $x=x_2$，令

```math
C_{m,j}(x;y,h)=\int_{[0,1]^2}
 \varpi(x_1,x,x_3;y,h)e(-m x_3-j x_1)\,dx_3\,dx_1 .
```

$C_{0,1}$ 关于 $x$ 周期为一。令 $P_U(G)$ 是由 $e(x_1+Ux)G(y,Uh)$ 生成的庞加莱级数， $d\nu(y,h)=dy dh/(yh)^3$。直接展开内积，用式 (2.7) 再换元，

```math
\begin{aligned}
\langle\varpi,P_U(G)/U\rangle
&=\frac1U\int \overline{G(y,Uh)}
 \int_0^1 C_{0,1}(x;y,h)e(-Ux)\,dx\,d\nu(y,h)\\[2pt]
&=\widetilde A_\varpi(1,U)\langle\widetilde W_\mu,G\rangle .
\end{aligned}
```

这里 $1/U$、傅里叶展开的 $1/U$ 与换元的 $U^2$ 抵消。第 5 页式 (2.8) 后的 $\mathcal N$ 若按首系数的平方读，与式 (2.10) 分母的写法不相容。由展开可见，改用归一化系数 $A$ 时，乘积要**乘**首系数模平方。全程使用 $\widetilde A$ 与原谱测度，首系数为零的向量也保留。

按式 (2.10) 的指标顺序， $m$ 端为 $(1,U)$， $n$ 端为 $(1,V_0)$。前一端取上式，后一端整体取共轭。用复极化在式 (2.5) 分别取第一处的 $\overline G$ 和第二处的另一测试。保留完整的谱分解，连续部分按谱测度几乎处处使用展开。所有平移和均有限，完整内积由平方可积的庞加莱级数的谱配对给出。

## 两个消去和一次展开

沿用[第 377 轮](377-wide-shift.md)的记号， $U=n+k$， $r=U/n$， $\lambda=i\tau/3$。令 $G(y,h)=r(y/h)^{-\lambda}F(y,h/r)$。在第一行直接置 $h=v/n$，有 $n^2r/U=n$ 及 $U^\lambda(y/(Uh))^\lambda=(y/h)^\lambda$。于是

```math
U^\lambda\widetilde A_\varpi(1,U)\langle\widetilde W_\mu,G\rangle
=n^{1+\lambda}\int (y/v)^\lambda\overline{F(y,v)}
 \int_0^1 C_{0,1}(x;y,v/n)e(-Ux)\,dx\,d\nu(y,v).
```

记左边乘 $b_u^a(k)$ 后的和为 $E_u^a$。取 $\widehat\phi(z)=\int\phi(w)e(-zw) dw$，泊松求和给出

```math
\boxed{\begin{aligned}
E_u^a={}&\frac{n^{1+\lambda}}{N}
\int (y/v)^\lambda\overline{F(y,v)}\int_{\mathbb R}
\widehat\phi(z)e(-z/R)\\[2pt]
&\times\sum_{c=1}^{u-1} e(an c/u)
 C_{0,1}(-c/u+z/N;y,v/n)\,dz\,d\nu(y,v).
\end{aligned}}
```

具体地， $k$ 所乘的是 $-(x+c/u)$。把 $\widehat\phi(N(x+c/u+j))$ 的全部整数副本沿实线展开， $e(-nx)$ 留下 $e(nc/u-z/R)$。固定谱向量时原坐标的积分在紧集上，实线尾部由快速衰减控制。另一端用相同实窗时 $b_p^b(l)$ 为实数，因为分子成对。固定素数对的谱部分正是 $(p/u)^{i\tau}\int E_u^a\overline{E_p^b} d\varpi$。外部复权 $\alpha_u\beta_p$ 原样相乘，若并入第二个向量须放入 $\overline{\beta_p}$。对角仍按第 377 轮精确扣除。

## 分数中心处保留下来的频率

写 $h=v/n$， $t=z/(Rv)$， $x=-c/u+ht$。取 $A c-bu=1$，把 行向量为 $(A,b)$ 与 $(u,c)$ 的矩阵 $\gamma$ 嵌入左上角，属于水平群。上半平面作用和第三列分别给

```math
\begin{gathered}
d^2=(uh)^2(1+t^2),\qquad
 y'=yd,\quad h'=h/d^2,\quad x'=A/u-th',\\[2pt]
 (x_3',x_1')^{\mathsf T}=\gamma(x_3,x_1)^{\mathsf T}.
\end{gathered}
```

这里 $d>0$。右乘二维旋转使上左方块恢复上三角，第二个对角元是旧值乘 $d$，第三列不变。二维环面换元保持测度。由 $x_1=-u x_3'+A x_1'$，

```math
C_{0,1}(x;y,h)=C_{-u,A}(A/u-th';y',h').
```

因此 $c$ 求和等于按 $A$ 的非零剩余类求和，权为 $e(an\bar A/u)$， $\bar A$ 为模逆。这里不能把振幅视作与 $A$ 无关。由上三角整数平移， $C_{m,j}(x+1)=C_{m,j+m}(x)$，故选择不同提升没有影响。

右乘两个实单参数子群 $I+sE_{13}$ 和 $I+sE_{23}$ 时，第三列的变化分别为 $s(y'h',0)$ 和 $s(x'y',y')$。故在这两个方向上，除去公共的 $2\pi i$，频率分别为 $-u y'h'$ 和 $y'(A-u x')$。其平方和恰为

```math
(u y'h')^2+(y'(A-u x'))^2=(u y'h')^2(1+t^2)=y^2.
```

即使新高度很大，也没有在这两个方向上增大总频率。这个恒等式只限制直接在这两方向分部的办法。还没有估计不同素数之间的谱相关。下一步在新频段上检查合计后的同端谱平方与对角之差，特别要分开两个素数相同的层。

[CommonHeight.lean](../lean/CommonHeight.lean) 的 `B33.ch_measure`、`B33.ch_log`、`B33.ch_center`、`B33.ch_character`、`B33.ch_inversion`、`B33.ch_height`、`B33.ch_modes`、`B33.ch_length` 核验测度因子、对数、中心相位、矩阵恒等式和频率长度。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/CommonHeight.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。谱展开、积分与泊松求和为纸面推导，完整命题未证。
