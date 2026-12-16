# 每对短因子与右标记都可单独取绝对值

**第 295 轮，2026-12-16。** [上轮](294-split-lattice.md)在所有短整数上估计了中心化列。这里对原题右商权和[第 284 轮](284-power-band.md)的右商权补回平均项，恢复实际计数。对每对短因子和素数，可先选区间、选权，再取绝对值。以下是纸面估计。

## 两种右商权

设 $L=\log(2n),\ X=n^{1/16},\ M=n/T$。令 $\mathcal V$ 包括以下所有函数

```math
\begin{aligned}
C_\sigma(v)&=\sum_{\substack{j\mid v\\j\le n^\sigma}}\mu(j),
&&0.001915\le\sigma\le1/16,\\ T_{\lambda,k}(v)&=-\sum_{\substack{rb\mid v,\ b\le n^\lambda\\ (X/b)^k < r\le X/b,\ r\ {\rm prime}}}\mu(b),
&&0.001915\le\lambda\le0.010,\quad 0.9\le k\le0.96936 .
\end{aligned}
```

下标 $\sigma$ 表示指数。固定 $A,K>0$，设 $\sum_{m\le M}|\alpha_m|^2\le ML^K$。存在 $D=D(A,K)$，当

```math
L^{2D}\le T\le n^{0.080},\qquad Q\le\sqrt M L^{-D}
```

时，对每个充分大的整数有

```math
\boxed{
\sum_{T < t\le2T}
\sum_{\substack{n^{7/16}< q\le Q\\q\ {\rm prime}}}
\max_{I,\ V\in\mathcal V}
\left|\sum_{\substack{tm+qv=n\\m\in I}}\alpha_m V(v)\right|
\ll_{A,K} nL^{-A}.}
\qquad (1)
```

这里 $m,v$ 是正整数， $I$ 为区间。故可加入原题的 $v>\lfloor n^{1/3}\rfloor$，也可让 $v$ 在逐对指定的区间中变化。两种情形都只需把条件移到 $m$ 上。对数权可由增大精度吸收。长端 $\alpha_m$ 必须为各行共用。

## 平均项的独立估计

先证如下较长范围的估计。任取固定 $\epsilon>0$，对 $L^{2D}\le T\le n^{7/8-\epsilon}$，加大 $D$ 后有

```math
\sum_{T < t\le 2T}\max_{I,\ V\in\mathcal V}
\left|\sum_{\substack{m\in I\\1\le m < n/t}}\alpha_m V(n-tm)\right|
\ll_{A,K,\epsilon} nL^{-A}.
\qquad (2)
```

选定各行的最大值和相位，在 $m$ 上用柯西。第二因子平方中目标尺度为 $MT^2$。每列按区间截断，模长至多 $\tau(n-tm)$，因为第二种权的 $r>n^{0.04725}$、 $b\le n^{0.010}$， $j=rb$ 至多一种表示。合计各列四次矩只花 $MTL^{O(1)}$，按 $tm$ 合并后用约数矩即可。取 $\kappa=0.0005$。有 $(t,n)>n^\kappa$ 的行至多 $O(T n^{-\kappa}\tau(n))$，按 $n$ 的约数计数。连同对角，这些坏对只占 $O(T^{-1}+n^{-\kappa+o(1)})$ 的比例，按四次矩足够。

对其余两行 $t\ne u$ 令

```math
C=(t,n),\quad E=(u,n),\quad R=t/C,\quad S=u/E,\quad
Y=n/C,\quad Z=n/E,\quad w=RZ-SY=\frac{(t-u)n}{CE}\ne0 .
```

两种权的非零系数都支于平方自由数，第二种也等于在指定支集取 $\mu(j)$。第一行原除数唯一写作 $D_1 i$，其中 $D_1\mid C,\ (i,t)=1$。这里先取 $D_1$ 为原除数与 $C$ 的最大公因子。若 $i$ 尚与 $R$ 有公素因子，因 $(Y,R)=1$ 不可能整除 $Y-Rm$，故删去。余下条件等价于 $i\mid Y-Rm$。同理另一行取 $D_2 j$， $D_2\mid E,\ (j,u)=1$，要求 $j\mid Z-Sm$。

令 $g=(i,j)$。两类相容当且仅当 $g\mid w$，因为 $R,S$ 模 $g$ 均为单位。故区间交内计数为

```math
\mathbf1_{g\mid w}\,\frac{\mathcal H}{[i,j]}+O(1)
```

其中 $\mathcal H\le M$ 为交集长度。取整代价每对至多 $O(X^2)$，比 $M$ 省至少 $n^\epsilon$。对 $g>n^\kappa$ 的密度部分，固定 $D_1,D_2$，按 $i/g,j/g$ 调和求和，只费 $O(ML^2 n^{-\kappa}\tau(|w|))$。

## 短公因子后保留完整莫比乌斯和

余下 $g\le n^\kappa$，固定 $D_1,D_2,g,j$ 且 $g\mid j$。记 $i=ga$。在 $1/[i,j]=1/(aj)$ 中提出 $1/j$。可先要求 $D_1g$ 平方自由且 $(g,t)=1$。第一种权余下的和除固定符号外正是

```math
\sum_{\substack{a\le n^\sigma/(D_1g)\\(a,tj)=1}}\frac{\mu(a)}a .
```

因 $D_1\mid t,\ g\mid j$，互素条件也包含了 $\mu(D_1ga)$ 的拆分要求。截点至少 $n^{0.000915}$。由[第 8 轮的互素卷积](008-one-small-modulus.md)，对多项式大小的 $tj$ 可一致任意省对数。

第二种权有 $D_1g\mid b$，因为 $D_1g\le n^{0.001} < r$。写 $b=D_1g a'$，按[第 284 轮式 (4)](284-power-band.md)，除固定符号外余下

```math
\sum_{\substack{a'\le n^\lambda/(D_1g)\\(a',tj)=1}}
\frac{\mu(a')}{a'}
\sum_{\substack{H^k < r\le H,\ r\ {\rm prime}\\r\nmid tj}}\frac1r,
\qquad H=X/(D_1g a').
```

内和一致为 $\log(1/k)+O_F(L^{-F})$，任意固定 $F>0$ 均可。删去 $tj$ 的素因子只花 $O(Ln^{-0.04725})$。主项与 $a'$ 无关，故仍由互素卷积任意省对数。

对 $g,j$ 合计 $1/j$ 只花 $O(L^2)$。对 $D_1,D_2$ 所付的 $\tau(C)\tau(E)$ 在两行合计时至多花 $O(T^2 L^2)$，不需要逐行把 $\tau(C)$ 估成对数幂。选 $F,D$ 足够大，恢复柯西即得 (2)。这里第一行用了右权的符号，第二行只用了平方自由支集及系数上界。

## 让每个标记独立选择

对 (1) 的每对 $t,q$ 选定区间、权和相位。令 $y=n-tm>0$。因 $q>X$，当 $q\mid y$ 时 $V(y/q)=V(y)$。把 $\mathbf1_{q\mid y}$ 拆为 $\mathbf1_{q\mid y}-1/q$ 与 $1/q$。后者对固定 $t$ 由 (2) 的单行最大值乘 $\sum_q 1/q$ 控制，再求和即可。此处先取最大值，不展开随 $q$ 改变的权。

中心项按[第 47 轮](047-row-intervals.md)分离。把 $m$ 上的区间作有限傅里叶展开，周期可取 $4n$，按中心代表用共同包络 $O(1/(1+|l|))$。提出包络后，频率相位乘在 $\alpha_m$ 上，系数留在 $t,q$ 上。权的参数也能以固定次对数代价分离。

* 第一种只有 $j$ 的一个前缀。
* 第二种先取所有可能的 $j=rb\le X$， $b\le n^{0.010},\ r>n^{0.04725}$。表示唯一。按 $b$ 及 $\log r/\log(X/b)$ 分别排序，每个次序中并列者按 $j$ 排定。对每个 $t,q$ 只需在第一个次序取前缀，在第二个次序取严格大于 $k$ 的后缀。故只需再展开两个区间，截点落在并列处也不会拆开同值块。

每次展开的总包络为 $O(L)$。固定所有频率后，右端是 $t,q$ 的有界权与 $j$ 的有界权相乘，长端平方和不变。由上轮式 (1) 任意省对数，三角合计即得 (1)。

[RowMeans.lean](../lean/RowMeans.lean) 的 `B33.row_reduce`、`B33.row_common`、`B33.row_nonzero`、`B33.row_band`、`B33.row_interval` 核验约分所需的整除等价、公因子整除非零行列式、截点预算和区间移动。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RowMeans.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化。下一步在左商上选取短因子，检验 (1) 可以逐对消去的符号层。尚无完整的逐偶数下界。
