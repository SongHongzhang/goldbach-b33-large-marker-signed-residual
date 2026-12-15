# 删去左除数的上端修正

**第 157 轮，2026-12-16。** 对[第 155 轮](155-rough-left.md)的计数，只在右除数位置 $W$ 用[第 149 轮](149-prime-center.md)的 $K$，其余位置仍取素数。不加两除数的联合限制。取 $L=\log(2n)$， $T=\exp((\log L)^2)$， $Z=n^{0.0263}$。上端修正合计满足

```math
O\big(nL^{-0.005}(\log L)^C\big)=o(n).
\qquad (1)
```

这里 $C$ 固定。误差比[上一轮](156-same-difference.md)大，但足够用于冻结下界。因此在[第 130 轮](130-second-gap.md)的 $S_0+S_1$ 中保留 $S_0$，把 $S_1$ 换成

```math
\sum_{\substack{pVt+qWh=n,\ (p,q)\in\Omega\\ n^{0.05255} < V,W\le U,\ V\ {\rm prime}\\ P^-(t)>Z}}
c(p,q)(\log p)(\log q) K(W) C_{U/W}(h),
\qquad
C_Y(h)=\sum_{b\mid h,\ b\le Y}\mu(b).
\qquad (2)
```

标记及 $c(p,q)$ 按[第 148 轮](148-marker-weights.md)任一列表及其配对规则。用非负左列时，左加数的所有素因子都超过 $Z$，左权非负，右侧仍有符号。下面先对右侧的 $b$ 合计，再估计绝对值。

## 留住右商上的截断和

令 $q=rR$，其中 $r$ 为指数大于 $0.2631$ 的长素数， $R$ 是其余部分。第 155 轮中 $j=bW$， $b$ 只受 $bW\le U$ 限制，写 $h=bl$ 就得到 (2) 中的 $C_{U/W}(h)$。上端修正里也作同一合并。此时

```math
m=n-rRWh=sVp t,\qquad 1 < s\le T,\quad U/s < V\le U.
```

固定 $m,s,V$，因 $p$ 的素因子指数全大于 $0.05255$，分出 $p$ 至多有常数种办法。左侧截断和的绝对值至多为 $\tau(s)$。若 $V\mid n$，由 $V\mid m$ 和逐点约数界，其总贡献至多 $n^{1-1/16+o(1)}$。以后取 $V\nmid n$。

## 同时筛两个剩余类

将 $r$ 切为 $B < r\le 2B$，固定 $R,W$，取 $H=n/(BRW)$。只用与原范围相交的块，故 $H\ge n^{0.426}$。固定 $h\le H,s,V$。若有解， $V\nmid RWh$。又 $R,W$ 的所有素因子都大于 $T$，从而

```math
(RWh,sV)=(h,s)=d,\qquad d\mid n.
```

于是 $r$ 限在模 $sV/d$ 的一个剩余类。取 $y=n^{1/(\log L)^2}$。对 $\ell\le y$ 且 $\ell\nmid 2nRWhsV$ 的每个素数， $r$ 还要避开两个不同的剩余类

```math
0,\quad n\overline{RWh}\pmod\ell ,
```

因为 $r$ 是长素数且 $m/(sV)$ 为 $Z$ 粗数。写成等差数列参数后仍为两个不同的类。按[第 29 轮式 (3)](029-narrow-band.md)截断容斥，可能的 $r$ 个数至多

```math
\ll \frac{Bd}{sV} L^{-2}(\log L)^6 .
```

遗漏素数的乘积代价至多 $(\log L)^2$ 乘常数，因被排除的素数都整除一个至多为 $n^{O(1)}$ 的整数。端点的 $n^{o(1)}$ 误差可吸收，因为 $B/(sV)>n^{0.2}$。这一步可以放宽与左标记的配对限制，已经合并的右商权不随 $r$ 变化。

## 公因子只费双对数的固定次幂

两边标记对数至多 $L^2$，和筛出的 $L^{-2}$ 相消。按倍比段的素数上界，

```math
\sum_{U/s < V\le U,\ V\ {\rm prime}}\frac1V\ll\frac{\log(2s)}L.
```

先在 $s$ 上合计。由 $(s,h)\le\sum_{d\mid s,\ d\mid h}d$ 和 $\tau(dk)\le\tau(d)\tau(k)$，

```math
\sum_{s\le T}\frac{\tau(s)(s,h)}s
\ll(\log(2T))^2 D(h),\qquad D(h)=\sum_{d\mid h,\ d\le T}\tau(d).
```

展开四次方，以四个除数的最小公倍数 $j\le T^4$ 分组。有至多 $\tau(j)^4$ 个四元组，每个的权至多 $\tau(j)^4$。故

```math
\sum_{h\le H} D(h)^4\le H\sum_{j\le T^4}\frac{\tau(j)^8}{j}\ll H(\log L)^C .
```

最后一步用欧拉乘积，各素数的一次项为 $256/\ell$，高次项为 $O(\ell^{-2})$。于是固定 $B,R,W$ 后只需控制

```math
\frac{B|K(W)|}L(\log L)^C\sum_{h\le H}|C_{U/W}(h)|D(h).
\qquad (3)
```

## 变动截点下的支集

写 $Y=U/W\le n^{0.00995}$。第 29 轮二阶矩证明只需 $Y^2\le H$，故 $\sum_{h\le H}C_Y(h)^2\ll H$ 一致成立。若 $\log Y\ge L^{0.9}$，则

```math
\#\{h\le H:C_Y(h)\ne0\}\ll HL^{-0.02}.
```

为核对变化的指数，令 $E=\exp(L^{0.02})$。最小素因子超过 $E$ 的数由第 29 轮式 (3) 支付。余下如截断和非零，[第 28 轮式 (3)](028-prime-boundary.md)给出 $h=ab$， $Y/E < a\le Y$。以 $\Omega_0$ 计入重数的素因子个数。用第 29 轮式 (2) 中的 $3/2$， $\Omega_0(h)>1.4\log L$ 的计数至多

```math
\ll H L^{0.5-1.4\log(3/2)} .
```

其余用 $3/4$，分别在 $a$ 和 $b$ 上求和。 $a$ 有 $O(L^{0.02})$ 个倍比段，段长尺度的对数至少为 $L^{0.9}/2$，而 $\log(H/a)\gg L$。贡献至多

```math
\ll H L^{1.4\log(4/3)+0.02-(0.9+1)/4}.
```

两指数都小于 $-0.02$。在非零支集上两次用柯西， (3) 中的和至多

```math
\left(\sum C_Y^2\right)^{1/2}
\left(\sum D^4\right)^{1/4}
\left(\#\{C_Y\ne0\}\right)^{1/4}
\ll H L^{-0.005}(\log L)^C .
```

若 $\log Y < L^{0.9}$ 就放掉支集限制，损失上述 $L^{-0.005}$。但此时 $U\exp(-L^{0.9}) < W\le U$，在这段内 $\sum |K(W)|/W\ll L^{-0.1}$。确实，素数项只有 $O(L^{0.9})$ 个倍比段，每段调和和为 $O(1/L)$。两素数项先固定小素数，另一素数仍有正的固定指数下端，最后用归一化的小素数调和和。

全段的 $\sum |K(W)|/W$ 和 $\sum_R 1/R$ 都有界，后者按固定个素因子的位置求和。代入 $BH=n/(RW)$，合计 $O(L)$ 个 $B$ 段，正好用掉 (3) 的 $1/L$。这证明 (1)。主项中 $V$ 不再限于这一窄段，少了同一个 $1/L$，不能照此删掉。

## 核验范围

[UpperEdge.lean](../lean/UpperEdge.lean) 核验支集加权四次不等式、整除条件、筛类分离、最小公倍数、长度和节省指数。按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/UpperEdge.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化，完整冻结命题未证。
