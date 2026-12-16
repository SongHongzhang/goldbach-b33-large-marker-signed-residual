# 把原长度和矩阵长度分开估计

**第 242 轮，2026-12-16。** 对每个固定 $0 < c < 13/15$，有 $\gamma>0$，使[第 94 轮](094-odd-projection.md)的全部原权逐个充分大的整数满足

```math
 \boxed{\mathcal E([1,n^c])\ll_c n^{1-\gamma}.}
 \qquad (1)
```

关键是[上一轮](241-many-dilates.md)的多组倍数只在估计同一矩阵的迹时必需。给特征集的乘法能量作上界时，可以回到放大前的多项式。以下均为纸面推导。

## 单个模数的大值估计

令 $q\to\infty$， $X=q^{x+o(1)}$。一组 $R=q^{s+o(1)}$ 个不同的模 $q$ 本原特征组成集合 $W$。设同一组系数 $|b_m|\le q^{o(1)}$ 满足

```math
 \left|\sum_{X< m\le2X} b_m\chi(m)\right|\ge V=q^{(x+u)/2+o(1)}
 \quad(\chi\in W).
```

这里的 $x,s,u$ 是沿子列的极限指数。则

```math
 \boxed{\quad 2/3\le x < 5/6
 \quad\Longrightarrow\quad
 s+u\le x\quad\text{或}\quad s+2u\le 1+2x/5 .\quad}
 \qquad (2)
```

只处理每个特征一次、频率为零的情形。系数和门槛可同时除以 $q^{o(1)}$，使系数模长至多一。将区间切成有界个比例至多 $1.1$ 的段，保留一段及其共同大值组，门槛降一个常数倍，指数不变。以下以 $X$ 记这一段下端。若 $x=2/3$ 且 $X$ 略低于 $q^{2/3}$，把指标同乘一个 $q^{o(1)}$ 的单位使其达到下限，见[第 237 轮](237-critical-layers.md)。这不改变模长。其余系数填零。

反设两支均不成立。普通二次矩及 [Chen、Gupta、Li 第二版式 (1.3)](https://arxiv.org/pdf/2507.08296v2#page=2) 的 Halász–Montgomery–Huxley 界给出 $s+u\le1$ 和 $s+3u\le1+x$，后者用到已排除 $s+u\le x$。因此

```math
 2x/5 < u < 3x/5,\qquad
 y=1/2-3x/5>0,\qquad s+u>x+y .
```

取 $L=q^y$， $N=\lfloor4LX/5\rfloor$， $z=x+y=1/2+2x/5$。像上一轮那样把系数放到 $L\le h\le1.1L$ 的所有单位倍数上。相同的支集重数和谱权论证给出

```math
 \Delta=\mathrm{tr}((MM^*)^3)-R D^3
 \ge q^{y+3(s+u)-o(1)} .
 \qquad (3)
```

确实，单位化前的平方范数至多 $2X$，故 $RV^2/(2X)=q^{s+u+o(1)}$ 比 $D\ll N$ 大一个固定幂次。

## 只对迹使用放大后的长度

仍按前一轮写 $\Delta=S_1+S_2+S_3+O(q^{-100})$，其中 $S_1$ 可略。令 $E$ 为 $W$ 中满足 $\chi_1\chi_2=\chi_3\chi_4$ 的有序四元组数，沿子列设 $E=q^{e+o(1)}$。用同一篇论文的[式 (6.5)](https://arxiv.org/pdf/2507.08296v2#page=21)和[式 (11.2)](https://arxiv.org/pdf/2507.08296v2#page=50)，高度一，频率全为零。所需上界为

```math
 \begin{aligned}
 S_2&\ll q^{o(1)}qR N^2 X/V^2,\\[2pt]
 S_3&\ll q^{o(1)}(q^2 R^{3/2}+qN R^{1/2} E^{1/2}) .
 \end{aligned}
 \qquad (4)
```

说明第一行。式 (6.5) 在代入大值前，将 $S_2$ 控制为某个 $1\ll P\le q^{1+o(1)}/N$ 上的

```math
 q^{o(1)}\frac{N^2}{P}\sum_{\chi,\psi\in W}
 \left|\sum_{m\asymp P} c_m\overline{\chi(m)}\psi(m)\right|^2,
 \qquad |c_m|\le1 .
```

必要时将内和取共轭。对每个 $\psi$ 乘入原长 $X$ 上的模平方再除以 $V^2$。固定 $\chi$，两多项式相乘后长度 $O(PX)$，系数为约数级，且 $PX\le q^{1-y+o(1)}$。放宽到全部 $\psi$，正交给 $q^{1+o(1)}PX$。合计即得第一行。第二行是文中的直接上界。这里用的是两式代入大值之前的形式，没有套用要求 $\log_N V\in[7/10,4/5]$ 的命题 3.1。

用 (3) 比较 (4)。若第一行或第二行首项达到所需指数，分别得到

```math
 s+2u\le1/2+x+y/2
 \quad\text{或}\quad s+2u\le4/3-2y/3 .
```

两者都至多 $1+2x/5$。于是只须排除

```math
 3(s+u)\le1+x+s/2+e/2.
 \qquad (5)
```

## 依特征个数选择能量估计的长度

在[命题 10.2](https://arxiv.org/pdf/2507.08296v2#page=40)中，设使用长度 $A$，门槛 $V$。当 $q^{2/3}/2\le A\le q$ 且 $R\ge q^{2/3}$ 或 $E^{1/8}A\ge q^{1/2}R^{5/8}$ 两者至少其一成立时，有

```math
 E\ll q^{o(1)}\left(R A^4/V^4+
 R^{21/8}q^{1/4}A/V^2+R^3 A/V^2\right).
```

两种长度都满足长度限制。此处大值的作用只是给出 $V^{-2}$。在零频率情形，直接对 $\chi_1\chi_2\overline{\chi_3}$ 的多项式模平方求和，便有

```math
 E V^2\le
 \sum_{\substack{m,n\asymp A\\(mn,q)=1}}
 \left|\sum_{\chi\in W}\chi(m)\overline{\chi(n)}\right|^3 .
```

这是展开后对系数取绝对值，求和区间取同一倍比段。再用该文[式 (10.3) 和引理 10.10](https://arxiv.org/pdf/2507.08296v2#page=45)估计右端即可。没有额外的门槛指数限制。

**若 $s>2/3$**，取 $A=X$。个数条件成立，第三项压住第二项。于是

```math
 e\le\max(s+2x-2u,3s-u).
```

代入 (5) 得 $s+2u\le1/2+x$ 或 $s+7u/2\le1+x$。由 $x < 5/6$、 $u>2x/5$，两者都矛盾。

**若 $s\le2/3$**，取 $A=N$，只需任意一组单位倍数上的系数。若命题的附加条件失败，则 $e\le4+5s-8z$，由 (5) 得 $u\le1-x-4y/3=1/3-x/5$，与 $x\ge2/3$ 和 $u>2x/5$ 矛盾。否则第二项在指数上压住第三项，于是

```math
 e\le\max(s+2x+4y-2u,21s/8+1/4+y-u).
```

前者在 (5) 中给 $s+2u\le1/2+x+y=1+2x/5$。后者给

```math
 (7/4)(s+2u)\le9/8+x+y/2+9s/16
 \le7/4+7x/10 .
```

仍然矛盾，证毕 (2)。

## 接回全部原权

只需检查 $q=f$ 在 $n^{6/7}$ 和新门槛之间的情形，下段已由上一轮覆盖。若无固定幂次节省，沿[第 237 轮](237-critical-layers.md)的反例子列，令 $\ell=\lim\log_q n$，先容许 $15/13\le\ell\le7/6$。沿用该轮的层指数 $x,k,a,w,s$，依次表示标记与约化除数乘积长度、自由商长度、两者归一化模平方、特征个数。由该轮的二、四、六次矩及长度约束，

```math
 \begin{aligned}
 x&\le35\ell/48,\quad x+k\le\ell,\quad s+a+w\ge\ell,\\[2pt]
 s+a&\le1,\quad s+2a\le\max(1,2x),\quad
 w\le\min(k,1/3),\\[2pt]
 s+2w&\le1,\qquad s+3w\le\max(1,3k).
 \end{aligned}
```

因此 $w\ge\ell-1$， $s+2a\ge2\ell-1\ge17/13$， $x\ge17/26$。若 $s+a\le x$，必有 $w=k=\ell-x\ge13\ell/48\ge5/16$。又 $k\le1/3$，故[第 236 轮](236-uniform-short-sum.md)式 (1) 迫使 $w < k$。具体地，对诱导条件容斥，公差超过 $q^{1/200}$ 的项用长度界，其余长度指数至少 $5/16-1/200>7/24$，用该式和分部求和。公差只有约数种，平滑频率损失沿子列趋于零。

- 若 $x < 2/3$，同乘一个大小 $q^{2/3-x+o(1)}$ 的单位，将长度补到 $2/3$，模平方指数降为 $a-(2/3-x)$。式 (2) 给 $s+a\le4/3-x$ 或 $s+2a\le13/5-2x$。前者与 $s+a\ge\ell-1/3$ 矛盾，后者与 $s+2a\ge17/13$ 矛盾。
- 若 $x\ge5/6$，用第 237 轮式 (3) 取辅助约数为 $q$，得 $s+2a\le1/2+x$。此时 $k\le1/3$。把它与 $s+3w\le1$ 相加，得 $3\ell\le5/2+x\le5/2+35\ell/48$，矛盾。
- 若 $2/3\le x < 5/6$，式 (2) 给 $s+2a\le1+2x/5$，故 $x\ge5(\ell-1)\ge10/13$。若 $s+3w\le1$，则 $3\ell\le3+2x/5$，矛盾。余下
  $2\ell+w\le1+2x/5+3(\ell-x)$。由 $w\ge\ell-1$ 得 $x\le10/13$。

所以唯一可能的极限为

```math
 (\ell,x,k,s,a,w)=(15,10,5,9,4,2)/13 .
 \qquad (6)
```

最后五个数由中段上述各界同时取等得到。固定 $c < 13/15$ 时 $\ell\ge1/c>15/13$，故不可能。按第 237 轮的子列论证，先取固定余量再取足够窄的平滑过渡，得到 (1)。尚未排除端点 (6)，更未估计与 $n$ 同阶的全部导子。

## 核验范围

[TwoLengths.lean](../lean/TwoLengths.lean) 核验放大参数、三次迹和能量各支指数、对角项和三个长度范围的排除及端点唯一性。文献输入、矩阵构造、解析上界和完整命题未形式化。

按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/TwoLengths.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。
