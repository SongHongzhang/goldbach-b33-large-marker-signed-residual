# 两个右除数一起进入内和

**第 56 轮，2026-12-14。** 在[第 55 轮](055-four-corners.md)给出的范围中，左标记指数 $\alpha$ 还要加上 $\max(0,2\rho-15/16)$。下面在 $\rho < 221/448$ 的固定闭子段上去掉这项。特别地，对

```math
n^{7/16} < q < p,\qquad q\le n^{0.49},\qquad pq\le n^{1.002}
```

的素数对，沿用该轮 $Z_{pq}$，有逐整数的纸面估计

```math
\sum_p\max_I\left|\sum_{\substack{q\in I\\\text{满足以上条件}}} Z_{pq}\right|
\ll_A n\log^{-A}(2n)
\qquad (1)
```

对任意固定 $A>0$ 成立。每行可选独立的区间 $I$。

## 先把左侧的短段补齐

采用[第 48 轮](048-moving-short.md)的记号。写 $U=\lfloor n^{1/16}\rfloor$， $B=\lfloor n^{1/3}\rfloor$， $L=\log(2n)$。在 $I\subseteq(n^{7/16},n^\sigma]$ 中取素数 $q$， $|\gamma_q|\le L^C$。取 $|\alpha_m|\le L^C\tau(m)^C$， $|\beta_t|\le L^C\tau(t)^C$，其中 $\tau$ 为约数个数。令

```math
P_I(y)=\sum_{\substack{qv=y,\ v>B\\q\in I,\ q\ {\rm prime}}}
\gamma_q\sum_{\substack{j\mid v\\j\le U}}\mu(j).
```

若固定 $7/16 < \sigma < 1/2$， $0 < \ell\le b\le1/16$ 且 $2\sigma+6b < 41/32$，则

```math
\left|\sum_{\substack{mt < n\\n^\ell\le t\le n^b}}
\alpha_m\beta_t P_I(n-mt)\right|\ll_{A,C,\sigma,\ell,b} n L^{-A}.
\qquad (2)
```

若 $\sigma < 221/448$，则存在

```math
\max(0,2\sigma-15/16) < b < \min(1/16,(41/32-2\sigma)/6).
```

这是把两端放在一起解一次不等式得到的。例如 $\sigma=0.493$ 可取 $b=0.049$。对比这个 $b$ 更长的部分，用第 48 轮式 (1)，以此 $b$ 作下端指数，以上端 $1/16$ 计算。这样 (2) 的范围就能扩成任意固定的 $0 < \ell\le1/16$ 到 $1/16$。切分时可把端点归入任意一侧。

## 第一次平方后删去两种大公因子

为证 (2)，按第 48 轮开头的归约，用小参数 $\kappa>0$，去掉右商截点，取出右模与 $n$ 的公因子，把短变量的平方部分并入长变量，分离乘积区间且保留不等号 $mt\ne z$。只须验证该轮式 (2)，即

```math
\sum_{m\in\mathbb Z}\Psi(m/M)
\left|\sum_{q\sim Q}\gamma_q
\sum_{\substack{j\le V\\(j,b_0z)=1}}\mu(j)
\sum_{\substack{t\sim T\\mt\equiv z\bmod qj\\mt\ne z}}\beta_t\right|^2
\ll_D MT^2 L^{-D}.
\qquad (3)
```

这里 $\Psi$ 为固定的非负光滑上界， $M=z/T$， $n^{1-\kappa}\le z\le n$， $n^{\ell-3\kappa}\le T\le n^b$， $n^{0.06}\le V\le U$， $1\le b_0\le n^2$。 $q\nmid z$ 为原段内素数， $t$ 平方自由， $a\sim A_0$ 表示 $A_0/2 < a\le A_0$。短权仍受原来的固定次幂界控制， $D$ 可任取。

展开，记两组变量为 $q_1,j_1,t$ 和 $q_2,j_2,t'$。照第 48 轮先删 $t=t'$，再删去

```math
g=(j_1,j_2),\quad c=(t,t'),\quad D_z(t),\quad D_z(t'),\quad D_z(t-t')
```

中任一超过 $n^\kappa$ 的项， $D_z(x)$ 为 $|x|$ 中所有素因子都整除 $z$ 的最大约数。因 $g\mid t-t'$，写 $j_1=gu,j_2=gv$ 后，再去掉

```math
(u,t-t')>n^\kappa\quad\text{或}\quad (v,t-t')>n^\kappa .
\qquad (4)
```

固定 $m,t$，前一公因子整除非零整数 $mt-z$，只有 $n^{o(1)}$ 个选择。每一选择只余 $O(Tn^{-\kappa})$ 个不同于 $t$ 的 $t'$。所有 $q_i,j_i$ 的选择与权绝对值合计仍至多 $n^{o(1)}$，由两个非零整数的约数界即得。后一项交换两侧。因此 (4) 只花 $MT^2n^{-\kappa+o(1)}$。

非对角有 $q_1\ne q_2$，恢复 $mt=z$ 或 $mt'=z$ 也不会新增解，因为另一素数比非零差的模长大且不整除 $z$。对 $m$ 泊松后，先在零频补回 (4)。固定 $g,u,v$，例如 $l\mid u$， $l>n^\kappa$， $l\mid t-t'$ 只给出 $O(T^2/l)$ 对， $l$ 有 $n^{o(1)}$ 种。乘零频上界 $O(M/(gq_1q_2uv))$ 后调和求和，仍有幂次节省。这样可完整沿用第 48 轮的受限莫比乌斯和，零频有任意次对数节省。

## 外层只留下两个素数

下面只计非零频。固定 $g,c$，取 $u\sim R_1,v\sim R_2$，记

```math
x=q_1,\quad w=q_2,\quad t=cf,\quad t'=cd,\quad a=(f-d)/g,\quad
H_0=gQ^2R_1R_2/M,\quad H=H_0n^\eta,
\quad P_0=Q^2,\quad Y_0=T^2R_1R_2/g .
```

其中 $(c,g)=1$，故 $a$ 是非零整数， $(a,fd)=1$。取 $0 < |h|\le H$，空段跳过。第 48 轮式 (3) 中原来的 $x$ 现在是 $xu$。提出 $1/H_0$ 后，振幅与相位依次为

```math
\frac{Q^2R_1R_2}{xwuv}\widehat\Psi\left(\frac{hM}{gxwuv}\right)
 e\left(\frac{hz}{gxwuvt}\right),\qquad
 e_c(-hz\overline{gwvfux})\, e_{wvf}(hza\overline{cdux}) .
```

原有 $(du,fv)=1$，其中 $(u,f)=(d,v)=1$ 来自两条短同余， $(u,v)=(f,d)=1$ 来自取最大公因子。按[第 43 轮](043-modulus-average.md)将 $du$ 与 $fv$ 的素因子分成两色，在同一侧只计不同素因子，允许 $d,u$ 不互素。固定染色后，在 $x,w$ 上用柯西。外端只放两个素数权， $\mu(gu),\mu(gv)$ 都留在内和。内和模平方对外点的和记为 $\mathcal B$。因 $P_0Y_0/H_0=MT^2/g^2$，由 $\sqrt{P_0\mathcal B} n^{o(1)}/H_0$ 的界，只需

```math
\mathcal B\ll P_0Y_0^2 n^{-\delta}
```

有固定幂次余量， $\kappa$ 取到足够小以吸收分组。

将第一相位中的 $\overline{xw}\bmod c$ 换成单位 $\lambda$，用所有 $\lambda$ 对应的非负平方之和放宽。因 $(c,uvfd)=1$，其余逆元不涉及外变量。把 $x,w$ 放宽到光滑加权的整数，内项保留 $(cdux,wvf)=1$，其余不涉及外变量的限制照旧。在原支集上， $x,w$ 是大素数，与所有短因子互素，这个单位条件中涉及外变量的部分恰要求 $x\ne w$。展开后令

```math
D_i=d_i u_i,\quad F_i=f_i v_i,\quad
r=cD_1D_2,\quad s=F_1F_2,\quad
\Delta=h_1a_1F_2D_2-h_2a_2F_1D_1.
```

分色保证 $(r,s)=1$，故两条单位条件等价于 $(rx,sw)=1$，相位差为 $e_{ws}(z\Delta\overline{rx})$。这里 $D_i$ 与 $F_i$ 内部都不需要平方自由。

## 频率碰撞与差值重数

置 $Y=Y_0/c^2$。碰撞 $\Delta=0$ 意味着两份 $ha/(FD)$ 相同。给定第一份，第二分母与第一分母同阶且是约分母的倍数，分解数至多 $n^{o(1)}$，再由 $a=(f-d)/g$ 确定 $a,h$。由于 (4) 已删，

```math
(ha,FD)\le(h,FD)(a,u)(a,v)\le n^{2\kappa}(h,FD).
```

对 $h$ 求和只花 $H n^{o(1)}$，所以碰撞对数 $\ll HY n^{2\kappa+o(1)}$。乘回外点和 $\lambda$ 后，关键比值变成

```math
\frac H{Y_0}=\frac{g^2 Q^2 n^\eta}{zT}.
```

这里已没有 $R_1$。其指数至多 $2\sigma-1-\ell+O(\kappa+\eta)$，有固定余量。

对 $\Delta\ne0$，照第 48 轮按 $Q^2/(xw)$ 分离振幅，截到 $n^{3\eta}$，按 $(|\Delta|,r,s)$ 合并系数为 $b'_{\nu,r,s}$，固定染色、 $\lambda$、傅里叶项及差值符号。取 $N\asymp HYT/c$ 足够大以覆盖 $|\Delta|$。对所有 $m_0\mid z^\infty$ 有

```math
\sum_{\nu,r,s}|b'_{m_0\nu,r,s}|^2
\ll n^{O(\kappa)+o(1)} H^2(Y^2+HY)
\left(\frac1{m_0}+\frac1H\right).
\qquad (5)
```

固定 $r,s$，分出两份 $d_i,u_i,f_i,v_i$ 的选择仍只有 $n^{o(1)}$ 种，先在这些选择上用柯西。对一种分解令

```math
A_1=|a_1|F_2,\quad A_2=|a_2|F_1,\qquad
A_i\ll Y/R_1,\quad D_i\asymp TR_1/c .
```

因 $u_i,v_i$ 都与 $z$ 互素，第一次平方的删项给出 $(A_1D_2,m_0)\le n^{3\kappa}$。固定 $h_2$，要求 $m_0\mid\Delta$ 后， $h_1$ 至多在一个模 $m_0/(A_1D_2,m_0)$ 的类中，故频率对数为 $O(H+H^2n^{3\kappa}/m_0)$。

固定差值时，两解的第一频率之差必须是 $A_2D_1/(A_1D_2,A_2D_1)$ 的倍数，另一频率同理。分色及 (4) 给出 $(A_i,D_i)=(a_i,u_i)\le n^\kappa$。将乘积的公因子分四项，得到

```math
(A_1D_2,A_2D_1)\le n^{2\kappa}(A_1,A_2)(D_1,D_2).
```

所以重数至多为常数乘

```math
1+Hn^{2\kappa}\frac{(A_1,A_2)}{\max(A_1,A_2)}
\frac{(D_1,D_2)}{TR_1/c}.
\qquad (6)
```

只对 $(D_1,D_2)$ 取逐项上界会丢掉所需的节省。反过来先固定 $A_1,A_2$。选取符号并分出 $a_i,f_i,v_i$ 后， $d_i=f_i-ga_i$ 已定，共 $n^{o(1)}$ 种。固定 $u_1$，有

```math
\sum_{u_2\sim R_1}(D_1,d_2u_2)
\le d_2\sum_{u_2\le R_1}(D_1,u_2)
\le d_2 R_1\tau(D_1).
```

因此 (6) 最后的比值在 $u_1,u_2$ 上合计只花 $R_1 n^{o(1)}$。再用 $\sum_{B'\le A}(A,B')/A\le\tau(A)$，得 (6) 的总和至多 $n^{O(\kappa)+o(1)}(Y^2+HY)$。乘上频率对数便是 (5)。

## 核对谱估计和两段的交界

使用 [Lichtman 定理 1.8 式 (1.8) 与 (1.9)](https://arxiv.org/pdf/2309.08522#page=5)。两个光滑变量为 $w,x$，均在尺度 $Q$，模条件取一，大参数取 $z$，负号用共轭。 $r,s$ 可切为下端至少为一的倍比段，因为 $f_i,d_i$ 是同段内两个不同的正整数，都至少为二。导数与支集按第 43 轮处理。用 (5) 及 $m_0^\theta(1/m_0+1/H)\ll 1+N^\theta/H$ 控制受限范数， $\theta=7/32$， $m_0\mid z^\infty,\ m_0\le2N$ 的数目为 $n^{o(1)}$。

用 $\rho,i,j,\xi$ 表示 $Q,R_1,R_2,T$ 的指数。下列公式略去 $O(\kappa+\eta)$。设

```math
\begin{aligned}
w_\star&=2\rho,\quad h_\star=2\rho+i+j+\xi-1,\quad y_\star=i+j+2\xi,\\ r_\star&=2\xi+2i,\quad s_\star=2\xi+2j,\quad
v_\star=h_\star+y_\star+\xi,\quad m_\star=r_\star+s_\star.
\end{aligned}
```

它们依次是 $P_0,H,Y_0,r,s,N,N+rs$ 的尺度指数，因为 $v_\star=2\rho-1+r_\star+s_\star < r_\star+s_\star$。又 $h_\star < y_\star$，故 (5) 用 $H\le Y$。设

```math
E=2(h_\star+y_\star)-2(w_\star+2y_\star)=-2-2\xi,\qquad
F=E+\theta+\max(0,\theta v_\star-h_\star).
```

把定理右侧的平方与 $(P_0Y_0^2)^2$ 比较，四项指数为

```math
\begin{aligned}
&F+w_\star+s_\star+m_\star+r_\star ,\\ &F+1+v_\star+r_\star+s_\star ,\\ &E+\rho+s_\star+2\theta(w_\star+r_\star/2)
 +(1-\theta)m_\star+(1-2\theta)(\rho+r_\star),\\ &E+2\rho+v_\star+r_\star .
\end{aligned}
```

前两项相等。第三项中 $\theta$ 的系数 $2\rho-r_\star-m_\star$ 在零与一之间，故第三项不超过第一项。第四项小于第二项。第一项是

```math
2\rho+4(i+j)+6\xi-2+\theta+\max(0,\theta v_\star-h_\star).
```

若最后取零，代入 $i+j\le1/8$ 即由 $2\sigma+6b < 41/32$ 得负。另一分支是 $2\theta\rho+(3+2\theta)(i+j)+(5+4\theta)\xi-1$，代入 $2\rho < 41/32-6\xi$ 与 $\xi\le1/16$ 后至多 $-5/1024$。先取 $\kappa$ 足够小，吸收 $g,c,\lambda$ 等损失，再取谱定理的损失参数，最后取 $\eta$ 充分小。这就证明 (3) 和 (2)。

## 回到逐行估计

在 $\rho\le\sigma < 221/448$ 时，将第 55 轮 $\mathcal R$ 中的 $a_\star$ 换成 $\alpha$，三条线仍各留固定余量。展开左除数 $d$，对 $d\ge n^\ell$ 用上面接好的 (2)，其中 $m=pk,t=d$，逐行区间与左商下截点按[第 47 轮](047-row-intervals.md)分离。对 $d < n^\ell$ 选足够小的固定 $\ell$，第 55 轮式 (2) 对 $x=pd$ 仍成立，余下证明照用。因此当 $\rho\le0.49$ 且 $\alpha+\rho\le1.002$ 时得到 (1)。靠近这个端点，限制最紧的是 $3\alpha+10\rho < 103/16$。放到 $\alpha+\rho=1$ 上，对应 $\rho < 55/112$。

[InnerDivisors.lean](../lean/InnerDivisors.lean) 中 `B33.four_gcd`、`B33.moving_gcd_bound` 核验 (6) 及其平均所需的两条公因子界， `B33.inner_budget`、`B33.inner_join`、`B33.inner_wedge` 核验谱指数、拼接及 (1) 的参数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/InnerDivisors.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。谱定理及渐近估计尚未形式化。更大的乘积区域及两个标记均过平方根时的总下界仍未证。
