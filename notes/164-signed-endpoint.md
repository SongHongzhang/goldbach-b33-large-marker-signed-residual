# 带符号基准只取右除数上端的截面

**第 164 轮，2026-12-16。** 改用[第 159 轮](159-projected-bands.md)的合并版 $J=G+d$，不另加三枚 $G$ 的限制。保留短因子的莫比乌斯符号，固定左标记列。此时短模主项可以精确到 $o(n)$。两种左列在同一截面上给出两个正的积分。

## 两个方向

用[第 160 轮](160-switch-left.md)的单素数列 $P$ 和非负合数列 $C$。对 $R=P,C$，写 $L=\log n$， $m=pVt$，按[第 161 轮](161-short-modulus.md)的条件求和，但采用上面的合并版。保留粗数商、 $V\le U/T$ 和 $W$ 的素性。定义

```math
\begin{aligned}
H_R&=(\log p)(\log q)R(p)c_q\mu(b),\\ N_R&=\sum H_R\mathbf1_{qbW\mid n-m},\qquad
M_R=\sum H_R\frac{\mathbf1_{b\mid n-m}}{qW}.
\end{aligned}
```

这里 $0 < m < n$， $bW\le U$。由第 160 轮的 $P+C$ 消去和第 161 轮，有

```math
S_1=N_C-M_C+o(n)=M_P-N_P+o(n).
\qquad (1)
```

对两个固定左列都成立的计算是

```math
M_R=16 n\mathfrak S(n) I_R+o(n).
\qquad (2)
```

$\mathfrak S(n)$ 是[第 9 轮](009-balanced-cutoff.md)的奇异级数。下文给出 $I_R$。故 $N_C+N_P$ 已有主项。要证明单独的 $S_1\ge-o(n)$，等价于证明 $N_P\le16 n\mathfrak S(n)I_P+o(n)$，也等价于 $N_C\ge16 n\mathfrak S(n)I_C-o(n)$。单独控制 $S_1$ 是分项路线的一个目标，完整下界还允许不同项间抵消。

## 边界核

按[第 162 轮式 (1)](162-baseline-size.md)在左侧长素数上去掉短模的剩余类条件。固定 $p,V,t,q$，设 $S$ 是右标记余因子的指数， $d=1/16-[V]$， $e=1/16-[W]$， $G=1.0855-\alpha-\rho$。令 $\Delta=0.00995$。对 $e\ge0$，两条带都是先要求 $e=0$ 时原条件成立，再要求 $e<E$。若上端截面不满足原条件则整段为空。非空时

```math
\begin{array}{c|l}
 & E\\ X & \min(\Delta,S-0.1381-d-(G+d)/3,0.14805-G-S)\\ Y & \min(\Delta,S-0.2006-(G+d)/3,0.21055-G-d-S)
\end{array}
```

把 $b,W$ 的合计记作 $B(E)$，即求和 $\mu(b)/(\varphi(b)W)$，要求 $(b,n)=1$。置

```math
F_n(u)=\sum_{\substack{b\le\exp u\\(b,n)=1}}\frac{\mu(b)}{\varphi(b)} .
```

$Wb\le U$ 等价于 $Wb\le n^{1/16}$。先固定 $b$，用第 9 轮式 (7) 对素数倒数和作积分，再令 $u=eL$，有

```math
B(E)=\int_0^{EL}\frac{F_n(u)}{L/16-u}\,du+O_K(L^{-K}).
```

素数区间端点一致， $\sum_{b\le n}1/\varphi(b)$ 的对数损失可预留。

用第 162 轮的 $h$ 和 $M(v)=\sum_{j\le v}\mu(j)/j$，有 $F_n(u)=\sum_{d\le\exp u} h(d)M(\exp(u)/d)$。第 9 轮式 (6) 在模一上给 $\int_0^\infty M(\exp u)du=1$，且这个函数的全部固定阶绝对矩有限。由第 162 轮的加权绝对收敛及欧拉因子，得到

```math
\int_0^\infty F_n(u)\,du=\sum_d h(d)=\mathfrak S(n),\qquad
\int_0^\infty (1+u)^j|F_n(u)|\,du\ll_j(\log L)^{C_j}.
```

具体地， $\ell\mid n$ 时局部和为 $\ell/(\ell-1)$，其它素数给 $1-1/(\ell-1)^2$。因 $0\le u\le\Delta L$，有

```math
0\le \frac1{L/16-u}-\frac{16}L\le\frac{305u}{L^2}.
```

故 $E\ge L^{-1/2}$ 时，用二阶矩延长常数核的积分区间，得 $B(E)=16\mathfrak S(n)/L+O((\log L)^C/L^2)$。对所有 $E$ 均有 $B(E)\ll(\log L)^C/L$。

## 窄带和粗数商

令 $\beta=0.0355$。对 $\xi=1-\alpha-[V]$ 定义

```math
D(\xi)=\sum_{k=1}^{10}\frac1{k!}
\int_{\substack{u_1,\ldots,u_{k-1}>\beta\\ u_k=\xi-\sum_{i < k}u_i>\beta}}
\frac{du_1\cdots du_{k-1}}{u_1\cdots u_k}.
```

第一项取 $1/\xi$。所用区间 $0.359\le\xi\le0.378$ 上， $D$ 正、有界且 Lipschitz 连续。事实上每个位置至少为 $\beta$，末因子变化有界，移动一个面扫过的体积至多为常数乘位移。第十一枚素数必超长。于是

```math
\#\{t < n^\xi:P^-(t)>n^\beta\}
=\frac{n^\xi}{L}\big(D(\xi)+O(1/L)\big).
```

证明时先删去含重复素因子的数，代价 $O(n^{\xi-\beta})$。将余下的素数有序排列并除以 $k!$，补回对角的代价同阶。按第 9 轮式 (7) 逐个将素数调和测度换成 $du_i/u_i$，计数时乘回 $n^{\sum u_i}$。固定其它变量，该权在所取区间上的变差与上界都是 $O(n^\xi)$，故误差可达 $O_K(n^\xi L^{-K})$。最后按总指数 $v$ 积分， $v$ 离 $\xi$ 有固定距离的部分省幂次，邻近部分用 $D(v)=D(\xi)+O(|v-\xi|)$。整数一单计。

## 积分公式和符号

$I_R$ 对左标记、 $V$ 和右标记的全部素数位置积分，每个指数 $u$ 配 $du/u$。同一标记内的排序及每个构型的重数按[第 148 轮](148-marker-weights.md)及 $P$ 的定义。保留 $\Omega$ 和 $e=0$ 的两条带， $0.05255 < [V] < 1/16$。被积系数为

```math
\alpha\rho\, R(p)c_q D(1-\alpha-[V]).
```

此处 $R(p)$ 表示构型系数。误差核算如下。先用粗数计数上界处理 $B(E)$ 的误差。除去 $B(E)$ 后，两个标记对数和粗数计数合成 $O(nL)$ 乘各位置调和测度。 $0 < E < L^{-1/2}$ 的测度为 $O(L^{-1/2})$，因为从右长素数及余因子的一枚位置换到 $\rho,S$ 的雅可比绝对值为一，固定 $\rho$ 后每个端点只截去 $O(L^{-1/2})$ 宽度。离散测度用第 9 轮式 (7) 逐位置替换，固定其它位置后均为有界个区间，误差任意对数次幂。故窄带在原式与主项中合计至多 $O(nL^{-1/2}(\log L)^C)$。其余核误差与替换粗数计数误差都至多 $O(n(\log L)^C/L)$。

对剩余的有界变差权再次逐位置替换。把 $V$ 的指数上端从 $1/16-(\log T)/L$ 放到 $1/16$，代价 $O(n(\log L)^C/L)$。这证明 (2)。

固定 $\rho,S$ 后，限制只看右余因子的乘积。[第 134 轮](134-rough-density.md)的截面比较给出两条带上负测度与单素数测度的比值分别小于 $0.63,0.036$。故整个较远区 $I_P,I_C$ 均严格为正。例如用第 162 轮的 $\alpha,\rho,S,d$ 内点，取 $e=0$。左侧可取单素数，也可把 $0.574$ 分为 $0.280+0.294$。两者都有正体积。

## 核验范围

[SignedEndpoint.lean](../lean/SignedEndpoint.lean) 核验两条带在右端的截取、核误差、有限加权误差、正性和两个方向的合并。按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SignedEndpoint.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析主项未形式化。长模计数中的两份带符号权仍须比较，完整冻结命题未证。
