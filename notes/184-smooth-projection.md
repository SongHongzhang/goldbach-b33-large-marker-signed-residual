# 按每个粗因子和光滑部分消去短支

**第 184 轮，2026-12-16。** [上一轮](183-negative-mass.md)说明先把两个符号分开会产生很大的负段。现在保留符号，把[第 178 轮](178-ratio-interval.md)固定对数比的素数段按实际倒数和归一化。这样可以在选左列之前逐个光滑部分作计算。

## 同一个短因子分成两部分

写 $L=\log(2n)$， $\lambda=\log L$， $[x]=\log_n x$，取

```math
y=n^{1/\lambda^3},\quad E=n^{1/\lambda},\quad A=n^{0.004975},
\quad X_b=n^{1/16}/b,\quad c=\log(12/11).
```

用 $s_y(v)$ 表示正整数 $v$ 的最大 $y$ 光滑因子。取 $a\le A$， $P^-(a)>y$，允许一。对 $b\le AE$，令

```math
I_b=\{W\ {\rm prime}: X_b^{11/12} < W\le X_b\},\qquad
u_b=\sum_{W\in I_b}\frac1W,\qquad r_b=c/u_b .
```

保留[第 179 轮](179-prime-balance.md)的标记范围、四个右行、 $V,t$ 和两左列。特别是 $[V]>0.0582357$。取 $m=pVt < n$，固定右行，取左列 $R=P,C$ 或其和。总是乘 $(\log p)(\log q)c_q R(p)$。要求 $a\mid n-m$，令 $v=(n-m)/a$， $s=s_y(v)\le E$。对任意实权 $|z(a,s)|\le1$ 定义两份和 $N_R(z), M_R(z)$，它们的附加权分别为

```math
\begin{aligned}
&z(a,s)\mu(a)\sum_{g\mid s}\mu(g) r_{ag}
   \sum_{W\in I_{ag}}\mathbf1_{qW\mid v},\\  &\frac{z(a,s)\mu(a)}q\sum_{g\mid s}\mu(g) r_{ag}u_{ag}
 =\frac{c\,z(a,s)\mu(a)}q\mathbf1_{s=1}.
\end{aligned}
\qquad (1)
```

因为 $q,W$ 的素因子均大于 $y$，在 $qW\mid v$ 时， $v/(qW)$ 和 $v$ 具有相同的光滑部分。短支等号来自完整莫比乌斯和，允许 $s$ 有平方因子。

以下误差对每个固定 $K>0$ 成立。记 $\mathcal E_K=nL^{-K}$。有

```math
N_{P+C}(z)=M_{P+C}(z)+O_K(\mathcal E_K),\qquad
M_R(z)=O_K(\mathcal E_K)\quad\text{若 } z(a,1)\text{ 与 }a\text{ 无关}.
\qquad (2)
```

对右行求和有

```math
\boxed{S_1=\sum_{\rm rows}N_C(1)+o(n)
             =-\sum_{\rm rows}N_P(1)+o(n).}
\qquad (3)
```

因此 (3) 中每行的 $C$ 还可换成 $z(a,s) C-(1-z(a,s))P$，其中 $0\le z\le1$ 且 $z(a,1)$ 与 $a$ 无关。选列可以随 $a,s$ 变化，但同一格中 $C$ 与 $P$ 的系数之差保持为一。这里没有赋予 $S_1$ 任意重加权的自由。

## 从原来的长短差开始

从[第 164 轮式 (1)](164-signed-endpoint.md)出发。先不加 $z$，保留长短差。写 $b=ag$， $g$ 光滑。原合并带内 $b\le A$， $[W]>0.057525$，且 $[V]>0.0582357$。按第 178 轮的补集证明，可取 $a\le A,g\le E,W\in I_{ag}$。确实 $AE\le n^{0.005}$ 对充分大的 $n$ 成立，新增限制只看 $b$ 的唯一分解。遗漏的 $g>E$ 在长短支都用[第 163 轮](163-smooth-switch.md)的光滑尾。合并 $g$ 后去掉 $s>E$ 亦然，按实际光滑部分求和，上界只需

```math
n L^{O(1)}\sum_{s>E,\ P^+(s)\le y}\tau(s)^{O(1)}/s
\ll n L^{O(1)}e^{-\lambda^2}.
```

这是因为固定 $q,W,a,s$ 时长支至多有 $n/(qWas)$ 个商，短支至多有 $n/(as)$ 个并带 $1/(qW)$，每个 $m$ 的表示数有界。

第 178 轮给出 $u_b=c+O_J(L^{-J})$，所以 $u_b\ge c/2$ 且 $|r_b-1|\le 2|c-u_b|/c$。取 $J$ 足够大，插入 $r_b$ 的两支总代价是 $O_K(\mathcal E_K)$，只须对 $q,W,a,g$ 作调和求和。由此得到 (3) 的长短差版本。

对 (2) 的第一式，固定 $a,W$，把 (1) 中要求 $s\le E$ 的系数写成 $f(s)$，在 $s>E$ 取零。对 $f$ 用第 163 轮反演。对其中指定的 $g$，反演项来自 $g\mid d\mid j$，故必有 $g\mid j$。合计系数为 $O(\tau(j)^2)$， $W$ 的截点只来自 $I_{ag}$， $g\mid j$。反演的 $j>E$ 用同样的尾界。余下实际短因子为 $aj$， $ajW\le UE$， $U=\lfloor n^{1/16}\rfloor$。

这时可用[第 180 轮](180-smooth-balance.md)的撤带后换列证明。核对下端，虽然本次允许 $[W]\le0.057525$，仍有 $[W]>(11/12)(1/16-0.005)>0.05255$。故共同截距所需的长模数下端仍超过 $0.55955$，内组下端超过 $0.19065$。上端至多增加 $[E]$，左侧 $V$ 下端未改，换商与原位各行仍有该轮的余量。这里在扩大的模数上只对 $P+C$ 操作。因 $z$ 可任取，第一式还允许先对每个 $(a,s)$ 的长短差取绝对值再相加。

## 精确光滑部分的短模密度

给出一条也适用于后续计算的公式。把 (1) 短支的附加权改为 $F(a,s)/q$， $|F(a,s)|\ll\tau(s)^B$， $B$ 固定。在对 $a$ 求和后，可去掉 $a\mid n-m$ 及对实际 $s$ 的要求，改乘

```math
\frac1q\sum_{\substack{a\le A,\ P^-(a)>y\\(a,n)=1}}\frac1{\varphi(a)}
\sum_{\substack{s\le E,\ P^+(s)\le y}}D_n(s)F(a,s),
\quad D_n(s)=\frac{\mathbf1_{(s,n)=1}}{\varphi(s)}
 \prod_{\ell\le y,\ \ell\nmid n}(1-\beta_\ell(s)).
\qquad (4)
```

乘积遍历素数， $\beta_\ell(s)$ 在 $\ell\mid s$ 时为 $1/\ell$，否则为 $1/(\ell-1)$。误差对整个和为 $O_{B,K}(\mathcal E_K)$。证明时将 $F$ 在 $s>E$ 取零，反演得到光滑 $j$ 上的系数 $\sum_{d\mid j}\mu(j/d)F(a,d)$。先去掉 $j>E$。对 $aj\le AE$ 用[第 162 轮](162-baseline-size.md)的长素数模平均。 $aj$ 的粗、光滑分解唯一，非单位类无贡献。若该轮倍比段的最大误差为 $e_h$，用柯西和 $e_h\ll XL\tau(h)/h$ 得

```math
\left(\sum_{h\le AE}\tau(h)^{B+1}e_h\right)^2
\le\left(\sum e_h\right) XL^{O_B(1)} .
```

这里 $X$ 是左长素数段的下端，固定次约数矩由欧拉积给出。主项以同一光滑尾补回全部 $j$，因 $1/\varphi(j)\le\tau(j)/j$。写 $j=sd$，在 $d$ 上求和得到 (4)，包括 $d$ 与 $s$ 共享素数时的局部比例。

## 为什么要限制一这一格

设 $n$ 偶， $C_y=D_n(1)$。按 (4) 及 (1)，待估的粗数和为

```math
\sum_{a\le A,\ P^-(a)>y,\ (a,n)=1}\frac{\mu(a)}{\varphi(a)}
=\sum_{d\le A,\ P^+(d)\le y,\ (d,n)=1}r(d)
 \sum_{b\le A/d,\ (b,n)=1}\frac{\mu(b)}{\varphi(b)} ,
```

其中 $r$ 完全乘性， $r(\ell)=1/(\ell-1)$，与区间系数 $r_b$ 分开。恒等式由局部因子相乘得到。 $d\le E$ 时内和由第 178 轮省任意次对数。 $d>E$ 时取 $\gamma=1/\log y$，用 $E^{-\gamma}\prod_{3\le\ell\le y}(1-\ell^\gamma/(\ell-1))^{-1}\ll e^{-\lambda^2}L^{O(1)}$，这里 $\ell$ 限素数。因 $2\mid n$，素数二已排除。若 $n$ 奇，则 $m$ 奇， $s=1$ 根本不出现。由此得到 (2)、(3)。

反过来，在偶数上单取 $a=s=1$、右行 $ZX$、左列 $P$。由[第 183 轮](183-negative-mass.md)的参数盒，去掉光滑条件后的外和带 $1/q$ 至少为常数倍的 $nL$。由 (4)，短支至少为常数倍的 $nL C_y\gg n\lambda^3$。故 (2) 第二式不能对任意 $z(a,1)$ 成立。

最后看一枚新增素数的影响。未归一化的实际计数为 $x$，倒数和为 $u$，二者增量为 $d,v$。归一化后增量为 $c(ud-vx)/(u(u+v))$。短支取 $x=u,d=v$ 才自动为零。下一步去掉固定比区间的下部，计算上部短支的各阶贡献，并保留实际整除条件。

## 核验范围

[SmoothProjection.lean](../lean/SmoothProjection.lean) 核验区间余量、归一化、莫比乌斯消项、反演支集、端点跳变和两列组合。按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SmoothProjection.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化，完整冻结命题未证。
