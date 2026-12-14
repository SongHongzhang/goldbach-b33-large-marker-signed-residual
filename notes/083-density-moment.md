# 改变自由因子下端会产生线性主项

**第 83 轮，2026-12-15。** [第 81 轮](081-marker-slice.md)把计数限制在 $S>0.820305$，当时两侧的自由因子下端都是 $n^{0.06025}$。若将它们都降至 $n^{0.055}$，同一裁剪会留下一个非零的密度项。下面计算其系数，给出两种带符号计数之差。以下为纸面推导。

## 要比较的两个和

令 $L=\log n,\ U=\lfloor n^{1/16}\rfloor,\ X=n^\beta$。在[第 80 轮](080-free-lengths.md)式 (1) 取完整三角形 $n^{0.507} < q < p\le n^{0.51}$。左边素数标记的和记为 $Z$。右边用 $p=cuv,\ d=sx$ 及对侧 $q=c'u'v',\ j=s'x'$，四个长标记因子都超过 $n^{0.2478}$， $x,x'>X$， $d,j\le U$。给右边加上 $S>0.820305$ 后记为 $T_\beta$，包含原式的系数 $1/4$。取[第 9 轮](009-balanced-cutoff.md)的奇异级数 $\mathfrak S(n)$。逐个充分大的整数，对任意固定 $A>0$ 有

```math
T_{0.055}-T_{0.06025}
=\frac{3}{343}n\mathfrak S(n)+O_A(nL^{-A}).
\qquad (1)
```

记 $M_\beta$ 为将 $T_\beta$ 内的 $pda+qjb=n$ 的正整数解数换成 $ng\mathbf1_{g\mid n}/(pdqj)$ 的结果， $g=(pd,qj)$。[第 82 轮](082-varying-cut.md)的完整换权与第 81 轮的偏差估计给出

```math
Z=T_\beta-M_\beta+O_A(nL^{-A}).
\qquad (2)
```

这里用到的三项指数只看两个模数的上端和最小长因子，降低 $\beta$ 后仍有余量。涉及下端的密度论证需另做。第 81 轮已给 $M_{0.06025}\ll_A nL^{-A}$。以下固定 $\beta=0.055$，求 $M_\beta$。

## 六个自由变量的积分

按[第 69 轮](069-twin-marker.md)展开 $g\mathbf1_{g\mid n}$，用 $r\mid pd,\ r\mid qj$ 的 Ramanujan 和 $c_r(n)$。固定 $\delta=10^{-6}$。大于 $n^\delta$ 的模数按该轮的绝对尾界贡献 $O(n^{1-\delta/2+o(1)})$。对每个小模，记

```math
\theta_r(e,f)=\Pr(r\mid efABC),\qquad
A,B,C\ \text{独立均匀地取模}\ r\ \text{的全部余类}.
```

当 $(c,r)=e,\ (s,r)=f$ 时，这是 $r\mid csuvx$ 的余类比例。将 $r/(r,ef)$ 的素因子幂分配给三个坐标，用并集上界可得 $\theta_r(e,f)\le \tau(r)^2ef/r$。

固定 $c,s,c',s'$，按余类依次将 $u,v,x,u',v',x'$ 各自的调和和换成对数坐标积分。原限制是固定有限个乘积比较的布尔组合，在任一坐标上只切出有界个区间。一个固定余类内，每个变量的误差至多 $O(n^{-0.055}L^C)$，由下端和对数权的变差得到，其他坐标求绝对值只费对数。合计短系数的倒数权、至多 $r^6$ 种余类以及 $|c_r(n)|\le r$，在除以 $n$ 后代价至多 $O(n^{-0.055+8\delta} L^C)$。

置

```math
l=\log p,\quad m=\log q,\quad h=\log(d/X),\quad k=\log(j/X),
\quad T=(1.89061-2\beta)L,\quad z=T-l-m-h-k .
```

把 $S>0.820305$ 写成四个长标记因子都大于 $W$，则

```math
\log W=\max\left(0.2478L,\begin{cases}
(z-0.25L)/2 & z\le0.75L,\\ z/3 & z>0.75L .
\end{cases}\right)
\quad t=l-2\log W,\quad t'=m-2\log W .
```

固定 $l,h$ 和对侧的 $m,k$，第一侧 $\log u$ 的允许长度为 $(t-\log c)_+$，同时 $h>\log s$。从 $(\log u,\log v,\log x)$ 换到 $(\log u,l,h)$ 的雅可比绝对值为一。对侧相同。定义

```math
\begin{aligned}
F_e(y)&=\sum_{\substack{a\le \exp(y)\\(a,r)=e}}\frac{\mu_2(a)}a,\qquad
G_e(y)=\int_0^y F_e(v)\,dv,\\ K_r(t,h)&=\sum_{e,f\mid r}\theta_r(e,f)G_e(t) F_f(h).
\end{aligned}
```

两函数在负半轴上取零，端点不影响积分。于是除去 $nc_r(n)/4$ 后的小模密度积分是

```math
\int l m K_r(t,h)K_r(t',k)\,dl\,dm\,dh\,dk,
\qquad (3)
```

区域为 $0.507L < m < l\le0.51L$ 和 $0\le h,k\le\log(U/X)$。

## 核的衰减与两个矩

以下给出对 $r$ 一致的截尾依据。先将 $(a,r)=e$ 的指示写成 $\sum_{d\mid r/e}\mu(d)\mathbf1_{ed\mid a}$。对 $v\mid r$，在 $v\mid a=ij$ 中按 $b=(v,i)$ 拆开，写 $i=bi_0,\ j=(v/b)j_0$。莫比乌斯乘积非零时可用

```math
\mu(b)\mu(v/b)\mu(i_0)\mu(j_0),\qquad
(i_0,v)=1,\quad (j_0,v/b)=1 .
```

前一限制同时保证公因子恰为 $b$ 和 $\mu(i)$ 的乘法公式。若某常数系数为零，对应项全为零。对 $y\ge4\log r+1$，双曲线 $i_0j_0\le \exp(y)/v$ 的平方根分界至少为 $\exp(3y/8)$。两翼及正方形各选一个上限至少到达分界的变量，使用[第 5 轮](005-kernel-decay.md)的互素卷积，另一变量绝对求和。互素卷积在任意上限 $B$ 处，把只含指定素因子的 $d$ 按 $d\le\sqrt B$ 和其余分开，后者的代价至多 $O(\tau(r)B^{-1/4})$。故对任意 $J$，

```math
|F_e(y)|\ll_J\frac{\tau(r)^C}e(1+y)^{-J}
\quad (y\ge4\log r+1).
```

较小非负 $y$ 用 $\tau(r)^C(1+y)^2/e$ 即可。令 $D_e(s)=\sum_{(a,r)=e}\mu_2(a)/a^s$。在 $s>1$ 时这是 $\zeta(s)^{-2}$ 乘有限个局部修正因子，后者在 $s=1$ 有限。因此对 $u>0$， $F_e$ 的拉普拉斯变换为 $D_e(1+u)/u$，令 $u$ 降至零得到 $\int_0^\infty F_e=0$。于是 $G_e(y)=-\int_y^\infty F_e$ 在大 $y$ 有同样的任意次衰减。再取一次变换或分部积分得到

```math
B_e:=\int_0^\infty G_e(y)\,dy
=-\int_0^\infty y F_e(y)\,dy
=\lim_{u\downarrow0}\frac{D_e(1+u)}{u^2}.
\qquad (4)
```

## 主项只来自四个小对数

在 (3) 中， $t,t',h,k$ 任一超过 $0.0001L$ 的部分，按上节及 $\theta_r$ 的界，至多为 $O_J(\tau(r)^C L^{-J}/r^2)$。因为 $4\log r+1 < 0.0001L$，任意对数损失都能吸收。这里约数幂 $C$ 可固定，与所求对数节省无关。若 $z\le0.75L$，则 $t>0.007L$，已经在尾部。

剩余区域有 $\log W=z/3$。固定 $h,k$，换元为 $t,t'$，

```math
l=\frac{5t-2t'+2T-2h-2k}{7},\qquad
m=\frac{5t'-2t+2T-2h-2k}{7},\qquad
dl\,dm=\frac37\,dt\,dt'.
```

原点对应 $l/L=m/L=2(1.89061-0.11)/7$，严格介于 $0.507$ 与 $0.51$。对整个 $[0,0.0001L]^4$，逆变换都满足两个标记的上下界、 $z>0.75L$ 以及 $h,k\le\log(U/X)$。只剩 $l>m$，即 $t>t'$。用同样的尾界把这个小立方体扩到非负正交域，仍要求 $t>t'$。延伸时只用逆变换右端的多项式，不再将其解释成原来的标记。

由 $\int F_e=0$，对固定 $t$ 有 $\int K_r(t,h) dh=0$。所以 $lm$ 展开后，不含 $h$ 或不含 $k$ 的各项积分都为零，只余 $8hk/49$。此时关于 $(t,h)$ 与 $(t',k)$ 对称，严格半区取一半，对角为零测集。由 (4)，(3) 的主项为

```math
\frac37\cdot\frac8{49}\cdot\frac12
\left(\sum_{e,f\mid r}\theta_r(e,f)B_eB_f\right)^2.
\qquad (5)
```

## 为什么出现原来的奇异级数

在 (4) 中，将 $\zeta(1+u)^{-2}/u^2$ 的极限取成一。对 $\ell^a\Vert r$， $B_e$ 的局部权就是生成函数

```math
\left(\frac{1-Z/\ell}{1-1/\ell}\right)^2
```

的系数，按指数截到 $a$，即所有至少为 $a$ 的次数合计到同一类。这来自 $\mu_2$ 在素数幂上的三个系数 $1,-2,1$。两个短系数给出上式的平方，三个均匀余类的赋值各自对应几何级数 $(1-1/\ell)/(1-Z/\ell)$，也只需看到 $a$。判断总次数是否达到 $a$ 时，先合并再截断与逐个截断相同。乘积为

```math
\left(\frac{1-Z/\ell}{1-1/\ell}\right)^4
\left(\frac{1-1/\ell}{1-Z/\ell}\right)^3
=\frac{\ell-Z}{\ell-1}.
```

至少为 $a$ 的系数和在 $a=1$ 时等于 $-1/(\ell-1)$，在 $a\ge2$ 时为零。由中国剩余定理，(5) 括号内为 $\mu(r)/\varphi(r)$，包括 $r=1$。恢复外部 $nc_r(n)/4$，按第 69 轮合计小模误差并补回奇异级数尾部，得到

```math
M_{0.055}=\frac{3n}{343}
\sum_{r\ge1}c_r(n)\frac{\mu(r)^2}{\varphi(r)^2}
+O_A(nL^{-A}).
```

这证明了 (1)。在 (2) 中此项须从计数扣除。对偶数，奇异级数有正的统一下界。因此较低截点下即使证明 $T_{0.055}\ge0$，仍不足以推出 $Z\ge-o(n)$。另一方面，(1) 并不表明 $Z$ 本身有线性主项。

## 核验范围

[DensityMoment.lean](../lean/DensityMoment.lean) 中 `B33.density_branch`、`B33.density_transform`、`B33.density_jacobian`、`B33.density_interior` 核验分支、逆变换、行列式和内部小盒，`B33.density_mixed`、`B33.density_moment` 核验混合项及其有限和版本，`B33.density_local` 核验局部有理式的消去。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/DensityMoment.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。积分、截尾、局部系数的识别及 (1) 仍是纸面推导。
