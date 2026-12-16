# 用两个短于主指标的平移选出既约分母

**第 354 轮，2026-12-16。** [上轮](353-fine-weyl.md)把双素数核认作长 Weyl 和中的一个细分层。这里从完整的长元和中同时选出层和素数权。第一端按模水平的剩余类分组，第二端无需分组。代价是删掉第一端的少量分子，这部分在原双素数和中用正交性估计。以下为纸面推导。

## 调整水平

取[第 339 轮](339-prime-shear.md)式 (1)、(2) 的 $R=1,\ P=j^3$，附加相位全取零。保留的短频率写成 $d=\pm Ph$，记

```math
M=wj^3P=wj^6,\qquad Z=DB^{0.01}/P,\qquad
1\le h\le Z,\qquad f=Mh .
```

现在 $M$ 为水平。中心指数 $M,Z$ 分别是 $66,25.01$。原平方的对角相对 $Q^3/j$ 花费 $O(PjT/Q^2)\ll B^{-13.99}$。按上轮 (1)、(2)，把两种符号分别固定， $a=\sigma \mathrm{sgn}(d)n$。所需的非对角上界可以写成

```math
\Re\sum_{u,p,h}\gamma_u\overline{\gamma_p}
\frac{Ph}D\widehat W\left(\frac{dT}{up}\right)
\frac{\mathcal S_a(u,p;Mh)}{(Mhu)(Mhp)}
\ll \frac H M B^{-5.05}. \qquad (1)
```

确实左边乘 $QM$ 就恢复第 339 轮的带 $P$ 的非对角和。这里两种符号分别估计是充分的。中心右端为 $B^{2.95}$。按上轮的局部积给 $u=p$ 加上新值，再用 Weil 界扣除，乘 $QM$ 后相对 $QH$ 的代价为 $O(B^{0.01}/H)$。这一步没有把泊松公式用于对角。

可把权分离成 $\alpha_{u,h}\beta_p$，两者绝对值至多一，分离系数绝对和为 $O(1)$。同类限制用模 $j$ 的加性正交。在 $p/Q$ 上乘固定光滑截断并作傅里叶级数展开，每阶导数由 $\widehat W$ 的快速衰减一致控制，故所述系数可和。允许素数的限制分别放在两个权中。

## 第一端只须避开同组的网格

取正模数 $C_1=MV,\ C_2=MW'$。用实光滑截断 $\Omega(V,W')$，在目标范围 $V=hu,\ W'=hp$ 恒为一，支集限制在

```math
1\le V,W'\le U=4QZ,\qquad 1/3\le V/W'\le3.
```

可将下端截在 $Q/2$。在足够小的中心邻域内，采用第 338 轮参数及 $1\le w\le B^{0.0001}$，有

```math
U < B^{110.02},\quad U/M < B^{44.03},\quad
Z < M < Q,\quad U < Q^2 .
```

由 [Kıral 与 Nakasuji 定理 5.4](https://arxiv.org/pdf/2001.01936#page=16) 和[定理 5.10 的证明](https://arxiv.org/pdf/2001.01936#page=21)，在层 $Mt$ 上，两个大指标 $-a,a$ 所乘坐标分别是分母恰为 $V/t,W'/t$ 的既约分数。特别是第一坐标一定落在 $V$ 等分的圆周网格上。

置 $X=B^{175.8}$， $J=\lfloor U/M\rfloor$。对允许素数 $u$，从非零分子 $y\bmod u$ 中删去满足下式者，组成 $E_u$。

```math
\exists\, 1\le l\le J,\qquad
 \|lMy/u\|_{\mathbb R/\mathbb Z}\le U/X .
```

因 $J,M < u$，各 $lM$ 均可逆，故 $|E_u|\le 2uJU/X$。对每个 $r\bmod M$，在圆周上构造函数

```math
A_r(z)=\sum_{\substack{u,h\\ hu\equiv r\bmod M}}
\alpha_{u,h}\sum_{\substack{y\bmod u\\ y\ne0,\ y\notin E_u}}
 \psi_X(z-y/u),
```

其中 $\psi_X$ 是固定光滑函数 $\psi(Xz)$ 的周期化， $\psi(0)=1$，支集在 $(-1,1)$ 内。因 $Z < M$，给定 $r,u$ 至多一个 $h$。不同既约分数相距至少 $1/(4Q^2)$，各支集不交。

取 $r=V\bmod M$。若 $A_r$ 中某项在 $c/V$ 处命中，则 $V=hu+lM$， $|l|\le J$。由相距小于 $1/X$，得到 $\lVert lMy/u\rVert\le V/X$。分子未被删，所以 $l=0$。此时两个点在同一网格上，必定相等。反过来，每个保留的目标分子都被命中，系数正好为 $\alpha_{u,h}$。因分母既约，命中就强制 $V/t=u$，即 $t=h$。

因此第二端的分母 $W'/t\le3u\le6Q$。只需用

```math
C(z)=\sum_p\beta_p\sum_{x=1}^{p-1}\psi_{Y}(z-x/p),
\qquad Y=B^{170.1}.
```

任意不同的候选点与第二端坐标至少相距 $1/(12Q^2)>1/Y$。故它精确选出 $p$，无需再删分子。

## 在原双素数和中支付删项

固定 $h,u$。由上轮的细分层公式及其求和坐标，第一处归一化局部和的删项恰为

```math
R_{u,h}(p)=u^{-1/2}\sum_{y\in E_u}
 e_u\left(-ay+\frac{p}{Mhy}\right).
```

这里直接在分离端点权**之前**计算总删项，只取同类素数对。 $p$ 在模 $u$ 下互异。补足整周期，由正交性

```math
\sum_p |R_{u,h}(p)|^2\le |E_u|.
```

另一端的完整归一化核有界，故逐行用柯西。乘回 $QM$ 后相对 $QH$ 的总代价至多为

```math
O\left(\frac{PZ}D\max_u\sqrt{\frac{|E_u|}H}\right)
\ll B^{0.01}\sqrt{jJU/X}
\ll B^{-5.36}.
```

若先分离同类限制再逐项支付误差，会丢掉这里的列长。只删第一端正是为了保留另一端的完整和。

## 留下完整长元和

记水平 $M$ 的完整长元和为 $\mathcal L_M(\mathbf m,\mathbf n;C_1,C_2)$，按上述文献的正模数、正层约定取所有 $t\mid(V,W')$。傅里叶系数采用 $e(-kz)$。插入两个函数后，只须对分离权证明

```math
\boxed{\displaystyle
\left|\sum_{V,W'}\frac{\Omega(V,W')}{M^2 VW'}
\sum_{\substack{|k|\le B^{175.9}\\|l|\le B^{170.2}}}
\widehat A_{V\bmod M}(k)\widehat C(l)
\mathcal L_M((a+l,1),(-a+k,1);MV,MW')\right|
\ll \frac H M B^{-5.05}.} \qquad (2)
```

两个平移都小于 $|a|=B^{176}$。因两函数均为固定光滑窗的平移和，每个窗的傅里叶系数分别为 $X^{-1}\widehat\psi(k/X)$ 或 $Y^{-1}\widehat\psi(l/Y)$ 乘相位。截断尾在任意固定负幂以内，所有模数、层数、窗数及每层求和项数只有固定幂大小，所以合计仍可忽略。

每个 $r$ 至多有 $1+U/M$ 个候选整数 $hu$，各自至多有一个大素因子 $u$。由不交和 Parseval，

```math
\sum_k|\widehat A_r(k)|^2\ll (1+U/M)Q/X\ll B^{-46.76},
\qquad
\sum_l|\widehat C(l)|^2\ll Q^2/Y\ll B^{-0.099}.
```

(2) 中第一端仍随 $V\bmod M$ 变化。这两个范数本身不能推出 (2)。下一步检查该剩余类如何作用于长元的矩阵坐标。

[GridFilter.lean](../lean/GridFilter.lean) 的 `B33.gf_grid`、`B33.gf_same`、`B33.gf_split`、`B33.gf_cs`、`B33.gf_freq`、`B33.gf_tail` 核验网格差、同网格唯一性、乘积删项代数、柯西和指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/GridFilter.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。分层、插值与解析估计未形式化，完整命题未证。
