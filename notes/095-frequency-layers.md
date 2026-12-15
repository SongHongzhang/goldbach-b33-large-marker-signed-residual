# 从小导子一次投影到整组加性频率

**第 95 轮，2026-12-16。** [上一轮](094-odd-projection.md)用奇特征表示反射相关。把偶特征也纳入估计，并单独处理主特征，就能同时控制所有分母整除同一个整数的小分母频率。这里的分母有共同的倍数限制。下文给出纸面推导。

## 两个结论

沿用上一轮的 $P(m)$。置 $L=\log(2n)$，对 $0\le z\le n$，记

```math
S_z(\theta)=\sum_{1\le m < n,\ m\le z}P(m)\exp(2\pi\mathrm i m\theta).
```

取任意整数 $n\le N\le4n$。任选以下一个门槛 $Y$。

- 无条件取 $Y=n^c$，其中 $0 < c < 3/4$ 固定。
- 附加 Dirichlet GRH 时取 $Y=n\exp(-a_0\log n/\log\log n)$，其中 $a_0>3/4$ 固定。这里需要奇、偶两类非主本原特征的输入。

令 $\mathcal K_Y(N)$ 为满足 $N/(k,N)\le Y$ 的 $0\le k < N$。包括 $k=0$。对每个固定 $A>0$ 一致有

```math
\frac1N\sum_{k\in\mathcal K_Y(N)}|S_z(k/N)|^2\ll_A nL^{-A}.
\qquad (1)
```

取 $N=n$，对任意 $A>0$ 得

```math
G=\frac1n\sum_{\substack{0\le k < n\\n/(k,n)>Y}} S_n(k/n)^2 +O_A(nL^{-A}).
\qquad (2)
```

右边保留复数的平方。取 $N$ 为 $[2n,4n]$ 中任意整数时，同样可以把 (2) 右侧的模数和归一化换成 $N$，并在和中乘 $\exp(-2\pi\mathrm i kn/N)$。这是因为两个加数之和在 $[2,2n-2]$，模 $N$ 同余于 $n$ 就等于 $n$。对 $N=n$ 也是如此。原命题仍须用[第 76 轮](076-full-threshold.md)的 $o(n)$ 误差拼接。

另一个推论是不必事先给定 $N$。任取整数 $1\le r\le Y$，有

```math
\frac1r\sum_{a\bmod r}
\left|\sum_{\substack{1\le m < n,\ m\le z\\m\equiv a\bmod r}}P(m)\right|^2
\ll_A \left(\frac nr\right)^2L^{-A}.
\qquad (3)
```

确实，取 $N=r\lceil n/r\rceil$，则模 $r$ 的全部频率都在 (1) 中。由模 $r$ 的 Parseval 公式即得 (3)。这是逐模一致界，不能将右侧不计代价地对所有 $r$ 求和。

## 先纳入全部特征

在 $\mathbb Z/N\mathbb Z$ 上将 $P_z=P\mathbf1_{1\le m < n,\ m\le z}$ 延拓为零。对 $e\mid N,\ e < N$ 令 $Q=N/e$，定义

```math
A_e(\chi)=\sum_{a\in(\mathbb Z/Q\mathbb Z)^\times}P_z(ea)\chi(a).
```

其中 $a$ 取最小正代表。先证

```math
\sum_{\substack{e\mid N\\e < N}}\frac1{\varphi(Q)}
\sum_{\substack{\chi\bmod Q\\f_\chi\le Y}}|A_e(\chi)|^2\ll_A nL^{-A}.
\qquad (4)
```

先看非主特征。第 94 轮的临界线估计只要求相应的 $L$ 函数没有主极点。Petrow–Young 的定理适用于两种奇偶性。[Chandee 推论 1.1](https://arxiv.org/pdf/0906.4177#page=3) 对偶特征改取伽马参数 $\mathrm i t$，也可直接用该文推论 1.2。分层改为 $e\mid N$，但所有标记、截断和 $P$ 仍按 $n$ 定义。原来的 $epbk < n$ 加上 $epbk\le z$，合为一个上端。上端小于一时为空，否则按原证明光滑化，受影响的整数个数仍至多 $O(\lambda n+1)$ 加商下端的代价。仍有 $XK\ll n/e\le Q$，仍可使用同一个导子估计。上一轮末尾对 $n/f$ 的约数和改用 $N/f$，有 $N/f\ge n/Y$。这就给出 (4) 中非主特征的部分。

## 主特征没有临界线上的同一移线

若 $e>n^{0.01}$，按总平方和与约数界，合计至多 $n^{0.99+o(1)}$。其余 $e$ 均小于标记素数，固定 $p\in J$，只有 $(p,Q)=1$ 时才有贡献。对商 $ey$ 的限制为

```math
B < ey,\qquad pey < n,\qquad pey\le z,\qquad (y,Q)=1.
```

写 $V\le n/(pe)$ 为未加互素限制的实区间长度。展开 $C(ey)=\sum_{d\mid ey,\ d\le U}\mu(d)$，取 $g=(d,e),\ d=gb$。由平方自由性，非零时 $(b,e)=1$。再由 $b\mid y$ 得 $(b,Q)=1$。于是按[第 8 轮式 (4)](008-one-small-modulus.md)，此商权之和为

```math
V\frac{\varphi(Q)}Q
\sum_{g\mid e}\mu(g)\sum_{\substack{b\le U/g\\(b,N)=1}}\frac{\mu(b)}b
+O(U\tau(Q)).
```

这里 $\tau$ 为约数函数。因 $U/g\gg n^{1/16-0.01}$，内和对任意固定 $H$ 一致为 $O_H(L^{-H})$，见同一式后的互素卷积证明。恢复标记和对数，主特征满足

```math
|A_e(\chi_0)|\ll_H (n/e)\tau(e)L^{2-H}+n^{35/48+o(1)} .
```

平方除以 $\varphi(Q)$，由 $Q/\varphi(Q)\ll L^{O(1)}$ 及

```math
\sum_{e\mid N}\frac{\tau(e)^2}e
\le\sum_{e\le N}\frac{\tau_4(e)}e\ll L^4
```

即可对主项求和。其中 $\tau_4(e)$ 计有序四因子分解，素数幂处有 $(j+1)^2\le\binom{j+3}{3}$。误差项平方合计至多 $n^{35/24-1+0.01+o(1)}$。取 $H$ 足够大，得到 (4)。主特征只使用对数节省，故 (1) 没有沿用非主特征的幂次误差。

## 为什么无需为每个分母再付一次代价

用计数测度的二范数。按 $(m,N)=e$ 分层，每层用模 $Q$ 的单位群特征作正交基，基向量除以 $\sqrt{\varphi(Q)}$。再补零点的一维空间。令 $V_Y$ 为各层导子至多 $Y$ 的基向量及零点向量所张空间。式 (4) 正是 $P_z$ 投影到 $V_Y$ 后的平方范数上界，因为 $P_z(0)=0$。

取分母为 $r=N/(k,N)$ 的一个加性频率。它在 $m=ea$ 上只依赖 $a$ 模

```math
d=r/(r,e),\qquad d\mid Q .
```

后式由 $r\mid eQ$ 得到。若模 $Q$ 的特征的导子不整除 $d$，则该特征在单位群约化映射到模 $d$ 的核上非平凡。取核中一个特征值不为一的元素乘遍所有 $a$，加性频率不变，求和乘上该特征值，故和为零。于是这个加性频率只占用导子整除 $d$ 的分量。只要 $r\le Y$，它就在 $V_Y$ 中。

因此 (1) 中全部加性频率所张空间是 $V_Y$ 的子空间。一次正交投影就得到 (1)。这一步保留主特征的对数节省，即使 $N$ 的约数个数比固定次对数大也不受影响。由 $|S_z^2|=|S_z|^2$，去掉这些频率的带符号平方和最多花费同一上界，这就证明了 (2)。

## 一个局部的推论

任取固定 $D_0>0$，对同一组频率还得到

```math
\sum_{k\in\mathcal K_Y(N)}
\int_{|\beta|\le L^{D_0}/n}|S_n(k/N+\beta)|^2\,d\beta
\ll_{A,D_0} nL^{-A} .
```

将所有这些频率组成一个向量。对 $\exp(2\pi\mathrm i m\beta)$ 分部求和，用三角不等式和 (1) 的一致前缀界，向量范数至多增加因子 $1+2\pi n|\beta|$。积分后将对数损失并入原先任意大的节省。这里允许重叠，仍只对同一个 $N$ 的分母求和。

## 核验范围

[FrequencyLayers.lean](../lean/FrequencyLayers.lean) 核验约化周期的整除性、高导子对拉回函数的正交性、投影的有限能量不等式与删去复平方的代价。按[第 1 轮环境](001-signed-overlap.md)运行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/FrequencyLayers.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。临界线估计、完整空间拼接及渐近结论仍是纸面推导。当 $n=2p$ 且 $p$ 是大奇素数时，上述两个门槛都低于 $p$，分母 $p,2p$ 的项都留下。这说明即使给出第二个门槛，也须在大分母上处理相位。
