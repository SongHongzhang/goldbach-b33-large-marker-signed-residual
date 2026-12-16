# 固定整数后从整条迹公式提取精确比值

**第 368 轮，2026-12-16。** [上轮](367-sign-product.md)得到的四次项出现在归一化后的二阶逆幂上。下面在整个等式上作平均，把渐近阶数与模数比值同时固定。这里只要求对每个充分大的 $n$ 先取极限，**不要求极限对 $n$ 一致**。这是纸面等式。

## 两个支集先给出有限和

沿用[第 365 轮](365-weyl-sign.md)的 $U=n-\sigma k,V_0=n+\sigma l$、水平 $M$ 和正指标。固定 $n$ 及全部有限截断， $F$ 光滑紧支在 $[L,\infty)^2$ 内， $L\ge 2/M$。取[第 366 轮](366-twisted-kernel.md)的 $F_\tau$。复核 [BBM 式 (2.5)](https://arxiv.org/pdf/1410.5106#page=4)，第一处测试函数取共轭，第二处不取。记第一处自变量为 $u_0,v_0$，两个平方和加一为 $P,Q_0$。第二处自变量之积为

```math
\frac{A_1^2 A_2^2}{u_0 v_0\sqrt{P Q_0}},\qquad
A_1^2 A_2^2=\frac{U V_0}{D_1D_2}.
```

所以 $L^4 D_1D_2\sqrt{P Q_0}\le U V_0$。长元只剩有限多对正模数，范围与 $\tau$ 无关。两个短元仍为零。记 $c_{m;s,t}(A_1^2,A_2^2)$ 为第 366 轮的 $J_{s,t}$ 中 $\tau^{-m}$ 的系数。取 $m=0,1,2$，高斯乘子展开到该阶，下一阶绝对矩有限，余项为 $O_{n,F}(\tau^{-m-1})$。这里 $\tau>0$，常数可在上述有限集合上取最大值。

## 取矩与对角

取非负非零 $b\in C_c^\infty(1,2)$，令 $E b=(zb)'$， $P_m(x)=\prod_{0\le j\le2, j\ne m}(x-j)/(m-j)$。由分部积分， $E$ 把第 $r$ 个逆幂矩乘以 $r$。因此

```math
h_m=\frac{P_m(E)b}{\int b(z)z^{-m}\,dz},
\qquad \int h_m(z)z^{-r}\,dz=1_{m=r}
\quad (0\le r\le2).
```

固定两端不交的允许素数 $u,p$ 和平移 $k,l$。写 $\mathcal P_\tau(U,V_0)$ 为 [BBM 定理 6](https://arxiv.org/pdf/1410.5106#page=5) 在上述指标与 $F_\tau$ 下的完整谱侧。取 $\tau=\Lambda z$，定义

```math
\mathcal A_m=
\lim_{\Lambda\to\infty}
\int h_m(z)\Lambda^m\frac{\tau}{2\pi}
\left(\frac pu\right)^{i\tau}
\left(\frac{U}{V_0}\right)^{i\tau/3}
\mathcal P_\tau(U,V_0)\,dz .
```

先逐点用迹公式，再对整个数值函数积分。对角上 $U=V_0$，测试函数范数不变，余下相位是 $\Lambda z\log(p/u)$。因 $p\ne u$，分部积分任意次足以胜过 $\Lambda^{m+1}$。不需要放大先前的截尾估计。

## 极限

记 $S_{s,t}$ 为 BBM 式 (2.11) 中的 $S^{(M)}(tU,s,1,V_0;D_1,D_2)$。按第 365 轮的相位分离，长元归一化后只余 $\exp(i\Lambda z\log(pD_1/(uD_2)))$ 乘 $J_{s,t}$。比值不等于一时，展开的每项是光滑紧支权乘非零线性频率，分部积分 $m+1$ 次即够。余项只用绝对值，放大后为 $O_{n,F}(\Lambda^{-1})$。比值为一时，由 $M\mid D_1,D_2$ 及 $(p,u)=1$ 得 $(D_1,D_2)=(Mhu,Mhp)$，逆幂矩只留下第 $m$ 项。于是

```math
\boxed{\mathcal A_m=\sum_{h\ge1}\frac{1}{M^2h^2up}
\sum_{s,t=\pm1} S_{s,t}
 c_{m;s,t}\left(\frac{V_0u}{Mhp^2},\frac{Up}{Mhu^2}\right).}
```

这里 $h\ll n/(L^2 M Q)$， $Q$ 为素数尺度。此式证明左侧数值极限存在。它没有把极限移入谱分解，也未给出可用的谱估计。可在两边再作任意有限的端点加权。每个符号的有限和仍乘以自己的系数。下一步在两端的平顶窗上改变各中心的相位，检验能否翻转有限和的符号且消除系数中的平移。

[RatioProbe.lean](../lean/RatioProbe.lean) 的 `B33.rp_support`、`B33.rp_exact`、`B33.rp_diag`、`B33.rp_moments`、`B33.rp_limit` 分别核验支集不等式的推论、互素参数化、对角频率非零、二次插值恒等式和已知逐项极限后的有限和过滤。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RatioProbe.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析步骤及文献公式未形式化，完整命题未证。
