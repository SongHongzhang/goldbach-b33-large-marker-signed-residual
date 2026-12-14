# 改求两个短商上的带权素数对下界

**第 30 轮，2026-12-14。** [上轮](029-narrow-band.md)补足了把标记截点移到平方根以下所需的一段。现在可以同时去掉两边的长商，把全部主项写成一个奇异级数。

## 等价的逐点下界

令 $X=n^{7/16}$， $U=\lfloor n^{1/16}\rfloor$， $B=\lfloor n^{1/3}\rfloor$， $L=\log(2n)$，并记

```math
C(a)=\sum_{\substack{d\mid a\\d\le U}}\mu(d),\qquad
\mathfrak S(n)=\prod_{\ell\mid n}\frac{\ell}{\ell-1}
\prod_{\ell\nmid n}\left(1-\frac{1}{(\ell-1)^2}\right).
```

两个乘积只取素数 $\ell$。对充分大的偶数 $n$，得到纸面公式

```math
\Re F(n)=
\sum_{a,b\le B}C(a)C(b)
\sum_{\substack{ap+bq=n\\p,q\ {\rm prime}}}(\log p)(\log q)
-n\mathfrak S(n)+o(n).
\qquad (1)
```

因而冻结命题等价于上式的双重加权和至少为 $n\mathfrak S(n)-o(n)$。精确地说，对每个 $\varepsilon>0$，要求所有充分大的偶数上该和至少为 $n\mathfrak S(n)-\varepsilon n$。由 (1) 两个方向都可用 $\varepsilon/2$ 传递。

等式保留了 $a=1$ 或 $b=1$，也保留 $p=q$。有 $C(1)=1$，对 $1< a\le U$ 则 $C(a)=0$。若 $r,s\le U$ 是不同素数且 $rs>U$，则 $rs\le B$ 且 $C(rs)=-1$。因此只取 $a=b=1$ 不能给出下界。

## 精确的卷积恒等式

星号 $\star$ 为狄利克雷卷积， $\ast$ 为和等于 $n$ 的加性卷积。下标表示截断， $\mathbf1$ 为常数一， $\log$ 表示函数 $m\mapsto\log m$。置

```math
\begin{aligned}
w&=\mu_{\le U},\qquad C=w\star\mathbf1,\qquad W=w\star\log,\\ D&=C_{\le B}\star\Lambda,\qquad K=C\star\Lambda_{\le X},\\ P'&=C_{>B}\star\Lambda_{>X}-C_{\le B}\star\Lambda_{\le X}.
\end{aligned}
```

这里 $D,K$ 是本轮的函数。由 $\mathbf1\star\Lambda=\log$ 得 $D=W-K-P'$，所以有精确恒等式

```math
D\ast D-W\ast W-P'\ast P'
=K\ast K+2K\ast P'-2W\ast K-2W\ast P'.
\qquad (2)
```

令 $P=P_{(X,n/(B+1)]}$ 为[第 8 轮](008-one-small-modulus.md)的原素数标记函数。则 $P'$ 在各相关中可用 $P$ 代替，只有幂次误差。确实，重叠项支于 $m\le BX$，另有高次幂的倒数尾和 $\sum_{p^i>X,\ i\ge2}p^{-i}\ll X^{-1/4}$，见[第 10 轮](010-marker-complement.md)。所有函数的逐点绝对值 $\le n^{o(1)}$。由[第 11 轮式 (2)](011-inverse-fourth-moment.md)， $P'\ast P'=\Re F(n)+o(n)$。

## 用窄段跨过平方根

先证明

```math
W\ast P=o(n),\qquad K\ast P=o(n).
\qquad (3)
```

第 8 轮式 (1) 控制模数上限为 $\sqrt n/L^H$ 的除数权与 $P$ 的相关。取所需对数节省为 $L^{-3}$，系数上界为 $L^5\tau(u)^5$，固定足够大的 $H$。模数 $d\le U$ 时，将 $\log(m/d)=\log(n/d)+\log(m/n)$ 分开。第 10 轮末节已核对该估计在 $m$ 的任意子区间一致，后一个对数由分部求和处理，损失 $O(L)$。这给出第一式。

第二式不能直接以 $UX$ 使用该模数上限。令 $Z=X/L^H$，则

```math
K=C\star\Lambda_{\le Z}+C\star\Lambda_{(Z,X]}.
```

第一项是模数 $u=dr\le UZ\le\sqrt n/L^H$ 的除数和，模数系数 $\sum_{dr=u,\ d\le U,\ r\le Z}\mu(d)\Lambda(r)$ 至多 $L\tau(u)$，第 8 轮适用。第二项在相关中可换成 $P_{(Z,X]}$。放宽的商限制只涉及 $m\le BX$，高次幂的倒数尾和为 $O(Z^{-1/4})$。由于 $H\log L\le L^{0.01}$ 且 $Z>n^{0.437}$ 对充分大 $n$ 成立，[上轮式 (1)](029-narrow-band.md)给出第二项与 $P$ 的相关为 $o(n)$。这就证明了 (3)。

## 剩余三个除数和的主项

把 $W$ 写成模数系数 $a(d)=w(d)\log(n/d)$ 的除数和，加上模数系数 $w$ 的除数和乘 $\log(m/n)$。 $K$ 的模数系数为 $k=w\star\Lambda_{\le X}$。长度均至多 $\sqrt n$，符合[第 7 轮式 (3)](007-dense-rectangle.md)在 $s=t=1/2$ 的条件。对 $f=a,w,k$ 令

```math
\rho_f(r)=\sum_{\substack{u\le\sqrt n\\r\mid u}}\frac{f(u)}u.
```

各对主项除以 $n$ 后为相应的积分乘以 $\sum_r c_r(n)\rho_f(r)\rho_g(r)$，其中 $c_r(n)$ 是 Ramanujan 和。取 $R=n^{1/100}$。由[第 9 轮式 (5)](009-balanced-cutoff.md)和 $|\rho_f(r)|\le n^{o(1)}/r$， $r>R$ 的尾部为 $o(1)$。

对 $r\le R$，第 10 轮式 (4)、(5) 给出 $\rho_k(r),\rho_w(r)\ll_A \tau(r)^2 L^{-A}/r$。平方自由的 $r$ 满足

```math
\rho_a(r)=\frac{\mu(r)}r
\sum_{\substack{v\le U/r\\(v,r)=1}}
\frac{\mu(v)}v\left(\log\frac{U}{rv}+\log\frac nU\right)
=\frac{\mu(r)}{\varphi(r)}+O_A(L^{-A}/r).
```

第一项用第 9 轮式 (6)， $U/r\ge n^{1/50}$，第二项用受限莫比乌斯和。非平方自由的 $r$ 两边主系数均为零。用 $r/\varphi(r)\le\tau(r)$ 与第 10 轮的 $\sum_{r\le n}|c_r(n)|\tau(r)^4/r^2\ll L^{16}$ 吸收各误差。

故只留 $a,a$ 的组合，积分为一。由第 9 轮的奇异级数展开，补足 $r>R$ 的部分代价为 $o(1)$。例如用 $r/\varphi(r)\ll_\delta r^\delta$，按 $j\mid n,\ j\mid r$ 展开 $|c_r(n)|$ 的上界，尾部 $\ll_\delta R^{-1+2\delta}\tau(n)$，取 $\delta=1/8$ 即可。综上

```math
W\ast W=n\mathfrak S(n)+o(n),\qquad
W\ast K=o(n),\qquad K\ast K=o(n).
```

代入 (2)、(3) 得 $D\ast D=n\mathfrak S(n)+\Re F(n)+o(n)$。最后删去 $D$ 中的高次幂。至多有 $\sum_{a\le B}O(\sqrt{n/a}L)\ll n^{2/3}L$ 个这样的表示，各权及另一侧逐频率都是 $n^{o(1)}$，从而得到 (1)。

## 严格核验范围

[ShortCofactor.lean](../lean/ShortCofactor.lean) 中 `B33.short_identity` 在实值算术函数上保留两个截断与重叠项，`B33.index_symm` 和 `B33.short_square` 核验有限加性卷积的对称性与 (2)，`B33.short_error` 核验在六个误差分别不超过 $e$ 时总误差不超过 $9e$。按[第 1 轮环境](001-signed-overlap.md)运行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ShortCofactor.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。式 (1) 依赖前述纸面解析估计。短商双重和的逐点下界尚未证明。
