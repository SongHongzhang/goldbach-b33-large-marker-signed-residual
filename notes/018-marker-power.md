# 左标记的八阶分解与短因子的合并

**第 18 轮，2026-12-14。** 本轮把[第 16 轮式 (2)](016-split-marker.md)的 $R\ast T$ 化为六类只含长自由因子和一个很短乘积的和。左标记不再需要判断素性。右侧 $R$ 仍保留完整素数权和莫比乌斯和。

## 留下的六类和

沿用[第 17 轮](017-right-cancellation.md)中的 $B,U,X,L,P_{I'}$。取任意区间

```math
I\subseteq (n^{0.58},n/(B+1)],\qquad
I'\subseteq (X,n^{0.438}],\qquad D=n^{1/2000},\qquad Z=n^{1/12}.
```

记 $\star$ 为狄利克雷卷积， $\ast$ 为在 $n$ 处的加性卷积， $\mu_r=\mu^{\star r}$。对每个固定 $A>0$，本轮的纸面结论是

```math
P_I\ast P_{I'}
=\sum_{r=2}^7\frac{(-1)^{r-1}}r
\sum_{\substack{dy < D,\ dk>B\\ Z < x_1,\ldots,x_r\le n^{0.501}\\ p=yx_1\cdots x_r\in I,\ pdk < n}}
\mu(d)\mu_r(y)(\log p) P_{I'}(n-pdk)
+O_A(nL^{-A}).
\qquad (1)
```

所有变量为正整数， $x_1,\ldots,x_r$ 有序。这里的 $p$ 是给定乘积，可以是合数。取上述两个区间的全段即为 $T\ast R$。式 (1) 保留了交错符号，六类和仍须估计。

## 先把素数变为卷积

在 $P_I$ 中把素数的 $\log p$ 改为所有整数的 $\Lambda(p)$。加入的高次幂由[第 16 轮](016-split-marker.md)的倒数尾和及约数界控制，有幂次节省。写 $\mathbf 1$ 为常数一函数， $\delta$ 为卷积单位， $\lambda(m)=\log m$， $w=\mu_{\le Z}$。

因 $\delta-w\star\mathbf 1$ 在 $m\le Z$ 上为零，它的八次卷积幂再卷上 $\Lambda$ 仍在 $m < (\lfloor Z\rfloor+1)^8$ 上为零。这里 $p\le n/(B+1) < n^{2/3}$。二项展开后由 $\mathbf 1\star\Lambda=\lambda$ 得

```math
\Lambda(p)=
\sum_{i=1}^8(-1)^{i-1}\binom8i
(w^{\star i}\star\mathbf 1^{\star(i-1)}\star\lambda)(p).
\qquad (2)
```

第 $i$ 项有 $i$ 个短莫比乌斯变量和 $i$ 个自由整数，其中一个自由整数带对数。另有 $d\le U$ 带权 $\mu(d)$ 及 $k$ 满足 $dk>B$。

## 用双线性估计删去中等因子

将 $2i$ 个标记因子以及 $d$ 分别按 $[1,D),[D,Z],(Z,\infty)$ 分类。任何一项若有中间一类因子，按固定顺序取第一个作 $t$，其余因子连同 $k$ 乘成 $m$。对[第 17 轮式 (1)](017-right-cancellation.md)取 $\rho=0.438$， $\theta=1/12$，得到 $O_A(nL^{-A})$。

这里还要检查分离条件。固定一类后，每个因子有自己的区间， $mt < n$ 已在所引估计内。若 $p\in I$ 涉及两组，写成 $ab\in I$，其中 $a$ 是落在 $t$ 组的标记子积， $b$ 是另一组的标记子积。固定 $a$ 后， $b$ 落在 $[1,n]$ 内一段整数区间。按第 17 轮末节的傅里叶分离，把 $b$ 上的相位放在一组，区间的几何和放在另一组，归一化后仅损失 $O(L)$。对 $dk>B$ 同样处理。子积为空时取一。给定任一组的乘积，分解数受约数函数的固定次幂控制，故两组权都符合所引估计。

现在只剩小于 $D$ 的因子与大于 $Z$ 的自由因子。把全部小因子连同 $d$ 的乘积记为 $dy$，其中 $y$ 只含标记的短因子。若 $dy\ge D$，则

```math
D\le dy < D^{17} < Z.
```

再次应用同一估计，取 $t=dy$。条件 $p\in I$ 和 $dk>B$ 在合并 $t$ 的各种表示前分离。由此只留下 $dy < D$。反过来有这条限制时，每个短因子自动小于 $D$，故在计算给定 $y$ 的系数时，短卷积不再有截点。

## 八个系数的消去

令 $r$ 为长自由因子数， $P=x_1\cdots x_r$。因 $p=yP>n^{0.58}$ 且 $Z^8=n^{2/3}$，必有 $1\le r\le7$。对 $0\le h\le7$ 有

```math
\sum_{i=1}^8(-1)^{i-1}\binom8i\binom{i-1}{h}=(-1)^h .
\qquad (3)
```

把 $(1-(-x)^8)/(1+x)$ 按 $x$ 展开或直接用二项式即可验证。

若对数在长因子上，选择其余 $r-1$ 个长因子，短因子的系数为 $\mu^{\star i}\star\mathbf 1^{\star(i-r)}=\mu_r$。由 (3) 取 $h=r-1$，再用长因子间的对称性，得到 $(-1)^{r-1}\mu_r(y)(\log P)/r$。对称化只在整个有序长因子和内使用。

若对数在短因子上，选择 $r$ 个长因子，短因子系数为 $\mu_r\star\Lambda$，由 (3) 取 $h=r$，符号为 $(-1)^r$。记 $\partial f(m)=f(m)\log m$，它对狄利克雷卷积满足乘积法则。对 $\mu\star\mathbf 1=\delta$ 求导，得 $\partial\mu=-\mu\star\Lambda$，于是

```math
(\mu_r\star\Lambda)(y)=-\frac1r\mu_r(y)\log y.
```

两项恰合为 $(-1)^{r-1}\mu_r(y)\log(yP)/r$，这解释了式 (1) 中对数的自变量和符号。

## 单个特别长的自由因子

若有 $x_i>n^{0.501}$，取首个这样的 $x=x_i$。令 $m=pdk/x\le n^{0.499}$。给定其余全部变量后， $x$ 在一个区间内，权为 $\log(cx)$，其中 $c=p/x$ 已固定。按 $m$ 合并时保留各自的区间和权，每个 $m$ 的表示和系数绝对值总和受 $L^{O(1)}\tau(m)^{O(1)}$ 控制。

放宽右侧 $b>B$ 的代价与第 17 轮相同。先删去 $q\mid n$ 的项，这时 $q\mid mx$，按频率的约数界总代价 $O(n^{1+o(1)}/X)$。对其余 $q$，若 $q\mid m$ 则无解。展开右侧短除数 $j$，令 $g=(m,j)$。若 $g\nmid n$ 则无解，否则 $mx\equiv n\bmod qj$ 给出模 $qj/g$ 的唯一剩余类。该类上对数权之和为

```math
\frac{g}{qj}\int_{\text{该区间}}\log(cx)\,dx + O(L).
```

单调性即可给出这个误差。总误差至多 $n^{0.499+0.438+1/16+o(1)}=n^{0.9995+o(1)}$。主项固定 $m,q$ 与表示后，依赖 $j$ 的部分为

```math
\sum_{g\mid(m,n),\ g\le U}\mu(g)
\sum_{\substack{v\le U/g\\(v,m)=1}}\frac{\mu(v)}v .
```

这是因为 $j=gv$ 平方自由且 $(v,m/g)=1$。对 $g\le n^{0.01}$，由[第 8 轮式 (4) 后的估计](008-one-small-modulus.md)有任意对数节省。乘回积分上界 $nL/m$ 以及 $(\log q)/q$，其余调和和与 $\tau(m)$ 的定次矩最多付固定次对数。对更大的 $g$，用 $g\mid m$，按 $g\mid n$ 求和，由

```math
\sum_{\substack{g\mid n\\g>n^{0.01}}}\sum_{\substack{m\le n\\g\mid m}}\frac1m
\ll n^{-0.01+o(1)}
```

得幂次节省。故特别长的自由因子可以全部删去。若 $r=1$，则 $x_1=p/y>n^{0.58-0.0005}$，已在其中。于是得到 (1)。

## 严格核验的范围

[MarkerPower.lean](../lean/MarkerPower.lean) 中 `B33.power_support`、`B33.truncated_inverse` 和 `B33.eightfold_marker` 对实值算术函数核验 (2)，`B33.tiny_product_budget`、`B33.signed_coefficients`、`B33.long_count` 分别核验短乘积指数、(3) 和单长因子指数。按[第 1 轮环境](001-signed-overlap.md)运行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/MarkerPower.lean
```

公理仅有 `propext`、`Classical.choice`、`Quot.sound`。式 (1) 的完整推导和冻结命题尚未形式化。
