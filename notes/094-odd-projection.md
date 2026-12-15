# 用奇特征分离全和中的负项

**第 94 轮，2026-12-16。** 借用 [Li–Liu 式 (2.1)](https://mrc.sdu.edu.cn/__local/6/14/8E/28753731EE31D7635BAF60732C2_0C644604_2CE958.pdf#page=5) 的有限投影。B33 的权可以集中在非单位上，必须先按最大公因子分层。这个分层给出一条直接针对全和的路线，和[第 93 轮](093-square-windows.md)的区域分解可以各自独立使用。

## 一个精确的上界目标

沿用[第 76 轮](076-full-threshold.md)， $B=\lfloor n^{1/3}\rfloor,\ U=\lfloor n^{1/16}\rfloor$， $J=(n^{0.4618},n/(B+1)]$。写

```math
\begin{aligned}
P(m)&=\sum_{\substack{p\mid m,\ p\in J\\p\ {\rm prime},\ m/p>B}}(\log p)
 \sum_{\substack{d\mid m/p\\d\le U}}\mu(d),\\ D&=\sum_{1\le m < n}P(m)^2,\qquad
G=\sum_{1\le m < n}P(m)P(n-m).
\end{aligned}
```

对 $e\mid n,\ e < n$ 写 $Q=n/e$。求和遍历模 $Q$ 的全部奇 Dirichlet 特征，包括非本原者。记 $f_\chi$ 为导子，定义

```math
A_e(\chi)=\sum_{1\le a < Q}P(ea)\chi(a),\qquad
\mathcal E(\mathcal I)=\sum_{\substack{e\mid n\\e < n}}\frac2{\varphi(Q)}
\sum_{\substack{\chi\bmod Q,\ \chi(-1)=-1\\ f_\chi\in\mathcal I}}|A_e(\chi)|^2 .
```

特征在非单位上取零。以下两条为纸面估计，第一条不需要任何黎曼假设。

1. 对每个固定 $0 < c < 3/4$，存在 $\delta>0$，使 $\mathcal E([1,n^c])\ll_c n^{1-\delta}$。
2. **附加条件。** 若对本原奇特征的 Dirichlet 函数使用 GRH，置 $R=\log n/\log\log n$。对每个固定 $a_0>3/4$，有 $\mathcal E([1,n\exp(-a_0R)])\ll_{a_0}n\exp(-\delta R)$，其中 $\delta>0$ 可依赖 $a_0$。这个门槛为 $n^{1-o(1)}$。

两条都逐个充分大的整数成立。若 $Y$ 取第一条的门槛，或在相应输入下取第二条的门槛，则由第 76 轮的 $\Re F=G+o(n)$，原下界等价于对每个充分大偶数控制

```math
\boxed{\mathcal E((Y,n])\le D+o(n).}\qquad (1)
```

右边对角量的系数必须是 $1$。目前没有证明 (1)。

## 有限投影

若 $(m,n)=e$，则 $m=ea$， $a$ 是模 $Q$ 的单位， $n-m=e(Q-a)$。对任意单位 $x,y$，正交关系给出

```math
\frac{2}{\varphi(Q)}
\sum_{\substack{\chi\bmod Q\\\chi(-1)=-1}}\overline{\chi(x)}\chi(y)
=\mathbf1_{x=y}-\mathbf1_{x=-y}.
```

这是在全部特征的求和中加入 $1-\chi(-1)$。乘以 $P(ex)P(ey)$，在每层取单位的最小正代表求和再加总，得到

```math
G=D-\mathcal E([1,n]).\qquad (2)
```

若 $Q=2$，反射固定该单位，等号两边的差与奇特征和同为零。仅取 $e=1$ 会漏掉其他层。这里没有将 $\Lambda$ 的条件性 Goldbach 渐近公式移植给 $P$。原文定理 1.1、1.2 还要求谱假设 S 或 R，其光滑权和本题也不同。

## 大公因子和端点

以下证明两条估计。对第一条取 $E_0=n^\eta,\ \lambda=n^{-\eta}$， $\eta>0$ 最后依余量取得足够小。对第二条取 $E_0=\exp(4R),\ \lambda=\exp(-4R)$。这里 $\lambda$ 表示光滑化的相对宽度。

对 $m\ll n$ 有 $|P(m)|\le\exp((\log 2+o(1))R)$。确实，至多两个不同的标记素数可整除 $m$，且约数函数 $\tau(m)$ 满足同一上界。后一结论可将素数按 $\log n/(\log\log n)^3$ 分开，小素数对 $\log\tau$ 只贡献 $o(R)$，大素数总重数至多 $(1+o(1))R$。按全部特征的正交关系， $e>E_0$ 对能量的贡献至多

```math
\frac{2n}{E_0}\tau(n)\exp((2\log2+o(1))R).
```

对 $e\le E_0$ 有 $p>e$，故 $m=ea=p a'$ 时 $e\mid a'$。对 $d\le U$ 写 $b=d/(d,e)$，条件 $d\mid a'$ 等价于 $a'=ebk$。于是

```math
A_e(\chi)=
\sum_{\substack{p\in J,\ p\ {\rm prime}\\d\le U}}\mu(d)(\log p)\chi(pb)
\sum_{\substack{k\ge1\\ebk>B,\ pbk < Q}}\chi(k).
\qquad (3)
```

在两个截点的对数坐标上，各用宽度 $\lambda$ 的光滑阶梯代替原指示。改变的 $m$ 要么距 $n$ 至多 $O(\lambda n)$，要么为 $p a'$ 且 $|a'-B|\ll\lambda B$。后一类最多有 $O(\lambda n+n^{2/3})$ 个。新和允许 $m$ 略过 $n$，每层每个单位至多两个代表。不同层仍由 $(m,n)$ 唯一确定。故正交后，改变量本身的平方能量至多

```math
O\left((\lambda n+n^{2/3}+1)\exp((2\log 2+o(1))R)\right).
```

所求为小导子部分的上界，可以先对这部分用三角不等式再平方。上述两种代价都比相应目标小。

## 只对一个自由整数使用临界线估计

将 $p,b$ 按倍比分段， $k$ 用光滑倍比分割。记 $pb\asymp X,\ k\asymp K$，只保留与原光滑区域相交的块，故

```math
X\ll n^{35/48},\qquad XK\ll Q.
```

在对数变量上分离 (3) 的两个光滑截点。可把每个阶梯乘以一个在所需范围上等于一、长度为 $O(\log n)$ 的光滑平台。它的傅里叶变换在频率 $t$ 处为

```math
\ll_j\min(\log(2n),1/|t|)(1+\lambda |t|)^{-j}.
```

这由一阶和高阶导数的积分界得到。故每个变换的绝对积分至多为对数级。两条频率均截到 $\lambda^{-2}$，第一种参数可用足够高阶分部积分做到任意次幂节省。第二种参数为得到相同结论，改截到 $n^\varepsilon$，其中 $\varepsilon>0$ 任意固定，取足够大的 $j$。这两个截断在使用平凡计数界后仍可保留任意次幂节省。

固定 $f\mid Q$ 及分离的频率。对所有由导子 $f$ 诱导的奇特征，乘积拆成

```math
\sum_{m\asymp X}u_m\chi^*(m),\qquad
\sum_k V(k/K)k^{it}\chi(k),
```

其中 $\chi^*$ 为本原特征， $V$ 是固定光滑函数， $t$ 是两条频率的带符号和。第一项的系数吸收 $(m,Q)=1$，对所有这些本原特征相同。给定 $m=pb$，可选的 $p$ 至多两个，给定 $b$，由 $d=b(d,e)$ 至多有 $\tau(e)$ 种选择。所以 $|u_m|\ll\tau(e)\log n$。将第一项的平方和放宽到模 $f$ 的全部特征，每个剩余类有 $O(1+X/f)$ 个整数，故上界为

```math
\ll (f+X)X(\tau(e)\log n)^2 .
```

第二项用 Mellin 反演，移至 $\Re s=1/2$，没有主特征极点。此时出现 $K^{1/2}$、快速衰减的 $\widehat V(s)$ 以及

```math
L(s-it,\chi^*)\prod_{\substack{\ell\mid Q,\ \ell\nmid f\\\ell\ {\rm prime}}}
(1-\chi^*(\ell)\ell^{-s+it}) .
```

删去的欧拉因子代价至多 $\exp(O(\sqrt{\log n}))$，因不同素因子至多 $O(\log n)$ 个。若临界线上有一致界 $L(1/2+iv,\chi^*)\ll_\epsilon (f(1+|v|))^{\theta+\epsilon}$，由上述频率截断和快速衰减，除以 $\varphi(Q)$ 后每块、每层、每个导子的能量至多

```math
(f+X)f^{2\theta} n^{O(\eta+\epsilon)+o(1)}.
\qquad (4)
```

这里用 $XK\ll Q$，以及 $Q/\varphi(Q)$ 至多对数级。频率积分在特征的二范数上用三角不等式。分块数为对数级，层及导子选择数至多 $\tau(n)^2$。

取 [Petrow–Young 定理 1.1](https://arxiv.org/pdf/1908.10346#page=1) 的 $\theta=1/6$，允许任意本原特征，模数无需无立方因子。对 $f\le n^c$，有

```math
\max(c,35/48)+c/3 < 1\qquad (0 < c < 3/4).
```

先固定 $c$，再取 $\eta,\epsilon$。这就证明第一条。

## 如何接入算术张量几何的配套结果

OpenAI 的[扩展黎曼假设手稿](https://github.com/openai/math/blob/main/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026/build/main.tex#L104-L118)给出有限阶 Hecke 函数的临界带结论，另有[公开的 Lean 入口](https://github.com/openai/math/blob/main/lean/OAI/NumberTheory/ExtendedRiemannHypothesis/Main.lean)。这里把所需 Dirichlet GRH 显式列作额外输入，未将该项目的依赖视为本题已有导入。

在此输入下用 [Chandee 推论 1.1](https://arxiv.org/pdf/0906.4177#page=3) 处理 $L(s+it,\chi^*)$。用的是一般推论，文中推论 1.2 专列偶特征。这里是次数一，伽马参数 $1+it$，本原奇特征非主，欧拉参数模至多一。解析导子与 $f(1+|t|)$ 同阶。故对 $|t|\le 3n^\varepsilon$ 有

```math
\log |L(1/2+it,\chi^*)|
\le (3/8+O(\varepsilon)+o(1))R .
```

有界导子和有界频率的范围可单独用连续性。Mellin 积分本身也可截至 $n^\varepsilon$，尾部用快速衰减与前述 Weyl 界。此时 $e\le\exp(4R)$，故 $\tau(e)=\exp(o(R))$。分块、分离、诱导以及 $Q/\varphi(Q)$ 合计也仅花 $\exp(o(R))$。因此 (4) 可替换为

```math
(f+X)\exp((3/4+O(\varepsilon)+o(1))R).
```

对于 $X$ 项，求和后仍有固定幂次节省。对 $f$ 项要避免粗略付出 $\tau(n)^2$。写 $d_0=n/f$，则 $e\mid d_0$。若 $f\le n\exp(-a_0R)$，对于任意固定 $0 < s < 1$，

```math
\sum_{e,f} f\le n\exp(-(1-s)a_0R)\sum_{d_0\mid n}\frac{\tau(d_0)}{d_0^s}
\le n\exp(-(1-s)a_0R+o_s(R)).
```

最后一和至多为 $\prod_{\ell\mid n,\ \ell\ {\rm prime}}(1-\ell^{-s})^{-2}$，其对数是 $O_s((\log n)^{1-s})$。先使 $(1-s)a_0>3/4$，再取 $\varepsilon$ 充分小，得到第二条。即便使用这个输入，导子与 $n$ 同阶的项依然没有被控制。

## 直接用张量的大小判符号有什么限制

[算术张量几何](https://github.com/openai/math/blob/main/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex#L219-L252)给出平面张量泛函和两种误差下的比较。[12 月 14 日的同步阿代尔比较](https://github.com/openai/math/blob/main/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex#L160-L224)允许对全部整系数张量使用共同的局部度量。仅测反射矩阵和最终标量的大小会损失一个关键信息。取

```math
w=(1,-1)^{\mathsf T},\qquad I=\begin{pmatrix}1&0\\0&1\end{pmatrix},\qquad
J_2=\begin{pmatrix}0&1\\1&0\end{pmatrix}.
```

交换两列是可逆整映射，其逆仍是整映射。因此这两个矩阵的几何值、每个局部值及无穷处范数都相同。收缩后 $w^{\mathsf T}Iw=2$， $w^{\mathsf T}J_2w=-2$，每处绝对值仍然相同。独立复制这些二元组，符号差可以线性累积。该例排除仅由这些大小普遍恢复符号的做法。它没有排除带参考项的编码，也没有构造出原题的反例。式 (2) 保留对角量和奇投影的相对大小，正是这里所需的信息。

## 核验范围

[OddProjection.lean](../lean/OddProjection.lean) 对任意非零模数及单位群上的实权核验特征正交、奇投影核及完整二次型恒等式，并核验交换例和两个指数预算。按[第 1 轮环境](001-signed-overlap.md)运行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/OddProjection.lean
```

核验仅用 `propext`、`Classical.choice`、`Quot.sound`。按最大公因子拼接各层、解析上界及最终估计仍未形式化。下一步检验大导子上的奇偶能量差，尤其要检查能否在按导子筛选时保留主特征的补偿。
