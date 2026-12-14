# 让短除数跟随较长因子

**第 26 轮，2026-12-14。** 调整平方之前的分组，可以同时消去[第 16 轮](016-split-marker.md)低端交叉项的一段和高端自相关的一个矩形。

## 新的分界

沿用[第 17 轮](017-right-cancellation.md)的 $X=n^{7/16}$、 $U=\lfloor n^{1/16}\rfloor$、 $B=\lfloor n^{1/3}\rfloor$、 $L=\log(2n)$ 及素数标记权

```math
P_I(m)=\sum_{\substack{pa=m,\ p\in I\\p\ {\rm prime},\ a>B}}(\log p)
\sum_{\substack{d\mid a\\d\le U}}\mu(d).
```

对区间 $I\subseteq(X,n^{0.5915}]$， $I'\subseteq(X,n^{0.455}]$，以及每个固定 $A>0$，有纸面估计

```math
|(P_I\ast P_{I'})(n)|\ll_A nL^{-A}.
\qquad (1)
```

下文省略卷积的求值点 $n$。在 $n^{0.455},n^{0.5915}$ 处把 $(X,n/(B+1)]$ 分成三段，左开右闭，依次记标记权为 $D,C,T$。由[第 11 轮式 (2)](011-inverse-fourth-moment.md)，去掉 $D\ast D$ 和两份 $D\ast C$ 得

```math
F(n)=(C+T)\ast(C+T)+2D\ast T+o(n).
\qquad (2)
```

此处 $D$ 包含了旧的最低段。下界仍须逐个充分大的偶数证明。

## 自由商与任意左权

取正整数 $x\le n^{0.592}$，每个 $x$ 可有若干表示 $\theta$，给定区间 $I_\theta\subseteq [0,1]$ 及权 $\alpha_\theta$，同一个 $x$ 的权绝对值之和至多 $L^K\tau(x)^K$，其中 $K$ 固定。先证

```math
\left|\sum_{x,\theta}\alpha_\theta
\sum_{\substack{0< xk< n\\ xk/n\in I_\theta}}P_{I'}(n-xk)\right|
\ll_{A,K}nL^{-A}.
\qquad (3)
```

由第 17 轮式 (1)， $7(0.455)+5/16=3.4975$，左标记的 $d\ge n^{0.0005}$ 部分已有所需估计。余下取 $x=pd$， $a=dk$，区间保留 $dk>B$，权为 $\mu(d)\log p$。于是 (3) 推出 (1)。

### 平滑和公因子

取 $\eta=10^{-6}$。仿照[第 22 轮](022-factorable-count.md)放宽右商限制 $b>B$，代价 $O(n^{0.455+1/3+o(1)})$。删去 $(x,n)>n^\eta$ 的项，每个 $x$ 至多贡献 $n^{1+o(1)}/x$，按 $n$ 的约数求和有幂次节省。无需删去平方因子。把素数 $q$ 的对数权扩为 $\Lambda(q)$，加入的高次幂按[第 16 轮](016-split-marker.md)的倒数尾界有幂次节省。

令 $\epsilon=n^{-\eta}$，以支于 $[-\epsilon,\epsilon]$ 的光滑概率核卷积 $I_\theta\cap[2\epsilon,1-2\epsilon]$ 的指示函数，得 $\psi_\theta$。每个表示影响 $O(1+\epsilon n/x)$ 个 $k$，合计代价 $O(n^{1-\eta+o(1)})$。右侧短除数记为 $j\le U$。在 $xk+qjl=n$ 的正整数解上按 $\psi_\theta(xk/n)$ 计数，减去

```math
\mathbf1_{g\mid n}\frac{ng}{xqj}\int\psi_\theta,\qquad g=(x,qj).
\qquad (4)
```

只考虑 $g\mid n$，故 $g\le n^\eta$。在计数和 (4) 中同时对 $\Lambda(q)$ 作第 16 轮的 Vaughan 分解，截点 $Z=n^{0.0484}$。凡 $q=fb$ 且 $Z< f\le Z^2$，有 $b>f$，可归入第二类。以下 $x\asymp P,q\asymp Q,j\asymp J$，令 $c=x/g$， $z=n/g$， $H=PQJ/(gn)$。

### 第一类只做一次泊松

取 $q=fb$， $f\asymp F_0$， $f\le Z$。写 $g_1=(x,fj)$， $g_2=g/g_1$， $t=fj/g_1$， $r=b/g_2$。固定 $x,f,j,g_1,g_2$ 后要求 $g_1=(x,fj)$ 和 $(r,c)=1$，此时 $(t,c)=1$，且确有 $(x,qj)=g$。对 $l$ 在 $l\equiv z\bar t\bar r\bmod c$ 上泊松，零频是 (4)。按第 16 轮的共同泊松步骤保留 $0<|h|\le Hn^{2\eta}$，其余由分部积分任意次节省。提出 $1/H$ 后，振幅在 $r$ 的区间上总变差 $O(n^{2\eta+o(1)})$，包括可能的 $\log b$。这也适用于随 $\theta$ 变化的核，因为支集与各阶导数界一致。

由[第 12 轮式 (6)](012-two-short-divisors.md)的逆元区间界，记 $C_0=Q/(F_0g_2)$，则 $r$ 和的界为

```math
n^{2\eta+o(1)}
\left(\sqrt{P/g}+C_0\frac{(zh,c)}c\right).
```

固定非零 $h$，最后的公因子比在 $c\asymp P/g$ 上求和至多 $n^{o(1)}$，按 $zh$ 的约数分组即可。固定 $g_1$，每个 $t$ 的表示数至多 $n^{o(1)}$，且 $t\ll F_0J/g_1$。乘回 $1/H$ 并合计，除以 $n$ 后得到

```math
\ll n^{4\eta+o(1)}
\left(\frac{P^{3/2}F_0J}{ng^{3/2}g_1}+\frac{QJ}{gn}\right).
```

首项的指数在平滑损失前至多 $1.5(0.592)+0.0484+1/16-1=-0.0011$，次项至多 $-0.4825$。

### 第二类的新分组

取 $q=uv$， $u\ge v>Z$。以下小写字母在指数不等式中临时指各变量倍比尺度以 $n$ 为底的对数，忽略 $O(1/L)$。在每个右侧块内，按下表选两个整数因子。

| 尺度指数条件 | 外层因子 $w_0$ | 内层因子 $b_0$ |
| --- | --- | --- |
| $u+j\le0.407$ | $uj$ | $v$ |
| $u+j>0.407$ | $u$ | $vj$ |

记外层因子的长度指数为 $w$。第一种选择给出 $w\ge q/2+j$。第二种选择有 $u>0.407-1/16>q/2+j$，又有 $u\le0.455-0.0484$。故两者都满足

```math
q/2+j\le w\le0.407.
\qquad (5)
```

若总把 $j$ 配给较短者再取较长组，直接得到的下界只有 $(q+j)/2$。在 $u=v+j$ 处该下界取等。

对固定 $g\mid n$ 写 $g_1=(g,w_0)$， $g_2=g/g_1$， $W\asymp w_0/g_1$， $V\asymp b_0/g_2$。合并后的右权只依赖这两个除过公因子的整数，每对至多 $n^{o(1)}$ 个表示。左右仅以单位条件 $(c,qj/g)=1$ 相连。对 $k$ 泊松并提出平滑核中的区间指示积分后，左端表示可以合并到 $c$ 的权中。平方在 $c,w_0/g_1$ 上进行，故两种分配均不改变完成 $c$ 和所用的模数结构。由第 22 轮第二类的平方界，令 $a=\log_n P$， $h=a+q+j-1$，本块非零频除以 $n$ 后的模平方至多

```math
\frac{n^{6\eta+o(1)}}{g^2}
\left(\frac H V+\frac{H^2}{W}+\frac{H^2\sqrt W V}{P/g}\right).
```

三项的公因子乘数依次为 $g_2/g^3$、 $g_1/g^4$、 $1/(g^3\sqrt{g_1}g_2)$。去掉这些不超过一的因子后，利用 (5)，三个指数满足

```math
\begin{aligned}
a+w-1&\le-0.001,\\ 2h-w&\le2a+1.5q+j-2\le-0.071,\\ 2h+q+j-w/2-a&\le a+2.75q+2.5j-2\le-0.0005 .
\end{aligned}
```

这足以吸收平滑损失、倍比块和 $g\mid n,g_1\mid g$ 的求和。

### 恢复比较项

两类合并后恢复 $\Lambda(q)$。由于 $\sum_{x\le n}(x,qj)/x\ll L\tau(qj)$，(4) 中高次幂也有幂次节省。素数 $q\mid x$ 会迫使 $q\mid(x,n)$，由删项条件不可能。因此只须考虑 $g=(x,j)$。按第 22 轮末节，(4) 中对 $j$ 的和化为

```math
\sum_{s\mid(x,n)}\mu(s)
\sum_{\substack{v\le U/s\\(v,x)=1}}\frac{\mu(v)}v .
```

因 $s\le n^\eta$，内和由[受限莫比乌斯和](008-one-small-modulus.md)有任意次对数节省。外层绝对值代价至多 $\tau(x)$，按 $x,q$ 调和求和与固定次约数矩仅损失固定次对数。这证明 (3)。

## 严格核验范围

[ShiftDivisor.lean](../lean/ShiftDivisor.lean) 中 `B33.put_divisor` 和 `B33.high_rectangle` 核验 (5) 与四项指数，`B33.atSum_swap` 和 `B33.high_split` 对有限加性卷积核验换序及 (2) 所用的精确分拆。按[第 1 轮环境](001-signed-overlap.md)运行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ShiftDivisor.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计仍是纸面论证，完整冻结命题未证。
