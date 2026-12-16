# 三个中心在近二重根方向上的谱定位

**第 373 轮，2026-12-17。** 固定[第 372 轮](372-probe-norm.md)的整数和所有指标。令 $k=i\tau/3$， $\tau\ge1$。谱参数集中在 $(-k,-k,2k)$ 的单位尺度邻域，以下给出完整谱平方意义下的精确说法。关键一步是先在两个微分方程之间消去一阶导数的大系数。

## 归一化与 Mellin 平移

按 [BBM 式 (2.6)、(2.7)、(2.10)](https://arxiv.org/pdf/1410.5106#page=5)，写 $x_j=\log y_j$， $V_j=4\pi^2 y_j^2$， $w=\widetilde W_\mu/(y_1y_2)$， $f(x)=\overline{F(y)}/(y_1y_2)$。内积第一变量线性，扭曲后为

```math
T_\tau f=\int_{\mathbb R^2} w(x)e^{k(x_1-x_2)} f(x)\,dx,\qquad
\|F\|_{\rm BBM}=\|f\|_{L^2(dx)} .
```

写 $T_{\tau,U}f=\widetilde A(1,U)T_\tau f$， $U=n+l$ 为任一允许正指标。谱内积使用包含离散和连续部分的完整测度。这里直接用未归一化的傅里叶系数，首系数非零时可选相位使其为正，零时保留原系数。两端顺序为 $A(m_1,m_2)\overline{A(n_1,n_2)}$。不要求指标与水平互素。

令 $E_j$ 为三个 $\mu$ 的基本对称多项式， $E_1=0$。记 $G(s,t)$ 为 $w$ 的逆 Mellin 积分中乘 $y_1^{-s}y_2^{-t}$ 的核。由 Gamma 递推，

```math
\begin{aligned}
4\pi^2(s+t)G(s+2,t)&=(s^3+E_2s+E_3)G(s,t),\\[2pt]
4\pi^2(s+t)G(s,t+2)&=(t^3+E_2t-E_3)G(s,t).
\end{aligned}
```

在分子 Gamma 极点右侧工作，固定每个谱参数。可取足够靠右的双竖线，向右再移二不跨极点。由 Stirling 公式，指数部分至多为参数相关常数乘 $\exp(-\pi(|\Im s|+|\Im t|)/2)$，容许任意固定多项式。因而可逐次移线和微分。相加后先在核上约去 $s+t$，令 $S_j=-\partial_{x_j}$，得

```math
\begin{aligned}
E_2 w&=A(S)w,\quad A(S)=V_1+V_2-S_1^2+S_1S_2-S_2^2,\\[2pt]
E_3 w&=B(S)w,\quad B(S)=V_1 S_2-V_2 S_1+S_1S_2(S_2-S_1).
\end{aligned}
```

第二行由第一条平移式的 $(S_1+S_2)V_1-S_1^3-S_1 A(S)$ 得到。两处 $S_1 V_1=V_1(S_1-2)$ 的修正抵消。这里 $V_j$ 表示乘法算子。

## 同时消去两个大项

置 $a=E_2+3k^2$， $c=E_3+kE_2+k^3$。把导数移到测试端， $S$ 换成 $(\partial_1+k,\partial_2-k)$，最后的两个算子中势函数只与异坐标微分相乘。所以对 $T=T_{\tau,U}$ 有

```math
\boxed{\begin{aligned}
a\,Tf&=T\left[(A(\partial)-3k(\partial_1-\partial_2))f\right],\\[2pt]
c\,Tf&=T\left[(B(\partial)-3k\partial_1\partial_2)f\right].
\end{aligned}}
```

第二行右端不含 $k^2$ 项。重复应用任一行 $j$ 次，除以 $\tau^j$ 后，测试函数是有限个固定光滑函数的有界系数组合，支集不增大。原支集满足[短元消失条件](365-weyl-sign.md)，对每个这样的函数应用上轮的同端公式即得

```math
\int \left(1+|a/\tau|^{2j}+|c/\tau|^{2j}\right)|Tf|^2\,d\varpi
\ll_{n,f,j}1 .
```

## 直接恢复无序根

把 $\mu_j+k$ 按模从小到大重排成 $x,y,z$。则

```math
x+y+z=3k,\qquad xy+z(x+y)=a,\qquad xyz=c .
```

因此 $|z|\ge\tau/3$， $|xy|\le3|c|/\tau$， $|z-3k|=|x+y|\le3(|a|+|xy|)/\tau$。再用 $|x|\le\sqrt{|xy|}$ 和 $|y|\le|x+y|+|x|$。对 $R\ge1$ 及任意固定 $N$ 得

```math
\int_{\max(|x|,|y|,|z-3k|)>R}|Tf|^2\,d\varpi\ll_{n,f,N}R^{-N}.
```

这一步适用于复根，未假设温性。有限指标组合可逐个使用，交叉尾项可在尾部用柯西。取上轮 $\tau=b(\Lambda+W_0 s)$， $b=1,2,4$。先限于 $|W_0s|\le\sqrt\Lambda$，其余由快速衰减和谱平方有界舍去。各中心取 $R=\sqrt\Lambda$，即使乘上 $\Lambda^{m+1}$，尾部仍趋零。保留部分的最大根模长为 $2b\Lambda/3+O(\sqrt\Lambda)$，三个区域互不相交。

由此可以分别研究三个谱区，仍须带原系数合计。下一步检查近二重根中的真正重合与非温谱的质量。这些结论没有给出[第 371 轮式 (1)](371-polar-slice.md)所需的带符号估计。

[WallPair.lean](../lean/WallPair.lean) 的 `B33.wp_mellin`、`B33.wp_second`、`B33.wp_third`、`B33.wp_twist`、`B33.wp_shift`、`B33.wp_small`、`B33.wp_largest`、`B33.wp_recover` 核验三次式、二阶消元、势函数移位后的代数、扭曲组合、根平移及复根模长界。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/WallPair.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
