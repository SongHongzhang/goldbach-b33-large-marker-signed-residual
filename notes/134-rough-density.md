# 双素数除数与粗数权之间的密度项

**第 134 轮，2026-12-16。** 在[第 133 轮](133-prime-divisors.md)中取**不加框内限制**的版本。保留 $d=aV,\ j=bW$ 和 $\mu(a)\mu(b)$，但把右标记换回[第 130 轮](130-second-gap.md)的四行粗数权，所得计数记作 $T_{\rm r}$。两侧素因子都按第 130 轮的规则取，左标记权为 $H(p)$。下文 $S_1$ 指第 130 轮原来未拆除数的第二项。

令 $L=\log n$， $A_\Omega(p,q)$ 为上述粗数标记权的乘积，包括区域指示、右侧的 $\log q$ 和四行的系数。记

```math
M_\Omega(n)=\frac1{L^2}\sum_{p,q}\frac{A_\Omega(p,q)}{pq}.
```

则 $M_\Omega(n)$ 有极限 $M_\Omega$，并且逐个充分大的整数有

```math
\boxed{\displaystyle S_1=T_{\rm r}-256\,M_\Omega\,n\mathfrak S(n)+o(n).}
\qquad (1)
```

这里 $\mathfrak S$ 是[第 9 轮](009-balanced-cutoff.md)的奇异级数。取第 130 轮整个区域时 $M_\Omega>0$。在偶数上，漏掉这一项至少相差常数倍的 $n$。

## 两个除数产生的首项

[第 131 轮](131-gap-weights.md)从四行恢复 $C(s)$ 所用的删项都在计数减密度上成立。拆开两除数后，比较仍能分离，加入某个完整除数时将其两因子同时加入。因此可在偏差中反向恢复四行。第 133 轮已经消去 $C(s)$ 版本的密度，所需补偿正好是 $T_{\rm r}$ 自己的密度。

按[第 69 轮](069-twin-marker.md)展开，模数 $r>n^{10^{-8}}$ 的部分省幂次。小模与两标记及 $V,W$ 都互素，整除条件只剩 $r\mid a,\ r\mid b$。故密度除以 $n$ 等于

```math
L^2 M_\Omega(n)\sum_{r\le n^{10^{-8}}}c_r(n)B_r^2+o(1),\qquad
B_r=\sum_{\substack{r\mid a,\ V\ {\rm prime}\\V>n^{0.05255},\ aV\le n^{1/16}}}
\frac{\mu(a)}{aV}.
```

设 $\Delta=0.00995$， $U=\Delta L-\log r$， $F_r(t)=\sum_{k\le e^t,(k,r)=1}\mu(k)/k$。按第 9 轮式 (7) 分部求和，将素数倒数和换成积分。写 $a=rk$，得到

```math
B_r=\frac{\mu(r)}r
\int_0^U \frac{F_r(t)}{L/16-\log r-t}\,dt+O_J(L^{-J}/r).
```

事实上固定 $k$ 时积分从 $\log k$ 起，恰等于 $\log((L/16-\log(rk))/(0.05255L))$。平方因子整除 $r$ 时两边都为零。对所有 $t\ge0$，按[第 5 轮](005-kernel-decay.md)的互素卷积有

```math
|F_r(t)|\ll_J \tau(r)^{O(1)}(1+t)^{-J}.
```

将只含 $r$ 的素因子的卷积变量分在 $e^{t/2}$ 两侧，短段用莫比乌斯和，长段用平方自由部分乘平方的倒数尾界即可。第 9 轮式 (6) 的积分证明给出 $\int_0^\infty F_r(t) dt=r/\varphi(r)$。这里 $U>0.0099L$，故可直接使用上述尾界。因 $0\le x=\log r+t\le\Delta L$，

```math
0\le\frac1{L/16-x}-\frac{16}L\le\frac{305x}{L^2},
\qquad B_r=\frac{16\mu(r)}{L\varphi(r)}
+O\left(\frac{\tau(r)^{O(1)}\log(2r)}{rL^2}\right).
```

平方后按[第 127 轮](127-joint-density.md)对 $|c_r(n)|\tau(r)^A\log^B(2r)/r^2$ 的和使用 $(1+\log L)^{O(1)}$ 上界。乘回 $L^2$，误差为 $o(1)$。按第 9 轮补回奇异级数尾部，得到 (1) 中的 $16^2$。

## 标记积分和符号

$M_\Omega$ 有一个直接的有限积分公式。按两侧各自的素因子指数取变量 $u$，每枚配 $du/u$，用原来的所有范围及排序条件，只计一次每个标记。将 $H(p)/L$ 换成超过 $0.2631$ 的左侧指数之和，将 $(\log q)/L$ 换成 $\rho$，保留四行系数。素因子个数有固定上界，每个指数远离零。第 9 轮式 (7) 给出任意子区间上一致的 $O_J(L^{-J})$ 误差。固定其余变量后，每次只在有界个区间对有界变差权积分。逐变量替换即得 $M_\Omega(n)=M_\Omega+O_J(L^{-J})$，相等素因子的对角也可由平方尾处理。故乘回奇异级数仍可用极限。

固定左标记、 $\rho$ 和 $x=[s]=\log_n s$。大素数 $t$ 的测度是 $d\rho/(\rho-x)$。单素数余因子给 $dx/x$。下面比较同一 $x$ 下负项相对于单素数项的绝对系数。

* 在 $X$ 中，两素数去序要除以二。由对称性所得比值为 $\int du/u$，其中 $u,x-u\in G$。这里 $u>x-0.08555>0.05255$，区间长小于 $0.033$，故比值小于 $0.63$。
* 在 $Y$ 中，三素数去序除以六，系数绝对值是二。写 $u+v+w=x$，由 $x/(uvw)=1/(uv)+1/(vw)+1/(uw)$ 及区域对称性，所得比值为 $\iint du dv/(uv)$。每个变量均在 $(x-0.14805,x-0.1381)$ 中，故比值不超过 $(0.00995/0.05255)^2 < 0.036$。

因此两带上净测度均为正。整个区域中， $\alpha=0.577,\ \rho=0.508$，左侧两素数指数 $0.288,0.289$， $x=0.142$ 附近有正体积，故 $M_\Omega>0$。结论只否定在拆出两枚素数后直接去掉粗数密度。保留 $C(s)$ 的公式仍然成立。

## 核验范围

[RoughDensity.lean](../lean/RoughDensity.lean) 核验积分核的误差、两类排列重数的代数式、负项的积分区间与常数、内部长度例子及平方展开。按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RoughDensity.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析归约为纸面推导，完整下界尚未证明。
