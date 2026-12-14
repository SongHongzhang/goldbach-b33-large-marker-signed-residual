# 用逆元的四次矩消去中间标记相关

**第 11 轮，2026-12-14。** [上轮式 (1)](010-marker-complement.md)中最后一项可以完全删去。关键是在平方之前把短除数与泊松频率放在一起。这样平方的对角由有理数相等控制，非对角只需一个可以直接推出的四次矩估计。下面的证明逐个整数成立。

## 结论

沿用 $X=n^{7/16},Y=n^{59/128},U=\lfloor n^{1/16}\rfloor$， $L=\log(2n)$。对素数 $p$ 和任意模长至多 $n^{o(1)}$ 的三组复系数，令

```math
A(m)=\sum_{\substack{pd\mid m,\ X < p\le Y\\d\le U}}\alpha_p\lambda_d,\qquad
B'(m)=\sum_{u\mid m,\ u\le n^{67/128}}\beta_u .
```

则有绝对常数 $c>0$ 使

```math
\sum_{0 < m < n} A(m)B'(n-m)
=n\sum_{\substack{p,d,u\\(pd,u)\mid n}}
\alpha_p\lambda_d\beta_u\frac{(pd,u)}{pdu}
+O(n^{1-c}).
\qquad (1)
```

右侧保留左侧的范围。在 $p,d$ 上要求乘积权，另一侧允许任意系数。该要求将在柯西不等式之后用到。

取 $\alpha_p=\log p,\lambda_d=\mu(d)$，另一侧取同样的合并权，即 $\beta_u=\sum_{pd=u}\alpha_p\lambda_d$。因 $YU\le n^{67/128}$，两侧恰好都是[上轮](010-marker-complement.md)去掉短余因子限制后的 $M=P_X-P_Y$。改动至多涉及 $m\le BY$， $B=\lfloor n^{1/3}\rfloor$。由上轮式 (4) 和主项尾界，(1) 的主项为 $o(n)$。因而

```math
M\ast M=o(n),\qquad
F(n)=P_X\ast P_X+o(n)=V\ast V+2W\ast V+o(n).
\qquad (2)
```

这里 $\ast$ 表示加性相关， $V,W$ 如上轮。这消去了整个第二门槛 $Y$。要证明冻结命题，仍须控制第一个门槛以上的自相关在每个大偶数处的负偏差。

## 一个初等四次矩

记 $e_v(t)=\exp(2\pi i t/v)$，横线表示模 $v$ 逆元，星号表示只取单位。对 $v\ge2$ 定义

```math
K_v(k,a)=\sum_{x\bmod v}^{*}e_v(kx+a\bar x).
```

先证

```math
\sum_{k,a\bmod v}|K_v(k,a)|^4\le v^{4+o(1)} .
\qquad (3)
```

由两次正交，左边是 $v^2$ 乘以满足下列两式的单位四元组个数，以下同余均模 $v$。

```math
x+y\equiv u+w,\qquad
\bar x+\bar y\equiv\bar u+\bar w.
```

乘去分母并用第一式，得 $(x+y)(u-x)(u-y)\equiv0$。故可将 $v$ 分为 $abc$ 使

```math
a\mid x+y,\quad b\mid u-x,\quad c\mid u-y.
```

逐个素数分配指数即可，不要求三个因子互素。固定 $x,a,b,c$。令 $r=(b,c)$，则 $y\equiv x\bmod r$，且 $y\equiv-x\bmod a$。若相容， $(a,r)\mid 2x$，所以 $(a,r)\le2$。于是 $y$ 至多有 $2v/(ar)$ 种取值，给定它后 $u$ 至多有 $vr/(bc)$ 种， $w$ 已确定。相乘至多 $2v$。求和 $x$ 与至多 $\tau(v)^2$ 种分解即得 (3)。

单位变换给出 $K_v(kt,a\bar t)=K_v(k,a)$。对固定 $k$，轨道中的首坐标数为 $\varphi(v/(k,v))$，因为单位向约数模的单位满射。由 (3) 得

```math
\sum_{a\bmod v}|K_v(k,a)|^4\le v^{3+o(1)}(k,v).
```

置

```math
D_v(a)=\sum_{1\le k\le v/2}\frac{|K_v(k,a)|+|K_v(-k,a)|}{k}.
```

由四范数三角不等式及 $\sum_{k\le v}(k,v)^{1/4}/k\le v^{o(1)}$，有

```math
\sum_{a\bmod v}D_v(a)^4\le v^{3+o(1)}.
\qquad (4)
```

上述调和和按 $(k,v)$ 分组即可。对任意长度至多 $P$ 的区间 $I$，在模 $v$ 上展开区间计数的傅里叶级数，非零频用几何和，零频用 Ramanujan 和，得到

```math
\left|\sum_{x\in I,\ (x,v)=1}e_v(a\bar x)\right|
\ll D_v(a)+\frac{P+1}v(a,v).
\qquad (5)
```

零频界可从 $|c_v(a)|\le(a,v)$ 得到，后者由素数幂公式及乘法性成立。式 (5) 不需要 $P\le v$。右边与区间端点无关，这一点将允许每个频率有不同的光滑权。

## 分组与泊松求和

若 $p\mid u$，则有贡献时必有 $p\mid n$。左侧由 $p\mid m$ 和约数界，合计至多 $n^{1+o(1)}/X$。主项中写 $u=pj$，则 $(pd,u)=p(d,j)$，其和也至多

```math
n^{1+o(1)}\sum_{p\mid n,\ p>X}\frac1p
\sum_{d,j\le n}\frac{(d,j)}{dj}\le n^{1+o(1)}/X.
```

内和按公因子分组至多为 $O(L^3)$。故只取 $(p,u)=1$。令 $g=(d,u)\mid n$， $d=ge,u=gv,z=n/g$，则 $(e,v)=(p,v)=1$，因为 $p>U\ge g$， $p$ 与 $g$ 自动互素。对三个变量分倍比区间

```math
P/2 < p\le P,\quad E/2 < e\le E,\quad Q/2 < v\le Q,
\qquad P\le Y,\quad E\le U/g,\quad Q\le n^{67/128}/g .
```

各组从上限向下对半，保留原限制。以下损失 $n^{o(1)}$ 吸收约数和分块个数。取 $\eta=10^{-5}$。如[第 7 轮式 (4)](007-dense-rectangle.md)，用光滑函数 $\psi(m/n)$ 代替开区间条件， $\psi$ 支于 $[n^{-\eta},1-n^{-\eta}]$，在 $[2n^{-\eta},1-2n^{-\eta}]$ 上为一，介于零一之间， $j$ 阶导数为 $O_j(n^{j\eta})$。两侧端点误差为 $O(n^{1-\eta+o(1)})$，主项的绝对系数和仍可按公因子分组。

置 $H=PEQ/z$。对 $m=pge k$ 中的 $k\equiv z\overline{pe}\bmod v$ 作泊松求和。零频为 $z\widehat\psi(0)/(pev)$，正是光滑主项。非零频在提出 $1/H$ 后的和为

```math
\sum_{p,v}\alpha_p\beta_{gv}
\sum_{e,h}\lambda_{ge} f_{e,h,v}(p)\, e_v(zh\bar e\bar p),
\quad
f_{e,h,v}(x)=\frac{PEQ}{xev}\widehat\psi\left(\frac{hz}{xev}\right).
\qquad (6)
```

取 $\widehat\psi(t)=\int\psi(y)e^{-2\pi i ty}dy$。按该轮尾估计，只需 $1\le |h|\le J=H n^{2\eta}$。具体地，按 $j$ 阶分部积分，计入 $1/H$ 后每组 $p,e,v$ 的尾部为 $O_j(n^{(2-j)\eta})$，取足够大的固定 $j$ 即可。若 $J<1$ 则无剩余频率。否则

```math
Q\ge n^{61/128-2\eta},\qquad
J\le n^{3/64+2\eta},\qquad 2JE< Q/2 .
```

第一式用 $PE\le n^{67/128}/g$。又 $f$ 有界且在 $[P/2,P]$ 上总变差 $O(n^{2\eta})$，因为 $\widehat\psi$ 及其一阶导数一致有界，且 $|h|/H\le n^{2\eta}$。

## 先合并短除数与频率，再平方

对 (6) 外层 $(p,v)$ 用柯西。外系数平方和至多 $PQ n^{o(1)}$，内和的平方模求和则将 $p$ 放宽到整段与 $v$ 互素的整数 $x$。这是正项放大， $\lambda_{ge}$ 与 $x$ 无关。记放大后的平方和为 $\mathcal E$。展开后每一对 $(e_1,h_1),(e_2,h_2)$ 的相位是

```math
e_v(a\bar x),\qquad
a\equiv z\Delta\overline{e_1e_2}\pmod v,\qquad
\Delta=h_1e_2-h_2e_1 .
```

只计 $(e_1e_2,v)=1$。对角 $\Delta=0$ 的对数为 $O(EJ n^{o(1)})$。确实，固定非零整数 $h_1e_2=h_2e_1$ 后至多有约数个数的平方种表示。故贡献至多 $PQEJ n^{o(1)}$。

对非对角，在 $x$ 上分部求和使用 (5)，额外至多损失 $O(n^{2\eta})$。先处理其中的零频项。固定 $\Delta\ne0$，则

```math
\sum_{Q/2 < v\le Q}(z\Delta,v)\le Q\tau(|z\Delta|)\le Q n^{o(1)}.
```

因此这部分合计至多 $P(EJ)^2n^{2\eta+o(1)}$。

对 $D_v$ 项，固定 $v,e_2,h_2$，用 $m(t)$ 表示 $h_1\bar e_1\equiv t\bmod v$ 的重数。由 $2JE< v$，两个这样的分数模 $v$ 相同就有交叉乘积在整数中相等。故按同一对角计数，

```math
\sum_t m(t)\ll EJ,\qquad \sum_t m(t)^2\le EJ n^{o(1)}.
```

设 $t_2=h_2\bar e_2$。映射 $t\mapsto z(t-t_2)$ 每个像至多有 $(z,v)$ 个原像。两次柯西和 (4) 给出

```math
\begin{aligned}
\sum_t m(t)D_v(z(t-t_2))
&\le \left(\sum m\right)^{1/2}\left(\sum m^2\right)^{1/4}
\left(\sum_t D_v(z(t-t_2))^4\right)^{1/4}\\ &\le (EJ)^{3/4}Q^{3/4}(z,v)^{1/4}n^{o(1)}.
\end{aligned}
```

右边可以含对角，因为 $D_v$ 非负。再对第二对变量及 $v$ 求和，利用 $\sum_{v\le Q}(z,v)^{1/4}\le Q n^{o(1)}$。合并三部分得到

```math
\frac{\mathcal E}{PQ}
\le n^{2\eta+o(1)}
\left(EJ+\frac{(EJ)^2}Q+
\frac{(EJ)^{7/4}Q^{3/4}}P\right).
```

## 最紧的一项

将柯西外因子乘回，除以 $H$，并用 $PEQ/H=z$。于是本块非零频相对于 $z$ 的比值的平方至多为

```math
n^{6\eta+o(1)}
\left(\frac HE+\frac{H^2}Q+
\frac{H^2 Q^{3/4}}{P(EH)^{1/4}}\right).
\qquad (7)
```

由 $H=PEQg/n$ 和三个长度上界，前两项分别至多为 $n^{-1/64}$ 和 $n^{-55/128}$。第三项为

```math
P^{3/4} E^{3/2} Q^{5/2} (g/n)^{7/4}
\le g^{-9/4} n^{(3/4)(59/128)+(3/2)(1/16)+(5/2)(67/128)-7/4}
=g^{-9/4} n^{-1/512}.
```

这里 $6\eta<1/512$。合并所有块以及光滑误差，(1) 可取 $c=\eta/2$。整个四次矩论证无需关于素数分布的估计，莫比乌斯抵消只在由 (1) 推出 (2) 的主项计算中使用。

## 严格核验的范围

[InverseMoment.lean](../lean/InverseMoment.lean) 中 `B33.inverse_energy_factor` 核验交换环上的三因子等式，`B33.energy_common_divisor` 核验公共因子整除二，`B33.multiplicity_holder` 核验两次柯西，`B33.medium_savings` 核验 (7) 中三个指数。按[第 1 轮环境](001-signed-overlap.md)运行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/InverseMoment.lean
```

公理均在 `propext`、`Classical.choice`、`Quot.sound` 内。计数的组合、有限傅里叶变换、泊松求和、渐近估计和冻结命题仍未形式化。
