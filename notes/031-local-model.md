# 短商素数对的局部密度和三个偏差

**第 31 轮，2026-12-14。** 给[上轮](030-short-cofactor.md)的每对商指定一个比较项。把它们按原符号合计后，只有两个商都等于一的部分留下主项。这个计算无须假设素数对渐近式。

沿用 $U=\lfloor n^{1/16}\rfloor$， $B=\lfloor n^{1/3}\rfloor$， $L=\log(2n)$ 和 $C(a)=\sum_{d\mid a,d\le U}\mu(d)$。用 $c_r$ 表示 Ramanujan 和。记

```math
\begin{aligned}
T(a,b)&=\sum_{\substack{ap+bq=n\\p,q\ {\rm prime}}}(\log p)(\log q),\\ h_r(a)&=\frac{c_r(a)}{\varphi(r)},\qquad
S(a,b;n)=\sum_{r\ge1}c_r(n)h_r(a)h_r(b),\\ E(a,b)&=T(a,b)-\frac{n}{ab}S(a,b;n).
\end{aligned}
```

令 $J=(U,B]$，下文区间求和只取正整数。对充分大的偶数，纸面上得到

```math
\begin{aligned}
\Re F(n)={}&E(1,1)+2\sum_{b\in J}C(b)E(1,b)\\ &+\sum_{a,b\in J}C(a)C(b)E(a,b)+o(n).
\end{aligned}
\qquad (1)
```

第一项是普通二元哥德巴赫的加权偏差，后两项带符号。冻结命题要求这三项的和至少为 $-o(n)$，无须分别控制。

## 逐素数的密度

写 $g=(a,b)$。若 $g\nmid n$，则 $T=S=0$。若 $g\mid n$，置 $u=a/g$， $v=b/g$， $m=n/g$。有

```math
S(a,b;n)=g\prod_{\ell\ {\rm prime}} D_\ell,\qquad
D_\ell=
\begin{cases}
0&\ell\mid uv,\ \ell\mid m,\\ \ell/(\ell-1)&\ell\mid uv,\ \ell\nmid m,\\ \ell/(\ell-1)&\ell\nmid uv,\ \ell\mid m,\\ \ell(\ell-2)/(\ell-1)^2&\ell\nmid uv,\ \ell\nmid m .
\end{cases}
\qquad (2)
```

在正整数解中第一坐标的步长为 $v$，可用长度为 $m/u$，比值为 $ng/(ab)$。式 (2) 已计入 $g$。

把模 $Q=\ell^k$ 下单位对 $x,y$ 满足 $ax+by\equiv n$ 的个数乘以 $Q/\varphi(Q)^2$。作加性正交，按频率约分后的分母 $r\mid Q$ 分组。单位投影到模 $r$ 的单位时各纤维等大，两个归一化平均分别为 $h_r(a),h_r(b)$。对既约分子求和给出 $c_r(-n)=c_r(n)$。局部密度正好是 $S$ 中 $r\mid Q$ 的部分和。

取 $k>t=\nu_\ell(g)$。若 $\ell^t\nmid n$，无解。否则可在此素数处约去 $\ell^t$，再去掉 $g$ 的单位部分。对 $g\mid n$ 的情形，约化方程至少一个系数为单位。模 $\ell$ 的单位解数按表中次序为 $0,\ell-1,\ell-1,\ell-2$，每个解有 $\ell^{k-t-1}$ 个模 $\ell^{k-t}$ 的提升，返回原模数还有 $\ell^{2t}$ 种自由选择。乘上归一化系数得 $\ell^tD_\ell$。由单位指示的莫比乌斯反演并逐素数幂计算，

```math
h_r(a)=\frac1{\varphi(r)}\sum_{\substack{e\mid r\\e\mid a}}e\mu(r/e)
=\frac{\mu(r/(r,a))}{\varphi(r/(r,a))}.
\qquad (3)
```

故级数的项对 $r$ 乘性。除去整除 $abn$ 的有限多个素数，局部非常数项的绝对值之和为 $1/(\ell-1)^2$，各固定素数处只有有限个非零项。这证明绝对收敛与 (2)。特别地 $S(1,1;n)=\mathfrak S(n)$，即上轮的奇异级数。

若某个 $D_\ell=0$，任何素数解都必须有 $p=\ell$ 或 $q=\ell$。选定一个这样的 $\ell$ 便知至多有两解，包含 $\ell=2$ 的情形。所有这些商对在 $a,b\le B$ 的实际贡献按绝对值计至多 $B^2n^{o(1)}$。

## 先把截断莫比乌斯和取补集

给定 $[1,n]$ 内任意区间 $I$，令 $\delta_I=\mathbf1_{1\in I}$。任意固定 $A>0$ 和 $e\le R=n^{1/100}$ 满足

```math
F_e(I):=\sum_{\substack{a\in I\\e\mid a}}\frac{C(a)}a
=\delta_I\mathbf1_{e=1}+O_A\left(\frac{\tau(e)}{eL^A}\right).
\qquad (4)
```

将 $C(a)$ 写成 $\mathbf1_{a=1}-\sum_{d\mid a,d>U}\mu(d)$，置 $a=dj$。扣除的部分精确为

```math
\sum_{j\le n/U}\frac1j
\sum_{\substack{d>U,\ dj\in I\\ e/(e,j)\mid d}}\frac{\mu(d)}d.
```

非空内和的两个前缀截点均至少为 $U$，可以用[第 10 轮式 (5)](010-marker-complement.md)两次。其绝对值至多为常数乘 $L^{-A-1}(e,j)/e$。再用该式的 $\sum_{j\le n}(e,j)/j\ll L\tau(e)$ 即得 (4)。这包含穿过 $U$ 的区间。

令 $M_r(I)=\sum_{a\in I} C(a)h_r(a)/a$。由 (3)、(4) 和 $r/\varphi(r)\le\tau(r)$ 得

```math
M_r(I)=\delta_I h_r(1)+O_A\left(\frac{\tau(r)^3}{rL^A}\right)
\qquad(r\le R).
\qquad (5)
```

对任意 $r$，把被加项逐项取绝对值，用 $|C(ej)|\le\tau(e)\tau(j)$，由 (3) 得

```math
\sum_{a\le n}\frac{|C(a)h_r(a)|}a
\ll\frac{\tau(r)^3 L^2}r.
\qquad (6)
```

(5) 的模数上限不能随意提高。若素数 $U/2<r\le U$，则 $C(rj)=C(j)-\mathbf1_{r\nmid j}$。因为新增的截断因子只能是 $r$，且在 $r\mid j$ 时没有新增因子。故取 $I=[1,B]$ 时，由 (4) 在 $e=1$ 的两次应用，

```math
(r-1)M_r(I)=rF_r(I)-F_1(I)
=-\sum_{\substack{j\le B/r\\ r\nmid j}}\frac1j+O_A(L^{-A}).
```

其绝对值量级为 $L$，而 $(r-1)h_r(1)=-1$。

## 总比较项及允许变动的商区间

事实上对任意 $|z_b|\le1$ 及随 $b$ 改变的区间 $I_b\subseteq[1,n]$，都有

```math
\sum_{b\le n}\frac{z_bC(b)}b
\sum_{a\in I_b}\frac{C(a)}a S(a,b;n)
=\sum_{b\le n}\frac{z_b C(b)}b\delta_{I_b}S(1,b;n)+O_A(L^{-A}).
\qquad (7)
```

展开两边。小分母使用 (5) 和 (6)，把 (5) 的节省增加 $70$ 个对数幂即可。这里用到

```math
\sum_{r\le n}\frac{|c_r(n)|\tau(r)^6}{r^2}
\le\sum_{d\mid n}\frac{\tau(d)^6}{d}\sum_{k\ge1}\frac{\tau(k)^6}{k^2}
\ll L^{64}.
```

第一步用 (3) 的约数展开，第二步用 $\tau(d)^6\le\tau_{64}(d)$。后者在素数幂上由相邻比值比较得到， $\tau_{64}$ 是有序分解为 64 个正因子的计数函数。大分母由 (6) 与 $\tau(r)^6\ll r^{1/4}$ 控制。按[第 9 轮式 (5)](009-balanced-cutoff.md)展开 $d\mid n$，得到

```math
\sum_{r>R}\frac{|c_r(n)|\tau(r)^6}{r^2}
\ll\sum_{d\mid n}d^{-3/4}\sum_{k>R/d}k^{-7/4}
\ll\tau(n)R^{-3/4}.
```

在矩形上两次使用 (7)，就只留下两边都含 $1$ 时的 $\mathfrak S(n)$。分别对单点、两条边和内部求和，代入第 30 轮式 (1) 即得本轮式 (1)。

## 严格核验范围

[LocalModel.lean](../lean/LocalModel.lean) 中 `B33.coefficient_tail` 保留截断等号，`B33.divisor_projection` 与 `B33.projection_one` 验证 (3) 分子对权的作用和单点值，`B33.model_bilinear` 交换有限模数与两商的求和，`B33.three_parts` 核验 (1) 的三部分拆分。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/LocalModel.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。局部密度推导、无穷级数及渐近估计仍是纸面证明。真实素数对偏差的单边下界尚未证明。
