# 先合回小导子的权，再直接删去命中区间的点

**第 253 轮，2026-12-16。** 本轮补上[第 252 轮](252-sparse-windows.md)的第三个估计。还可直接把命中的点置零，避免按整个上界扣减。以下沿用[第 249 轮](249-short-interpolation.md)的 $V,\beta,\rho,H_{-1}$ 与反射记号。

## 删点结论

对上轮的任意一族区间和对应非负权 $Q$，置

```math
H^*(m)=\mathbf1_{Q(m)=0}H_{-1}(m).
```

取充分大的固定 $H$ 决定 $D$，则逐个充分大的偶数有

```math
\boxed{\Re F(n)=[H^*,H^*]+o(n).}
\qquad (1)
```

特别地，取 $X\le U^2$、至多两个不同素因子且均不超过 $U$ 的全族。对每个 $e\mid X$ 覆盖 $[R_0/e,n/(De)]$，可用 $O(\tau(X)L^\delta)$ 个倍比段。选 $\delta<\gamma<0.015$。由上轮末节， $m>n/L^K$ 时只要小素因子部分 $X$ 在此族且存在 $[R_0,n/D]$ 中的除数，便可删掉。

由[第 250 轮](250-rough-compensation.md)与[第 251 轮](251-two-short-primes.md)，在原有可忽略尾部以外，以 $D/B$ 为短素因子上界，余下正值必须满足以下之一。

* 没有不超过 $U$ 的素因子，至少四枚短素因子。
* 恰有一枚不同素因子不超过 $U$，至少三枚不同短素因子。
* 至少两枚不同素因子不超过 $U$。若恰有两枚短素因子 $x < y\le U$ 且 $xy\le U$，还须 $x>\exp(L^\delta/2)$，且第 251 轮的互补除数 $v$ 是合数。

这里每枚小素数的全部幂都不超过 $U$，来自第 251 轮的大素数幂截尾。剩余反射仍须合计正负值。

## 与反演权配对的一般估计

给定固定 $A,K_0>0$，设

```math
T(m)=\sum_{st=m,\ s,t>U} a_s b_t w_s(t),\qquad
|a_j|,|b_j|,\mathrm{BV}(w_j)\le L^{K_0}\tau(j)^{K_0}.
```

变差范数计入上确界，区间为 $[1,n]$ 的整数。对充分大的 $H$，有

```math
[T,V]\ll_{A,K_0,\delta} nL^{-A}.
\qquad (2)
```

证明先定一个大常数 $C$ 作导子截点，再选更大的 $J$ 作约数截点，最后选 $H$。以下 $O(1)$ 中涉及的对数幂可依赖 $K_0$，除明确写出外不依赖 $C,J,H$。

在 $V$ 中将 $\tau(d)>L^J$ 处的 $\beta_d$ 改为零，所得记为 $\beta'_d$。按[第 8 轮](008-one-small-modulus.md)的矩估计，因 $T$ 受固定次约数幂与对数幂控制，反射改动至多 $nL^{O(1)-J}$。令 $Y=\exp(L^{\delta/2})$。第 249 轮式 (3) 给出

```math
|\rho_j(\beta';m)|\ll \frac{\tau(j)^3}{j}
\begin{cases}
L^{9-J},&j\le Y,\\ L^9,&j>Y .
\end{cases}
\qquad (3)
```

这里允许常数依赖 $J$。被截掉的系数至多 $O(L^{1-J}\tau(d)^3)$，在 $j$ 的倍数上求调和和即可。

## 把同一导子的系数合起来

令 $g=(d,n),\ d=gr,\ n=gz$。若 $d\mid n-st$ 则 $g\mid st$。先去掉 $g>n^{0.01}$，按 $g\mid n$ 及 $st$ 是 $g$ 的倍数，总费 $n^{0.99+o(1)}$。令 $k=st/g$。余下条件为 $(r,z)=1$ 和 $k\equiv z\bmod r$。按模 $r$ 的特征正交展开，按原始导子 $f$ 分组，包括模一。

固定 $g,s,t$ 及模 $f$ 的一个本原特征。提出它在 $k,z$ 上的相位后，记 $m=n-st$，系数为

```math
\sum_{\substack{r\le D/g,\ f\mid r\\(r,zk)=1}}\frac{\beta'_{gr}(m)}{\varphi(r)}
=g\sum_{h\le D/g}c(h)\rho_{g[f,h]}(\beta';m).
\qquad (4)
```

方括号表示最小公倍数，超出 $D$ 的 $\rho$ 取零。这里 $c$ 是支在平方自由数上的乘性函数， $p\mid zk$ 时 $c(p)=-1$，其余 $c(p)=1/(p-1)$。确实 $\sum_{h\mid r}c(h)=\mathbf1_{(r,zk)=1}r/\varphi(r)$。先按 $h$ 求和便得到 (4)，无需 $g,r$ 互素。

取 $\eta=1/\log L$，任意固定正整数 $j$ 都有

```math
\sum_{h\ge1}\frac{|c(h)|\tau(h)^j}{h^{1-\eta}}\ll_j L^{O_j(1)},\qquad
\sum_{g\mid n}\frac{\tau(g)^j}{g^{1-\eta}}\ll_j L^{O_j(1)}.
```

第一式中 $p\nmid zk$ 的欧拉乘积一致有界，其余素数按 $p\le L^2$ 与更大分开，如第 249 轮，因 $zk\le n^2$。第二式同理。

当 $f\le L^C$ 时，在 $g,h\le Y^{1/3}$ 下 $g[f,h]\le Y$。用 (3) 首行及 $[f,h]\ge h$，这一部分的系数至多 $\tau(g)^3\tau(f)^3 L^{O(1)-J}$。若 $h>Y^{1/3}$，用第二行的粗界和上面的第一式，多出因子 $Y^{-\eta/3}$，足抵任意对数幂。若 $g>Y^{1/3}$，在合计时用第二式同样节省。确实固定 $g$ 时

```math
\sum_{\substack{st < n,\ g\mid st\\s,t>U}} |a_s b_t w_s(t)|
\ll (n/g)\tau(g)^{O(1)}L^{O(1)}
```

只需写 $st=gk$ 并用约数矩。计入所有 $f\le L^C$ 的至多 $O(L^{2C})$ 个特征及 $\tau(f)^3\le f^3$，先给定 $C$，再取 $J$ 足够大即可。

## 较大的导子

取 $a=(s,g),\ g=ab,\ s=au,\ t=bv$。这等价于 $g\mid st$ 加上唯一分配规则 $(u,b)=1$。此时 $k=uv$。写 $r=fh$，在模 $f$ 的本原特征中额外要求 $(u,h)=(v,h)=1$。固定 $g,a,h$，按 $f,u,v$ 分别分倍比段，尺度为 $F,M,N$。只需考虑

```math
F\ll D/(gh),\quad MN\ll n/g,\quad M,N\ll n^{15/16}.
```

最后一个界因原始两因子都大于 $U$。

有两种变差要分离。先把 $w_{au}(bv)$ 按 $v$ 的前缀写成线性组合，系数绝对和受行变差范数控制。按第 8 轮式 (5) 前的几何和积分，端点依赖 $u$，提出统一上界后只在 $u$ 侧留下有界乘子，积分损失 $O(L)$。再将 $\beta'_{gfh}(n-guv)$ 连同 $guv < n$ 按乘积前缀分解。用[第 36 轮式 (2)](036-multiple-projection.md)的取整对数分离，端点可依赖 $f$，在 $u,v$ 上留下与 $f$ 无关的相位，积分仍只损失 $O(L)$。

于是按第 8 轮的乘法大筛，固定上述参数和三个尺度的贡献至多

```math
\frac{L^{O(1)}\tau(g)^{O(1)}}{h}
\max_{f\asymp F}\mathrm{BV}(\beta'_{gfh})
\left(\frac{MN}F+\sqrt{MN}(\sqrt M+\sqrt N)+F\sqrt{MN}\right).
\qquad (5)
```

两边系数的二阶矩各为相应长度乘 $\tau(g)^{O(1)}L^{O(1)}$，由约数矩可得。 $(r,z)=1$ 在取绝对值前仅限制模数。 $a\mid g$ 的选择数也可并入 $\tau(g)^{O(1)}$。

* 对 $L^C < f\le n^{0.01}$，用 $\mathrm{BV}(\beta'_{gfh})\ll L\tau(g)^2\tau(h)^2 F^{1/2}$，因 $\tau(f)^2\ll f^{1/2}$。首项合计至多 $nL^{O(1)-C/2}$。第二项用 $n^{31/32}g^{-1/2}$，第三项用 $n^{1/2+0.01}g^{-1/2}$，再乘 $F^{1/2}$ 并合计 $g\le n^{0.01}$ 均有幂次节省。此处已可选定 $C$，与 $J$ 无关。
* 对 $f>n^{0.01}$，改用 $O(L^{1+2J})$ 的截后变差。前两项有幂次节省。末项连同 $1/h$ 至多 $D\sqrt n/(g^{3/2}h^2)$，合计至多 $nL^{O(1)+2J-H}$。取足够大的 $H$，得 (2)。

## 用最大素因子作为独立变量

令 $R(m)=H_{-1}(m)\mathbf1_{Q(m)>0}$。现在证明 $R$ 满足 (2) 所需的分解。对命中的 $m$，存在两个大于一的粗因子，故最大素因子 $p>U$， $s=m/p>U$。取 $b_t=\mathbf1_{t\ {\rm prime}}$， $a_s=1$。在第 $s$ 行要求 $t\ge P^+(s)$，这样同一个 $m$ 只按最大素因子的值计一次，重数不影响唯一性。只需在素数 $t>U$ 上实现 $R(st)$，其余位置可延伸。

* 对 $t\nmid s$， $st$ 的除数分成 $d,td$ 两类， $d\mid s$。因 $t>U$， $C(td)=C(d)$。对 $P^{-1}$ 中的标记和 $V$ 中的两层除数分别列出这些选择。具体地，反演中的 $b\mid e\mid st$ 按 $t$ 不在 $e$、仅在 $e$、同时在 $b,e$ 三种情况。 $\mu(e/b)$ 只多出一个固定符号或保持原值。 $b$ 是低素数的条件在 $b=td$ 时要求 $d=1$，其余只需比较 $t$ 与固定端点。故对每个选择，只剩常数、对数和有限个区间条件，变差为 $O(L\tau(s))$。总选择数受固定次约数幂控制。
* $X$ 由 $s$ 唯一确定。若在规定族内，命中条件只需遍历 $v=d$ 或 $v=td$，其中 $d\mid s/X$，检查 $v\in I$ 与另一因子大于一。故命中指示的变差至多 $O(1+\tau(s)|\mathcal I_X|)$。这些代数表达式在合数位置也按同样的区间与对数延伸。
* 另对整除 $s$ 的素数 $t$ 直接按原值修正，至多 $\tau(s)$ 个点，且 $\tau(st)\le2\tau(s)$。再加上 $st < n$ 与最大素因子限制，仍符合 (2) 的行变差界。

由此 $[R,V]\ll_A nL^{-A}$。同样直接取 $s=Xu,t=v$，按 $s$ 的小素因子部分决定区间，就有 $[Q,V]\ll_A nL^{-A}$。最后由 $|R|\le Q$ 和上轮两个绝对估计，

```math
[H^*,H^*]-[H_{-1},H_{-1}]
=-2[R,P^{-1}]+2[R,V]+[R,R]=o(n).
```

这里 $P^{-1}$ 表示 $\lambda=-1$ 的标记权。结合第 249 轮即得 (1)。下一步可检查哪些其他正值也迫使一个可预定的粗除数区间，尤其要区分固定幂宽与上述少数倍比段。

## 严格核验范围

[ConductorReassembly.lean](../lean/ConductorReassembly.lean) 中 `B33.conductor_reassembly`、`B33.small_local_factor`、`B33.factor_modulus`、`B33.unequal_box_bound`、`B33.subtract_majorant` 核验按最小公倍数重排、局部代数、公因子分配、长度余量和扣除两侧后的代数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ConductorReassembly.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。大筛、解析估计、完整删点推论与原命题尚未形式化。
