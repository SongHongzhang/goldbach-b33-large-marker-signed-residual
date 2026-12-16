# 分子平均的整除项可以使用窗口约数

**第 454 轮，2026-12-17。** [第 453 轮](453-hybrid-variance.md)把剩余点的逼近分母限制在一个区间内。这里取其中一批较大分母，先在各个既约分数附近分离出分子平均，再考察它的整数系数。关键是[第 302 轮](302-divisor-window.md)的唯一约数选择也能用于普通积性权，即使所选约数与余因子不互素。

## 取一组互不重叠的新窗

沿用[第 451 轮](451-neighbourhood-arcs.md)的 $C,T,S,\mathcal A,v_-$。小分母窗仍满足第 453 轮式 (1)，这次在三个上限外再取 $d Z_d\le B^{56}$，按四者的最大允许宽度选窗。第 453 轮式 (2) 仍成立，因为对 $d\le B^{50.95}$ 保留了 $B^{56}/d$。

在 $B^{53.3}< d\le B^{55.99}$ 加入半宽 $1/T$ 的新窗。写

```math
 a_d(y)=T^{-1}\sum_t c_t R_d(t)\mathrm e(yt/T),\qquad
 P(\alpha)=\sum_{d}\sum_{a\bmod d}^*\sum_{\ell\in\mathbb Z}
 \psi(y)\frac{T a_d(y)}{\varphi(d)},\quad y=T(\alpha-a/d-\ell).
```

$R_d$ 为拉马努金和。这里 $T a_d(y)/\varphi(d)$ 就是 $C(a/d+y/T)$ 对既约分子的平均。新窗与旧窗互不相交，因为 $56+55.99< 111.9999$，新窗之间也不交。记 $p_t$ 为 $P$ 的逆变换。展开分子频率的拉马努金和，得

```math
 p_t=\sum_{\substack{d=uv,\ u\mid t\\ B^{53.3}< d\le B^{55.99}}}
 \frac{\mu(v)u}{\varphi(uv)}
 \int\psi(y)a_{uv}(y)\mathrm e(-yt/T)\,dy. \qquad (1)
```

对 $t\ne0$ 用 $\mathcal D(|t|)$ 检查是否有约数落在 $[B^{22},B^{26}]$，在零点置零。纸面结论为

```math
 \boxed{\mathcal A(S(\mathcal D p))\ll B^{-0.1}.} \qquad (2)
```

所以在上轮的窗外余项中，可以将 $v_-$ 换成

```math
 (v_- - p)+(1-\mathcal D)p
```

而只付 (2) 的误差。第一项在新窗内部留下分子差，第二项只留下 $t=ux$ 无窗口约数的整除项，因而 $u$ 和 $|x|$ 各自也没有这种约数。这里筛的是整数指标 $t$，没有断言只要分母 $d$ 有窗口约数就能扣掉整个分母。

## 局部系数的分离

先证一个有限恒等式。若 $G$ 是定义于非负整数的复值函数， $G(0)=1$， $|G(i)|\le C(1+i)^C$，写

```math
 F(a,b)=G(a+b)-G(a)G(b).
```

在两条坐标轴上 $F=0$。取两组独立的等概率正负号 $\epsilon_i,\eta_i$， $i\ge1$，只须取到所用最大指数。令 $X_0=Y_0=1$，对正指标置

```math
 X_a=G(a)+\sum_{1\le i\le a} F(a,i)\epsilon_i+\eta_a,\qquad
 Y_b=G(b)+\epsilon_b+\sum_{1\le i< b} F(i,b)\eta_i .
```

于是 $\mathbb E(X_aY_b)=G(a+b)$。当 $b\le a$ 时第一组符号给出交叉项，当 $a< b$ 时由第二组给出。 $X_a,Y_b$ 各自只花本侧指标的固定多项式，零指标没有损失。若某个素数处 $G(0)$ 未必为一，则改用 $F(a,b)=G(a+b)$，删去两个常数项 $G(a),G(b)$，求和下端改为零，连零指标也按公式定义。这时零指标花固定常数。

因此，对积性权在 $u=u_1u_2$ 上分离，可对每个素数用独立符号后相乘。只须允许例外素数都整除一个给定的 $v$，各处多项式界一致。在两侧分别只付 $\tau(u_i)^{O(1)} C_1^{\omega(u_i v)}=B^{o(1)}$。这在素数幂被切开时仍是等式。

## 从三重和得到这样的系数

对固定 $y$， $|y|\le2$，令 $W_y(z)=\prod V_i(z_i)\mathrm e(yz_1z_2z_3)$。取 $s_i=1+1/\log B+\mathrm i \xi_i$。在三个正坐标上用梅林反演，即对 $\log z_i$ 作傅里叶反演。于是 $a_d(y)$ 是

```math
 \frac{\prod H_i^{s_i}}{T}\,\widehat W_y(s)
 \prod_i\zeta(s_i)\, A_d(s)
```

对 $d^3\xi/(2\pi)^3$ 的积分，其中 $\widehat W_y(s)=\int W_y(z)\prod_i (z_i^{s_i}\thinspace dz_i/z_i)$，积性系数为

```math
 A_{p^e}(s)=\prod_i(1-p^{-s_i})
 \sum_{a_1,a_2,a_3\ge0} R_{p^e}(p^{a_1+a_2+a_3})\prod_i p^{-s_i a_i}.
```

各级数绝对收敛。写 $m=\sum a_i$，则 $e\ge1$ 时

```math
 R_{p^e}(p^m)=p^e{\bf1}_{m\ge e}-p^{e-1}{\bf1}_{m\ge e-1}.
```

因 $\sum_{m\ge k}(m+1)^2p^{-m}\ll (k+1)^2p^{-k}$，局部系数为 $O((1+e)^2)$，零次为一。积分中的其余系数有一致可积的快速衰减包络乘对数幂。这里 $\prod H_i^{\Re s_i}/T$ 有界，三个 $\zeta$ 各至多花 $O(\log B)$，仅用绝对收敛。

固定 $v$ 后，式 (1) 中算术系数为

```math
 \frac{\mu(v)}{v}\frac{uv}{\varphi(uv)} A_{uv}(s).
```

只需考虑平方自由 $v$。素数处所用 $G(a)$ 是 $p^e A_{p^e}(s)/\varphi(p^e)$， $e=a+{\bf1}_{p\mid v}$。故可按上一节分离。直接用五个素数 $2,3,5,7,11$，将 $p^{-s_i}$ 分别代为 $1/(p+1),1/(p+2),1/(p+4)$，比较截到局部指数的几何分布与两个尾和，再核对两组三角求和。 $0\le a,b\le5$，两种 $p\mid v$ 情况共 360 组，有理数计算相符。

## 把窗口约数留在内侧

为同时处理逐模参数，先对 (1) 的积分整体处理。各固定阶 $a_d^{(i)}(y)\ll B^{o(1)}$，可直接用上面的反演。故对 $|t|>TB^{0.001}$ 的尾部按任意阶分部积分即可。 $t\ne0$ 时 (1) 中先按 $u\mid t$ 再合计 $1/v$，只有约数及对数损失。 $t=0$ 被小模核删去。 $q\mid t$ 时大素数核为 $1/q$，故这部分对每个模数除以 $qj$ 后至多花

```math
 B^{o(1)}TB^{0.001}/(q^2 j)\ll B^{-68}.
```

其余正负分开，符号放入 $b$。在整合 $y$ 前写

```math
 L_s(z)=\int\psi(y)\widehat W_y(s)\mathrm e(-yz)\,dy .
```

由分部积分，上确界及对 $z$ 的总变差均受相同类型的快速衰减包络控制。换成 $L_s(\pm |t|/T)$ 时总变差不增。因此逐模对 $|t|$ 分部求和只需任意逐模端点，不能在未积分时按 $|t|$ 对每个 $y$ 分别付变差。

固定 $v,s$，写 $|t|=u|x|$。在这两个坐标上使用第 302 轮的唯一选择，第三坐标固定为一。让 $l$ 为选出的窗口约数，余下乘积为 $m$。把 $u$ 的因子按归入 $m,l$ 分成 $u_1,u_2$，对每组固定的独立符号，算术权已分到这两侧。 $uv$ 的区间及 $|t|$ 的端点都只比较两侧的正乘积，用该轮的有限秩排序和傅里叶展开精确分离。可先固定 $u,|x|$ 的共同倍比盒，仅留有项的盒，其上端点乘积至多 $4B^{112.0011}< B^{112.02}$。于是合并到 $m,l$ 的表示数仍为约数级，且外权不依赖 $j$。

[第 301 轮式 (2)](301-mixed-moduli.md)给出 $qJ^2 B^{-0.15}$ 的界，另有 $B^{o(1)}$ 损失。对符号取期望、对 $\xi$ 积分、合计 $1/v$ 及第 451 轮的全部权，即得 (2)。下一步检查无窗口约数的 $u$ 可否利用它与光滑权之间的其他分解。

[SplitFactors.lean](../lean/SplitFactors.lean) 的 `B33.bsfzx_pair`、`B33.bsfzx_axes`、`B33.bsfzx_local`、`B33.bsfzx_scale`、`B33.bsfzx_support` 核验两组三角系数的内积、坐标轴、局部幂、整除系数和长度预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SplitFactors.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
