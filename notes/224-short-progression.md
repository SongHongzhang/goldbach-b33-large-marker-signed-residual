# 任意公差的短等差段中，整个余项的例外数

**第 224 轮，2026-12-16。** 令 $F$ 为[原题](../README.md)的复数余项，也可以换成[第 222 轮](222-global-exception.md)允许固定个标记比较的 $G$。取包含在 $[N,2N]$ 中、共 $K\le N^{11/24}$ 项的等差数列 $\mathcal A$，公差 $D$ 为任意正整数。对任意固定 $A,\epsilon>0$，有纸面估计

```math
 \boxed{\displaystyle
 \#\{n\in\mathcal A: |F(n)|> N(\log N)^{-A}\}
 \ll_{A,\epsilon} N^\epsilon \max(N^{1/3},N^{3/64}K^{3/4}).}
 \qquad (1)
```

例如，至多 $N^{55/144}$ 项时，例外指数可取 $1/3+\epsilon$。至多 $N^{2/5}$ 项时为 $111/320+\epsilon$。在这些短段里，即使两个素数标记都到上端，也有了比全局估计更小的上界。给定单个偶数时仍无法决定符号。

## 同一积分域上分盒

写 $K=N^r$， $H=N^h$， $h=\max(1/3,3r/4+3/64)$。若 $K\le 10^3 H$，直接计数。以下 $DK\le 2N$，并用 $\lesssim$ 允许任意小的幂次损失。所需的三个比较为

```math
 1-2h\le h,\qquad r-h\le 13/48-(1-h)/3,\qquad r-h < 1/10 .
 \qquad (2)
```

照第 222 轮取素数 $10N\le P\le20N$，改取 $R=N^{1/3}$，令 $\mathfrak m$ 为圆周上满足 $\Vert d\alpha\Vert>2R/P$ 对所有 $1\le d\le R$ 成立的集合。范数为到最近整数的距离。

先分离标记比较，保留完整的短除数和，取出共同弧。按[第 4 轮](004-arc-approximation.md)式 (1)，分母截至 $n^{1/5}$ 时三项误差指数为 $119/120,19/24,35/48$，弧宽参数为 $2nR/P$。主项用[第 5 轮](005-kernel-decay.md)。其余弧的分母、半宽均在[第 6 轮](006-large-denominators.md)的允许范围内，既约分子仍全部保留。然后在 $\mathfrak m$ 上照第 222 轮向内分盒。对所有盒的自由商做该轮的内平滑，因 $qj\ll N^{35/48}$，端点损失仍可承受。相对盒宽和过渡宽度依次选成充分小的对数负幂，使所有逐点误差合计小于门槛一半。

固定盒内三个变量是素数标记 $q$、短除数 $j$ 和自由商 $\ell$。**先合并 $x=qj$**，故盒内多项式为

```math
 A_1(\alpha)=\sum_{x\asymp X} b_x\sum_\ell\psi(\ell/L)\mathrm e(x\ell\alpha),
 \quad M=XL\ll N,\quad X\ll N^{35/48},\quad L\gg N^{13/48}.
```

这里 $\mathrm e(t)=\exp(2\pi i t)$， $|b_x|\lesssim 1$， $\psi$ 支于 $[1/2,3]$，各固定阶导数至多为对数幂。由约数界与正交， $\int|A_1|^2\lesssim M$。若两侧固定盒中至少一侧 $X\le N/H$，则在 $\mathfrak m$ 上由第 222 轮式 (2) 得该侧上确界 $\lesssim N^{2/3}$。故乘积在 $\mathfrak m$ 上的全部傅里叶系数平方和 $\lesssim N^{1+4/3}\le N^2H$。

## 两边乘积尺度较大时

现在 $X>N/H$，从而 $L\ll H$。对每个 $\theta\in\mathbb R/\mathbb Z$ 证明

```math
 \int_{\mathfrak m\cap\{\Vert D\alpha-\theta\Vert\le1/K\}} |A_1(\alpha)|^2 d\alpha
 \lesssim NH/K.
 \qquad (3)
```

常数取上述倍比段的自然端点，使 $\ell\le 10H$，或相应增大平凡情形的常数。取既约 $c/d$， $1\le d\le H$， $|d\theta-c|\ll1/H$。下文分两种情况。

### 非共振中心

先设 $d\ge K/H$。

令 $B(t)=\sum b_x\mathrm e(xt)$， $g_\ell=(D,\ell)$。由按 $g\mid D$ 数倍数， $\sum_{\ell\asymp L}g_\ell\lesssim L$。带权柯西给出

```math
 |A_1(\alpha)|^2\lesssim L\sum_{\ell\asymp L}
 |B(\ell\alpha)|^2/g_\ell .
```

作代换 $t=\ell\alpha\bmod 1$。在 $\ell$ 个原像 $(t+i)/\ell$ 中，若一个落在积分域，必有 $\Vert Dt-\ell\theta\Vert\le \ell/K$。而 $Di\bmod\ell$ 落在长度 $2\ell/K < 1$ 的弧内，故至多一个整数类，至多 $g_\ell$ 个原像。它与权正好抵消，雅可比 $1/\ell$ 则抵消外面的 $L$。

对给定 $t$，还须 $\Vert Dt-\ell c/d\Vert\ll L/K+L/(dH)$。因 $(c,d)=1$，合格 $\ell$ 的个数至多

```math
 \ll (L/d+1)(1+dL/K+L/H)\ll LH/K.
```

展开后分别用 $K/H\le d\le H$， $K/H\ll L\ll H$。由 $\int|B|^2\lesssim X$ 得到 (3)。这部分可以放宽到整个逆像，无须用 $\mathfrak m$。

### 共振中心

现在 $d < K/H$。

逆像中每一点可写成 $\alpha=u/k+\beta$，其中 $u/k$ 为 $(c+id)/(dD)$ 约分后的结果。因此

```math
 k\mid dD,\quad dD\le 2N/H,\quad |\beta|\ll 1/(dDH).
```

对每个 $k$ 放宽到全部既约分子。只需约数种分母。令 $T=1+M/(dDH)$，则 $kT\ll N/H$。若 $M\le NH/K$，全圆正交已够。以下 $M>NH/K>N^{9/10}$。

固定 $k$，拆出 $a=(x,k)$， $b=(\ell,k/a)$， $s=k/(ab)$。剩余的 $x/a$ 与 $bs$ 互素， $\ell/b$ 与 $s$ 互素。以 $f\mid s$ 表示模 $s$ 的特征导子。令 $U=X/a$， $W=L/b$，对导子为 $f$ 的本原特征 $\chi$ 写

```math
 P_\chi(t)=\sum_{(v,bs)=1} b_{av}\chi(v)v^{it},
 \qquad Z_\chi(t)=\sum_{(w,s)=1}\psi(w/W)\chi(w)w^{it}.
```

空组略去。由第 6 轮式 (2) 的证明，对这些固定约数的平方积分上界为

```math
 \lesssim \frac{ab f}{s M}
 \sum_{\chi\bmod f}^{*}\int_{\mathcal I}|P_\chi(t)Z_\chi(t)|^2dt
 \qquad (4)
```

另加可忽略尾项。具体地，用 $x\ell/M$ 上的固定光滑截断分离 $\mathrm e(\beta x\ell)$。取 $\mathcal I$ 为 $|t|\le TN^\nu$，其中 $\nu>0$ 任意小。若 $k\le N^{1/8}$，因 $\alpha\in\mathfrak m$，还有 $M|\beta|\gg MN^{1/3-1}/k\gg N^{1/10}$，这时再限 $|t|\ge N^{1/12}$。两端均由非驻相分部积分截去。截后放宽偏移积分，用两次 Plancherel 得 $1/M$，分子正交和高斯和给 $\varphi(k) f/\varphi(s)^2\lesssim ab f/s$。在约数之间用柯西只损失任意小幂。

令 $Y=fT$。因 $Y\ll N/(Hab)\ll U$，固定模数的混合二次矩给出 $\sum_\chi^*\int_{\mathcal I}|P_\chi|^2\lesssim U^2$。这是放宽到全部特征后按 $v_1\equiv v_2\bmod f$ 分组所得的 $(Y+U)U$ 界，见[第 221 轮](221-denominator-moments.md)。同篇式 (3) 的逐点部分给出临界线项 $|Z_\chi^0|^2\lesssim W Y^{1/3}$，使用 [Petrow 与 Young 定理 1.1](https://arxiv.org/pdf/1908.10346#page=1)。被删掉的欧拉因子只损失约数界。于是 (4) 除以 $M$ 后，这部分至多

```math
 \lesssim \frac{ab f}{sM^2}U^2 W Y^{1/3}
 =\frac{fY^{1/3}}{saL}
 \ll (N/H)^{1/3}N^{-13/48}\le H/K.
```

导子一的留数至多为 $O_j(W N^{o(1)}(1+|t|)^{-j})$， $j$ 可任取。小 $k$ 已截去低频。其余 $k$ 用 $|P_\chi|\lesssim U$，代入 (4) 再除以 $M$，得 $\lesssim abU^2W^2/(sM^2)=1/k\le H/K$。这就完成了 (3)。这里将 $x$ 与 $k$ 的公因子整个拆出，未假设标记素数与公差互素。

## 取等差段上的傅里叶系数

设两侧都在 (3) 的范围， $f_0=\mathbf1_{\mathfrak m} A_1 A_2$。柯西给出 $\int |f_0|\lesssim N$，且任意 $\Vert D\alpha-\theta\Vert\le1/K$ 上一范数 $\lesssim NH/K$。设首项为 $n_0$，展开平方并用几何和，

```math
 \sum_{j=0}^{K-1}|\widehat f_0(n_0+jD)|^2
 \ll \iint |f_0(\alpha)f_0(\gamma)|
 \min(K,\Vert D(\alpha-\gamma)\Vert^{-1})\,d\alpha\,d\gamma
 \lesssim N^2 H .
```

最后一步把 $D(\alpha-\gamma)$ 按距零的距离切成宽 $1/K$ 的小段，求调和和。模一为零时取上限 $K$。两类盒均已得到同一平方预算。现在才乘上随 $n$ 改变的盒指示与比较系数，按二范数三角不等式合计，只有对数幂损失。由门槛即得 (1)。

当段长不超过 $N^{1/3}$ 时，这套估计尚无节省。首先要查 $X$ 与 $N^{2/3}$ 接近时，能否将共振计算用于更多中心，或从局部积分中剔除足够多的大值。

## 核验范围

[ShortProgression.lean](../lean/ShortProgression.lean) 核验有限带权柯西、覆盖计数的展开、原像等式、两个归一化因子、指数预算和示例。频率计数、解析估计与冻结命题的组合未形式化。

按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ShortProgression.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。
