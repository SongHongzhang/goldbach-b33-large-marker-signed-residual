# 用两端各自的伸缩把三个中心减为一个

**第 375 轮，2026-12-17。** [三个中心](372-probe-norm.md)分属[不同的谱区](373-wall-pair.md)。现在保留原素数权和相位，只改变测试函数及平移系数。扣去精确对角后，单中心已能提取目标，且在精确模数比值上没有低阶残留。以下仍先固定 $n$，所有参数和四个投影取自[第 371 轮](371-polar-slice.md)。

## 有限傅里叶和上的精确条件

对每个允许素数 $u$，在圆周上取点集

```math
\mathcal E_u=\bigcup_{1\le h\le B^{17}}\frac1{hu}\mathbb Z/\mathbb Z .
```

任意两个不同的点，圆周距离至少为 $1/(uhh')\gg B^{-119.0001}$，因为两个分母共用 $u$。点数也至多是 $O(B^{119.0001})$。在这些点上，[第 369 轮](369-sign-window.md)的 $C_u^a$ 各阶正次导数均为零。的确，每点与 $y/u$ 相等或相距至少 $1/(hu)>1/X$。

存在支集在 $|k|\le K$ 的系数 $\tilde b_u^a(k)$，其三角多项式在 $\mathcal E_u$ 上与 $C_u^a$ 的零至四阶导数**完全相同**，且对任意固定 $A$ 有

```math
\sum_{|k|\le K}|\tilde b_u^a(k)-b_u^a(k)|\ll_A B^{-A}.
```

先截断原系数。由 $K/X\gg B^{0.05}$，全部五种误差都小于任意固定负幂。取五个 Schwartz 函数 $\phi_j$，傅里叶支集在 $(-1,1)$， $\phi_j^{(d)}(0)=1_{d=j}$， $0\le d,j\le4$。可先把一个零点处取值为一的带限 Schwartz 函数分别乘以零至四次单项式，再作三角消元。令 $N=\lfloor B^{140}\rfloor$。在各点 $z$ 放置

```math
\sum_{m\in\mathbb Z}\phi_j(N(x-z+m)).
```

它的频带在 $[-N,N]$，系数绝对和有界。用 $N^{-d}\partial_x^d$ 在各点取样，所得方阵等于单位阵加上每个元素任意次幂小的误差，因为不同点的间距乘 $N$ 至少为 $B^{20}$，同点的非零周期副本也快速衰减。维数只有固定幂，故最大行和范数下可用几何级数求逆。解出修正后即得所述系数。另一端的 $p$ 同法。特别是两端半和与半差仍有原范数上界。

## 每端只用自己的指标

记 $U=n+k,\ V_0=n+l,\ r=U/n,\ b=V_0/n$。用

```math
F_{r,\tau}(u_0,v_0)=r(u_0/v_0)^{-i\tau/3}F(u_0,v_0/r)
```

作 $U$ 端测试， $V_0$ 端换成 $b$。伸缩在 BBM 范数上等距。令 $P_\tau^*(k,l)$ 为 [BBM 定理 6](https://arxiv.org/pdf/1410.5106#page=5) 两端测试不同的完整谱矩阵。用复极化得到，长元中第一组变量用 $\overline{F_{r,\tau}}$，第二组用 $F_{b,\tau}$。这与谱侧 $U$ 端用 $\langle\widetilde W,F_{r,\tau}\rangle$， $V_0$ 端用相应内积的共轭一致。短元仍为零， $k=l$ 时对角仍为 $\lVert F\rVert^2$。

两长元参数的平方为 $bU_\circ,rV_\circ$，其中 $U_\circ=nD_1/D_2^2,\ V_\circ=nD_2/D_1^2$。提出[第 366 轮](366-twisted-kernel.md)的原比值相位。第一组正变量改为 $u_0,rv_0$，记 $a_0=U_\circ/u_0,\ b_0=V_\circ/v_0$。于是

* 两测试函数的标量 $rb$ 抵消外部的 $1/(rb)$，对数测度不变。
* 第二组未伸缩的坐标变成 $b_0\sqrt P/Q,\ ba_0\sqrt Q/P$，再用 $F_{b,\tau}$ 中的伸缩，因子 $b$ 恰好消失。
* 设 $p_1,p_2$ 是[第 367 轮](367-sign-product.md)的两个有理函数 $p,q$。原指数相位中只剩

```math
s u_0 x + t r v_0 y + b_0 p_2 + b a_0 p_1 .
```

它在横向原点为零。故取 $2d$ 次横向导数后在原点代值，所得系数是 $k,l$ 的总次数至多 $2d$ 的多项式。其常数项就是未经平移的系数。没有随 $k,l$ 变化的支集边界。

## 单中心公式

沿用第 372 轮的 $v_\tau,w_\tau$，仅把各 $b_u^a$ 换成上面的有限修正版，分别记为 $\tilde v_\tau,\tilde w_\tau$。定义

```math
D_\chi^*(\tau)=\sum_{k,l}\tilde v_\tau(k)\tilde w_\tau(l)
 \left(P_\tau^*(k,l)-1_{k=l}\lVert F\rVert^2\right).
```

取同一带限平均 $\rho$，宽度 $W_0=B^{187}$， $\tau=\Lambda+W_0 z$。对 $m=0,1,1,2$ 分别对应 $\chi=1,s,t,st$，有

```math
\boxed{\lim_{\Lambda\to\infty}
\int_{|W_0 z|\le\Lambda/2}\rho(z)
 \frac{\tau^{m+1}}{2\pi}D_\chi^*(\tau)\,dz
=\mathfrak P_\chi(F)+O_A(B^{-A}).}
```

先对扣除对角的完整公式展开到 $m$ 阶。两端支集下端仍为 $\gg\sqrt Y$，故非精确比值沿用第 372 轮的频率间隔，展开项的平均全为快速衰减。对固定 $n$，余项合计为 $O_{n,F}(1/\Lambda)$。

精确比值给出 $D_1=Mhu,D_2=Mhp$。由 $D_1D_2\ll n^2/Y^2$ 有 $h\ll B^{16.3204}$，故两端分数连同符号均在各自的点集中。先在每一层展开有限和。平移正次幂的加权和等于相应三角多项式的导数乘常数，至四阶全为零。常数项的取值和原平顶窗完全相同。因此[第 369 轮的层筛选及符号反演](369-sign-window.md)在这里对每一阶都是精确的。

零阶与 $s,t$ 无关，一阶至多含 $1,s,t$ 三种符号。故只要 $d < m$，对应的投影恒为零，**在乘 $\tau^{m-d}$ 之前已严格消去**。第 $m$ 阶留下该投影的有限和，其与原 $\mathfrak P_\chi(F)$ 的差只来自第 369 轮原窗的误差。这个误差没有再乘频率幂。对归一化测试函数族，误差可用固定有限阶光滑范数平方控制，阶数可依赖所需的 $A$。

因此可以改证左端极限满足第 371 轮式 (1) 的上界。若只对修正前的窗使用近似平顶，先固定 $n$ 再让 $\Lambda$ 增长时，不能按上述理由消去低阶项。新公式仍放大 $\tau^{m+1}$，也未获得 $n$ 一致的谱界。下一步检验有限频率中心是否够用。

[SingleCentre.lean](../lean/SingleCentre.lean) 的 `B33.sc_gap`、`B33.sc_mesh`、`B33.sc_scale`、`B33.sc_phase`、`B33.sc_flat`、`B33.sc_kill`、`B33.sc_single` 核验网格间距、指数、伸缩、相位分离、有限矩对多项式的作用、符号消去及单中心提取的代数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SingleCentre.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
