# 短模基准比线性尺度大多少

**第 162 轮，2026-12-16。** 记 $L=\log n$。把[上一轮式 (1)](161-short-modulus.md)中的长模计数记作 $N$，短模基准记作 $M$，采用按 $c_q\mu(b)$ 的正负逐项选列的版本。则

```math
M=\sum_{W\ {\rm prime}} \frac{H}{qW}
\frac{\mathbf1_{(b,n)=1}}{\varphi(b)}
+O_J(nL^{-J}).
\qquad (1)
```

在[第 130 轮](130-second-gap.md)的整个较远区，有

```math
M\asymp nL^2\frac{\varphi(n)}n,\qquad
0\le N\ll nL^2\frac{\varphi(n)}n.
\qquad (2)
```

较小区域仍有上界。特别地，直接用 $N\ge0$ 距离线性尺度还很远。这里没有给 $N$ 声称同样的下界。

## 在一枚长素数上用模平均

左加数 $m=pVt$ 的全部素因子超过 $n^{0.0355}$，而 $b\le n^{0.00995}$。故 $b\mid n-m$ 强制 $(b,n)=1$。左标记无论取单素数还是[第 148 轮](148-marker-weights.md)的非负合数列，最大素数 $z$ 都超过 $n^{0.2631}$。写 $p=zp'$，在 $X < z\le 2X$ 内固定 $p',V,t,q,W$，按标记行分别计算。对每个合格的 $b$，只需估计单位类

```math
z\equiv n\overline{p'Vt}\pmod b
```

在有界个区间上的计数。排序、互异、带宽与 $m < n$ 都只给区间或删去有限个点，可以按开闭方向截取端点。

用 [Vaughan 讲义第 3 页的 Bombieri–Vinogradov 定理](https://personal.science.psu.edu/rcv4/Bombieri.pdf#page=3)，取 $D=n^{0.00995}$。对任意固定 $A>0$ 有

```math
\sum_{b\le D}\max_{(a,b)=1}\sup_{v\le 2X}
\left|\psi(v;b,a)-\frac v{\varphi(b)}\right|
\ll_A XL^{-A}+\sqrt X DL^6 .
```

第二项省固定幂次。逐模删去高次素数幂的代价至多 $O(\sqrt X L^2)$。取区间端点之差，用 $\log(zp')/\log z$ 分部求和，此因子有界且单调。用同一定理在模一上换回全部素数，乘 $1/\varphi(b)$ 再求和只损失对数幂。此证明也允许按 $b$ 和标记行乘任意有界系数。

剩下 $p'Vt < n/X$，每个整数的表示数有固定上界，因为取作 $p',V$ 的素因子指数有固定正下端。右边 $\sum_{q,W}1/(qW)\ll 1$，逐个素数位置用调和和即可。计入 $\log q$ 与 $O(L)$ 个 $X$ 段，取 $A$ 足够大即得 (1)。

## 两种符号各自的质量

对 $1\le x\le n$， $\epsilon=\pm1$，一致有

```math
\sum_{\substack{b\le x,\ (b,n)=1\\ \mu(b)=\epsilon}}
\frac1{\varphi(b)}
=\frac{\varphi(n)}{2n}\log x+O((\log L)^C).
\qquad (3)
```

为证明它，先取 $(b,n)=1$ 上的 $\mu^2(b)/\varphi(b)$。把它写成 $1/b$ 与乘性函数 $g$ 的狄利克雷卷积。在素数 $\ell\mid n$ 处只有 $g(\ell)=-1/\ell$，在其它素数处

```math
g(\ell)=\frac1{\ell(\ell-1)},\qquad
g(\ell^2)=-\frac1{\ell(\ell-1)}
```

是仅有的非零正次幂系数。因此 $\sum g(d)=\varphi(n)/n$。再把同一范围的 $\mu(b)/\varphi(b)$ 写成 $\mu(b)/b$ 与 $h$ 的卷积，其中对 $k\ge1$ 有

```math
h(\ell^k)=
\begin{cases}
\ell^{-k},&\ell\mid n,\\ -\ell^{-k}/(\ell-1),&\ell\nmid n.
\end{cases}
```

令 $\gamma=1/\log L$。两种函数均满足 $\sum_d (|g(d)|+|h(d)|)d^\gamma\ll(\log L)^C$。确实，非整除处绝对欧拉积一致有界，整除处只需估 $\sum_{\ell\mid n}\ell^{-1+\gamma}$。在 $\ell\le L$ 用素数倒数和，余下至多 $L/\log L$ 项，每项至多 $e/L$。这也控制乘上 $1+\log d$ 后的绝对和，允许增大 $C$。

于是第一种卷积用调和和，尾部用 $\log x\le\log d$，得 $(\varphi(n)/n)\log x+O((\log L)^C)$。第二种卷积用 $\sum_{k\le v}\mu(k)/k=O(1)$，由 $\sum_{k\le v}\mu(k)\lfloor v/k\rfloor=1$ 即可。两式按 $(\mu^2+\epsilon\mu)/2$ 合并得到 (3)。上述欧拉积估计也给 $n/\varphi(n)\ll(\log L)^C$。

## 上界与实际达到它的参数盒

固定 $p,V$ 时，粗数商 $t < n/(pV)$ 至多有 $O(n/(pVL))$ 个。其范围上端至少为 $n^{0.359}$。除一外固定最大素数以外的素数位置，再对最大素数用素数计数上界即可，因为所有位置均超过 $n^{0.0355}$，个数有界，其余位置的调和和有界。对 $p,V,q,W$ 也用同样的调和和，计入两个标记对数和 (3)，得到 $M$ 的上界。

对于 $N$，把左列扩大到单素数与非负合数之和 $P+C$。这个和在长短之差中的贡献为 $O_J(nL^{-J})$。确实，[第 160 轮](160-switch-left.md)的换列等式对每个右行与有界的 $b$ 权成立，再按上一轮把两素数计数换成短模基准。扩大后的短模基准仍有同一上界。

最后取右标记 $ZX$，取 $1\le b\le n^{0.0005}$ 且 $\mu(b)=-1$，故左侧恰取单素数。记 $S$ 为右侧 $X$ 位置的指数。在下列中心值各自左右 $0.0001$ 的开区间内取值，

```math
(\alpha,\rho,S,d,e)=(0.574,0.510,0.143,0.001,0.001).
```

直接代入[第 159 轮式 (1)](159-projected-bands.md)均在带内， $V\le U/T$ 亦成立。各素数位置可独立取更小的固定正宽度指数区间，例如先将 $S$ 和右长素数指数分别限在 $0.143,0.367$ 左右 $0.00004$ 内。各区间的素数调和和均有固定正下界。令 $t$ 仅取 $n/(3pV)$ 至 $n/(2pV)$ 之间的素数，个数至少为常数倍的 $n/(pVL)$。由 (1) 和 (3) 即得 $M$ 的下界。

下一步要在按符号换列之前合并一部分短因子，避免式 (3) 中的两份大质量分别进入比较。

## 核验范围

[BaselineSize.lean](../lean/BaselineSize.lean) 核验单位条件、模长余量、局部因子、正负拆分、参数盒和非负放大。按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/BaselineSize.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。模平均及其它解析估计未形式化。完整冻结命题未证。
