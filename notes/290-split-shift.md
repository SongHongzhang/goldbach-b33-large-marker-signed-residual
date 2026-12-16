# 按右标记与最大素因子的乘积缩小例外集

**第 290 轮，2026-12-16。** [上轮](289-shift-bands.md)的移位内和带有一个完整短除数。固定列的短除数若也全部放进来，最坏的谱指数为 $+0.04390625$。下面只取它的一个因子。结果是一个按最大素因子截断的估计，符号须保留。以下为纸面推导。

## 乘积截点

取 $Z=2N,\ L=\log Z,\ N\le n\le Z,\ U=Z^{1/16}$， $P^+(j)$ 为最大素因子， $P^+(1)=1$。标记 $q$ 为 $N^{7/16}< q\le Z^{0.510}$ 的素数。沿用上轮的 $F_n(m),\gamma_n(q),J$。取 $c_n(j)$ 为[第 288 轮](288-band-circle.md)两种右权之一在 $j\mid v$ 前的系数，包含完整截点。令

```math
\begin{aligned}
S_Y(n)&=\sum_{1\le m < n}F_n(m)
 \sum_{\substack{q\in J,\ j\le U\\qP^+(j)\le Y}}\gamma_n(q)c_n(j)
 \left(\mathbf1_{qj\mid n-m}-q^{-1}\mathbf1_{j\mid n-m}\right).
\end{aligned}
```

固定 $1/24\le t\le 1/16$。任取固定 $A,\epsilon>0$ 有

```math
\boxed{\#\{n:\sup_{J,c_n,\ Y\le Z^{0.510+t}} |S_Y(n)|>NL^{-A}\}
 \ll N^{0.020+t+\epsilon}.}
\qquad (1)
```

仍允许每个 $n$ 另选两个参数。取 $t=1/24$，指数为 $37/600+\epsilon$，约为 $0.061667+\epsilon$。上轮逐 $j$ 取绝对值的结论保留原指数。此处固定列要分解系数，不能照搬那种自由度。

## 固定列怎样分出短因子

按上轮先把时间、区间分离，保留 $c_n(j)$。任意选好 $Y=Y_n$。对每个 $n$ 先将 $q,P^+(j)$ 切倍比段，只保留同乘积条件相交的块。然后按[第 60 轮](060-swap-means.md)的公共傅里叶展开分离 $qP^+(j)\le Y_n$，将门槛的系数留给 $n$。可先在全段预放所有块，对不相交的 $n$ 置零。每个保留块上都还有 $qP^+(j)\le4Z^{0.510+t}$。相位分别乘在 $q$ 与 $P^+(j)$ 上。这样移位列的外标记权仍然固定。

考察任一行，起点为 $n_0$，其余 $n=n_0+z$ 为移位列。中心化使小分母消失，含一次以上平均的计数减密度也照上轮处理。两侧都取完整模数时，移位列仍让整个 $j$ 进内和。只在固定列把短除数写作 $j'=ef$，要求

```math
f\le Z^{1/32},\qquad q'e\ll Z^{0.510+t}.
\qquad (2)
```

这里 $q'$ 为固定列的素标记。 $j'$ 平方自由， $e$ 留在外组， $f$ 放入内和。以下长度指数以 $Z$ 为底。

1. $P^+(j')>Z^{1/32}$ 时取 $e=P^+(j')$。由块限制得 (2)。幂区间权只用到这一种，此时 $e$ 是所选大素数， $f$ 就是其短余因子。
2. $Z^{1/48}\le P^+(j')\le Z^{1/32}$ 时取 $f=P^+(j')$，有 $e\le Z^{1/24}$。
3. 最大素因子更小且 $j'< Z^{1/48}$ 时取 $e=j',\ f=1$。其余按素因子降序取第一次达到 $Z^{1/48}$ 的前缀 $d$，故 $d < Z^{1/24}$。若 $d\le Z^{1/32}$ 就令 $f=d$，否则令 $e=d$。前者 $e\le Z^{1/24}$，后者 $f < Z^{1/32}$。

前缀可用 $d/P^-(d)< Z^{1/48}\le d$ 及余部最大素因子严格小于 $P^-(d)$ 识别。余部为一时约定同上。每种分法中的最大素因子都由一侧确定。对原权有 $\mu(j')=\mu(e)\mu(f)$，严格排序排除了公因子。乘积上端、因子排序都可按区间分离。幂区间中固定 $e$ 后， $f$ 落在一个区间，允许实数斜率，直接按[第 47 轮](047-row-intervals.md)在 $f$ 上作有限展开。这些分离仅费对数幂，也不改变 $q'e$ 的尺度，先切与 (2) 相交的倍比段即可。

## 同时保留两个内因子和移位

照上轮删去公因子 $g>N^\eta$，保留 $g\mid z$，固定 $g$ 分到 $e,f$ 的两部分。将两模约成 $pa,wb$，这里 $p=q$， $a=j/g$， $w,b$ 分别是约化后的 $q'e,f$。权按上述分离， $w$ 的表示数至多为约数级。四个变量的尺度记为 $P,A_0,W,B_0$。用[第 71 轮](071-paired-factors.md)的分色使任意两份内变量中的 $a_i,b_j$ 互素，先对不同素因子独立着色，再以 $2^{\omega(a)+\omega(b)}$ 补偿，损失为任意小幂次。余下的互素条件与该轮相同。

记 $N_0=N/g,\ H=PA_0 WB_0/N_0$。对 $R$ 个不同移位沿用上轮的平滑和泊松，频率 $0 < |k|\le HN^{2\eta}$。以 $p,w$ 为外变量用柯西，内组为 $z,k,a,b$，平方预算为 $PW(A_0 B_0 R)^2$。对两份变量令

```math
\begin{aligned}
c&=(a_1,a_2),\quad d=(b_1,b_2),\quad r=[a_1,a_2],\quad s_0=[b_1,b_2],\\ D_i&=(a_i/c)(b_i/d),\qquad
\Delta=(z_1/g)k_1 D_2-(z_2/g)k_2D_1 .
\end{aligned}
```

方括号为最小公倍数。相位差为 $e_{s_0w}(\Delta\overline{rp})$。完全碰撞时，选定 $z_1,k_1,a_2,b_2$ 后，非零乘积 $(z_1/g)k_1 a_2 b_2$ 只有约数级种分解，故相对代价为 $H/(A_0B_0R)$，略去可任意小的幂次损失。完成 $p$ 后零频由 $(\Delta,s_0w)/(s_0w)\le(\Delta,w)/w$ 得相对代价 $H^2/W$。

对非零频，固定两份内组。完成后的和含 $P S(m,\Delta\bar r;s_0w)/(s_0w)$。按[第 215 轮](215-sparse-shifts.md)的单指标估计，水平改成 $r s_0$。这里 $(r,s_0)=1$，该轮对第二端只需 $(r s_0,\Delta)\le r s_0$，故不要求两移位有公共因子。设

```math
M_{\ast}=\frac{Ws_0}P,\qquad Z_{\ast}=\frac{N_0 H A_0 B_0}{cd}.
```

有 $M_{\ast}Z_{\ast}\asymp(Ws_0)^2 r$， $|m|\ll M_{\ast},\ |\Delta|\ll Z_{\ast}$，仍略去小损失。贝塞尔参数平方同阶于两个长度比的乘积。其负幂由 $\sqrt{|m|}|\Delta|^{7/64}$ 吸收，按第 215 轮得到除以外部预算 $PW$ 的上界

```math
\frac{\sqrt{rM_{\ast}}}W\left(1+\frac{M_{\ast}}{rs_0}\right)^{1/2} Z_{\ast}^{7/64}
\ll
\frac{A_0B_0}{\sqrt{PW}}\left(1+\frac{WB_0}{PA_0}\right)^{1/2}
(N H A_0 B_0)^{7/64}.
```

这里 $r\asymp A_0^2/c\gg A_0$，故 $M_{\ast} /(r s_0)=W/(P r)\ll WB_0/(PA_0)$。已逐对固定内组，用其总数除以剩余预算后再乘 $H^2$。

取 $x,y,\alpha,\beta$ 分别为 $PA_0,WB_0,A_0,B_0$ 的指数， $u=\alpha+\beta,\ h=x+y-1$。忽略 $O(\eta+1/L)$ 偏差，有

```math
x,y\le0.5725,\quad x-\alpha\le0.510,\quad y-\beta\le0.510+t,
\qquad \alpha\le1/16,\quad\beta\le1/32 .
```

若 $R\ge N^{0.020+t+\sigma}$， $\sigma>0$ 固定，三个相对指数满足

```math
\begin{aligned}
h-u-\log_N R&\le-\sigma,\\ 2h-y+\beta&\le-0.25125,\\ 2h+u-(x+y-u)/2+(y-x)_+/2+7(1+h+u)/64&\le-0.00638671875.
\end{aligned}
```

取小损失后仍有余量。于是得到上轮式 (2)，对同一例外集合计全部分离项，取 $0 < \sigma < \epsilon$ 即证 (1)。

## 剩余区域

在第 288 轮式 (1) 的 $s=0.510$ 处，先去右商下端、逐点消去**完整**比较项，再用这里的 (1)。因此除至多 $O(N^{37/600+\epsilon})$ 个整数外，在任意固定负对数精度下只需估计

```math
q P^+(j)>Z^{0.510+1/24}.
```

此时 $q>Z^{587/1200},\ r=P^+(j)>Z^{1/24},\ j=rb,\ b < Z^{1/48}$。对粗数左商配原右权也成立。保留的是中心项，不能只给这个余部补回平均。逐个偶数仍有缺口。

[SplitShift.lean](../lean/SplitShift.lean) 的 `B33.prefix_cut`、`B33.prefix_sides`、`B33.split_shift_scale`、`B33.split_shift_budget`、`B33.split_shift_edges` 核验前缀指数、两侧分配、谱尺度、三项余量和端点。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SplitShift.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化。下一步检查保留两个完整短除数时，能否改用移位间的算术关系降低单指标估计的损失。
