# 四变量和中消去一段左模数

**第 22 轮，2026-12-14。** 本轮在[第 20 轮式 (1)](020-balanced-range.md)中再加一个限制

```math
pd>n^{0.61}.
\qquad (1)
```

等式及原来的任意对数节省仍在纸面上成立。这里 $p=yx_1x_2x_3$ 是分解后的标记，未必是素数。由 $pdk < n$ 可把 $k$ 的上限从 $n^{0.41}$ 改为 $n^{0.39}$，于是 $b_i=\log_n x_i>0.169$。这一步删去了上轮讨论的 $(0.4,0.2,0.2,0.2)$ 附近的情形。

## 保留每个表示的区间

只估计要删的部分，记

```math
x=pd=dyx_1x_2x_3,\qquad n^{0.59} < x\le n^{0.61},\qquad
\eta=10^{-6},\quad \epsilon=n^{-\eta}.
```

给定 $x$ 的一个左侧表示 $\theta=(d,y,x_1,x_2,x_3)$，全部 $k$ 限制在 $xk/n$ 上给出一个区间 $I_\theta\subseteq[0,1]$。其余左权记为 $\alpha_\theta$，按表示求绝对值之和至多为 $L^{O(1)}\tau(x)^{O(1)}$， $L=\log(2n)$。右侧放宽商大于 $B$ 的限制，并从素数换到 $\Lambda(q)$，由[第 16 轮](016-split-marker.md)的约数界和高次幂尾界有幂次节省。右短除数记为 $j\le U$。

先删去 $(x,n)>n^\eta$ 的 $x$，以及
$R(x)=\prod_{\ell^a\parallel x,\ a\ge2}\ell^a>n^\eta$ 的 $x$，其中 $\ell$ 取素数。每个 $x$ 的总代价至多 $n^{1+o(1)}/x$。前者按 $n$ 的约数求和，后者必有 $r^2\mid x$ 且 $r>n^{\eta/3}$，因为 $\lfloor a/2\rfloor\ge a/3$ 对 $a\ge2$ 成立。用 $\sum_{r>n^{\eta/3}}r^{-2}$ 即得幂次节省。

将 $I_\theta$ 与 $[2\epsilon,1-2\epsilon]$ 相交得 $I_\theta'$，以支于 $[-\epsilon,\epsilon]$、积分一的固定缩放光滑核 $\rho_\epsilon$ 卷积指示函数，得 $\psi_\theta$。每个表示至多有 $O(1+\epsilon n/x)$ 个 $k$ 受影响，合计代价 $\ll n^{1-\eta+o(1)}$。把 $q$ 区间切为倍比段，对 $q\asymp Q$ 的每段用光滑权 $\chi(q/Q)$，支于该段，过渡宽度 $O(\epsilon)$，第 $i$ 阶导数为 $O_i(\epsilon^{-i})$。在两端各缩进一段再卷积即可，过短的段可去掉。受影响的 $q$ 有 $O(1+\epsilon Q)$ 个，每个只涉及 $O(n/q)$ 个右频率，仍有幂次节省。

对每个 $\theta,q,j$，设 $g=(x,qj)$。将方程 $xk+qjl=n$ 的正整数解按 $\psi_\theta(xk/n)$ 计数，减去

```math
\mathbf 1_{g\mid n}\frac{ng}{xqj}\int\psi_\theta.
\qquad (2)
```

外权为 $\alpha_\theta\chi(q/Q)\Lambda(q)\mu(j)$。只须估计 $g\mid n$ 的部分。按第 16 轮的 Vaughan 恒等式取 $Z=n^{0.0484}$。写成 $q=fb$、 $f\le Z$、 $b$ 连续取值且带常数或对数权的第一类，及 $q=uv$、 $u\ge v>Z$ 的第二类。原第一类中 $Z < f\le Z^2$ 的项取 $u=b,v=f$ 归入第二类，因为此时 $b>f$。

## 第一类的两次泊松

固定左表示。写

```math
g_1=(x,fj),\quad g_2=(x/g_1,b),\quad g=g_1g_2,\quad
c=x/g,\quad z=n/g,\quad t=fj/g_1,\quad r=b/g_2.
```

确有 $g=(x,qj)$，且 $(t,c)=(r,c)=1$。固定 $g_1,g_2$ 后，关于 $r$ 的最大公因子条件恰为 $(r,c)=1$。正整数 $k$ 在光滑支集上由 $tr l\equiv z\bmod c$ 唯一还原，等价地 $l\equiv z\bar t\bar r\bmod c$，允许 $(z,c)>1$。

令 $f\asymp F$， $j\asymp J$，上端点分别不超过 $Z,U$。取

```math
C=Q/(fg_2),\qquad N=n/(Qj),\qquad
V_f(a,b')=\chi(a)\psi_\theta(1-ab') w_f(a)
```

其中 $w_f(a)$ 为 $1$ 或 $\log(Qa/f)$。此时 $q/Q=r/C$， $qjl/n=(r/C)(l/N)$。用负号定义傅里叶变换。对 $r,l$ 分剩余类后作二维泊松，带上 $b$ 权和 $\chi$ 的计数为

```math
\frac{CN}{c^2}\sum_{u,v\in\mathbb Z}
\widehat V_f(uC/c,vN/c) S(u,vz\bar t;c).
\qquad (3)
```

整条 $v=0$ 频率线恰好给出 (2) 乘相应权后对 $r$ 的和。确实，只在 $l$ 方向取零频给出
$(N/c)\int V_f(r/C,b') db'$，换元后系数是 $NC/(cr)=ng/(xqj)$。再对 $(r,c)=1$ 作泊松就得到 (3) 中该线的全部项。

将频率截到

```math
|u|\le U_1=n^{3\eta}xF/Q,\qquad
|v|\le U_2=n^{3\eta}xQJ/n .
```

$V_f$ 支于固定有界区域， $a$ 离零有正距离。各阶导数至多为 $O_i(Ln^{i\eta})$，这里 $i$ 代表总阶数。分别在两坐标多次分部积分，因 $c/C\le xF/Q$， $c/N\le xQJ/n$，尾和可压至任意负幂。余下 $u=0,v\ne0$ 时使用 Ramanujan 和界。除以 $CN/c$ 后的绝对值总和至多

```math
\frac{n^{o(1)}}c\sum_{1\le |v|\le U_2}(vz,c)
\le n^{o(1)}\frac{U_2(z,c)}c\le n^{-0.49}.
```

这里使用 $g,(z,c)\le n^\eta$。对固定 $x,g_1,g_2$，按 $t$ 合并 $f,j$ 时，每个 $t$ 的表示数为 $n^{o(1)}$，且

```math
t\le FJ,\qquad
\frac{CN}{c}=\frac{ng_1}{xfj}\ll\frac{n^{1+\eta}}{xFJ}.
\qquad (4)
```

故该频率线的总代价也有幂次节省。

## 两频率都非零

令 $x_i$ 中最小的一个为 $x_{\min}$，另两个的乘积为 $W$。取 $Y$ 为 $W$ 中满足 $\ell\parallel x$ 且 $\ell\nmid n$ 的素数之积。则 $Y\mid c$， $D=c/Y$ 与 $Y$ 互素， $(z,Y)=1$。又

```math
W/Y\le R(x)(x,n)\le n^{2\eta},\qquad
(x/(dy))^{2/3}\le W < n^{0.441}.
```

右端上界由 $kx_{\min}>n^{0.559}$ 与 $xk < n$ 得到。因 $x_{\min}\le n^{0.61/3}$，有 $D\le dyx_{\min}n^{2\eta}\le n^{0.205}$， $n^{0.38}\le Y\le n^{0.442}$。只对有非空原区间的表示作此选择。

在 (3) 中分离 $\widehat V_f$ 对两个频率的依赖。按四组符号分开，在正长度矩形上从右上角两次使用微积分基本定理，把权写成角点值、两条边积分与混合偏导的二重积分。各积分里的频率限制只是与 $f,j$ 无关的矩形截断。变换的一阶及混合偏导由 $V_f$ 的有界支集给出 $O(L)$。由于 $U_1 C/c,U_2 N/c\ll n^{4\eta}$，总损失至多 $n^{8\eta+o(1)}$。每个固定积分点上的其余权都可并入 $t$ 的系数，包括 (4) 中 $CN/c$ 除以其统一上界后的因子。

用[第 21 轮式 (1)](021-dual-shift.md)，取 $T=FJ$， $M_0=x^2 FJ/n$， $M=U_1U_2=n^{6\eta}M_0$。由 (4)，合计除以 $n/x$ 后的界为

```math
\ll n^{9\eta+o(1)}\frac{(z,c)M}{\sqrt c}
\mathcal B(D,Y,M,T)
\le n^{17\eta+o(1)}\frac{M_0}{\sqrt x}
\mathcal B(D,Y,M_0,T).
```

上轮的末节取 $p=\log_n x$， $s=\log_n(FJ)\le0.1109$，四项在乘 $n^{17\eta+o(1)}$ 前均至多 $n^{-0.0015}$。对 $g\mid n,g_1\mid g$ 与倍比块求和，再按左表示调和求和，仍有幂次节省。

## 第二类把较长的因子放在外面

按 $u,v,j$ 的倍比长度，在 $u,vj$ 两者中选尺度较大的为 $w_0$，另一个记为 $b_0$。对固定 $g\mid n$，置

```math
g_1=(g,w_0),\quad g_2=g/g_1,\quad
w=w_0/g_1,\quad b=b_0/g_2,\quad X=x/g,\quad z=n/g.
```

于是 $Xk+wbl=z$， $(X,wb)=1$。反向将 $g_1=(g,w_0)$ 等只涉及右侧的条件保留在合并权内。每个 $(w,b)$ 的表示数为 $n^{o(1)}$。即使 $x$ 为合数，左右之间也只剩 $(X,wb)=1$。

记 $x\asymp P$， $w\asymp W_1$， $b\asymp B_1$， $W_1B_1\asymp QJ/g$， $H=PQJ/(gn)$。对 $k$ 作泊松，零频是 (2)，非零频留到 $|h|\le Hn^{2\eta}$，相位为 $e_{wb}(zh\bar X)$。为在平方后放宽 $X$，先在振幅中写出

```math
\widehat\psi_\theta(\xi)
=\widehat\rho_\epsilon(\xi)
\int_0^1\mathbf1_{I_\theta'}(r)e^{-2\pi i r\xi} dr,
\qquad \xi=hz/(Xwb).
```

将积分提出，在每个 $r$ 上把指示函数放入左权，按 $X$ 合并表示。提出 $1/H$ 后，剩余振幅在 $X$ 倍比段上有界、总变差 $O(n^{2\eta})$。故可在 $(X,w)$ 上用柯西，第二因子里把 $X$ 放宽到整数区间，每项仍保留单位条件。

具体地，两组 $(b_i,h_i)$ 产生模 $wb_1b_2$ 的逆元相位，分子为 $z\Delta$， $\Delta=h_1 b_2-h_2 b_1$。若 $\Delta=0$，有 $O(B_1Hn^{2\eta+o(1)})$ 对。否则按[第 12 轮式 (6)](012-two-short-divisors.md)完成 $X$，上界为

```math
n^{2\eta+o(1)}\left(\sqrt{W_1} B_1+
\frac Pg\frac{(z\Delta,w)}w\right).
```

对固定的非零 $\Delta$，公因子比对 $w$ 求和至多 $n^{o(1)}$。由 $(P/g)W_1B_1/H\asymp n/g$，同[第 16 轮式 (5)](016-split-marker.md)，本块除以 $n$ 再平方至多为

```math
\frac{n^{6\eta+o(1)}}{g^2}
\left(\frac{H}{B_1}+\frac{H^2}{W_1}
+\frac{H^2\sqrt{W_1}B_1}{P/g}\right).
```

以下小写字母暂记未除公因子的长度指数，忽略倍比引起的 $O(1/L)$。有 $v\ge0.0484$， $v\le u$， $u+v=q$， $w=\max(u,v+j)$， $h=p+q+j-1$， $p=\log_n P$。把外面的 $g^{-2}$ 计入，三项的公因子分别给出 $g_2/g^3$、 $g_1/g^4$、 $1/(g^3\sqrt{g_1}g_2)$，均不增加。故三个指数至多为

```math
p+w-1\le-0.0004,\qquad
2h-w\le-0.029,\qquad
2h+q+j-w/2-p\le-0.013.
```

这里 $w\le0.3896$，且 $w\ge(q+j)/2$。所有损失均可吸收。

## 恢复比较项

将两类重新合并为 $\Lambda(q)$。对固定 $q,j$，有 $\sum_{x\le n}(x,qj)/x\ll L\tau(qj)$，故 (2) 中高次幂也由第 16 轮的倒数尾界消去。若 $q$ 为素数且 $q\mid x$，由 $g\mid n$ 得 $q\mid(x,n)$，已不可能。于是 $g=(x,j)$。此时 (2) 中所有依赖 $j$ 的因子求和为

```math
\sum_{\substack{j\le U\\(x,j)\mid n}}\frac{\mu(j)(x,j)}j
=\sum_{s\mid(x,n)}\mu(s)
\sum_{\substack{v\le U/s\\(v,x)=1}}\frac{\mu(v)}v.
```

这是因为有权的 $j=sv$ 平方自由，要求 $(v,s)=(v,x/s)=1$。所有 $s\le n^\eta$，由[第 8 轮的受限莫比乌斯和](008-one-small-modulus.md)可省任意次对数，再乘 $\tau(x)$。对 $q$ 作调和求和，对 $x$ 用固定次约数矩分部求和，只损失固定次对数。因此 (2) 的总和是 $O_A(nL^{-A})$。这证明了增加限制 (1) 的合法性。

## 严格核验范围

[FactorableCount.lean](../lean/FactorableCount.lean) 的 `B33.two_gcd_steps`、`B33.free_pair` 和 `B33.two_scales` 核验第一类的公因子分配、剩余类及尺度恒等式。`B33.good_part` 与 `B33.longer_outside` 核验好模因子和第二类的指数。按[第 1 轮环境](001-signed-overlap.md)运行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/FactorableCount.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。双泊松、完全和及其余解析估计尚未形式化。右侧低标记与 $pd>n^{0.61}$ 的交叉项、以及两个标记都较高时的自相关仍未证。
