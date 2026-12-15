# 每个导子的奇偶投影与单位层对角

**第 143 轮，2026-12-16。** 对[第 141 轮](141-period-reflection.md)的两份右权，不再截断导子。对 $e\mid n,\ e < n$ 写 $Q=n/e$，取

```math
U_i(m)=\mathbf1_{1\le m < Q,\ (m,Q)=1}B_i(em),\qquad
D_e=\sum_m U_1(m)U_2(m),\qquad
T_i(\chi)=\sum_m U_i(m)\chi(m).
```

记 $\varphi^{\ast}(f)$ 为导子恰为 $f$ 的本原特征数， $\varphi^{\ast}(1)=1$。对 $\epsilon=\pm1$，令

```math
P_{e,f}^\epsilon=\frac1{\varphi(Q)}
\sum_{\substack{\chi\bmod Q,\ f_\chi=f\\ \chi(-1)=\epsilon}}
T_1(\chi)\overline{T_2(\chi)} .
```

以下是纸面估计。逐个整数、对每个固定 $J>0$ 有

```math
\boxed{\displaystyle
\sum_{e\mid n,\ e < n}\ \sum_{f\mid Q}\ \sum_{\epsilon=\pm1}
\left|P_{e,f}^\epsilon-\frac{\varphi^{\ast}(f)}{2\varphi(Q)}D_e\right|
\ll_J nL^{-J}.}
\qquad (1)
```

主项取全部本原特征数的一半。并不要求每个导子都有相同数目的奇偶特征。例如对 $f=1$，奇特征和为空，主项本身由误差覆盖。

## 先在加性网格上加入单位条件

以 $U_i$ 代替[上一轮](142-exact-grid.md)的 $B_i$，令 $N=Q$，记所得投影为 $E_{e,M}^\pm(0)$。先证

```math
\sum_{e\mid n,\ e < n}\sum_{M\mid Q}
\left(|E_{e,M}^+(0)|+
\left|E_{e,M}^-(0)-\frac{\varphi(M)}Q D_e\right|\right)
\ll_J n L^{-J}.
\qquad (2)
```

取充分小的固定 $\eta>0$。大层 $e>n^\eta$ 用两边全网格的柯西与正交，各层代价至多 $Qn^{o(1)}$，合计省幂次。余下各层展开 $\mathbf1_{(m,Q)=1}=\sum_{d\mid Q,\ d\mid m}\mu(d)$。在两侧各删 $d>n^\eta$ 的部分，每个这样的 $d$ 的序列二范数至多 $(Q/d)^{1/2}n^{o(1)}$。合计仍省幂次，实际对角的误差同样处理。

固定小 $e,d$，原模数 $x=tsbW$ 改为

```math
x'=[x/(x,e),d]=tsW[b/(b,e),d],
```

方括号表示最小公倍数。取 $\eta < 10^{-4}$，这用到 $t,s,W$ 的每个素因子指数都大于 $0.025$。给定新模数， $x$ 必整除 $ex'$，表示数仍是约数级。第 141 轮的 $X$ 带内组换成 $sW[b/(b,e),d]$， $Y$ 带仍取 $s$。除数取值限制留在含 $b,W$ 的组内。原区间对 $ts$ 的限制仍可分离。两边的 $d$ 可不同。

相对于 $Q$ 计指数，所有长度只变动 $O(\eta)$，第 141 轮各不等式有固定余量。先把 $\eta$ 取到足够小，非零移位计数减密度的误差可统一取 $O(Q n^{-\delta})$。对大模尾也可用 $n^{o(1)}/r$ 控制每侧调和系数，因为合并后的系数是约数级。上述幂次误差可支付全部 $d,e,M$ 选择。

## 小模系数要保留除数的倒数

对 $r\le n^{10^{-8}}$ 写 $H=[r,d]$。若 $r\mid x'$，则 $x'=[x/(x,e),H]$，从而

```math
\frac1{x'}=\frac{(x,eH)}{Hx}=\frac{(b,eH)}{HtsbW}.
```

首式可以在每个素数上比较指数，或先提出 $(x,e)$。条件 $r\mid x'$ 只看 $b,e,d$，故仍先在 $s$ 上用[相对截点抵消](135-matched-cuts.md)。再用 $\sum_{b\le n}(b,eH)/b\ll L\tau(eH)$，每份 $d$ 的调和系数至多 $O_J(L^{-J}\tau(eH)/H)$。通过

```math
\sum_{d\mid Q}\frac{\tau(e[r,d])}{[r,d]}
\le\frac{\tau(e)\tau(r)}r\sum_{d\mid Q}\frac{\tau(d)(r,d)}d
\ll\frac{\tau(e)\tau(r)^3 L^2}r
```

即可合并。最后一步用 $(r,d)\le\sum_{h\mid r,\ h\mid d}h$ 再置 $d=hk$。两侧相乘并用上一轮的补零及正交，得到每层 $O_J(Q\tau(e)^2 L^{-J})$，这里预留了 $\sum_{r\le n}\tau(r)^6/r$ 的对数损失。由 $\sum_{e\mid n}\tau(e)^2/e\ll L^4$ 得 (2)。

## 从加性分母到本原导子

在单位上，对精确导子作莫比乌斯反演。若不带反射取 $z=m-m'$，带 $\chi(-1)$ 取 $z=m+m'$。相应的未归一化核均为

```math
K_f(z)=\sum_{h\mid f}\mu(f/h)\varphi(h)\mathbf1_{h\mid z}
=\sum_{M\mid f}\lambda_f(M)c_M(z),\qquad
\lambda_f(M)=\sum_{M\mid h\mid f}\mu(f/h)\frac{\varphi(h)}h .
```

这是因为模 $h$ 的每个特征恰由一个导子整除 $h$ 的本原特征诱导。对 $M\nmid f$ 令系数为零。固定 $M$，在 $p\mid Q$ 处写 $j=v_p(M), i=v_p(f)$。若 $j=0$，只有 $i=0,1$ 的系数分别为 $1,-1/p$。若 $j>0$，只有 $i=j$ 给 $1-1/p$。故

```math
\sum_{f\mid Q}|\lambda_f(M)|\le\prod_{p\mid Q}(1+1/p)\le\sum_{d\mid Q}1/d\le 1+\log Q .
```

归一化多出 $Q/\varphi(Q)\ll L$，例如逐素数用 $(1-1/p)^{-1}=(1+1/p)/(1-1/p^2)$。差投影的主项经变换后为 $K_f(0)D_e/\varphi(Q)$，其中 $K_f(0)=\varphi^{\ast}(f)$。反射没有主项。两者取半和、半差便由 (2) 得到 (1)。

特别是两份区间相同时，[第 94 轮](094-odd-projection.md)的归一化奇能量在这份右权上等于实际对角加 $O_J(nL^{-J})$。这里对每个导子都作了带符号配对。原素数权及[修正项的左右交叉](136-right-conductor.md)尚无相应结论。

## 核验范围

[PrimitiveLayers.lean](../lean/PrimitiveLayers.lean) 核验最小公倍数与密度、素幂系数差分及绝对和预算、奇偶合并的平方恒等式和有限矩阵的列和界。

按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/PrimitiveLayers.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化，完整冻结命题未证。
