# 上段短支的主项由零点导数决定

**第 186 轮，2026-12-16。** [上一轮](185-upper-layers.md)允许按粗因子 $a$ 和光滑部分 $s$ 任意选权，两枚小素因子时短支仍能达到线性尺度。现在保留 $\mu(a)$。下面给出逐偶数的纸面估计，以及一个只在小部分参数上换列的长支公式。

## 短支的导数公式

沿用上一轮所有记号。特别是 $L=\log(2n)$， $\lambda=\log L$， $B=1/16$， $D=0.0574$， $y=n^{1/\lambda^3}$， $A=n^{0.004975}$， $E=n^{1/\lambda}$。写 $l=\log n$， $x=[a]=(\log a)/l$。取一族实函数 $z_s(x)$，在 $[0,0.004975]$ 上二次连续可微，函数及前两阶导数的绝对值均至多一。族内不要求关于 $s$ 的正则性。令 $z(a,s)=z_s([a])$。对每个右行和 $R=P,C$ 有

```math
\boxed{\displaystyle
 M_R^H(z)=\frac{H_R\mathfrak S(n)}{l}
 \left(16 z_1(0)-\log(B/D)z_1'(0)\right)
 +O(n\sigma_n/\lambda^3).}
\qquad (1)
```

这里 $\sigma_n=n/\varphi(n)\ll\lambda$， $\mathfrak S(n)$ 是[第 9 轮](009-balanced-cutoff.md)的奇异级数。 $H_R$ 是上一轮带 $c_q/q$ 的外和。特别地， $s>1$ 的所有层允许**逐个 $s$ 在粗因子合计后取绝对值**，总和仍为 $o(n)$。若不加额外权，固定 $k\ge0$ 还有

```math
 M_R^H(\mathbf1_{\omega(s)=k})=
 \frac{H_R\mathfrak S(n)}{l}
 \left((-1)^k16^{k+1}\lambda^{-3k}
                +O_k(\lambda^{-3k-3})\right)+O_K(nL^{-K}).
\qquad (2)
```

$K$ 可任取固定正数。以上只针对上段。与固定对数比全段的零主项并不冲突。

## 粗因子的卷积

记 $C_y=D_n(1)$。将 $f(a)=\mu(a)\mathbf1_{P^-(a)>y,(a,n)=1}/\varphi(a)$ 写成 $\mu(m)/m$ 与 $h(d)$ 的狄利克雷卷积。按[第 162 轮](162-baseline-size.md)的局部因子， $h$ 乘性，对素数 $p$ 和 $j\ge1$ 有

```math
 h(p^j)=\begin{cases}
 p^{-j},&p\le y\text{ 或 }p\mid n,\\  -p^{-j}/(p-1),&\text{其余}.
 \end{cases}
\qquad H=\sum_d h(d),\qquad C_y H=\mathfrak S(n).
```

最后等式在 $p\le y,\ p\nmid n$ 时用 $(1-1/(p-1))p/(p-1)=1-1/(p-1)^2$。其余位置直接相乘。取 $\gamma=1/\log y$，有

```math
\sum_d |h(d)|d^\gamma\ll\log y,\qquad
\sum_d |h(d)|\log d\ll(\log y)^2,\qquad H\asymp\log y .
\qquad (3)
```

小素数处用 $p^\gamma-1\le(e-1)\log p/\log y$，求和只增常数倍。 $p>y$ 且整除 $n$ 的位置至多 $O(L)$ 个，增量为 $O(L/y)$，其余位置绝对收敛。第二式由第一式，第三式由相同的未加权局部积得到。

对二次连续可微的 $G$，令 $\Vert G\Vert _2$ 表示函数及其前两阶导数的最大绝对值。则

```math
\sum_{a\le A}f(a)G([a])
 =-\frac H l G'(0)+O(\Vert G\Vert _2\lambda^{-6}).
\qquad (4)
```

展开卷积， $d>\sqrt A$ 由 (3) 省 $e^{-c\lambda^3}$ 乘固定对数幂， $c>0$。其余令 $M(t)=\sum_{m\le t}\mu(m)/m$， $u_d=\log(A/d)$。对内和分部求和得到

```math
M(e^{u_d})G([A])-\frac1l\int_0^{u_d}
 M(e^u)G'([d]+u/l)\,du .
```

[第 164 轮](164-signed-endpoint.md)给出 $M(e^u)$ 在无穷远有任意次幂衰减且从零到无穷的积分为一。端点项可忽略。用 $G'(0)$ 代替导数的误差至多为常数倍的 $\Vert G\Vert _2(1+\log d)/l^2$，合计即 (4)。延长的是常数核积分，不要求 $G$ 在原区间外有定义。

## 对所有光滑部分合计

在上一轮式 (3) 用 (4)，取 $G_s=z_sF_s$。由上一轮差分积分再求两阶导数，对 $k=\omega(s)\ge1$ 有

```math
\Vert G_s\Vert _2\ll (k+1)!\,C^k\prod_{p\mid s}[p].
```

$C$ 固定。按上一轮的无序选择估计， $\sum_{\omega(s)=k} D_n(s)\Vert G_s\Vert _2\ll C_y(k+1)(C'/\lambda^3)^k$。 $s=1$ 时直接有 $\Vert G_1\Vert _2\ll1$。因为 $H/l\asymp\lambda^{-3}$， $|H_R|C_y\ll n\sigma_n\lambda^3$，故正阶层连主项一起可放进 (1) 的误差，零阶只取 $-G_1'(0)$，得到 (1)。选择每个 $s$ 的常数符号即得所述绝对值结论。

对固定 $k$，取该层上 $z_s=1$。以空积为一，则

```math
-F_s'(0)=(-1)^k k!16^{k+1}
 \left(\prod_{p\mid s}[p]\right)(1+O_k(\lambda^{-3})).
```

这是因为 $k$ 个步长都不超过 $\lambda^{-3}$。求和时可补入 $s>E$ 的主系数，按[第 163 轮光滑尾](163-smooth-switch.md)只需任意次对数误差。对 $p\le y,\ p\nmid n$，在 $D_n(s)/C_y$ 中合计所有正幂给出

```math
\left(1+\frac1{p(p-2)}\right)\frac p{(p-1)^2}=\frac1{p-2}.
```

据素数倒数和的加权形式， $\sum_{p\le y,\ p\nmid n}[p]/(p-2)=\lambda^{-3}+O(\lambda/l)$。删去整除 $n$ 的素数时，在 $L$ 以下用 $\sum_{p\le L}(\log p)/p\ll\log L$，以上用 $\sum_{p\mid n}\log p\le l$。权的平方和为 $O(l^{-2})$，故无序选择给 $\lambda^{-3k}/k!$ 乘 $1+O_k(\lambda^{-3})$。代回得到 (2)。

## 可以只在一小段换列

还有不要求光滑过渡的结论。取 $A_0=y^{24\log\lambda}$，则 $[A_0]\to0$。在 $A_0 < a\le A$ 上，对每个 $s$ 允许任取一个子区间和一个绝对值至多一的常数。这样选出的整份短支是 $o(n)$。

关键是对卷积中的端点单独估计。对所有 $X\ge1$，有

```math
\sum_{X\le d\le eX}|h(d)|d^\gamma\ll1.
\qquad (5)
```

给 $d|h(d)|d^\gamma$ 取乘性上界。在 $p\le y$ 或 $p\mid n$ 时用 $b(p^j)=p^{j\gamma}$，在其它位置用 $b(p^j)=1+(p^{j\gamma}-1)/(p-1)$。它逐幂递增，且 $b=\mathbf1\ast c$， $c\ge0$。由 (3) 的同一估计，

```math
\sum_d c(d)/d=\prod_p\left(1+\frac{p^\gamma-1}{p-p^\gamma}
 \begin{cases}1,&p\le y\text{ 或 }p\mid n,\\  1/(p-1),&\text{其余}\end{cases}\right)\ll1 .
```

因此 $\sum_{X\le d\le eX}b(d)/d\ll\sum c(d)/d$，得到 (5)。

对任意端点 $A_0\le T\le A$ 估计 $\sum_{d\le T}h(d)M(T/d)$。当 $d\le\sqrt{A_0}$， $M$ 有任意次对数节省，因 $\log\sqrt{A_0}\gg L/\lambda^3$。当 $d>\sqrt{A_0}$，先提出 $A_0^{-\gamma/2}=\lambda^{-12}$，再按 $j\le\log(T/d) < j+1$ 分段。由 (5) 及 $|M(T/d)|\ll(1+j)^{-2}$，合计仅为 $O(\lambda^{-12})$。靠近一的最后一段也有同样的常数界。此卷积和正是 $\sum_{a\le T}f(a)$。在所选子区间分部求和，代价为 $O(\lambda^{-12}\Vert F_s\Vert _2)$。这里取左开右闭区间，其它开闭方向可用端点左极限，必要时把下界减一，常数不变。合计后为 $O(n\sigma_n\lambda^{-9})$。

现在固定每个右行，取 $\theta=H_P/(H_P+H_C)$，若分母为零则取零。两份外和同号，故 $0\le\theta\le1$。对 $s=1,a\le A_0$ 取 $z=\theta$，其余各格先取 $z=1$。由 (1) 和上面的截断估计，

```math
\sum_{\rm rows} \left(M_C^H(z)-M_P^H(1-z)\right)=o(n).
```

代入上一轮式 (2) 得到

```math
\boxed{\displaystyle
 S_1=\sum_{\rm rows}\left(N_C^H(z)-N_P^H(1-z)\right)+o(n).}
\qquad (6)
```

还可在 $s>1$ 各处单独按 $s$ 选列，并在 $\omega(s)\ge3$ 处逐格选列。所有选择都须保留长支的 $\mu(a)$、 $c_q$ 和实际整除条件。下一步比较实际计数在各层的大小，特别检查带内是否仍能同时出现很大的正负质量。

## 核验范围

[RoughDerivative.lean](../lean/RoughDerivative.lean) 核验欧拉因子、零点导数、有限加权误差、比例、长短差与尺度合并。按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RoughDerivative.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化，完整冻结命题未证。
