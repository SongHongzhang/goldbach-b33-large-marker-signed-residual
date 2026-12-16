# 固定局部移位后，先拆出投影中的重线

**第 470 轮，2026-12-17。** [第 468 轮](468-local-shift-gram.md)固定大素数处的移位。现在固定两处小素数移位，在大素数处平均。[第 459 轮](459-column-slopes.md)的斜率平均直接给出 $5.5$ 个指数单位的节省。把投影重数大的列提前拿走，可以达到相同行给出的 $8.5$。

## 结论与平均的顺序

取[第 457 轮](457-ratio-cost.md)的同对正频率满盒。设 $55.99\le s\le56$，

```math
 Q=B^{85},\quad H=B^{107-s},\quad K=B^{s-16},
 \quad M=H^2/Q,\quad P=K^4/Q .
```

固定任一素数 $q\in[Q,2Q]$。令 $R=v/u$，其中 $u,v$ 是 $[B^{11},2B^{11}]$ 中相异素数。所有有序对给出的斜率组成 $S$，其大小为 $B^{22+o(1)}$。正的既约分数交叉积小于 $q/2$，故在模 $q$ 下连平方也互异。

依照第 468 轮定义 $L_\tau$ 为有界行列权下矩阵和的绝对值上确界。这次先任意指定两个局部单位移位，可依赖 $q,R,\tau$。写 $b$ 为大素数处的移位，在非零类上取概率范数。行列权仍可随 $b$ 改变。则

```math
 \boxed{\frac1{MP}\mathbb E_R\mathbb E_\tau\|L_\tau\|_{4,b}
 \ll B^{o(1)}\left(B^{-12}+|S|^{-1}+M^{-1/2}+P^{-1/8}\right)
 \ll B^{-8.5+o(1)}.} \qquad (1)
```

这里及下文 $\tau$ 在非零类上取均匀平均。所需节省为严格超过 $2s-107\le5$。式 (1) 在斜率上只取一次平均。

## 列所在的直线

对每个比值，放宽两处小素数互素限制，列数记 $m=m_\tau$。按第 459 轮记

```math
 A=1/(\tau k')-1/k,\qquad C=1/(\tau w')-1/w,\qquad X=RA+C/R .
```

将每个点 $p=(A,C)$ 赋予列重数 $\mu_p$，记 $d=\sum_p\mu_p^2$。由该轮式 (1) 和第 457 轮的列对计数，

```math
 \mathbb E_\tau m\ll P,\qquad \mathbb E_\tau d\ll B^{o(1)} P,
 \qquad \mathbb E_\tau m^2\ll B^{o(1)}P^2 .
```

第一式直接数每个四元组至多两个平方根。考虑全部 $R\in S$ 的直线 $R^2 A+C=RX$。称总重数超过 $2\sqrt d$ 的直线为重线。若有 $r$ 条重线，令 $t_p$ 为经过点 $p$ 的重线条数。不同直线至多有一个公共点，故

```math
 \sum_p(t_p-1)_+^2\le\sum_p t_p(t_p-1)\le r(r-1).
```

这给出以下不含斜率个数的上界，

```math
 2r\sqrt d\le I=\sum_p\mu_p t_p
 \le m+\sqrt d\,r,\qquad I\le 2m .
```

在每个斜率上删去该方向的重线列，合计删去的列数即 $I$。保留的轻线列按实际互素条件计数，每个投影的重数记为 $\nu(X)$。对**每个**斜率，

```math
 D_{\tau,R}=\sum_X\nu(X)^2\le 2\sqrt d\,m,
 \qquad \mathbb E_\tau D_{\tau,R}\ll B^{o(1)}P^{3/2},
```

末式用柯西。这样避免了在高重列上先取平方的损失。

## 相同行与其余行差

高度至多 $Q/H$ 的比值，用[第 456 轮式 (4)](456-product-pair.md)的同对计数，除以 $MP$ 后对比值取平均，逐移位至多为

```math
 B^{o(1)}\left(\frac{Q(Q/H)}{HK^2}+\frac{(Q/H)^2}{K^2}\right)
 \ll B^{-12+o(1)} .
```

其余比值的行数 $n_\tau\ll M$，由第 457 轮的直线计数可知。故重线列的贡献除以 $MP$ 再对比值与斜率平均，逐移位至多为 $O(1/|S|)$。

只对余下比值和轻线列用[第 467 轮](467-row-difference.md)的列柯西。令 $T_{il}$ 为行差上的无权变换，定义

```math
 W_{\tau,R}(b)=\sum_{i\ne l}|T_{il}(b)|,\qquad
 Z_{q,R}(b)=\frac{\mathbb E_\tau W_{\tau,R}(b)}{M^2 P},
```

短比值上置 $W=0$。两行不同则 $1/h_i-1/h_l\ne0\bmod q$，因为 $h_i$ 决定 $h'_i$。故对 $b$ 补零频做二次正交，交叉项只在 $X$ 相等时存活。局部相位不随 $b$ 变化，因而

```math
 \|T_{il}\|_{2,b}^2\le\frac q{q-1}D_{\tau,R},\qquad
 \mathbb E_\tau\|W_{\tau,R}\|_{2,b}\ll B^{o(1)}M^2P^{3/4}.
```

轻线部分的上确界平方至多为 $m(O(M)m+W_{\tau,R})$，第一项来自相同行。开方后对比值使用柯西，除以 $MP$ 得 $O(M^{-1/2})+B^{o(1)}O(P^{-1/8})$，这里先对 $b$ 取四范数。因 $M\ge B^{17},P\ge B^{74.96}$，得到 (1)。若跳过重线拆分，直接代入第 459 轮式 (2)，同样计算给出 $P^{-1/4}+|S|^{-1/4}$ 代替 $P^{-1/8}$，至多再付 $B^{o(1)}$。

## 下一步所用的逐斜率形式

在固定 $b$ 时对比值用同一柯西，存在非负数 $c_{q,R}$ 使

```math
 \boxed{
 \begin{aligned}
 (MP)^{-1}\mathbb E_\tau L_\tau(b)
 &\ll c_{q,R}+\sqrt{Z_{q,R}(b)},\\[2pt]
 \mathbb E_R c_{q,R}&\ll B^{-8.5+o(1)},\qquad
 \mathbb E_b Z_{q,R}^2\ll B^{o(1)}P^{-1/2}.
 \end{aligned}} \qquad (2)
```

$c_{q,R}$ 只须按短比值、重线列及相同行的计数选取，与所有移位无关。第二行的最后一界逐 $R$ 成立，允许按局部移位分别选取 $Z$。下一步在固定模 $uv$ 的进程上减去 $Z$ 的均值，检验同一整数所给的所有大素数移位。上述平均尚不能处理指定整数，也未处理不同小模数对。

[SlopeGram.lean](../lean/SlopeGram.lean) 的 `B33.bsgmz_distinct`、`B33.bsgmz_repeat`、`B33.bsgmz_heavy`、`B33.bsgmz_light`、`B33.bsgmz_short`、`B33.bsgmz_cost` 核验两直线的交点、重复关联数、重线合计、轻线平方和、短比值和开方指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SlopeGram.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
