# 每个标记只留下两个自由因子和一个短系数

**第 69 轮，2026-12-14。** 对[第 68 轮](068-free-spectrum.md)的两侧商权分别保留两个自由整数，再对两个素数标记作[第 18 轮](018-marker-power.md)的八阶分解。关键是按内层因子的长度重写[第 65 轮](065-row-spectrum.md)的谱估计。这样可用同一个下截点描述留下的两个标记因子。以下为纸面推导。

## 等式

沿用第 68 轮的 $Z_{pq},Q,f,U,B,L,\mu_2$，取 $\lambda=0.0585,\ \tau=0.006$。选表中任一行。

| $\sigma$ | $b$ | $t$ | $R$ |
| --- | --- | --- | --- |
| 0.507 | 0.078 | 0.2505 | 0.4303 |
| 0.5088 | 0.082 | 0.2489 | 0.42855 |

在 $n^{0.5039} < q < p\le n^\sigma$ 的正整数对中给定区域 $\Omega$，每个行、列截面各为一个区间或空集。定义有序因子权

```math
D_t(m)=\sum_{\substack{cuv=m\\u,v>n^t}}\mu_2(c).
```

对每个充分大的整数 $n$ 和任意固定 $A>0$，有

```math
\begin{aligned}
\sum_{\substack{(p,q)\in\Omega\\p,q\ {\rm prime}}} Z_{pq}
&=\frac14\sum_{(p,q)\in\Omega}
(\log p)(\log q)D_t(p)D_t(q)\\ &\quad{}\times\sum_{\substack{ph+qk=n\\h,k>B}}Q(h)Q(k)+O_A(nL^{-A}).
\end{aligned}
\qquad (1)
```

两行的 $c$ 分别小于 $n^{0.006}$ 和 $n^{0.011}$。右侧不要求标记为素数。标记与商现在各有两个自由因子，但短系数仍可能带负号。

## 先保留完整的公因子

先用第 68 轮式 (1)。在右边展开 $Q$ 后，令 $x=pd,\ s=qj$，两个除数的权为 $f(d),f(j)$。去掉商下截点的代价至多 $n^{\sigma+1/3+o(1)}$，因为给定一侧的整数值后，两侧表示数及权均为约数级。用第 65 轮的对称平滑权 $\psi$ 对 $xk/n$ 截掉两端，在下式中对正整数 $k,l$ 求和，

```math
E(x,s)=\sum_{xk+sl=n}\psi(xk/n)
-\mathbf1_{g\mid n}\frac{ng}{xs}\int_0^1\psi,\qquad g=(x,s).
\qquad (2)
```

取支于 $[-n^{-\eta},n^{-\eta}]$ 的偶概率核与 $[2n^{-\eta},1-2n^{-\eta}]$ 的指示函数卷积， $\eta>0$ 足够小。两端截取的代价为 $O(n^{1-\eta+o(1)})$。密度项在本节末尾统一估计。这样交换左右只需 $E(x,s)=E(s,x)$。

固定 $x$ 后，计数与密度的绝对贡献各至多 $n^{1+o(1)}/x$。计数用 $k < n/x$ 后数 $n-xk$ 的约数，密度用 $\sum_{s\le n}(x,s)/s\ll L\tau_0(x)$，此处 $\tau_0$ 指约数个数。对 $s$ 同理。故每次展开一侧前可去掉 $(x,n)>n^\eta$，换向前补回，代价均省固定幂次。也可把该侧素数对数权扩为 $\Lambda$，高次幂部分按[第 16 轮](016-split-marker.md)的倒数尾界可忽略。以上估计只用表示数和权的约数界。

为说明为什么 (2) 的密度可在完整求和后去掉，允许标记联合权绝对值至多 $L^K\tau_0(p)^K\tau_0(q)^K$，含区域指示， $K$ 固定。沿用[第 42 轮](042-free-cofactor.md)的 $\rho_f$ 和 Ramanujan 和 $c_r(n)$。对固定 $p,q$，因 $r\mid pd$ 等价于 $r/(r,p)\mid d$，有

```math
\sum_{d,j}\frac{f(d)f(j)}{dj}g\mathbf1_{g\mid n}
=\sum_{r\le n}c_r(n)\rho_f\left(\frac r{(r,p)}\right)
\rho_f\left(\frac r{(r,q)}\right).
```

对 $r\le n^{0.001}$，第 68 轮末段给出任意对数节省。具体地，取任意 $J>0$，有

```math
\sum_{p\le n}\frac{\tau_0(p)^K}p
\left|\rho_f\left(\frac r{(r,p)}\right)\right|
\ll_{J,K} L^{2^K-J}\frac{\tau_0(r)^{K+3}}r .
```

只需用 $(r,p)\le\sum_{e\mid r,\ e\mid p}e$，写 $p=em$ 后用约数矩。大 $r$ 时用 $|f(d)|\le\tau_0(d)^2$ 得同式取 $J=-4$。因 $|c_r(n)|\le\sum_{e\mid r,\ e\mid n}e$，对固定 $C$ 有

```math
\sum_{r\le n}\frac{|c_r(n)|\tau_0(r)^C}{r^2}
\ll_C\sum_{e\mid n}\frac{\tau_0(e)^C}e\ll_C L^{2^C}.
```

限制 $r>n^{0.001}$ 时先提出 $n^{-0.0005}$，余和至多为常数乘 $\sum_{e\mid n}\tau_0(e)^C/\sqrt e=n^{o(1)}$。这就控制了两次换向前后的完整密度，过程中始终保留 (2)。

## 按内层长度选择子积

先展开右标记 $q$，设 $\rho=\log_n q,\ a=\log_n x,\ i=\log_n j,\ y=\rho+i$。用第 18 轮式 (2)，截点改为 $n^{0.064}$，足够覆盖 $n^\sigma$。以下指数按实际整数写，取相交的倍比块时各有 $O(1/L)$ 误差。

若有单因子指数大于 $R$，它只能是自由整数或带对数的整数。固定其余因子及 $x$ 的一种表示后，它在一个区间内。由[第 26 轮第一类估计](026-shift-divisor.md)，两项相对指数至多

```math
1.5a+\rho-R+i-1\le-0.0003,\qquad y-1 < -0.4.
```

其余情况若某个标记子积的指数落在

```math
[b,t]\ \cup\ [\sigma-t,R],
\qquad (3)
```

按固定顺序选首个。第一段取其互补子积，第二段取本身。所取指数 $l$ 满足 $l\le R,\ \rho-l\le t$，因为 $\sigma-b\le R$。若 $l+i\le R$，将 $j$ 乘入这一组，否则乘入另一组。最后外、内两组的指数为 $\omega,v$，其中

```math
\omega\le R,\quad v=y-\omega\le t.
```

第二种分配用到 $v < \sigma+2i-R < t$。第 65 轮的碰撞和零频指数分别为 $a+\omega-1\le-0.00015$ 和 $2(a+y-1)-\omega\le-0.035$。该轮式 (6) 的指数恰化为

```math
\frac{\max(a,y)+y}2+v+\frac{\max(0,v-1/4)}2-0.8203125
\le-0.00006.
\qquad (4)
```

最后一步只用 $a,y\le\sigma+1/16$ 和 $v\le t$。故所有这些部分省固定幂次。

这里使用第 65 轮第二类估计前，先按[第 60 轮](060-swap-means.md)分离截点。此前每个子积未入 (3) 只给出有限个区间的并，子积数有绝对上界。乘积比较可在相邻整数对数之间光滑，并使用统一的傅里叶系数上界。标记截面随 $x=pd$ 的每种表示而变，将归一化系数放回该表示后按 $x$ 合并即可。即使 $p$ 已是合数，表示的总绝对权也只有约数级。两个右组分别合并后仍有独立的权。第 65 轮删去内因子与 $n$ 的大公因子时用固定 $s$ 的上述界，随后精确分配 $g\mid n$，无需 $(p,q)=1$。选 $\eta$ 和约数损失充分小，(4) 仍有严格余量。

## 剩余系数

所有单因子指数现在小于 $b$ 或在 $(t,\sigma-t)$ 内。前一类的指数之和小于 $b$，否则首个越过或达到 $b$ 的前缀至多为 $2b < t$。后一类必有两个，因为 $b+\sigma-t < 0.5039$ 且 $3t>\sigma$，两者都是自由因子。反过来，只要有两个自由因子 $u,v>n^t$，其余乘积 $c$ 的指数小于 $\sigma-2t < b$。只含其中一个大因子的子积指数在 $(t,\sigma-t)$，同时含两者的超过 $R$。所以 (3) 与单因子删项都不再附加限制。

此时 $c < n^{0.064}$，短莫比乌斯因子均可解除截点。按第 18 轮式 (3) 及其后的卷积求导，取长因子数为二。对数在大因子上时，有序求和内的系数为 $-\mu_2(c)\log(uv)/2$，在短因子上时为 $-\mu_2(c)\log c/2$。合计得到 $-(\log q)D_t(q)/2$。补回删项，交换左右，再作同样的替换。两个负号相消，恢复完整密度及商下截点，得到 (1)。

## 核验范围

[TwinMarker.lean](../lean/TwinMarker.lean) 中 `B33.inner_exponent` 核验 (4) 的改写，`B33.twin_first`、`B33.twin_pick`、`B33.twin_second` 核验两组参数和分配，`B33.small_total` 与 `B33.exactly_two` 核验小因子总量和大因子个数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/TwinMarker.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。谱估计和等式 (1) 未形式化，完整下界未证。
