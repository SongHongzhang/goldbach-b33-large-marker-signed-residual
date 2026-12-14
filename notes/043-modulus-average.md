# 在平方后保留两个标记的平均

**第 43 轮，2026-12-14。** [第 12 轮](012-two-short-divisors.md)有两条限制，分别来自对角和非对角。现在可以去掉非对角给出的整条限制 $pq^{5/2}\le n^{27/16-\delta}$。关键是在平方前给素因子分色，在平方后把两个标记一起放宽到整数。这样可以直接使用含大参数的模数平均估计。

## 逐行结论

设 $U=\lfloor n^{1/16}\rfloor$， $B=\lfloor n^{1/3}\rfloor$， $X=n^{7/16}$， $0 < \delta < 1/8$ 固定。给定任意一组模长至多一的复数 $b_{i,j}$，定义

```math
\begin{aligned}
A_{pq}(b)&=\sum_{\substack{pu+qv=n\\u,v>B}}
\sum_{\substack{i\mid u,\ j\mid v\\i,j\le U}} b_{i,j},\\ K(b)&=\sum_{\substack{i,j\le U\\(i,j)\mid n}} b_{i,j}\frac{(i,j)}{ij}.
\end{aligned}
```

对每个充分大的整数 $n$，在素数对上有纸面估计

```math
\sum_{\substack{p>q>X\\pq\le n^{1-\delta}}}
\left|A_{pq}(b)-\frac{nK(b)}{pq}\right|
\ll_\delta n^{1-c(\delta)},\qquad c(\delta)>0 .
\qquad (1)
```

行内权 $b$ 可以依赖于 $n$，同一组权用于所有行。行外仍可乘任意有界的联合权。取 $b_{i,j}=\mu(i)\mu(j)$，由[第 5 轮](005-kernel-decay.md)可再消去完整密度，得到任意次对数节省。这包括[第 42 轮](042-free-cofactor.md)的整块矩形。式 (1) 没有覆盖 $pq$ 接近或超过 $n$ 的情形。

## 平方之前先分色

乘以任意 $|\omega_{pq}|\le1$ 后求和，最后选取相位。按第 12 轮的做法去掉商的下端点，因 $p,q\le n^{9/16}$，总误差 $\ll n^{9/16+1/3+o(1)}$。原除数改记为 $gd,gj$，其中 $g\mid n$ 是最大公因子， $z=n/g$。用[第 7 轮式 (4)](007-dense-rectangle.md)的平滑与泊松求和，端点宽度 $n^{-\eta}$， $\eta>0$ 稍后选取。计数和积分的端点代价均为 $O(n^{1-\eta+o(1)})$。零频恢复比较项。

记 $P,Q,D,J$ 为 $p,q,d,j$ 的倍比尺度。令 $H=PQDJ/z$， $T=Hn^{2\eta}$，尾部按第 7 轮任意次分部积分，只需 $1\le |h|\le T$。如 $T < 1$ 则跳过。相应的非零频块为

```math
\frac1H\sum_{p,q}\omega_{pq}
\sum_{\substack{d,j,h\\(d,j)=1}}
 b_{gd,gj}\frac{PQDJ}{pqdj}
 \widehat\psi\left(\frac{hz}{pqdj}\right)
 e_{qj}\left(zh\overline{dp}\right).
\qquad (2)
```

这里 $e_v(t)=\exp(2\pi i t/v)$，横线取模逆。所有素数对的限制都放在 $\omega$ 内。

给不超过 $U$ 的各个素数独立等概率染成红或蓝。令 $R(d)$ 在 $d$ 的不同素因子全红时等于 $2^{\omega(d)}$，其余为零，此处 $\omega(d)$ 计不同素因子。类似地定义全蓝权 $S(j)$。若 $d,j$ 共享素因子，则两权之积为零。否则恰有比例 $2^{-\omega(d)-\omega(j)}$ 的染色满足两个要求，包括空素因子集。因此

```math
\mathbb E[R(d)S(j)]=\mathbf1_{(d,j)=1},
\qquad R(d)S(j)\le\tau(d)\tau(j).
```

在 (2) 先用这个平均，再逐个染色估计。固定染色后，任何两个内项都满足 $(d_1d_2,j_1j_2)=1$。这同时处理了两个交叉公因子。

## 两个光滑外变量

在 $(p,q)$ 上用柯西。内和模平方非负，用固定的非负光滑函数上界覆盖两个倍比段，分别将 $p,q$ 放宽为整数 $x,y$。每个内项附带条件 $(dx,jy)=1$，原行的每个非零项都满足它。将所得加权平方和记为 $\mathcal E$。要使 (2) 除以 $n$ 后有幂次节省，只要 $\mathcal E$ 比 $n^2H^2/(PQ)$ 小一个幂次。

展开平方。令

```math
r=d_1d_2,\quad s=j_1j_2,\quad
\Delta=h_1j_2d_2-h_2j_1d_1.
```

单位条件合起来恰为 $(rx,sy)=1$。由[第 12 轮式 (5)](012-two-short-divisors.md)，相位差是

```math
e_{sy}\left(z\Delta\,\overline{rx}\right).
\qquad (3)
```

对角 $\Delta=0$ 按三因子等积计数，贡献 $\ll PQDJT n^{o(1)}$。与所需尺度之比至多 $n^{2\eta+o(1)}PQ/(gn)$，满足要求。

若 $d$ 或 $j$ 的段只含一，直接沿用第 12 轮的逐模估计即可。这里把一单独成段，其余都至少为二。其余段中将 $r,s$ 再分到 $(R_0,2R_0],(S_0,2S_0]$，其中 $R_0,S_0\ge1$，分别与 $D^2,J^2$ 同阶。以下只计 $\Delta\ne0$。

## 保留模数平均

先分离振幅。以 $w=PQ/(xy)$ 为一个实变量，在实际范围外乘光滑截断并取固定周期。两项振幅之积的第 $k$ 阶导数为 $O_k(n^{2k\eta})$，因为 $|h_i|z/(PQd_ij_i)\ll n^{2\eta}$，且 $\widehat\psi$ 的各阶导数由固定区间上的矩控制。将傅里叶展开截在 $n^{3\eta}$，尾部可任意幂次小。每个系数有界，可放在内项上。余下的指数因子与两侧光滑上界合并， $x,y$ 的混合导数满足

```math
|\partial_x^i\partial_y^j W(x,y)|
\ll_{i,j} P^{-i}Q^{-j}n^{3\eta(i+j)} .
```

用有限个光滑分片使每个支集严格落在相应的开倍比段内。对 $\Delta$ 分正负，将内系数按 $(|\Delta|,r,s)$ 合并为 $b'_{\nu,r,s}$， $\nu\le N\asymp TDJ$。固定 $r,s$ 只有 $n^{o(1)}$ 种分解。再固定 $h_1$，带符号的 $\Delta$ 唯一决定 $h_2$。由最大重数乘总项数，

```math
\|b'\|_2^2\ll n^{o(1)}(DJT)^2 T .
\qquad (4)
```

对 (3) 用 [Lichtman 定理 1.8，式 (1.8) 至 (1.9)](https://arxiv.org/pdf/2309.08522#page=5)。两个光滑变量按原文顺序为 $y,x$，尺度为 $Q,P$，模条件取 $q_0=1$。其余变量为 $\nu,r,s$，大参数为 $\pm z$。负号也可用共轭处理。定理所需的 $(r,s)=1$ 已由分色给出。对其余实变量补上在支集取一的光滑截断， $\nu$ 从 $1$ 到 $N$ 可用两个端点截断。取定理中的 $\varepsilon_0$ 足够小，再取 $3\eta < 7\varepsilon_0/16$，上述导数符合要求。

在定理的第一组和中，对每个 $m\mid z^\infty,\ m\le 2N$，抽取下标为 $m$ 的倍数的子序列，平方范数不增。这样的 $m$ 只有 $n^{o(1)}$ 个。事实上对每个固定 $0 < \lambda < 1$，个数至多

```math
(2N)^\lambda\prod_{\ell\mid z,\ \ell\ {\rm prime}}(1-\ell^{-\lambda})^{-1}.
```

乘积的对数至多 $O_\lambda((1+\log n)^{1-\lambda})$，用前 $O(\log n)$ 个正整数代替不同素因子即可。令 $\lambda$ 任意小。故可以统一用 $(2zN)^{7/32}$ 控制大参数代价。

## 检查三个指数

以下用 $\alpha,\beta,d,j,g_0$ 依次表示 $P,Q,D,J,g$ 的以 $n$ 为底的对数，忽略 $O(1/\log n)$。取 $\theta=7/32$，并记

```math
\begin{aligned}
w&=\alpha+\beta,\quad u=d+j,\quad h=w+u+g_0-1,\\ v&=u+h,\quad m=\max(v,2u),\\ E&=2u+3h-(4+4h-2w).
\end{aligned}
```

这里 $h,v$ 是 $H,N$ 的指数，暂不计平滑损失。 $E$ 是 (4) 的指数减去所需尺度的平方指数。利用 $\alpha\ge\beta\ge7/16$， $w\le1$， $0\le d,j\le1/16-g_0$，将定理的三组代价换算到同一尺度，得到

```math
\begin{aligned}
E+\theta(1-g_0+v)+
\max\big(\beta+2j+m+\alpha+2d,\ 1-g_0+v+2u\big)
&\le-13/128,\\ E+\beta+2j+2\theta(w+d)+(1-\theta)m
+(1-2\theta)(\alpha+2d)
&\le-13/128,\\ E+2\alpha+v+2d&\le-3/8 .
\end{aligned}
\qquad (5)
```

第一行的最大值来自两种长度项，第二行为例外谱项，第三行为尾项。三行均可按 $v\le2u$ 和 $v\ge2u$ 直接作线性比较。比如第一行用 $m\le2u+g_0$ 后至多为 $2w+5u-3+\theta(w+2u)$。单独成段的一则用第 12 轮式 (7)，其中第三项指数 $\alpha+5\beta/2+2d+3j-2\le-1/16$，前两项由 $w\le1-\delta$ 和 $\beta\ge7/16$ 控制。

(5) 已经比较了平方。取足够小的 $\varepsilon,\varepsilon_0$ 吸收定理的任意小幂损失，再取足够小的 $\eta$ 吸收傅里叶截断、平滑及对角的损失，要求 $2\eta < \delta$。按 $g\mid n$ 和各段求和仅损失 $n^{o(1)}$。取回染色平均并选行相位，即得 (1)。

## 严格核验范围

[ModulusAverage.lean](../lean/ModulusAverage.lean) 的 `B33.red_blue_count` 核验分色数，`B33.delta_fiber` 核验第二个频率的唯一性，`B33.spectral_budget` 和 `B33.singleton_short` 核验 (5) 和单点短段的指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ModulusAverage.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。模数平均定理是外部解析输入，未在 Lean 中证明。下一步把不同公因子一起放入平方，检验对角能否只花对数幂，从而将固定的幂次间隔缩到对数间隔。
