# 两枚小素因子时的总变差与端点差

**第 192 轮，2026-12-16。** [上一轮](191-moving-layers.md)式 (1) 中，三枚及以上可以逐格忽略短支。对于完整移动带，两枚时每个右行配每一左列都有线性尺度的障碍。下面计算两种选权的主项。第一种允许按每一格取符号，第二种只消掉粗因子的莫比乌斯符号。

## 两个系数

沿用上一轮的 $l,L,\lambda,\sigma_n,y,A,E,M_R,P_R,K$ 和 $D_n(s)$，仍取整个较远区。特别地， $K'(e)=-P_R(e)/(1/16-e)$， $C_y=D_n(1)$。记

```math
 d_A=[A]=0.004975,\quad Y=[y]=\lambda^{-3},\quad
 v_y=\prod_{p\le y}(1-1/p),\quad
 Q_n=C_y v_y(\log y)^2\asymp\sigma_n .
```

乘积遍历素数。每个右行的符号包含在 $P_R$ 内。对每个充分大的偶数，

```math
\boxed{\begin{aligned}
 \sup_{|z(a,s)|\le1}|M_R(z\,\mathbf1_{\omega(s)=2})|
  &=\frac{nQ_n}2\int_0^{d_A}|K''(x)|\,dx+o(n),\\   M_R(\mu(a)\mathbf1_{\omega(s)=2})
  &=\frac{nQ_n}2\cdot16 P_R(0)+o(n).
\end{aligned}}
\qquad (1)
```

两式的绝对值都与 $n\sigma_n$ 同阶。这里 $K''$ 几乎处处存在。第一式积分是 $K'$ 的总变差，第二式用的是端点差。未假设两者的绝对值相同。以下为纸面推导。

## 粗数在指数区间中的平均

用上一轮的 $f(a)$。对任意区间 $I\subset[0,d_A]$ 有

```math
 \sum_{[a]\in I}|f(a)|=l v_y |I|+O(\lambda).
 \qquad (2)
```

在 $[a]\le 100/\lambda^2$ 部分，由上一轮式 (5) 连同 $a=1$，两端各为 $O(\lambda)$。其余用整数上的容斥。对 $X\ge n^{100/\lambda^2}$，以相邻的奇偶阶在 $60\lambda$ 附近截断，对 $a\le X$ 要求 $P^-(a)>y$。余项的比例至多为 $\sum_{j\ge\lfloor60\lambda\rfloor}(\sum_{p\le y}1/p)^j/j!\ll L^{-10}$，因为 $\sum_{p\le y}1/p\le2\lambda$。取整误差至多 $y^{60\lambda+2}\ll XL^{-10}$。故计数是 $X(v_y+O(L^{-10}))$，分部求和即可改成 $1/a$ 权。

删去含大素数平方或与 $n$ 不互素的项，调和代价至多 $O(L(1+L)/y)$。对保留的 $a$， $a/\varphi(a)=1+O(L/y)$，故 (2) 成立。任意一致有界且总变差一致有界的函数都可代替区间指示，主项相应积分，误差仍是 $O(\lambda)$。

## 两次差分

取 $s$ 的两枚不同素因子，指数为 $h,r$。幂次不改变差分。以 $x=[a]$，有

```math
 F_s(x)=K(x)-K(x+h)-K(x+r)+K(x+h+r)=hr\,J_{h,r}(x),
```

其中 $J_{h,r}$ 是 $K''(x+u+v)$ 在 $0\le u\le h,0\le v\le r$ 上的平均。因 $d_A+2Y < 0.0051$，无须在右端延拓。上一轮证明 $K''$ 一致有界且有界变差，故 $J_{h,r}$ 及其绝对值也有同一类界。再由平移的积分估计，

```math
 \int_0^{d_A}|J_{h,r}(x)-K''(x)|\,dx
 \le(h+r)\,{\rm Var}(K'')\ll Y .
```

这一步可把两点之间的变差测度先对 $x$ 积分。由 (2)，对 $\Phi(t)=t$ 或 $|t|$ 均有

```math
 \sum_{a\le A}|f(a)|\Phi(F_s([a]))
 =hr\left(l v_y\int_0^{d_A}\Phi(K''(x))\,dx+O(\lambda)\right).
 \qquad (3)
```

用到了 $l v_yY\ll1$。依[第 186 轮](186-rough-derivative.md)的素数局部和与去对角计算，

```math
 \sum_{\substack{s\le E,\ P^+(s)\le y\\ \omega(s)=2}}D_n(s)hr
 =\frac{C_y}2\left(Y^2+O(\lambda Y/l+l^{-2})\right).
```

确实每枚素数的正幂合计权为 $1/(p-2)$，去掉整除 $n$ 的素数，步长加权和为 $Y+O(\lambda/l)$，平方和为 $O(l^{-2})$。加回 $s>E$ 的尾只需任意次对数误差。

在上一轮式 (4) 中取逐格符号或取 $\mu(a)$，代入 (3) 得到 (1) 的两个积分版本。前者利用误差对所有格权一致，后者用 $\mu(a) f(a)=|f(a)|$。主系数是 $nl\cdot l v_y C_y Y^2/2=nQ_n/2$。式 (3) 的误差合计为 $O(n\sigma_n/\lambda^2)=o(n)$，其余更小。

## 真正消失的端点

纯右余因子一定落在提高了下端的 $X'$ 或 $Y'$。用[第 167 轮](167-joint-bands.md)的带宽，

```math
 0.000004 < 0.00995-G-d-e-\max(d,e)-(G+d)/3
 \le 0.00995-2e .
```

于是 $e < 0.004973$。所以 $K'(d_A)=0$，从而

```math
 \int_0^{d_A}K''(x)\,dx=-K'(0)=16P_R(0).
```

为给出一致下界，取 $\alpha=0.576$， $\rho=0.5094$， $d=0.0001$， $e=0$。左列可用单素数，或在 $C$ 中用指数 $0.280,0.296$ 的两个大素数。右长素数由 $\rho$ 减去表中指数和确定。

| 右行 | 其余素数的指数 |
| --- | --- |
| $ZX$ | $0.144$ |
| $ZY$ | $0.205$ |
| $ZG^2$ | $0.071,0.073$ |
| $ZG^3$ | $0.0698,0.0699,0.0700$ |

各行的单枚、两两和及总和均通过相应检验。含任一大素数的子积已在 $Z'$ 中。所有比较有严格余量，故有固定正体积。粗数商密度第一项为 $1/\xi$，其余主项非负，上一轮的有限阶修正为 $O(1/l)$。同一行内系数同号，故 $|P_R(0)|\gg1$。由总变差至少为端点差的绝对值，得到两项的同阶断言。

由此排除在实际移动带内把任意格权结论从三枚降到两枚。没有排除用相同格权比较 $P$ 和 $C$。下一步检验截面除以 $1/16-e$ 后是否单调，这决定了消去粗符号的选择能否达到逐格总量。

## 核验范围

[TwoPrimeVariation.lean](../lean/TwoPrimeVariation.lean) 核验带宽上限、四行内部点、二重差分、望远镜求和、绝对值误差、端点及归一化。按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/TwoPrimeVariation.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化，完整冻结命题未证。
