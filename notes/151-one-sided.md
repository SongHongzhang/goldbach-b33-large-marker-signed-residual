# 只在右侧抵消密度的全导子交叉估计

**第 151 轮，2026-12-16。** [第 143 轮](143-primitive-layers.md)的两份右权可以换掉一份。左侧允许一般除数和，包括原素数标记乘截断莫比乌斯除数的相应区间。证明中单独处理真实对角。以下是逐个充分大整数的纸面估计。记 $[u]=\log_n u$， $L=\log(2n)$。

## 两列的范围

两列写成 $B_i(m)=\sum_{x\mid m}a_i(x)$，可分别限制在 $[1,n)$ 内的任意整数区间，区间外为零。

* 左列的模数 $x$ 满足 $0.56 < [x]\le0.6265$，允许任意复权 $|a_1(x)|\le L^C\tau(x)^k$， $C,k$ 固定。
* 右列模数为 $tsj$， $j=bW$，取 $0.507 < [ts]\le0.511475$， $0.05255 < [W]\le[j]\le0.0625$。可用[第 141 轮](141-period-reflection.md)的相对截点表，也可从[第 149 轮](149-prime-center.md)的右标记表取单行，在右侧至少一处用[第 150 轮](150-twisted-center.md)的 $K_m$，其余仍为素数。 $t$ 表示大位置， $s$ 为整个余因子， $[s]\in X=(0.1381,0.14805)$ 或 $Y=(0.2006,0.21055)$。保留 $\mu(b)$ 与标记对数。各位置允许多项式高度的独立虚幂，相对截点表中的 $s$ 只作一个位置。
* 允许上述位置间固定个有理幂乘积比较。跨侧比较按[第 60 轮](060-swap-means.md)分离，定理中的每个双线性式及对角都按原比较合计。若左列还按固定个因子分解，每种表示的权满足同一上界，也可对它们分别作比较。不向自由商附加权。

沿用第 143 轮的单位层 $e\mid n,\ e < n$， $Q=n/e$， $U_i(m)=\mathbf1_{1\le m < Q,(m,Q)=1}B_i(em)$。记 $T_i(\chi)=\sum_m U_i(m)\chi(m)$， $D_e=\sum_m U_1(m)\overline{U_2(m)}$。则对任意固定 $J>0$，

```math
\boxed{\displaystyle
\sum_{e}\sum_{f\mid Q}\sum_{\epsilon=\pm1}
\left|\frac1{\varphi(Q)}\sum_{\substack{\chi\bmod Q,\ f_\chi=f\\\chi(-1)=\epsilon}}
 T_1(\chi)\overline{T_2(\chi)}
-\frac{\varphi^\ast(f)}{2\varphi(Q)}D_e\right|
\ll_J nL^{-J}.}
\qquad (1)
```

特别是把奇偶两项相减，再合计导子和单位层，得到 $\sum_m B_1(m)\overline{B_2(n-m)}\ll_J nL^{-J}$。这一步没有估计 $D_e$ 的大小。

## 碰撞和两个移位范围

先不加单位条件，记 $a=[x],\ y=[tsj],\ h=a+y-1$。对非零的 $z=m\pm m'$，令 $C_\pm(z)$ 为 $B_1(m)\overline{B_2(m')}$ 的和。按第 141 轮，在两窗交出的区间上对左商泊松，用 $xk\equiv z\bmod tsj$。保留 $z$ 的符号，谱估计用绝对值。密度为整数窗对数 $w_\pm(z)$ 乘

```math
\sum_{x,v}\frac{a_1(x)\overline{a_2(v)}}{xv}
 (x,v)\mathbf1_{(x,v)\mid z}
=\sum_r c_r(z) A_1(r)\overline{A_2(r)},\qquad
 A_i(r)=\sum_{r\mid x}\frac{a_i(x)}x .
```

重查[第 71 轮](071-paired-factors.md)的证明，因为左模数已超过该轮式 (2) 的范围。左内组取一，右内组在 $X$ 取 $sj$，在 $Y$ 取 $s$。设内组总指数为 $u$。两侧外组指数分别大于 $0.56$ 和 $0.34$。第一次泊松仍在指数 $h$ 附近截频，内组与移位的大公因子按第 141 轮先删。这里和下文的截频、平滑及小公因子损失均取远小于所列余量。

```math
\begin{aligned}
0.19065 < u &< 0.21055,\\ h-u &=\begin{cases}a+[t]-1 & (X),\\ a+[t]+[j]-1 & (Y)\end{cases}
\le -0.000125,\\ 2h-y &\le-0.173025 .
\end{aligned}
```

第一项节省来自两带的外组指数都至多为 $0.373375$，不能分别取 $h$ 的最大值与 $u$ 的最小值。第二次零频用[第 86 轮](086-asymmetric-markers.md)保留两个约数的估计。非零频中第 71 轮的 $H/(AB)$ 由碰撞界控制， $1+H/D$ 仍可用内组公因子的常数倍控制。保留原谱界的两个四次根，无需平方自由化。令 $\beta=\min(1,[|z|])$。由第 141 轮的贝塞尔参数，平方预算的相对指数为至多

```math
E=\frac{\max(a,y)+y}{2}+1.5u-1+
\frac{7\beta}{128}+\frac{(\beta/2-2u)_+}{4}+\frac{7(1-\beta)}{64}.
```

它随 $u$ 递增，对 $\beta$ 凸。代入 $y\le0.573975$ 得

| 左模数上端 | 移位指数 | $E$ 上界 |
| --- | --- | --- |
| $0.5755$ | $[0,1]$ | $-0.0000625$ |
| $0.6265$ | $[1/2,1]$ | $-0.00190625$ |

因此在各自范围内，计数减密度为 $O(n^{1-\delta})$，其中 $\delta>0$ 固定。大模 $r>n^{10^{-8}}$ 的密度可并入幂次误差，因为 $A_i(r)\ll n^{o(1)}/r$，且对 $z\ne0$ 有 $\sum_{r>R}|c_r(z)|/r^2\ll\tau(|z|)/R$，这是按 $d\mid z$ 合计 $d\sum_{d\mid r,r>R}r^{-2}$ 的结果。零差不可用这一界。

## 小移位与低阶平移

在[第 142 轮](142-exact-grid.md)的整数网格 $n\le N\le n^{C_0}$ 上，用核 $c_M(z-H)/N$ 作用于 $C_\pm(z)$， $M\mid N$。差的主项为 $c_M(H)D/N$， $D=\sum_m B_1(m)\overline{B_2(m)}$，和的主项为零。该轮式 (1) 的分母合计仍成立，左上端为 $0.5755$ 时可取任意平移，取 $0.6265$ 时可对每个分母分别在下列平移中取最大值，

```math
q=M/(M,H)\le n^\theta,\qquad 0\le\theta < 1/2
```

其中 $\theta$ 固定。特别是 $H=0$ 时 $q=1$。事实上，若 $d\mid M,\ d\mid z-H$，则 $d\mid qz$。因此

```math
\sum_{0 < |z|\le Z}|c_M(z-H)|
\le\sum_{d\mid M}d\cdot2\lfloor qZ/d\rfloor
\le2qZ\tau(M).
```

取 $Z=\sqrt n$，在这些非零点对计数与密度分别用 $n^{1+o(1)}$，除以 $N$ 并合计分母，总代价至多 $n^{1/2+\theta+o(1)}$。较大移位用上一节的幂次误差及第 142 轮的全核界。同一论证给出第 141 轮的周期公式，小移位只计非零倍数。剩下小模密度用整网格正交，真实零差单列。

## 单位层只需一侧有对数节省

小 $e,d\le n^\eta$ 的单位层容斥把模数改为 $x'=\mathrm{lcm}(x/(x,e),d)$。大 $e$ 或大 $d$ 仍由整网格正交、柯西及约数界支付，连同对角一起处理。右侧所有大位置的素因子指数至少为 $0.0065$，故只有 $b$ 变成 $\mathrm{lcm}(b/(b,e),d)$。左侧 $x\mid ex'$，合并表示仍为约数级。相对于 $Q$ 的长度变化为 $O(\eta)$，小移位截点取 $\sqrt Q$，取 $\eta$ 足够小，以上余量仍在。

对 $r\le n^{10^{-8}}$，记 $H_0=\mathrm{lcm}(r,d)$。在 $r\mid x'$ 上有 $1/x'=(x,eH_0)/(H_0x)$。左列调和系数的绝对值至多

```math
\frac{L^C}{H_0}\sum_{l\mid eH_0}l\sum_{l\mid x\le n}\frac{\tau(x)^k}x
\ll \frac{L^{C+2^k}\tau(eH_0)^{k+1}}{H_0}.
```

这是由 $\tau(lv)\le\tau(l)\tau(v)$ 及约数矩得到。对 $K=k+1$，用 $(r,d)\le\sum_{v\mid r,v\mid d}v$ 再写 $d=vw$，可得

```math
\sum_{d\mid Q}\frac{\tau(eH_0)^K}{H_0}
\ll\frac{\tau(e)^K\tau(r)^{2K+1} L^{2^K}}r .
```

右侧整除只看 $b$。先固定其它因子，在指定的抵消位置用第 150 轮的一致估计，标记对数用分部求和。于是右列具有同型上界，其中对数可换成任意负幂。合计 $d$ 后，两列乘积仍有 $r^{-2}$。乘 $\varphi(r)$ 合计小模，再乘 $Q$ 合计 $e$，只损失对数幂。这既支付了补入的人工零差，又支付了每个小模相位在整网格上用两窗柯西得到的 $Q$。最后按第 143 轮的导子反演和奇偶分解即得 (1)。

[第 146 轮](146-joint-lengths.md)实际保留的修正项满足 $[x]>0.56955+0.0582357=0.6277857$。本轮上端与它没有交集。下一步在不依赖上述碰撞界的地方检验真实对角能否通过改权消去。

## 核验范围

[OneSided.lean](../lean/OneSided.lean) 核验两带长度、两个谱指数范围、低阶平移的整除与整数倍数合计。按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/OneSided.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化，完整冻结命题未证。
