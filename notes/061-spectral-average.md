# 在谱平均中保留大移位

**第 61 轮，2026-12-14。** [第 56 轮](056-inner-divisors.md)的一个损失来自固定大整数 $z$ 的特征值。对单个形式先取逐点界，平方后须付 $z^{7/32}$。下面在完成求和后的短端使用四次矩。若模数的水平接近 $\sqrt z$，且两段长度合适，这部分的平方损失可以降到接近 $z^{7/64}$。给出独立的纸面估计，下一步再代回原和。

## 一个双线性估计

设 $r,s,z$ 为正整数， $(r,s)=1$。写 $F=rs,\ G=(F,z)$，取 $M,N\ge1$， $X>0$， $\theta=7/32$。用 $m\sim M$ 表示 $M/2 < m\le M$，允许把最后的区间截短。设 $|\alpha_m|\le1$， $\beta_\nu$ 为任意复数。光滑函数 $\phi$ 支持在 $x\asymp X$ 的正区间，满足 $|\phi^{(j)}(x)|\ll_j X^{-j}$。记 $S(a,b;c)$ 为标准克洛斯特曼和。对任一符号，令

```math
\mathcal K=\sum_{m\sim M}\sum_{\nu\sim N}\alpha_m\beta_\nu
\sum_{\substack{w\ge1\\(w,r)=1}}
\frac{S(m,\pm z\nu\bar r;sw)}{sw\sqrt r}
\phi\left(\frac{4\pi\sqrt{mz\nu}}{sw\sqrt r}\right),
\qquad \bar r r\equiv1\bmod sw .
```

对任意固定 $\epsilon>0$，置 $P=2FzMN(X+X^{-1})$，则

```math
\begin{aligned}
|\mathcal K|&\ll_\epsilon P^\epsilon(1+X)^3
\max(1,X^{-\theta})\sqrt M\,\Vert\beta\Vert_2\,\mathcal P,\\ \mathcal P&=
\left(1+\frac{M^2}{F}\right)^{1/4}
\left[z^\theta\left(1+\frac{\sqrt{Gz}}F\right)\right]^{1/4}
\left(1+\frac{GN}{F}\right)^{1/2}.
\qquad (1)
\end{aligned}
```

若 $M^2,N\le F$ 且 $G=1$，则 $\mathcal P^2\ll z^{\theta/2}(1+\sqrt z/F)^{1/2}$。这里没有对 $z$ 求平均。下文写 $\ll_{\ast}$ 时容许任意小次幂 $(PK)^\epsilon$ 的损失， $K\ge1$ 为谱参数的上界。

## 谱公式和归一化

用主特征，水平为 $F$。在无穷远取恒等矩阵，另一端取

```math
W_r=\frac1{\sqrt r}\begin{pmatrix}r&b\\rs&r\delta\end{pmatrix},
\qquad r\delta-sb=1 .
```

这是尖点 $1/s$ 的 Atkin–Lehner 缩放矩阵。把 $\Gamma_0(F)W_r$ 的元素写成

```math
r^{-1/2}\begin{pmatrix}rA&B\\ rsw&rD\end{pmatrix},
```

条件恰为 $rAD-Bsw=1$，反乘 $W_r^{-1}$ 即可验证。两侧平移使 $A,D$ 取模 $sw$，且 $D\equiv\overline{rA}\bmod sw$。因此模数为 $sw\sqrt r$，两尖点间的和就是 (1) 中的和。换用相反的尖点顺序时也可用 $S(u,v;c)=S(v,u;c)$。

采用 [Pascadi 第 3 节的命题 E 及引理 D、G、H](https://arxiv.org/pdf/2404.04239#page=14) 的 Kuznetsov 公式、贝塞尔变换界、单指标估计与谱大筛。把谱测度中的归一化因子平均分给两端。记无穷远的归一化系数为 $c_f(n)$。例如 Maass 形式取该文式 (3.26) 中的 $\rho_f(n)/\sqrt{\cosh(\pi\kappa_f)}$，连续谱用包含 $n^{it}$ 相位的系数，按标准谱测度积分。以下用 $\sum_f$ 同时表示离散求和或连续积分，并限于谱参数绝对值或全纯权不超过 $K$。无穷远处的两项输入为

```math
\begin{aligned}
\sum_f |c_f(v)|^2&\ll_{\ast} K^2+\frac{\sqrt{(v,F)v}}F,\\ \sum_f\left|\sum_{v\le V} b_v c_f(v)\right|^2
&\ll_{\ast} (K^2+V/F)\sum_{v\le V}|b_v|^2.
\qquad (2)
\end{aligned}
```

这里 $v,V$ 至多为 $P$ 的固定次幂。第二式由倍比切分得到，包含小特征值。另见 [Topaçoğulları 引理 2.8、2.9](https://arxiv.org/pdf/1506.02608#page=10)。在无穷远处宽度归一化参数为 $1/F$。

## 固定旧形式的缩放

用 [Assing、Blomer、Li 第 3 节式 (3.3)](https://arxiv.org/pdf/2005.13915#page=8) 的旧空间正交基。令 $f$ 是水平 $L\mid F$ 的新形式，按水平 $F$ 归一化。对 $d\mid F/L$，令 $f_d$ 为相应的单位范数缩放，权零时就是 $f(d\cdot)$。在无穷远有

```math
c_{f_d}(v)=\mathbf1_{d\mid v}\sqrt d\,c_f(1)\lambda_f(v/d).
\qquad (3)
```

每个基向量是这些缩放的线性组合，系数 $\ll_{\ast}1$，每一层和每一组缩放的个数均为约数级。对固定 $L,d$，不同新形式的 $f_d$ 互相正交，故 (2) 可通过补成正交基用于这组向量。特别地可取 $d=1$。这样所有大筛都在水平 $F$ 上使用。

在 Maass 尖点谱中，第二端的缩放也可换回无穷远。分解 $L=L_rL_s,\ d=d_rd_s$，下标表示素因子分别来自 $r,s$。令 $e=d_s r/(d_r L_r)$，则 $e\mid F/L$，且

```math
\begin{pmatrix}d&0\\0&1\end{pmatrix}
\begin{pmatrix}r&b\\rs&r\delta\end{pmatrix}
=d_r
\begin{pmatrix}d_r L_r&d_s b\\s L_r/d_s&r\delta/d_r\end{pmatrix}
\begin{pmatrix}e&0\\0&1\end{pmatrix}.
```

中间矩阵行列式为 $L_r$，左下角是 $L$ 的倍数，两对角元均为 $L_r$ 的倍数。它代表水平 $L$ 的 Atkin–Lehner 算子。主特征新形式在此算子下只乘模长一的常数，参见[同文引理 3.1 的矩阵分解](https://arxiv.org/pdf/2005.13915#page=9)。故两端可各用 (3)，分别记缩放为 $d,e$，允许二者来自不同的展开项。负指标只带奇偶性符号。

## 大移位端如何恢复短指标

固定 $L,d,e$。以 $w_f=|c_f(1)|^2$ 为权。设 $e_0=(e,z),\ e'=e/e_0,\ z'=z/e_0$。由 $e\mid z\nu$ 得 $\nu=e'u$。在新形式上对 Hecke 关系作莫比乌斯反演，

```math
\lambda_f(z'u)=
\sum_{\substack{b_0\mid(z',u)\\(b_0,L)=1}}
\mu(b_0)\lambda_f(z'/b_0)\lambda_f(u/b_0).
```

固定 $b_0\mid z'$，置 $a=z'/b_0$。第二端除去 $c_f(1)$ 后，在该项中为 $\lambda_f(a) B_f$ 乘一个符号，其中

```math
B_f=\sqrt e\sum_{v}\beta_{e'b_0v}\lambda_f(v).
```

系数在原区间外视为零。用 (3) 把 $c_f(1)B_f$ 写成 $f_e$ 的系数和。新指标为 $ev=e_0\nu/b_0\le GN$，而 $v\mapsto e'b_0v$ 单射。由 (2) 有

```math
\sum_f w_f|B_f|^2\ll_{\ast} (K^2+GN/F)\Vert\beta\Vert_2^2 .
\qquad (4)
```

只用到了 $e_0\le G$。即使 $z$ 在某个坏素数上有很高的赋值，这里也没有把该素数在 $z$ 中的整次幂并入指标。

## 两个四次矩

由 [Kim–Sarnak 指数及其有限位置版本](https://arxiv.org/pdf/2309.08522#page=7)， $|\lambda_f(a)|\ll_{\ast} a^{7/64}$。对四个因子中的两个用这个界，另两个用 (2) 的单指标估计。因 $a\mid z$，

```math
\sum_f w_f|\lambda_f(a)|^4
\ll_{\ast} z^\theta\left(K^2+\frac{\sqrt{Gz}}F\right).
\qquad (5)
```

第一端令 $B=M/d$， $A_f=\sqrt d\sum_{u\sim B}\alpha_{du}\lambda_f(u)$。只需考虑 $B\ge1$。用 Hecke 关系展开

```math
A_f^2=d\sum_{k\le B^2} t_k\lambda_f(k),\qquad
t_k=\sum_{uv=k}\sum_{\substack{gu,gv\sim B\\(g,L)=1}}
\alpha_{dgu}\alpha_{dgv}.
```

给定 $u,v$，有 $g\le B/\max(u,v)\le B/\sqrt k$。因此 $|t_k|\le\tau(k)B/\sqrt k$， $\sum_k|t_k|^2\ll_{\ast} B^2$。再次用 (2)，得到

```math
\sum_f w_f|A_f|^4\ll_{\ast} d^2(K^2+B^2/F)B^2
\le M^2(K^2+M^2/F)
\qquad (6)
```

其中最后一个不等式作用在略去任意小次幂损失后的表达式上。对 $A_f,\lambda_f(a),B_f$ 用指数 $4,4,2$ 的 Hölder 不等式，(4) 至 (6) 给出不含贝塞尔变换的绝对值和上界

```math
\ll_{\ast} K^2\sqrt M\,\Vert\beta\Vert_2\,\mathcal P .
\qquad (7)
```

这里先在每个形式内部求 $m,\nu$ 的和，再对形式取绝对值。导出 (7) 不需要任何关于单个形式首系数的下界。

## 全纯谱、连续谱和变换

在全纯谱与连续谱中先分别对两端用柯西。由于 $W_r$ 是等距算子，第二端的平方和也能用无穷远处的基计算。连续谱中这一步可在每个实谱参数上作酉变换。用 [Young 第 8.5 节](https://arxiv.org/pdf/1710.03624#page=26) 的正交化以及[第 10 节](https://arxiv.org/pdf/1710.03624#page=30) 的归一化，原始 Eisenstein 新向量也满足 (3) 和相同的 Hecke 关系。这里用含标准指标相位的归一化，负指标的符号取决于特征奇偶性。另见 [Assing、Blomer、Li 第 10 至 11 页](https://arxiv.org/pdf/2005.13915#page=10)。两种谱均有 $|\lambda_f(a)|\ll_{\ast} 1$，前者用 Deligne，后者用两个酉特征的除数和。于是第二端由 (4) 即可，第一端直接用 (2)，其平方和 $\ll_{\ast} M(K^2+M/F)$。这也给出 (7)，没有对移位和水平另加互素条件。

最后按引理 D 处理变换。小特征值只须 $K=1$，变换损失为 $O(\max(1,X^{-\theta}))$。严格说，在谱参数趋于零时也可多计 $1+|\log X|$，由 $P^\epsilon$ 吸收。实谱及全纯权在 $K\le 2(1+X)$ 的部分用对数界，更高的倍比段用 $O(K^{-5/2}+XK^{-3})$。与 (7) 相乘后可求和，得到 (1)。

## 核验范围

[SpectralAverage.lean](../lean/SpectralAverage.lean) 的 `B33.spectral_holder` 核验有限实数带权 Hölder 不等式，`B33.hecke_product_length` 和 `B33.old_index` 核验合乘长度和缩放后的指标等式，`B33.scale_cusp` 与 `B33.old_cusp` 核验两个矩阵的行列式及分解。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SpectralAverage.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。谱理论和估计 (1) 未形式化。将它用于第 56 轮还要控制小差值处的变换损失，完整命题仍未证。
