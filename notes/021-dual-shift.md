# 合并两个对偶频率，再沿模数的因子平移

**第 21 轮，2026-12-14。** [上轮](020-balanced-range.md)的困难情形有四个自由变量。取 $k\asymp n^{0.4}$，三个 $x_i\asymp n^{0.2}$。若按[第 16 轮](016-split-marker.md)在另一侧写 $q=fb$，取 $f\asymp n^{0.04}$ 和 $j\asymp n^{1/16}$，式 (4) 会多出 $n^{0.0025}$。本轮证明一个可用于双泊松非零频的估计。合并两频率，平方后用一个 $x_i$ 提供平移步长，在这个例子中可省下 $n^{0.025625}$。要用于完整计数，还需处理零频、端点和另一类分解。

## 双频估计

所有正整数和长度均在 $n$ 的固定次幂内。写 $e_c(a)=\exp(2\pi i a/c)$，

```math
S(a,b;c)=\sum_{x\bmod c}^{*} e_c(ax+b\bar x),\qquad
K_c(a)=c^{-1/2}S(a,1;c).
```

星号取单位， $K_1=1$。取 $c=DY$， $(D,Y)=1$， $Y$ 平方自由， $z$ 为正整数且 $(z,Y)=1$。允许 $D$ 含任意素数幂。令 $U_1,U_2,T\ge1$， $M=U_1U_2$，并记

```math
\mathcal B(D,Y,M,T)=T^{-1/2}+
(D/M)^{1/4}+(\sqrt Y/M)^{1/4}+Y^{-1/8}.
```

若 $|a_{uv}|,|\beta_t|\le n^{o(1)}$，则

```math
\left|\sum_{\substack{1\le t\le T\\(t,c)=1}}\beta_t
\sum_{\substack{1\le |u|\le U_1\\1\le |v|\le U_2}} a_{uv}
\frac{S(u,vz\bar t;c)}{\sqrt c}\right|
\le n^{o(1)}(z,c) MT \mathcal B(D,Y,M,T).
\qquad (1)
```

$a_{uv}$ 可任意联合选取，但不能依赖 $t$。两个频率均无需与模数互素。

## 第二个参数为一时

令 $m$ 在长度 $O(M)$ 的整数区间 $I$ 内， $|\alpha_m|\le n^{o(1)}$。先证明

```math
\left|\sum_{m\in I}\alpha_m
\sum_{\substack{1\le t\le T\\(t,c)=1}}\beta_t K_c(zm\bar t)\right|
\le n^{o(1)} MT \mathcal B(D,Y,M,T).
\qquad (2)
```

由 [Weil 界](https://arxiv.org/pdf/2304.11696#page=10) 有 $|K_c(a)|\le \tau(c)$。在 $m$ 上用柯西，去掉 $\alpha_m$。内和模平方展开， $t=t'$ 的部分至多 $n^{o(1)} MT$，这给出第一项。对 $t\ne t'$，考察

```math
C(t,t')=\sum_{m\in I}K_c(zm\bar t) K_c(zm\overline{t'}).
```

这里 $K_c$ 为实数，由 $x\mapsto-x$ 可见。中国剩余定理给出
$K_c(a)=K_D(a\overline Y^2)K_Y(a\overline D^2)$，各逆元在对应模数下取。于是被加数分成 $D$ 周期部分 $F(m)$ 与 $Y$ 周期部分 $G(m)$，模长均为 $n^{o(1)}$。

若 $D>M$，(2) 由平凡界成立。否则按模 $D$ 的剩余类用柯西，得到

```math
|C(t,t')|^2
\ll n^{o(1)}D
\left(M+\sum_{0 < |r|\ll M/D}
\left|\sum_{m\in I\cap(I-Dr)}G(m)G(m+Dr)\right|\right).
\qquad (3)
```

这一步只把小模部分取绝对值。大模部分出现四个 Kloosterman 和。

## 局部退化与不完整区间

对素数 $\ell\mid Y$，把 $G(m)G(m+Dr)$ 继续用中国剩余定理分开。模 $\ell$ 的四个自变量为

```math
am,\quad bm,\quad a(m+Dr),\quad b(m+Dr),
\qquad
a=\lambda\bar t,\quad b=\lambda\overline{t'},
```

其中 $\lambda=z\overline{(c/\ell)}^2\bmod\ell$ 为单位。若 $\ell\nmid r(t-t')$，则 $a\ne b$ 且 $Dr\ne0$，四个仿射映射两两不同。由 [Fouvry、Kowalski、Michel 推论 3.3](https://arxiv.org/pdf/1405.2293#page=18) 取秩二、四个因子，带任意加性扭曲的完全和均为 $O(\sqrt\ell)$。该文的归一化符号在四重积中消失，自变量为零时若约定不同，至多在两个点作有界修正。其余素数用 $O(\ell)$。

故任意加性扭曲下，模 $Y$ 的完全和至多
$n^{o(1)}\sqrt Y (Y,r(t-t'))^{1/2}$。先拆完整周期，再用有限傅里叶展开处理余段，几何和归一化后的绝对和为 $O(\log(2Y))$。于是 (3) 中每个平移的内和至多

```math
n^{o(1)}(1+M/Y)\sqrt Y (Y,r)^{1/2}(Y,t-t')^{1/2}.
```

对每个 $V\ge1$，有 $\sum_{1\le i\le V}(Y,i)^{1/2}\le V\tau(Y)$，由按约数求和得到。先对 $r$ 使用此界，得

```math
\frac{|C(t,t')|^2}{M^2}\le n^{o(1)}
\left(\frac DM+\left(\frac{\sqrt Y}M+\frac1{\sqrt Y}\right)(Y,t-t')^{1/2}\right).
```

再对 $t\ne t'$ 求和，同一个界可用于非零差，每个差的重数至多 $T$。故 $\sum_{t\ne t'}|C(t,t')|$ 至多为
$n^{o(1)}MT^2(D/M+\sqrt Y/M+1/\sqrt Y)^{1/2}$。代回第一次柯西，得到 (2) 的其余三项。

## 还原两个非单位频率

用 [Selberg 恒等式，见 Xi 式 (1.1)](https://arxiv.org/pdf/2306.16929#page=1)，

```math
\frac{S(u,vz\bar t;c)}{\sqrt c}
=\sum_{b\mid(u,vz,c)}\sqrt b K_{c/b}(uvz\bar t/b^2).
```

固定 $b\mid c$，写 $e=(b,z)$， $b=er$。于是 $u=bu'$， $v=rv'$，因为 $(r,z/e)=1$。新的自变量恰为 $(z/e)u'v'\bar t$。置

```math
D'=D/(b,D),\quad Y'=Y/(b,Y),\qquad
M'=Me/b^2.
```

若有非零频对，则 $M'\ge1$。合并 $m=u'v'$，每个非零 $m$ 的有序带符号因子对至多 $2\tau(|m|)$，系数仍为 $n^{o(1)}$。因 $(z/e,Y')=1$，可用 (2)，原来的 $(t,c)=1$ 并入 $\beta_t$。该项除以 $MT$ 后至多

```math
n^{o(1)}\frac e{b^{3/2}}\mathcal B(D',Y',M',T)
\le n^{o(1)}e \mathcal B(D,Y,M,T).
```

确实 $D'\le D$， $Y/b\le Y'\le Y$，缩短长度在两个四次根项中最多损失 $b^{1/2}$，最后一项最多损失 $b^{1/8}$。由 $e\le(z,c)$ 以及 $\tau(c)\le n^{o(1)}$ 得 (1)。

## 代入待用的长度

用小写字母表示以 $n$ 为底的长度指数。设左模数原长 $n^p$， $s$ 是右侧短乘积 $fj$ 的指数。暂不计极短公因子和光滑截断。双泊松后两频率长度分别为 $n^{p-q+f}$ 和 $n^{p+q+j-1}$，这里 $q,f,j$ 也代表指数。故

```math
m=2p+s-1,\qquad E=m-p/2=3p/2+s-1.
```

$E$ 是逐项用 Weil 界时比目标多出的指数。取 $p\le0.61$， $s\le0.1109$， $d=\log_n D\le0.205$ 和 $0.38\le y=\log_n Y\le0.442$。由 (1) 得到的四个修正指数满足

```math
E-s/2\le-0.029,\qquad E+(d-m)/4\le-0.005,\qquad
E+(y/2-m)/4\le-0.0015,\qquad E-y/8\le-0.021 .
```

开头的例子取 $p=0.6$， $d=0.2$， $y=0.4$， $s=0.1025$，则 $m=0.3025$，两个四次根项都省下 $0.025625$。

## 严格核验范围

[DualShift.lean](../lean/DualShift.lean) 的 `B33.fiber_shift` 核验按剩余类平方的有限不等式，`B33.four_affine` 核验四张仿射图的系数对互异。`B33.selberg_product`、`B33.selberg_loss` 与 `B33.dual_budget` 分别核验重排乘积、长度缩短的代价及四个指数。按[第 1 轮环境](001-signed-overlap.md)运行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/DualShift.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。外部完全和定理、Selberg 恒等式及解析估计 (1)、(2) 仍是纸面依据。原题的逐偶数下界未证。
