# 把旧形式的缩放分给两个平方和

**第 84 轮，2026-12-15。** [第 66 轮](066-product-spectrum.md)把两端合乘后，大筛的指标上界为 $GMN$。将同一个缩放分开使用，能把这个上界降到 $MN$。对于下一步的双自由变量求和，只需两端系数有界。这里保留第二端的二范数，以便也能处理有重数的差值。以下为纸面推导。

## 估计

完全沿用[第 61 轮](061-spectral-average.md)式 (1) 的记号和假设， $F=rs,\ G=(F,z)$， $|\alpha_m|\le1$， $\beta_\nu$ 任意。两种符号均有

```math
\begin{aligned}
|\mathcal K|&\ll_\epsilon P^\epsilon(1+X)^3
\max(1,X^{-7/32})\sqrt M\,\Vert\beta\Vert_2\,\mathcal Q,\\ \mathcal Q&=\left(1+\frac{MN}F\right)^{1/2}
\left(1+\frac{\sqrt{Gz}}F\right)^{1/2}.
\end{aligned}
\qquad (1)
```

特别地，由 $(M-N)^2\ge0$，第一个平方根至多为 $(1+M^2/F)^{1/4}(1+N^2/F)^{1/4}$。若两端系数模长都不超过一，则 $\sqrt M\Vert\beta\Vert_2\le\sqrt{MN}$。只有单指标估计还含公因子 $G$。

## 为什么两个缩放可以分开

使用[谱公式及两项大筛输入](https://arxiv.org/pdf/2404.04239#page=17)，记号见第 61 轮式 (2)、(3)。谱参数截在 $K\ge1$， $\ll_\ast$ 允许 $(PK)^\epsilon$。先看 Maass 尖点谱。固定新水平 $L\mid F$ 和两端的缩放 $d,e\mid F/L$，第二端已用 Atkin–Lehner 变换移回无穷远。按[旧空间正交化式 (3.3)](https://arxiv.org/pdf/2005.13915#page=8)展开，系数可在每个谱项外取绝对值。固定任一 $D\mid F/L$，不同新形式的 $f_D$ 构成正交系。每次估计非负平方和时，都可以独立选择 $D$ 并补成水平 $F$ 的正交基。

写 $e_0=(e,z),\ e'=e/e_0$。由 $e\mid z\nu$ 知 $e'\mid\nu$。按第 61 轮反演，固定 $b\mid z/e_0$ 且 $(b,L)=1$，令 $a=z/(e_0b)$。去掉模长至多一的因子后，需合计 $w_f|A_f B_f\lambda_f(a)|$，其中

```math
w_f=|c_f(1)|^2,\quad
A_f=\sqrt d\sum_i\alpha_{di}\lambda_f(i),\quad
B_f=\sqrt e\sum_j\beta_{e'bj}\lambda_f(j).
```

主特征下特征值为实数，共轭可放在权上。合乘得

```math
A_f B_f=\sqrt{de}\sum_l t_l\lambda_f(l),\qquad
t_l=\sum_{uv=l}\sum_{(g,L)=1}\alpha_{dgu}\beta_{e'bgv}.
```

在 $p\mid L$ 处局部系数按幂次相乘，反演的 $b$ 和合乘的 $g$ 都不取该素因子。仅整除 $F$ 而不整除 $L$ 的素数仍用未分歧关系。没有附加 $(z,F)=1$ 的假设。

令 $U=M/d,\ V=N/(e'b)$，只看二者都至少为一的情形。先在 $uv=l$ 上用约数界和柯西，再在 $g$ 上用柯西，得

```math
\sum_l|t_l|^2\ll_\ast
\left(\sum_{gu\le U}|\alpha_{dgu}|^2\right)
\left(\sum_{gv\le V}|\beta_{e'bgv}|^2\right)
\ll_\ast U\Vert\beta\Vert_2^2.
```

最后一步只计每个乘积的约数个表示。现在 $e'l\le e'UV=MN/(db)$。由 $c_{f_D}(Dj)=\sqrt D c_f(1)\lambda_f(j)$，

```math
c_f(1)A_f B_f=\sqrt{de_0}\sum_l t_l c_{f_{e'}}(e'l),
\qquad
\sqrt{e_0}\,c_f(1)\lambda_f(a)=c_{f_{e_0}}(z/b).
```

两边使用的向量各自合法，即使 $(e_0,e')>1$。分别用谱大筛和单指标界，

```math
\begin{aligned}
\sum_f w_f|A_f B_f|^2&\ll_\ast e_0 M(K^2+MN/F)\Vert\beta\Vert_2^2,\\ e_0\sum_f w_f|\lambda_f(a)|^2&\ll_\ast K^2+\sqrt{Gz}/F.
\end{aligned}
```

因 $z/b\mid z$，第二行无需把 $e'$ 计入指标。两行用柯西合并， $e_0$ 抵消。若只需两端有界，也可按第 61 轮式 (6) 分别取四次矩，第二端上界为 $e^2V^2(K^2+V^2/F)$ 乘任意小次幂。由于 $eV=e_0N/b$，与上面第二行相配同样消去 $e_0$，得到本节开头的两个四次根。

## 全纯谱和连续谱

这两种谱只需按新水平分层作柯西。全纯谱用归一化缩放 $d^{k/2}f(d\cdot)$。连续谱用 [Young 式 (8.2) 至 (8.4)](https://arxiv.org/pdf/1710.03624#page=20) 和[式 (9.4)](https://arxiv.org/pdf/1710.03624#page=28)。主特征时，层由本原特征的导子 $\ell$ 决定， $L=\ell^2$。在固定尖点分母上对分子作特征正交，共轭配对连接相同特征，双线性配对连接互为共轭的特征。二者都保持导子，配对在该层的范数至多为一。Atkin–Lehner 算子翻转缩放的相应素数赋值，也保持该层。故异号情形也可先在各层对两端作柯西，再分别取正交基。采用含指标相位的归一化，参见[第 10 节](https://arxiv.org/pdf/1710.03624#page=30)和[旧形式的处理](https://arxiv.org/pdf/2005.13915#page=11)。

固定该层第二端的 $e,b$ 和第一端的 $d$。由 Deligne 界或两个酉特征的除数和， $|\lambda_f(a)|\ll_\ast1$。连续谱在 $p\mid\ell$ 处的正次幂系数为零。第二端用第 61 轮式 (4) 的证明，保留指标 $ev\le e_0N/b$。第一端将 $c_f(1)A_f$ 写成 $\sqrt{d/e_0}\sum_i\alpha_{di}c_{f_{e_0}}(e_0i)$。两端的平方和分别至多为

```math
\ll_\ast M(K^2/e_0+M/F),\qquad
\ll_\ast \Vert\beta\Vert_2^2(K^2+e_0N/F).
```

因 $1\le e_0\le F$，括号乘积至多 $4K^4(1+MN/F)$。这一处理无需对不同谱基里的单个系数逐项配对。所有层和缩放只需约数级求和。

最后按[贝塞尔变换界 D](https://arxiv.org/pdf/2404.04239#page=15)和第 61 轮合计谱参数。例外谱用 $K=1$，实谱和全纯谱在 $K>2(1+X)$ 的倍比段用 $K^{-5/2}+XK^{-3}$，其余用对数界。得到 (1)。固定 $\epsilon$ 和紧支集后，右侧隐常数可写为常数乘 $\phi(X\cdot)$ 的某个有限阶光滑半范数。也可直接对除以右侧各因子后的线性泛函族用一致有界原理，固定紧支集的光滑函数空间完备，每个原和只有有限项。

## 核验范围

[SplitSpectrum.lean](../lean/SplitSpectrum.lean) 核验有限和的两次柯西、指标恒等式、两个矩的合并以及与四次矩的比较。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SplitSpectrum.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。谱理论和式 (1) 未形式化。下一步对两个独立自由整数作完成求和，检查两次零频和硬截点。完整命题未证。
