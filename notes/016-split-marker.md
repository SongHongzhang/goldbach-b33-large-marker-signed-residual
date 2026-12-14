# 越过乘积边界的完整标记矩形

**第 16 轮，2026-12-14。** [上轮](015-two-stage-dispersion.md)处理了左侧较大的短除数。对剩下的部分，这一轮拆开右侧的素数权，得以把左侧的全部短除数放回去。

## 逐点结论

置 $X=n^{7/16}$， $U=\lfloor n^{1/16}\rfloor$， $B=\lfloor n^{1/3}\rfloor$， $L=\log(2n)$， $C(a)=\sum_{d\mid a,\ d\le U}\mu(d)$。对任意两个区间

```math
I\subseteq(X,n^{0.58}],\qquad I'\subseteq(X,n^{0.438}],
```

若 $p,q$ 取素数，则对每个固定 $A>0$，一致有

```math
\left|\sum_{p\in I,\ q\in I'}(\log p)(\log q)
\sum_{\substack{a,b>B\\pa+qb=n}} C(a)C(b)\right|\ll_A n L^{-A}.
\qquad (1)
```

特别是当 $I=(n^{0.563},n^{0.58}]$ 时，整个矩形都有 $pq>n$。结合[第 13 轮](013-both-signs.md)，在这一矩形内，几乎所有偶数上两种符号的总量都至少为常数倍的 $n$，而两者的差在每个大整数处都有任意次对数节省。

记 $P_J(m)=\sum_{p\in J,\ p\mid m,\ m/p>B} C(m/p)\log p$，此处 $p$ 仍为素数。将 $(X,n/(B+1)]$ 按 $n^{0.438},n^{0.58}$ 切成左开右闭的三段，依次记所得函数为 $R,S,T$。由[第 11 轮式 (2)](011-inverse-fourth-moment.md)和 (1) 得

```math
F(n)=(S+T)\ast(S+T)+2R\ast T+o(n),
\qquad (2)
```

星号为和等于 $n$ 的加性卷积。这里删去了 $R\ast R$ 和两份 $R\ast S$，保留了 $R\ast T$ 的系数二。完整下界仍未证明。

## 只需控制很短的左除数

由[上轮式 (1)](015-two-stage-dispersion.md)，还须处理 $d\le D=n^{0.005}$。将右侧短除数记为 $j\le U$。去掉 $a,b>B$ 的限制只影响 $pa\le n^{0.58}B$ 或 $qb\le n^{0.438}B$，由约数界有幂次节省。将 $\log q$ 的素数和改成全整数的 $\Lambda(q)$ 和，加入的高次幂由

```math
n^{1+o(1)}\sum_{r^i>X,\ i\ge2,\ r\ {\rm prime}}r^{-i}
\ll n^{1+o(1)}X^{-1/4}
```

控制。同时要求 $p\nmid q$，这在原和里只删去 $p=q$，必有 $p\mid n$，影响最多 $n^{1+o(1)}/X$。

对每个 $p,d,q,j$，实际计数为 $pd k+qj l=n$ 的正整数解数，令 $g=(pd,qj)=(d,qj)$。用

```math
\mathbf 1_{g\mid n}\frac{ng}{pdqj}
\qquad (3)
```

作比较项。我们先证明计数减去 (3) 后，加上 $\log p,\mu(d),\Lambda(q),\mu(j)$ 四个权的总误差有幂次节省。整个过程中保留 $p\nmid q$，故 $g\le D$。

## 右侧标记的分解

取 $Z=n^{0.025}$， $u_0=\mu_{\le Z}$， $v_0=\Lambda_{\le Z}$。用 $\star$ 表示狄利克雷卷积， $\mathbf 1$ 表示常数一函数。由 $\mu\star\mathbf 1$ 是卷积单位、 $\Lambda\star\mathbf 1=\log$，展开可得 Vaughan 恒等式

```math
\Lambda=v_0+u_0\star\log-u_0\star v_0\star\mathbf 1
+(\mu-u_0)\star((\Lambda-v_0)\star\mathbf 1).
```

$v_0$ 在本题区间为零。中间两项是 $q=f b$， $f\le Z^2$， $b$ 的权为 $1$ 或 $\log b$， $f$ 的权模长至多 $n^{o(1)}$。最后一项按大小把两个因子排为 $q=uv$， $u\ge v>Z$，相等只计一次。权可依赖于 $u,v$，模长至多 $n^{o(1)}$。它们都小于 $p$，因为 $u\le n^{0.438-0.025}$。以下分开处理两类。

## 共同的泊松步骤

只保留 $g\mid n$。写 $d=ge$， $x=pe$， $y=qj/g$， $z=n/g$，于是 $(x,y)=1$，方程为 $xk+yl=z$。用[第 7 轮](007-dense-rectangle.md)的光滑权 $\psi(xk/z)$ 处理端点，取 $\eta=10^{-5}$，支于 $[n^{-\eta},1-n^{-\eta}]$，在 $[2n^{-\eta},1-2n^{-\eta}]$ 上为一。计数的改动只涉及 $O(n^{1-\eta})$ 个左频率，按约数界总误差 $O(n^{1-\eta+o(1)})$。比较项的改动由按 $g$ 分组的调和和控制，每个 $qj$ 的展开重数为 $n^{o(1)}$，结论相同。

取倍比块， $P,Q,D_0,J$ 分别是 $p,q,d,j$ 的上端点，均不超过原变量的上界。下文用 $\asymp$，允许把其他分解变量从二的幂分块而引入绝对常数。设

```math
E=D_0/g,\quad Y=QJ/g,\quad H=PEY/z=PQD_0J/(gn).
```

对 $k$ 或 $l$ 作泊松求和，零频是 (3) 乘 $\int\psi$。非零频只须保留 $1\le|h|\le H'=Hn^{2\eta}$，尾部由[第 7 轮式 (4)](007-dense-rectangle.md)后的任意次分部积分控制。若 $H'<1$，该块没有余项。提出 $1/H$ 后，剩余振幅为

```math
\frac{PEY}{xy}\widehat\psi\left(\frac{hz}{xy}\right),
```

或把 $\psi(t)$ 换成 $\psi(1-t)$。它的模长有界，对单个乘积因子在倍比段上的总变差 $O(n^{2\eta})$。用分部求和可吸收其变化。下文用[第 12 轮式 (6)](012-two-short-divisors.md)的逆元区间界，完全和输入见 [Pascadi 引理 3.7](https://arxiv.org/pdf/2304.11696#page=10)。

## 第一类，保留连续的整数区间

写 $g_1=(g,fj)$， $g_2=g/g_1$，则 $g_2\mid b$。置 $t=fj/g_1$， $c=b/g_2$，有 $y=tc$。选定 $f,j,g,g_1$ 后，对 $c$ 只剩区间限制与 $(c,x)=1$，还须 $(t,x)=1$。其中 $p\nmid q$ 已经包含在这些限制中，因为 $p>g,j$。因子 $g_2$ 与 $t$ 互素，但允许与 $c$ 有公因子。

在 $l$ 上泊松，余项的相位为 $e_x(zh\bar t\bar c)$，其中 $e_x(s)=\exp(2\pi i s/x)$。设 $f\asymp F_0$， $c\asymp C_0$，则 $F_0\ll n^{0.05}$ 且 $C_0\asymp Q/(F_0g_2)$。对 $c$ 作分部求和，包括可能的 $\log(g_2 c)$，每个内和至多

```math
n^{2\eta+o(1)}
\left(\sqrt{PE}+ C_0\frac{(zh,p)}p\right).
```

这里用了 $(zh\bar t,x)/x\le(zh,p)/p$。固定 $h\ne0$ 时，对 $p\asymp P$ 求和最后这个比值至多为 $n^{o(1)}$。又每个 $t$ 的 $(f,j)$ 表示数为 $n^{o(1)}$，且 $t\asymp Y/C_0$。乘回 $1/H$，对 $h,p,e,t$ 求和再除以 $n$，得

```math
\ll n^{4\eta+o(1)}
\frac Hg\left(\frac{\sqrt{PE}}{C_0}+\frac1P\right).
\qquad (4)
```

第一项剥去 $n^{4\eta+o(1)}$ 后至多常数倍的

```math
\frac{(PD_0)^{3/2}J F_0}{n}\frac{g_2}{g^{5/2}}
\ll n^{(3/2)(0.58+0.005)+1/16+0.05-1}=n^{-0.01}.
```

第二项由 $QD_0J/n\le n^{-0.4945}$ 即可。

## 第二类，较短因子跟随右除数

现在 $q=uv$， $u\ge v>Z$。取 $g_1=(g,u)$， $g_2=g/g_1$，写

```math
w=u/g_1,\qquad b=vj/g_2,\qquad y=wb.
```

这里 $g_2\mid vj$。按 $u\asymp U_0,v\asymp V_0$ 分块，设 $W=U_0/g_1$， $B_0=V_0J/g_2$。有 $WB_0\asymp Y$。每个 $(w,b)$ 至多有 $n^{o(1)}$ 种表示，按 $(w,b)$ 合并右侧权，包括 $uv\in I'$ 和 $u\ge v$ 的条件。此权不依赖于 $p$，这里用到 $p>u,v,j$。

对 $k$ 泊松，余项的相位为 $e_{wb}(zh\bar e\bar p)$。在 $(p,w)$ 上用柯西，保留 $e,b,h$ 在内层。对内和模平方的求和可把 $p$ 放宽到整数区间，保留每项的 $(p,wb)=1$ 和 $(e,wb)=1$。这是[第 12 轮](012-two-short-divisors.md)的平方方法，这次 $w,b$ 都可能是合数。下面核对这一变化。

展开两组三元组 $(e_i,b_i,h_i)$，令 $a_i$ 是 $e_i$ 模 $wb_i$ 的逆元。两单位条件合并到模 $s=wb_1b_2$。相位差为 $e_s(A_0\bar p)$，且

```math
A_0=z(h_1b_2a_1-h_2b_1a_2),\quad
A_0e_1e_2\equiv z\Delta\bmod s,\quad
\Delta=h_1b_2e_2-h_2b_1e_1 .
```

每个逆元只需在本身的模数下存在，不要求 $b_1,b_2,w$ 互素。若 $\Delta=0$，由非零三因子乘积的约数界，至多 $EB_0H'n^{o(1)}$ 对。若 $\Delta\ne0$，对 $p$ 的区间和有界

```math
\ll n^{2\eta+o(1)}
\left(\sqrt W B_0 +P\frac{(z\Delta,w)}w\right).
```

固定内层两组三元组， $\Delta$ 与 $w$ 无关，且 $\sum_{w\asymp W}(z\Delta,w)/w\ll n^{o(1)}$，包括所有合数。合并这两部分，若内和模平方对 $p,w$ 的和为 $\mathcal E$，则

```math
\frac{\mathcal E}{PW}
\ll n^{2\eta+o(1)}
\left(EB_0H'+(EB_0H')^2
\left(\frac1W+\frac{\sqrt W B_0}P\right)\right).
```

柯西外系数平方和至多 $PW n^{o(1)}$。用 $PWEB_0/H\asymp n/g$，整个非零频块除以 $n$ 后的模平方至多

```math
\ll\frac{n^{6\eta+o(1)}}{g^2}
\left(\frac H{EB_0}+\frac{H^2}W+
\frac{H^2\sqrt W B_0}P\right).
\qquad (5)
```

记 $p_{\circ},q_{\circ},d_{\circ},j_{\circ},u_{\circ},v_{\circ}$ 为 $P,Q,D_0,J,U_0,V_0$ 以 $n$ 为底的对数。忽略常数倍长度导致的 $O(1/L)$，有 $u_{\circ}+v_{\circ}=q_{\circ}$， $0.025\le v_{\circ}\le u_{\circ}$。令 $h_{\circ}=p_{\circ}+q_{\circ}+d_{\circ}+j_{\circ}-1$。括号中三项计入 $g^{-2}$ 后的幂指数上界依次为

```math
\begin{aligned}
p_{\circ}+u_{\circ}-1&\le-0.007,\\ 2h_{\circ}-u_{\circ}&\le-0.048,\\ 2h_{\circ}+u_{\circ}/2+v_{\circ}+j_{\circ}-p_{\circ}&\le-0.018 .
\end{aligned}
```

具体地，第一项等于常数倍以内的 $PW/(gn)$。第二项中的公因子比为 $g_1/g^4$，第三项为 $1/(g^4\sqrt{g_1}g_2)$。三者都不增加预算。最后一行使用 $u_{\circ}/2+v_{\circ}\le 3q_{\circ}/4$。如果把 $v$ 和 $u$ 一起留在外层，第一行将变成 $p_{\circ}+q_{\circ}-1$，不再严格为负。

对 $g\mid n,g_1\mid g$、全部倍比块和两类分解求和，(4)、(5) 的节省仍为幂次。因此计数减去 (3) 的总误差达到所需估计。

## 把比较项重新合并

先把 Vaughan 分解逐个 $q$ 恢复为 $\Lambda(q)$。对于高次幂，固定 $q,j$ 后有

```math
\sum_{d\le D}\frac{(d,qj)}d
\le \sum_{s\mid qj}\sum_{a\le D/s}\frac1a
\ll L\tau(qj).
```

所以 (3) 中高次幂的总影响也至多 $n^{1+o(1)}X^{-1/4}$。剩下 $p\ne q$ 都是素数， $g=(d,j)$。固定这两个素数，除去 $n/(pq)$ 与对数权，比较项为

```math
\sum_{\substack{d\le D,\ j\le U\\(d,j)\mid n}}
\frac{\mu(d)\mu(j)(d,j)}{dj}
=\sum_{r\le D}c_r(n) S_r(D)S_r(U),
\qquad S_r(V)=\sum_{d\le V,\ r\mid d}\frac{\mu(d)}d .
```

由[第 5 轮](005-kernel-decay.md)，两种截点下 $\sum_r|c_r(n)|S_r(V)^2$ 都有任意次对数节省。该证明只需 $V$ 是 $n$ 的固定正幂或其整数部分。柯西后按 $p,q$ 作调和求和，即证很短除数段的结论。再加上第 15 轮的较大除数段，得到 (1)。

## 严格核验的范围

[SplitMarker.lean](../lean/SplitMarker.lean) 中 `B33.vaughan_split` 在实值算术函数上核验分解，`B33.allocate_gcd` 核验两次分配公因子时所用的整除与互素条件，`B33.free_budget` 与 `B33.split_budget` 核验 (4) 的首项和 (5) 的三个指数。按[第 1 轮环境](001-signed-overlap.md)运行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SplitMarker.lean
```

公理均在 `propext`、`Classical.choice`、`Quot.sound` 内。解析估计、从有限引理到 (1) 的组合与冻结命题尚未形式化。
