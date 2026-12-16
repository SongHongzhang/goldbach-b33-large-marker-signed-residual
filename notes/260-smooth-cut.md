# 用最小公倍数截断，提出整个光滑部分

**第 260 轮，2026-12-16。** [上一轮](259-edge-removal.md)在最小素因子处配对。这次把所有不超过 $Y$ 的素因子连同重数一次提出。反演后的求和变量只含大于 $Y$ 的素因子。以下解析估计为纸面推导。

## 截点与结论

沿用上轮的 $L,U,B,D,R_0$ 和 $Y=\exp(L^\xi)$，其中 $0 < \xi < \delta < \eta/4$。记 $a=a(m)$ 为 $m$ 的最大 $Y$ 光滑约数，写 $m=al$。方括号在整数上表示最小公倍数，在权上表示反射和。取[第 249 轮](249-short-interpolation.md)的 $P=P^{-1},T,\beta$，直接定义

```math
V^\sharp(m)=\sum_{\substack{v\mid m\\ {[a,v]}\le D}}\beta_v(m),
\qquad R^\sharp=P-V^\sharp .
```

则逐个充分大的偶数有

```math
\boxed{\Re F(n)=[R^\sharp,R^\sharp]+o(n).}
\qquad (1)
```

若 $a=1$，余权与第 249 轮相同。若 $p>n/D$ 为 $m$ 的素因子，则 $R^\sharp(m)=0$。确实 $a\mid m/p$，所有通过截点的 $v$ 恰为 $m/p$ 的全部约数，故原插值仍成立。

若 $a>1$，以 $M$ 表示[第 258 轮](258-witness-weights.md)的带符号标记和，给定 $d\mid l$，令 $u=l/d$。则

```math
\begin{aligned}
A(m,ad)&=\sum_{\substack{j\mid u\\B < adj\le D}}
\log(u/j) C_{D/(adj)}(u/j),\\ R^\sharp(m)&=\sum_{\substack{d\mid l\\U/\mathrm{rad}(a) < d\le U}}
\mu(d) C_{U/d}(a)\big(M(m)-A(m,ad)\big).
\end{aligned}
\qquad (2)
```

这里 $\mathrm{rad}(a)$ 为不同素因子的乘积。允许 $ad>U$，也允许 $a>D$。新权在 $a$ 为素数时还原上轮的权。

## 为什么只剩 $a$ 的倍数

令 $f(r)=\mathbf1_{r\mid m}$。对正整数 $t$ 置

```math
g(t)=\sum_{\substack{r\le D\\t\mid r}}\mu(r/t) f(r).
```

对任意正整数 $q$，有 $\sum_{q\mid t,\ t\le D}g(t)=\mathbf1_{q\le D}f(q)$。因为固定 $r$ 后，若 $q\mid r$，中间的权和为 $\sum_{e\mid r/q}\mu(e)$，否则为空。取 $q=[a,v]$，利用 $a\mid m$，得到

```math
V^\sharp(m)=\sum_{\substack{t\le D\\a\mid t}}g(t)
\sum_{v\mid t}\beta_v(m)
=\sum_{\substack{t\mid m,\ a\mid t\\t\le D}}
T(m,t) C_{D/t}(m/t).
\qquad (3)
```

这一步仅需 $a\mid m$。现在用 $a>1$ 且 $a$ 光滑，故满足 $a\mid t$ 的 $t$ 不可能是低标记素数。写 $t=ah$，由 $(a,l)=1$ 得

```math
C_U(ah)=\sum_{d\mid h}\mu(d) C_{U/d}(a).
```

在 (3) 中先固定 $d$，再写 $h=dj$，所得正是 (2) 的 $A$ 部分。标记素数均超过 $U$，故 $P(m)=C_U(m)M(m)$，对 $h=l$ 用同一展开。若 $d\le U/\mathrm{rad}(a)$，全体平方自由约数都已包括，系数为零。这证明了 (2)。

## 一次截断光滑约数

取 $X=\exp(L^\xi(\log L)^2)$。用 $1/\log Y$ 次幂估计有

```math
\#\{m < n:a(m)>X\}\le n e^{-(\log L)^2}
\prod_{p\le Y}(1-p^{-1+1/\log Y})^{-1}
\ll n e^{-(\log L)^2}L^{O(1)}.
```

乘积中 $p$ 为素数，一次项由 $p^{1/\log Y}\le e$ 和素数倒数和控制，高次项一致可和。定义短除数和

```math
V_*(m)=
\sum_{\substack{A\mid m,\ A\le X\\ P^+(A)\le Y}}
\sum_{b\mid A}\mu(A/b)
\sum_{\substack{v\mid m\\ {[b,v]}\le D}}\beta_v(m)
=\sum_{e\mid m}\alpha_e(m),
\qquad e=[A,v].
```

约定 $P^+(1)=1$。当 $a(m)\le X$，交换 $A,b$ 的和，内层 $\sum_{b\mid A,\ A\mid a(m)}\mu(A/b)$ 只在 $b=a(m)$ 时为一，故 $V_*=V^\sharp$。这同时包括 $A/b$ 与 $b$ 不互素的情形。新旧权均受固定次对数幂、约数幂控制，依[第 8 轮](008-one-small-modulus.md)的矩估计与柯西，这一替换在下文各反射中的误差均有任意次对数节省。因 $A,b,v\mid e$，有

```math
\mathrm{BV}(\alpha_e)\ll L\tau(e)^5,\qquad
e\le DX\le D_1=\sqrt n\exp(-L^\delta/8).
```

## 同一个公因子同时决定前缀和密度

取 $\xi < \zeta < \zeta' < \delta$。对 $r\le\exp(L^\zeta)$，估计 $\rho_r(\alpha;m)=\sum_{r\mid e}\alpha_e(m)/e$。固定 $A,b$，按 $h=(A,v)$ 分层。因为 $b\mid A$，

```math
[b,v]\le D\iff v\le D\cdot(b,h)/b,\qquad
\frac1{[A,v]}=\frac h{Av}.
```

令 $s$ 为对所有 $\nu_p(r)>\nu_p(A)$ 的素数取 $p^{\nu_p(r)}$ 的乘积。则 $r\mid[A,v]$ 等价于 $s\mid v$。将精确公因子条件写成 $\sum_{j\mid A/h,\ hj\mid v}\mu(j)$。每项的模数为 $q=[s,hj]$。有 $q\mid rA$ 且 $r\mid[A,q]$，故由上轮式 (5) 得

```math
rh\le(r,A)q,\qquad q\le rX\le\exp(L^{\zeta'}).
```

对 $D/X\le D'\le D$，上轮式 (4) 的前缀证明仍给出

```math
\left|\sum_{\substack{v\le D'\\q\mid v}}\frac{\beta_v(m)}v\right|
\ll_N L^{-N}\frac{\tau(q)^2}q .
```

确实 $D'/(R_0 q)\ge\exp(L^\delta/2)$，且 $qU/R_0$ 有幂次节省。这里前缀固定为 $D\cdot(b,h)/b$，取整不改变不等式。合计 $b,h,j$，再用 $\tau(q)\le\tau(r)\tau(A)$，得

```math
|\rho_r(\alpha;m)|\ll_N
\frac{L^{-N}\tau(r)^2}r
\sum_{A\le X}\frac{\tau(A)^5(r,A)}A
\ll_N L^{32-N}\frac{\tau(r)^8}r .
\qquad (4)
```

末步按 $d\mid(r,A)$ 展开上界，写 $A=dk$，对 $k$ 用五次调和约数矩。任意增大 $N$ 即可。

## 双侧替换与删点

由第 259 轮末节的证明，把模数变差里的约数幂从四改为五，小分母中的幂从六改为八，得到对任意固定 $H>0$，

```math
[P,V^\sharp],\quad [V^\sharp,V^\sharp],\quad [T_1,V^\sharp]
\ll_H nL^{-H},
```

其中 $T_1$ 是[第 256 轮式 (1)](256-short-rows.md)的双线性权，常数也依赖其固定次数。具体地，混合项截去高约数模数后用[第 36 轮](036-multiple-projection.md)。自反射的取整项至多 $D_1^2 L^{O(1)}$，密度项用 (4) 和第 249 轮的尾界。对双线性项，[第 253 轮](253-conductor-reassembly.md)的截断误差改用六次约数幂，小导子用 (4)，中导子仍有 $\tau(f)^5\ll f^{1/2}$，大导子截断后只耗固定对数幂，使用 $D_1\sqrt n$ 的节省。最后换回 $V^\sharp$。这就由第 259 轮的 $[P,P]$ 公式给出 (1)。

按最大素因子 $p$ 分行时， $p\le Y$ 的点或有 $a>X$，或 $m\le X$，可忽略。写 $m=sp$，对 $p>Y$ 有 $a(m)=a(s)$，且 $[a,pd]=p[a,d]$。故 $p\nmid s$ 时对 $d\mid s$ 只多一个单调截点， $p\mid s$ 时逐点修正。短商同第 256 轮。其式 (2) 的行选择因此仍然有效。

在 $1 < a\le X$ 时，由 (2) 和 $\tau(a)\tau_3(l/d)\le\tau_3(m/d)$ 得

```math
|R^\sharp(m)|\ll L\sum_{\substack{uv=m\\U/X < v\le U}}\tau_3(u).
```

全体点仍有 $|R^\sharp|\ll L\tau_4(m)$。若取 $\xi=0.015,\delta=0.0155$，窗口数为 $L^{0.015+o(1)}$，故上轮保留的两类删点照旧成立。下一步用 (2) 只筛 $l$ 的素因子，检验能否放开对 $a$ 的素因子个数限制。仍需逐偶数控制剩余反射的下界。

## 严格核验范围

[SmoothCut.lean](../lean/SmoothCut.lean) 中 `B33.upper_interpolate`、`B33.lcm_cut` 核验反向莫比乌斯反演和任意函数的最小公倍数截断换序，即 (3) 所用的有限恒等式。按[第 1 轮环境](001-signed-overlap.md)，在 `lean` 目录内执行

```sh
export LEAN_PATH=.
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -o ShortInterpolation.olean ShortInterpolation.lean
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false SmoothCut.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。筛估计、反射界与原命题尚未形式化。
