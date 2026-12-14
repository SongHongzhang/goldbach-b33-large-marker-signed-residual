# 三个自由变量与整条带的上端

**第 74 轮，2026-12-14。** 重新展开较大的素数标记，只对三个自由变量的情形使用模平均。自由变量更多时，把最小标记因子与右除数放在同一个平方内，改用固定水平的乘积估计。

## 结论

用[第 16 轮](016-split-marker.md)的 $X,U,B,L,P_I$。固定 $7/16 < \sigma < 29/64$。对任意区间 $I\subseteq(X,n/(B+1)]$ 和 $I'\subseteq(X,n^\sigma]$，任意固定 $A>0$，逐个充分大的整数有纸面估计

```math
\left|(P_I\ast P_{I'})(n)\right|\ll_{A,\sigma} nL^{-A}.
\qquad (1)
```

结合[第 11 轮](011-inverse-fourth-moment.md)与第 16 轮，取 $J=(n^\sigma,n/(B+1)]$，则 $\Re F(n)=(P_J\ast P_J)(n)+o(n)$。这里可取 $\sigma=0.4531$。下文的常数不对趋向 $29/64$ 的 $\sigma$ 一致。

在左标记 $p\le n^{0.58}$ 的部分，按两素数的大小分开。[第 72 轮](072-tilted-region.md)的第一块覆盖两半，因为较小指数至多 $29/64$。对角线有 $p\mid n$，代价至多 $n^{1+o(1)}/X$。余下令 $I\subseteq(n^{0.58},n/(B+1)]$，置

```math
\kappa=\min(10^{-4},(29/64-\sigma)/10).
```

## 留下很短的乘积

先把[第 64 轮](064-long-spectrum.md)式 (1) 的参数改成 $(29/64,0.141,\kappa)$。短段仍按[第 62 轮](062-close-frequencies.md)取上端 $1/2$ 和 $t_0=0.06442$，下端可取任意固定小正数。长段的删项条件不变。以 $\rho,i,\xi$ 表示右素数、右除数、左短变量的指数，置 $h=2\rho+i+\xi-1,\ y=2\xi,\ v=h+3\xi-i,\ \theta=7/32$。当 $\rho\le29/64,\ i\le1/16,\ 0.06442\le\xi\le0.141$ 时，

```math
\begin{aligned}
h-y&\le-0.095,\qquad 2h-\rho\le-0.23,\\ 2(h+y-\rho)+\theta/2+\max(0,1/2-2y)/2
&+\max(0,v-2y)+\max(0,\theta v-h)\le-0.013 .
\end{aligned}
```

由[第 18 轮](018-marker-power.md)式 (2) 展开左标记，截点 $n^{0.084}$，因为 $8(0.084)>2/3$。高次素数幂按第 16 轮删去。将标记因子及 $d\le U$ 分成不超过 $n^{0.14}$ 和其余两类。若小因子积至少为 $n^\kappa$，按固定次序取首次达到该值的前缀 $t$，则 $n^\kappa\le t < n^{0.141}$。把其余因子和自由商 $k$ 合在一起。按[第 60 轮](060-swap-means.md)用对数坐标分离前缀、 $p\in I$ 及 $dk>B$ 的限制，权只损失固定次对数及约数幂。因此这部分由上段消去。

余下写 $p=y_0x_1\cdots x_r$，其中 $dy_0 < n^\kappa$，每个 $x_i>n^{0.14}$ 均为自由整数， $1\le r\le4$。直接按原展开逐项估计，一个对数权在一个因子上。放宽右商下界的代价是 $n^{1/3+\sigma+o(1)}$。若 $r=1$，唯一大因子超过 $n^{0.58-\kappa}$。按第 18 轮末节在它上面计数，误差指数至多 $1-0.58+\kappa+\sigma+1/16 < 0.937$，主项由完整右莫比乌斯和消去。

## 两个大标记因子

此时 $x_1,x_2,k$ 恰为三个自由变量。按[第 20 轮](020-balanced-range.md)固定短因子，写 $h_0=dy_0,\ m=h_0x_1x_2k$。去掉 $m\le n^{1-\kappa}$ 或 $s=(qj_0,n)>n^\kappa$ 的项，代价 $n^{1-\kappa+o(1)}$，后者利用 $s\mid m$ 和 $s\mid n$。这里 $q$ 是右素数， $j_0\le U$ 是右除数。余下的 $s$ 平方自由且 $s\mid j_0$。置 $j_0=sj,\ z=n/s,\ s_0=(s,h_0),\ c_0=s/s_0$。

依次把 $c_0$ 分给三个变量 $v_i$，令 $f_i=(c_{i-1},v_i),\ c_i=c_{i-1}/f_i$，对 $(v_i/f_i,c_i)=1$ 容斥，写 $v_i=f_i e_i u_i$， $e_i\mid c_i$。于是 $c_3=1$， $E=\prod e_i$， $H=h_0 E/s_0$，所需的类为 $\prod u_i\equiv z\overline H\bmod qj$，要求 $(qj,zH)=(j,s)=1$。

这里使用 [Maynard 第三篇命题 5.4，第 10 页](https://arxiv.org/pdf/2006.08250#page=10)。原文对每个模数取单位类上确界，允许上述移位。按[第 8 页](https://arxiv.org/pdf/2006.08250#page=8)的说明，分布参数也可非正。取辅助长度 $M=3/4$，只支持整数 $1$。三个光滑变量的尺度之积记为 $x=n^c$。由 $c_0 E\le s^4$，

```math
x\asymp\frac m{h_0 c_0 E}\gg n^{1-6\kappa},\qquad c\ge1-7\kappa .
```

记 $q\sim Q,\ j\sim R$， $u=\log_n Q,\ i=\log_n R,\ D=u+i-c/2$，从而 $QR=x^{1/2+\delta}$， $x^\delta=n^D$。非空段有 $u\le\sigma,\ i\le1/16$。两项上界扣除对数幂之前的指数满足

```math
i-4D=2c-4u-3i\ge26\kappa,\qquad
u/2-2D=c-1.5u-2i>0.19 .
```

若 $c=1,\ u=29/64,\ i=1/16$，第一项为零，无法再支付该命题的对数幂。

分箱与恢复均值用第 20 轮的三变量论证。先对原变量取相对宽 $L^{-F}$ 的小盒，丢弃穿过端点的盒，在每段用相对宽 $L^{-2F}$ 的光滑过渡。三个变量均超过 $n^{0.14}$，其中 $k>B/d$，故端点层的约数矩估计仍适用。先选足够大的 $F$，再取命题中的指数大于光滑导数及加总分箱所需的对数指数。全部分配只缩放区间。每盒扣除 $\mathbf1_{(\prod u_i,qj)=1}/\varphi(qj)$ 后的模平均误差可取 $O_{A'}(x L^{-A'})$。分配合计只损失对数幂，因为 $x\ll n/(h_0c_0)$，且 $\sum_{s\mid n}\tau(s)^C/c_0\ll\tau(h_0)^{C+1}L^{O(1)}$。

最后把所有 $j$ 段合回去，均值中剩下

```math
\sum_{\substack{j\le U/s\\(j,szH\prod u_i)=1}}
\frac{\mu(j)}{\varphi(j)} .
```

由第 20 轮的绝对收敛卷积和受限莫比乌斯和，该式有任意对数节省。这里 $U/s$ 仍大于固定正幂，且小盒不依赖 $j$。

## 三个或四个大标记因子

令 $M=pd$，取第一个最小的 $x_i$ 为左内变量，指数记为 $l$。按[第 73 轮](073-shortest-factor.md)把 $Mk/n$ 的区间 $(pB/n,1)$ 与 $[2n^{-\eta},1-2n^{-\eta}]$ 相交，再同宽 $n^{-\eta}$ 的概率核卷积。每个左表示只改变 $O(1+n^{1-\eta}/M)$ 个商，总代价至多 $n^{0.6668+o(1)}+n^{1-\eta+o(1)}$。扣除含 $(M,qj)$ 的完整密度。对商泊松后将卷积的指示积分放在柯西外。固定积分点 $\tau$ 时下端等价于 $p < \tau n/B$，仍可用第 60 轮的整数间隙分离，连同最小性和平局顺序一起处理。

用[第 71 轮](071-paired-factors.md)的分组与符号。按[第 69 轮](069-twin-marker.md)的固定参数估计删去任一模数与 $n$ 的公因子超过 $n^\eta$ 的部分。对每个内外因子同 $n$ 的公因子分别固定，至多 $\tau(n)^4$ 种。因为 $(xy,n)=((x,n)(y,n),n)$，这使删项条件也能分离。分配公因子、分色、在两个外变量上平方后，保留 $G=(rs,z)\le n^{4\eta}$。本节 $r,s$ 改指该轮的两个最小公倍数， $A,B$ 改指内变量尺度。

沿第 71 轮原方向完成 $x$，前因子仍为 $P\sqrt r$。只把谱估计换成[第 66 轮](066-product-spectrum.md)式 (2)。对两份左、右内变量分别取公因子 $c,d$，写

```math
\begin{aligned}
D&=AB/(cd),\quad H=PAWB/z,\quad F=rs,\quad
M_\ast=Ws/P,\quad N_\ast=HD,\\ r&\asymp A^2/c,\qquad s\asymp B^2/d,\qquad
M_\ast N_\ast/F\asymp (WB)^2/(dz),\qquad
M_\ast N_\ast z\asymp(Ws)^2r .
\end{aligned}
```

小参数损失仍由两个长度比的平方根吸收。用第 71 轮的非零差平方和，固定 $c,d$ 时除以 $PW(AB)^2$ 后的非零频界为

```math
\ll_\circ
\frac{\sqrt{r M_\ast}D^2H}{W(AB)^2}(1+H/D)
\left(1+\frac{cd\sqrt n}{(AB)^2}\right)^{1/2}
\left(1+\frac{(WB)^2}{dz}\right)^{1/2}.
```

其中 $\ll_\circ$ 允许 $n^{O(\eta)+\epsilon}$。由 $\sqrt{rM_\ast}/W\asymp AB/\sqrt{PWcd}$ 和下文的 $H < AB$，上式中 $cd$ 总指数至多 $-1/2-2+1+1/2=-1$，调和求和足够。

令 $a=\log_n M,\ \rho=\log_n q,\ i=\log_n j,\ y=\rho+i,\ h=a+y-1$。则 $a\le0.6668,\ y\le33/64,\ 0.14 < l\le2/9$。当 $l\le0.185$ 时取右内变量为 $j$，否则取为 $1$，相应指数为 $v=i$ 或 $0$。令 $u=l+v$。忽略倍比段及小公因子的 $O(1/L+\eta)$，碰撞、零频和非零频的相对指数为

```math
\begin{aligned}
h-u&\le-0.0025,\qquad 2h-y+v\le-0.088,\qquad u\le0.2475,\\ h+u-\frac{a+y-u}2+\max(0,1/4-u)+\max(0,y-1/2)&\le-0.019.
\end{aligned}
```

最后恢复完整密度。固定左表示，保留 $(M,n)\le n^\eta$，则 $q\mid M$ 时密度为零，其余情形依赖 $j$ 的部分为 $\sum_{s\mid(M,n)}\mu(s)\sum_{v\le U/s,\ (v,M)=1}\mu(v)/v$。左端点与 $j$ 无关，故由[第 65 轮](065-row-spectrum.md)末段有任意次对数节省。这就给出 (1)。

## 核验范围

[WiderStrip.lean](../lean/WiderStrip.lean) 中 `B33.strip_prefix`、`B33.strip_long` 和 `B33.strip_bottom` 核验短段与低端，`B33.strip_three` 核验三自由变量的参数，`B33.strip_product`、`B33.strip_choice`、`B33.strip_off` 核验谱尺度、内变量分组及指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/WiderStrip.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。以上解析推导及其引用的谱估计未形式化，更大标记的逐偶数单边下界仍未证。
