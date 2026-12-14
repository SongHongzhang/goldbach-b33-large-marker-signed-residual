# 同时截去两侧小模数的代价

**第 9 轮，2026-12-14。** 在[第 8 轮](008-one-small-modulus.md)的全圆和里，两侧同时硬截断会留下一个主项。对偶数，这一项至少是常数倍的 $n$。下面计算它，并证明只在一侧的相邻倍比区间改权，就能精确消去小分母上的偏差。

## 两个等价目标

沿用 $X=n^{7/16},Y=n^{59/128},U=\lfloor n^{1/16}\rfloor,B=\lfloor n^{1/3}\rfloor$，记 $L=\log(2n)$。取 $K$ 为充分大的固定常数， $D=\sqrt n/L^K$，使[第 8 轮式 (1)](008-one-small-modulus.md) 适用于上限 $2D$ 和系数界 $L^5$，例如取该式 $A=2$ 并将所需的 $K$ 再增加一。下文 $p,q$ 均表示素数， $Z=X$ 或 $Y$， $S*T=\sum_{0 < m < n} S(m)T(n-m)$。

```math
\begin{aligned}
P_Z(m)&=\sum_{\substack{qd\mid m,\ q>Z\\d\le U,\ m/q>B}}\mu(d)\log q,\\ T_Z(m)&=\sum_{\substack{qd\mid m,\ q>Z\\d\le U,\ m/q>B,\ qd\le D}}\mu(d)\log q,\qquad
H_Z=P_Z-T_Z .
\end{aligned}
```

定义绝对收敛的奇异级数

```math
\mathfrak S(n)=\sum_{r\ge1}\frac{\mu(r)^2c_r(n)}{\varphi(r)^2}
=\prod_{p\mid n}\frac{p}{p-1}
\prod_{p\nmid n}\left(1-\frac1{(p-1)^2}\right),
```

其中 $c_r(n)$ 是[第 4 轮](004-arc-approximation.md)的 Ramanujan 和。第一个等价式为

```math
F(n)=H_Y*(2H_X-H_Y)-n\mathfrak S(n)+o(n).
\qquad (1)
```

所以硬截断以后，目标是对每个充分大的偶数取得 $n\mathfrak S(n)-o(n)$ 的下界。下面给出另一种选择。对 $d\le D/Y$ 定义

```math
\lambda_d=
\frac{\displaystyle\sum_{Y < p\le D/d}(\log p)/p}
{\displaystyle\sum_{D/d < p\le2D/d}(\log p)/p},
\qquad
E(m)=\sum_{\substack{qd\mid m,\ d\le D/Y\\D < qd\le2D,\ m/q>B}}
\lambda_d\mu(d)\log q .
```

则有

```math
F(n)=(H_Y+E)*(2H_X-H_Y)+o(n).
\qquad (2)
```

右侧两个因子都只含 $qd>D$。修正项中 $q>D/d\ge Y$，并且 $D/Y < U$，故只是把 $H_Y$ 中所选部分的系数乘以 $1+\lambda_d$。这个正乘数保持了原符号。(2) 保留了原题要求的单边下界形式。

## 先确定交叉项的符号

[第 6 轮](006-large-denominators.md)给出 $F=P_Y*(2P_X-P_Y)+o(n)$。若 $S$ 为 $T_X,T_Y,E$ 之一，去掉其中的 $m/q>B$ 限制仅影响 $m\le2BD$。合并同一频率，用约数界，对下文任一相关的总影响至多 $n^{5/6+o(1)}$。这一步只改小模数和修正项。

去掉该限制后， $S$ 写成 $\sum_{u\mid m}a_S(u)$，其中 $u=qd\le2D$。因 $q>U\ge d$，分解唯一。下文证明 $\lambda_d\ll L$，故各系数均为 $O(L^2)$。第 8 轮给出 $S*P_Z=o(n)$。对 $W=T_Y$ 或 $T_Y-E$，双线性展开得

```math
F(n)=(P_Y-W)*(2H_X-H_Y)-W*(2T_X-T_Y)+o(n).
\qquad (3)
```

右边的减号至关重要。需要估计的是最后一个相关。

## 双线性主项与相邻区间的补偿

对 $S,V$ 为上述三种小模数和及其固定线性组合，置

```math
\rho_S(r)=\sum_{\substack{u\le2D\\r\mid u}}\frac{a_S(u)}u.
```

应用[第 7 轮式 (3)](007-dense-rectangle.md)，两长度指数都取 $1/2$，满足该轮的不等式。由 $\sum_{r\mid g}c_r(n)=g\mathbf 1_{g\mid n}$，展开得到

```math
S*V=n\sum_{r\le2D} c_r(n)\rho_S(r)\rho_V(r)+o(n).
\qquad (4)
```

此处直接用 $(u,v)$，已包括两个标记素数相等的情形。始终有 $|\rho_S(r)|\ll L^3/r$。由约数反演，

```math
\sum_{r>R}\frac{|c_r(n)|}{r^2}
\le\sum_{j\mid n}\frac1j\sum_{k>R/j}\frac1{k^2}
\ll \frac{\tau(n)}R .
\qquad (5)
```

因而取 $R=n^{1/100}$ 后可删去尾部。对 $r\le R$，标记素数与 $r$ 互素， $r\mid qd$ 等价于 $r\mid d$。固定每个 $d\le D/Y$，定义 $\lambda_d$ 的分母乘以它恰好等于分子，因此

```math
\rho_{T_Y-E}(r)=0\qquad(r\le R).
```

将此代入 (4)、(3) 就得 (2)。这个消去只需分母一致远离零。下面的计算同时验证这一点并确定没有补偿时的主项。

## 两个带对数权的估计

先证对 $1\le r\le R$， $n^{1/50}\le x\le n$，任意固定 $A>0$ 有

```math
\sum_{\substack{a\le x\\(a,r)=1}}\frac{\mu(a)}a\log\frac xa
=\frac r{\varphi(r)}+O_A(L^{-A}).
\qquad (6)
```

记 $M_r(v)=\sum_{a\le v,(a,r)=1}\mu(a)/a$。由[第 5 轮](005-kernel-decay.md)的互素卷积，对 $v\ge x$ 有

```math
|M_r(v)|\ll_J (\log(2v))^{1-J}+\tau(r)v^{-1/8}.
```

左边的加权和为 $\int_1^x M_r(v) dv/v$，把上限延至无穷的误差符合要求。对固定的 $r$，由支配收敛和绝对收敛的欧拉乘积，

```math
\int_1^\infty M_r(v)\frac{dv}v
=\lim_{\sigma\downarrow0}
\frac1{\sigma\zeta(1+\sigma)}
\prod_{p\mid r}(1-p^{-1-\sigma})^{-1}
=\frac r{\varphi(r)}.
```

这里先插入 $v^{-\sigma}$ 再交换积分与求和。尾部估计一致，极限等式只需逐个 $r$ 成立。

其次，对某个常数 $c_0$ 有

```math
\sum_{p\le x}\frac{\log p}p
=\log x+c_0+O_A((\log x)^{-A})\qquad(x\ge 2).
\qquad (7)
```

为避免额外输入，可从同一估计推出它。由 $\Lambda(k)=\sum_{a b=k}\mu(a)\log b$，先求 $\sum_{ab\le x}\mu(a)\log b/(ab)$。当 $a>\sqrt x$ 时，固定 $b\le\sqrt x$ 后用 $M_1(x/b)-M_1(\sqrt x)$，只留下任意次负对数的误差。对 $a\le\sqrt x$ 用

```math
\sum_{b\le y}\frac{\log b}b=\tfrac12\log^2 y+c_1+O(\log(2y)/y),
```

这由逐单位区间比较积分和函数值、对导数绝对值求尾积分得到。总误差 $O(x^{-1/2}\log(2x))$。对 $j=0,1,2$，级数 $\sum_{a\ge1}\mu(a)(\log a)^j/a$ 由 $M_1$ 分部求和收敛，在 $\sqrt x$ 处的尾部有任意次对数节省。前两个值依次为零与负一，后者用 (6) 的 $r=1$ 情形，或直接对 $M_1$ 积分。展开 $\log^2(x/a)$ 后得到 $\log x$ 加常数。最后去掉高次素数幂只改变常数及误差，因为

```math
\sum_{\substack{p^k>x\\k\ge2}}\frac{\log p}{p^k}
\le x^{-1/4}\sum_{p,\ k\ge2}\frac{\log p}{p^{3k/4}}
\ll x^{-1/4}.
```

由 (7)，定义 $\lambda_d$ 的分母一致为 $\log 2+o(1)$，分子为 $O(L)$，从而 $0\le\lambda_d\ll L$。

## 识别硬截断的主项

置 $V_Z=D/Z$。对充分大的 $n$， $V_Z\le U$， $V_Z/R\ge n^{1/50}$，因为 $1/2-59/128-1/100>1/50$。若 $r\le R$，由 (7) 得

```math
\begin{aligned}
\rho_{T_Z}(r)
&=\sum_{\substack{d\le V_Z\\r\mid d}}\frac{\mu(d)}d
\sum_{Z < q\le D/d}\frac{\log q}q\\ &=
\sum_{\substack{d\le V_Z\\r\mid d}}\frac{\mu(d)}d\log\frac{V_Z}d+
O_A(L^{-A}/r)\\ &=
\frac{\mu(r)}{\varphi(r)}+O_A(L^{-A}/r).
\end{aligned}
\qquad (8)
```

第一处误差用 (7) 时多取两次对数节省。最后一步写 $d=ra$，有平方因子时两边主项同为零，否则使用 (6)。

由 $\sum_r|c_r(n)|/r^2\ll\sum_{j\mid n}1/j\ll L$ 和 $r/\varphi(r)\ll\log(2r)$，小分母误差可忽略。奇异级数在 $r>R$ 上的尾部也为 $o(1)$，例如按倍比区间在 (5) 中加入 $O(\log^2(2r))$ 即可。这也证明了固定 $n$ 时的绝对收敛。由 $c_p(n)=p-1$ 或 $-1$，分别对应 $p\mid n$ 或 $p\nmid n$，再由约数反演的乘法性得到文首乘积。对偶数它至少为 $2\prod_{p>2}(1-1/(p-1)^2)>0$。

因此在 (4) 取 $S=T_Y,V=2T_X-T_Y$ 得 $n\mathfrak S(n)+o(n)$，代入 (3) 即为 (1)。两种表述都没有控制剩余大模数和的负偏差。

## 严格核验的范围

[Balance.lean](../lean/Balance.lean) 调用[第 4 轮的算术引理](../lean/RamSquare.lean)。`B33.ram_bilinear` 核验不同权的双线性主项分解，`B33.balance_class` 核验逐除数搬移后小分母权精确相等，`B33.restore_overlap` 核验恢复交叉项时的减号。按[第 1 轮环境](001-signed-overlap.md)，在 Lake 项目根目录用下列 PowerShell 命令复核。

```powershell
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -R lean -o lean/RamSquare.olean lean/RamSquare.lean
Set-Item -Path Env:LEAN_PATH -Value ((Resolve-Path lean).Path + [IO.Path]::PathSeparator + [Environment]::GetEnvironmentVariable('LEAN_PATH'))
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -R lean lean/Balance.lean
```

三条引理仅用 `propext`、`Classical.choice`、`Quot.sound`。解析部分、渐近组合及冻结命题仍未形式化。
