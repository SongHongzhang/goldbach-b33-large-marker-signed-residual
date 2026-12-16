# 相差十六分之一的两个因子窗口

**第 278 轮，2026-12-16。** [第 78 轮](078-short-blocks.md)把短变量分段后，在所有右除数的和上平方。这里也在[第 64 轮](064-long-spectrum.md)逐模平方以前分段。两个证明的碰撞和谱估计在平移指数后有同一上界。

## 两段中心化估计

取 $1/2\le\sigma < 401/768,\ d=2\sigma-1,\ U=\lfloor n^{1/16}\rfloor$。让 $q$ 遍历 $n^{7/16}< q\le n^\sigma$ 内的素数。记

```math
D_j(m,t)=\mathbf1_{j\mid n-mt}
\sum_q\gamma_q\left(\mathbf1_{q\mid n-mt}-\frac1q\right).
```

所有系数模长至多一， $j$ 遍历 $1\le j\le U$，不要求平方自由。取下列范围内任意固定闭区间 $I$，

```math
d < u\le 1/16,\qquad
u < \min\left(\frac{17}{256}-\frac{39d}{128},
                   \frac{17/2-89d}{103}\right).
\qquad (1)
```

则有某个固定 $c>0$，对每个充分大的整数有纸面估计

```math
\begin{aligned}
\left|\sum_{\substack{mt < n\\\log_n t\in I}}
\alpha_m\beta_t\sum_j b_j D_j(m,t)\right|&\ll n^{1-c},\\ \left|\sum_{\substack{mt < n\\\log_n t\in I+1/16}}
\sum_j\alpha_{j,m}\beta_{j,t}D_j(m,t)\right|&\ll n^{1-c}.
\end{aligned}
\qquad (2)
```

两式中 $\gamma_q$ 都独立于 $j$。第二式里先逐 $j$ 选择两个系数序列也成立。计入[第 79 轮](079-exceptional-blocks.md)的例外谱平均，还有以下闭区间可用。

| $\sigma$ | 第一段 $I$ | 第二段 $I+1/16$ |
| --- | --- | --- |
| 0.507 | $[0.015,0.0625]$ | $[0.0775,0.125]$ |
| 0.510 | $[0.0201,0.06058]$ | $[0.0826,0.12308]$ |
| 0.517 | $[0.0341,0.0531]$ | $[0.0966,0.1156]$ |
| 0.522 | $[0.0441,0.0444]$ | $[0.1066,0.1069]$ |

最后两行直接用 (1)。两个窗口之间没有得到连续覆盖。

## 分段后逐模平方

证明第二式。照[第 276 轮](276-right-moduli.md)取出小公因子、吸收短变量的平方部分、分离乘积截点，保留 $mt\ne z$。固定这些参数后原除数由新 $j$ 确定，故允许两组系数继续依赖 $j$。按[第 50 轮式 (4)](050-long-window.md)取 $j\sim J,\ q\sim Q,\ t\sim T,\ M=z/T$， $n^{1-\kappa}\le z\le n$。下文 $\ll_\circ$ 允许损失 $n^{O(\kappa+\eta)+\epsilon}$，截频参数 $\eta$、公因子参数 $\kappa$ 及 $\epsilon$ 均可任取充分小。置

```math
0\le w\le d,\quad d+w < u,\quad W=n^w,\quad R=T/W .
```

按短变量区间编号、 $j,m$ 同时用柯西，区间长至多 $R$，共 $O(W)$ 段。第一因子平方至多 $JMW$ 乘约数级损失。第二因子平方的预算是 $MT^2/(JW)$。对每个 $j$ 的内和取模平方后， $\alpha_{j,m}$ 已消失，短权只产生 $\beta_{j,t}\overline{\beta_{j,t'}}$。每对同段的不同短变量满足

```math
j\mid t-t',\qquad 0 < |t-t'|\le R,\qquad
R/J\ge n^{u-w+O(\kappa)} .
```

固定 $m,t$ 用 $mt-z\ne0$ 的约数界，对角代价为 $MTn^{o(1)}$。若还要求 $l\mid t-t'$ 且 $(l,j)=1$，每个 $t$ 至多对应 $2R/(jl)$ 个 $t'$。这处理第 50 轮的大公因子和支于 $z$ 的大因子，因 $(j,ztt')=1$。单个短变量支于 $z$ 的部分过大时，对稀疏短变量计数，另一份仍只花 $O(R/J)$。补等号至多花 $QRn^{o(1)}$。不同素数的四个零频仍逐组相消，同素数的剩余密度按 $1/(jq^2)$ 计。至多保留一条素数同余时 $QJ/M$ 有固定幂次节省。各项均相对新预算节省固定幂次。

沿用第 64 轮记号，写 $t=cf,\ t'=ce,\ f-e=ja\ne0$，这里 $c=(t,t')$ 仅在推导中表示公因子。置

```math
H_0=JQ^2/M,\quad H=H_0 n^\eta,\quad Y=T^2,\quad
V=Y/W,\quad B_0=V/J,\quad D=HB_0T .
```

空频段跳过。第二次在两个外素数上用柯西，内和保留 $j,t,t'$ 和频率。因 $Q^2V/H_0=MT^2/(JW)$，平方合计只需比 $Q^2V^2$ 小固定幂次。每份 $(t,t',j)$ 至多 $O(V)$ 个，展开后只有 $O(V^2)$ 对水平参数 $r=ce_1e_2,\ s=f_1f_2$。两者仍为尺度 $Y$，按第 50 轮分色后互素。完全碰撞固定第一份，用 $ha/(fe)$ 的约分母恢复另一份的分母， $j'a'=f'-e'\ne0$ 只有约数级分解。按 $h$ 合计 $(h,fe)$ 后得到 $\ll_\circ HV$ 对。

非零差 $\Delta=h_1a_1 f_2e_2-h_2a_2 f_1e_1$ 的绝对值 $\nu\sim N$ 至多为尺度 $D$。令 $A_1=|a_1|f_2,\ A_2=|a_2|f_1$，两者 $\ll B_0$。第 64 轮的计数给出

```math
\sum_{\nu\sim N,r,s}|b_{\nu,r,s}|^2
\ll_\circ H^2(V^2+HV)\left(\frac ND+\frac1H\right).
```

具体地，固定分解后频率对数至多 $\ll_\circ H^2(1/H+(N/D)B_0/A_1)$。对给定差的重数仍保留 $(e_1,e_2)/(T/c)$。固定 $A_i$ 并分出 $a_i,f_i$，给定 $j_1$ 后，每个 $l\mid e_1$ 要求 $l\mid f_2-j_2a_2$，只给 $j_2$ 一个剩余类。故按 $j_2$ 合计该公因子比值至多约数级。再按第 64 轮用 $(A_1,A_2)/\max(A_1,A_2)$ 求和，即使计入 $B_0/A_1$ 也只费 $B_0^2J^2+HB_0J=V^2+HV$ 乘小幂。短权依赖 $j$ 不改变此计数。

## 两个预算相同的原因

令 $\rho,i$ 为 $Q,J$ 的指数， $h,y,v-w$ 为 $H,Y,D$ 的指数，忽略可吸收的小损失。第一式直接按第 78、276 轮做， $J$ 此时指提出公因子后的内除数尺度。取 $\theta=7/32$。两式分别有

```math
\begin{array}{c|cc}
 & h & y\\ \hline
\text{第一式} &2\rho+2i+u-1& 2u+2i\\ \text{第二式} &2\rho+i+u+1/16-1&2u+1/8
\end{array}
\qquad v=2\rho-1+2y .
```

因此 $h-y+w\le d-u+w < 0$，这处理碰撞并给出 $H\le V$。又有 $WDz\asymp_\circ Q^2Y^2$，谱水平尺度 $Y^2$，仅有 $\ll_\circ V^2$ 对水平参数。完成一个外变量后，第 78 轮的零频及谱估计都可用，零频指数 $2h-\rho < -0.05$。非零频的相对界平方指数至多

```math
2(h+y-\rho)+\theta/2+
\frac{\max(0,1/2-2y)}2+
\max(0,v-w-2y)+b w+\max(0,\theta(v-w)-h).
```

先用 $b=\theta$。因 $y\le2u+1/8\le1/4,\ h\le2\rho-1+y/2+1/16$，展开两个剩余最大值后各分支均随 $h$ 不减。先代入这个 $h$ 的上界，再代入 $y,\rho$ 的上界，得到

```math
2d+4u-17/64-(1-b)w.
\qquad (3)
```

存在 $0\le w\le d$ 使 $d+w < u$ 且 (3) 严格负，恰给 (1) 的两个上界。固定闭区间可用有限组这样的 $w$ 覆盖并留统一余量。先取公因子和截频参数足够小，再恢复切段与各系数，得到 (2)。

前两行的补强按第 79 轮做。 $u\le0.03$ 或 $u\le0.045$ 分别用 $w=0$，更大的 $u$ 各取 $w=d$。在后一段， $\sigma=0.507$ 时对 $y\ge0.248$ 取 $b=0.113$， $\sigma=0.510$ 时对 $y\ge0.244$ 取 $b=0.164$。两者均有 $yb>2w$，所以该轮式 (4) 的水平平均适用。短频率权来自完成外变量后的光滑权， $j$ 只在差值系数中，故仍能对所有水平共用同一短权。未达门槛时用 $b=\theta$ 并将 (3) 中的 $u$ 换成 $(y-1/8)/2$。两行上端在补强后的 (3) 中分别为 $-0.000043,-0.000025$。

以上控制的是中心化部分。下一步检验如何在同一个左商中选出任意命中两窗之一的约数，并精确排除重复。原冻结命题未证。

## 严格核验范围

[ParallelWindows.lean](../lean/ParallelWindows.lean) 中 `B33.paired_shapes`、`B33.window_shift`、`B33.window_parameter`、`B33.shifted_budget`、`B33.paired_examples` 核验尺度、平移、参数消元、统一谱指数与两例补强余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ParallelWindows.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计与原命题尚未形式化。
