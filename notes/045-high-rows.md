# 每个大整数的高乘积区都有大量正行和负行

**第 45 轮，2026-12-14。** [第 13 轮](013-both-signs.md)在任意固定的高乘积开盒内，对几乎所有偶数给出了两种符号的下界。现在取一个较小范围，把量词改成每个充分大的整数，并多得一个对数幂。这些行全部在[上轮式 (2)](044-mixed-diagonal.md)保留的区域中。

## 结论

令 $L=\log(2n)$， $B=\lfloor n^{1/3}\rfloor$， $U=\lfloor n^{1/16}\rfloor$， $C(a)=\sum_{d\mid a,\ d\le U}\mu(d)$。在以下区域中取任意固定的正宽闭矩形 $I\times J$，

```math
1/2 < \alpha < 2/3,\quad
7/16 < \beta\le 0.468,\quad
\alpha+\beta>1 .
```

取素数对 $(p,q)$，要求 $(\log_n p,\log_n q)\in I\times J$。记

```math
Z_{pq}=(\log p)(\log q)
\sum_{\substack{pu+qv=n\\u,v>B}} C(u)C(v).
```

对每个充分大的整数 $n$，同时对 $\sigma=\pm1$ 有纸面估计

```math
\sum_{p,q}\max(0,\sigma Z_{pq})\gg_{I,J} nL^{0.012}.
\qquad (1)
```

事实上各有 $\gg_{I,J}n L^{-2+0.012}$ 对，恰有一组解且 $C(u)=1,C(v)=\sigma$。例如可取 $I=[0.54,0.55]$， $J=[0.462,0.468]$，这时两个标记都超过第二门槛。括号内为全圆行权，(1) 没有给出两部分之差的方向。

## 给隔离除数添一个素因子

用[第 39 轮](039-isolated-signs.md)的两族 $a\in\mathcal A_{+1}(n)$， $b\in\mathcal A_\sigma(n)$。两个除数都在 $(U/2,U]$，均与 $n$ 互素，限制 $(a,b)=1$。记

```math
K_\sigma=\sum_{a,b,\ (a,b)=1}\frac1{ab}
\gg L^{-2+0.012}.
```

这是因为固定 $a$ 后可以取 $b\in\mathcal A_\sigma(na)$。另取素数 $n^{0.003} < r\le n^{0.004}$，令 $t=ar$。一个 $a$ 的素因子中，除唯一的大素数外均为 $n^{o(1)}$，大素数为 $n^{1/16+o(1)}$，故 $r$ 不整除任何 $a,b$，且 $t$ 唯一确定 $a,r$。增加 $r$ 的目的是使短变量 $t$ 比右除数 $b$ 长一个幂次，同时保持 $\sum_r1/r\asymp1$。

数以下表示，先不作符号限制，删去 $q\mid n$ 的素数，

```math
n/3\le mt\le2n/3,\qquad
m=pk,\qquad mt\equiv n\pmod b,\qquad
mt\equiv n\pmod q .
\qquad (2)
```

其中 $k$ 为正整数。因 $(b,n)=1$，模 $b$ 的条件已经迫使 $(a,b)=1$。因 $p>\sqrt n$， $m$ 至多有一个这样的表示。故 $m,t$ 分别可用两个独立的零一权表示。

## 只减去模素数的平均

在 (2) 中将模 $q$ 的条件换成 $1/q$，总计数只改变 $O(n^{1-c})$，其中 $c>0$。这里要用[第 27 轮式 (2)](027-pooled-energy.md)的平方估计，单独核查其适用范围。那一轮最终的相关估计还需短变量的另一段处理，这里只用长于 $U$ 的一段。

设 $q\sim Q,t\sim T,b\sim J_0$ 为倍比段， $M=n/T$。对任意模长至多一的 $\beta_t$，记

```math
D_b(m)=\sum_q\sum_{t\sim T,\ mt\equiv n\bmod b}
\beta_t\left(\mathbf1_{mt\equiv n\bmod q}-1/q\right).
```

在非负光滑上界 $\Psi(m/M)$ 下，用第 27 轮的配对与第二次柯西。外变量为两个素数和 $t$，内变量为 $b,(t-t')/b$ 和频率。 $b$ 可限于这里的平方自由集合，因为它在合计的模平方之外，且与 $n$ 互素。素数权不随 $b$ 改变。取 $J_0=U$ 即可。与该轮相同，记 $u,j,v$ 为 $Q,J_0,T$ 的指数， $h=2u+j+v-1$。这次

```math
7/16\le u\le0.468,\qquad j=1/16,\qquad 0.065\le v\le0.067 .
```

端点有界倍数的影响可计入 $o(1)$。素数大于短变量，且 $J_0Q/M\ll n^{-0.4}$。所以同素数的非对角不可能同时满足两条素数同余，单条素数同余的非零频仍可略去。其余计算只用长度，代入[第 27 轮的五项](027-pooled-energy.md)得到

```math
\begin{aligned}
j-v&\le-0.0025,\qquad 2u+2j-1-v\le-0.004,\\ h-v&\le-0.0015,\qquad 2h+(v-u)/2\le-0.0695,\qquad
2h-u\le-0.337 .
\end{aligned}
```

前两项处理 $t=t'$，包括 $mt=n$。后三项在第二次柯西后开方，均容许该轮的 $\eta=10^{-6}$。于是

```math
\sum_b\sum_m\Psi(m/M)|D_b(m)|^2
\ll (MT^2/J_0)n^{-0.0001}.
```

条件 $n/3\le mt\le2n/3$ 按[第 17 轮末节](017-right-cancellation.md)作区间分离，损失 $O(L)$，仍可用任意模长至多一的两端权。再对 $m,b$ 用柯西，乘回 $(MJ_0)^{1/2}$，按各段求和即得所述幂次误差。

## 加回平均，再筛掉坏点

固定 $p,a,b,r$ 且 $(a,b)=1$，有 $(par,b)=1$。在保留的模 $b$ 条件下， $k$ 有

```math
\frac{n}{3parb}+O(1)
```

种取值。端点总误差至多 $n^{2/3+2/16+0.004+o(1)}$。因此 (2) 的总数等于

```math
\frac{nK_\sigma}3
\left(\sum_p\frac1p\right)
\left(\sum_{q\nmid n}\frac1q\right)
\left(\sum_r\frac1r\right)
+O(n^{1-c'})
\gg n K_\sigma.
```

求和仍取指定区间， $c'>0$。三个素数倒数和均与一同阶，见[第 9 轮式 (7)](009-balanced-cutoff.md)及分部求和。去掉 $n$ 的素因子只损失 $o(1)$。

现在对每对 $a,b$ 回到全数列 $a\mid x,b\mid n-x$， $n/3\le x\le2n/3$。第 39 轮的隔离论证给出，除 $o(n/(ab))$ 个点外， $C(x)=1,C(n-x)=\sigma$，且 $a,b$ 分别是两边在 $(U/\exp(L^{0.01}),U]$ 内唯一的除数。这个误差对上述两族一致。

每个坏点 $x=mt$ 至多有一个 $p$，至多两个 $q$，且至多 333 个 $r$，由相应素数乘积不超过 $n$ 可知。故坏表示合计 $o(nK_\sigma)$。对好点， $a,b$ 已唯一。固定 $p,q$ 后， $pq>n$ 使得正解至多一组，因为 $u < q$ 且 $pu\equiv n\bmod q$。故每行好表示的重数至多 333。中间三分之一保证商 $u=x/p,v=(n-x)/q$ 都大于 $B$，这里用矩形与 $\alpha=2/3$ 有固定间隔。又因 $p,q>U$，有 $C(u)=C(x),C(v)=C(n-x)$。乘上两边对数便得 (1)。

特别地，即使对每个 $n$ 单独选择联合零一权，在本范围也无法用逐行删去正项的方法得到所求下界。这一结论不排除只依赖于单个标记的权所能带来的抵消。

## 严格核验范围

[HighRows.lean](../lean/HighRows.lean) 的 `B33.high_row_budget`、`B33.single_high_row`、`B33.retain_representations` 核验五项指数、高乘积行的解唯一性和扣除坏表示后的有限计数不等式。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/HighRows.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计和逐点下界为纸面推导。下一步保留标记的分离权，检验上述减平均值的办法能否直接控制带符号和。
