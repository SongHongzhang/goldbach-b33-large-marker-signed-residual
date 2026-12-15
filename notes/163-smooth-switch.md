# 先合并光滑除数，再选左标记

**第 163 轮，2026-12-16。** [上一轮](162-baseline-size.md)逐个短因子换列，两种符号都贡献了很大的基准。把同一右商的小素数部分合并以后，仍能把较远区的 $S_1$ 写成两份非负计数之差。现在两份都满足

```math
0\le N_*,M_*\ll nL^{0.99}(\log L)^C,\qquad L=\log n.
\qquad (1)
```

这把非负比较的规模降到了 $o(n\log n)$。尚未达到冻结题所需的线性尺度。

## 两个商要分别选列

采用[第 159 轮式 (1)](159-projected-bands.md)的合并版本，即 $J=G+d$，不加三枚 $G$ 的进一步限制。这里 $G,d$ 沿用该轮的指数记号。右标记行系数 $c_q$ 和左标记两列 $P,C$ 见[第 160 轮](160-switch-left.md)。保留 $V\le U/T$ 和粗数商 $t$。置

```math
y=n^{1/(\log L)^3},\qquad D=n^{1/\log L},
\qquad s(h)=\prod_{\ell\le y,\ \ell\ {\rm prime}}\ell^{v_\ell(h)} .
```

$W$ 只取素数，另取 $P^-(A)>y$ 且 $AW\le U$ 的正整数 $A$，允许一。令 $X=U/(AW)$。写

```math
w(h)=c_q\mu(A) C_X(s(h)),\qquad
C_X(k)=\sum_{j\mid k,\ j\le X}\mu(j),\qquad
F_h(p)=|w(h)|
\begin{cases}
P(p),&w(h) < 0,\\ C(p),&w(h)\ge0.
\end{cases}
```

在 $m=pVt$ 且 $0 < m < n$ 上，按下表对正整数解求和。两边均乘 $(\log p)(\log q)$。

| 计数 | 方程 | 系数 |
| --- | --- | --- |
| $N_*$ | $n-m=qWA h$ | $F_h(p)$ |
| $M_*$ | $n-m=A h$ | $F_h(p)/(qW)$ |

两行的 $h$ 各自由方程决定。结论是逐个充分大整数有

```math
S_1=N_*-M_*+o(n).
\qquad (2)
```

仍保留 $S_0$。以下先证 (2)，再证 (1)。

## 允许在辅助计算中略微扩大右模数

考虑[第 161 轮](161-short-modulus.md)的长短差，短因子改记为 $b'$。对固定右行与左列 $P+C$，下列条件下该差仍为 $O_K(nL^{-K})$， $K$ 任意固定。

* $b'W\le UD$，保留上述合并版的两条带和原位置下端。
* 每个 $b'$ 可带约数级系数，并按至多约数级个区间限制 $W$。这里约数级指至多 $L^c\tau(b')^c$， $c$ 固定。区间可由 $b'$ 的分解指定。

先把各区间端点移到相邻整数之间，用[第 60 轮](060-swap-means.md)分离。对任一频率，所有区间的系数仍以约数级为限，端点相位只留在 $b'$。区间数量不成为比较的维数。 $W$ 只需整体取虚幂。

用第 161 轮的长短差直接把左商换成 $C_T(t)$。小模抵消完全不变。短模权按 $b'$ 的约数幂估计，混合项的模数对只增至 $n^{0.583925+o(1)}$。在两个长模数的计数减密度中，原模数指数、内组指数和外组指数的上界至多增加 $\eta=\log_n D=o(1)$。[同差合计](156-same-difference.md)的碰撞余量原有 $0.00005$，[固定谱水平](158-fixed-level.md)的最后余量超过 $0.000067$。两法的其余严格不等式也都保留。约数级系数足以做平滑和对角估计。

现在左模数为 $paV$， $a\le T$。长短两支密度合计仍由小模抵消和大模尾支付。短支直接用同余。长支按第 160 轮式 (3) 改左标记，核对其中用到的上端。写 $D_1=[aV], I=[b'W]$， $h_0=\alpha+\rho+D_1+I-1$， $v=\alpha+D_1-\rho-I$。

```math
h_0\le0.2105+\eta,\qquad v>0.05823-\eta,\qquad
\alpha-\rho-I\ge0.00005-\eta .
```

换商各行的碰撞仍有至少 $0.00005-\eta$ 余量。原位各行和[三个禁区](144-block-convolution.md)的内组总指数 $u$ 仍有

```math
h_0+0.00005-\eta\le u\le0.2631+\eta .
```

这里用[第 114 轮](114-retained-root.md)的证明，说明下端改变的影响。取 $\eta\le0.000001$，先提出小平方因子仍可留 $u-h_0\ge0.00003$。同时 $3u+h_0\le0.99985$ 且 $u < 0.24995+v/4$。大公因子分界与两项谱预算不变。换商行则用 $u\le0.21055+\eta$ 和原外组的正下端。识别 $P+C$ 时三个禁区本身没有改动。故偏差可删，返回粗数商便得到所述消去。辅助模数扩大只用于证明这一等式，不扩大 (2) 的 $AW$ 范围。

## 把依赖商的选择写回除数权

先让表中两行都用 $w(h)C(p)$ 代替 $F_h(p)$。此时 (2) 已由第 159 轮和第 161 轮给出。确实，未换列时可保留 $c_q\mu(b)$。唯一分解 $b=Ag$，使 $g$ 的全部素因子不超过 $y$，于是 $\mu(b)=\mu(A)\mu(g)$。合并版的带不看 $b$， $g\mid h$ 且 $g\le X$ 的合计正好给 $C_X(s(h))$。

按第 160 轮的代数恒等式，所需消去的是 $\min(w(h),0)(P+C)$ 的长短差。也将用到 $|w(h)|(P+C)$ 的长短差。对固定 $q$ 行、 $A,W$，令 $f(s)$ 为这两个系数中任一个，即对 $c_q\mu(A)C_X(s)$ 取负部带符号或取绝对值。作反演

```math
\lambda(j)=\sum_{d\mid j}\mu(j/d) f(d),\qquad
f(s(h))=\sum_{\substack{j\mid h\\P^+(j)\le y}}\lambda(j).
```

有 $|\lambda(j)|\le2\tau(j)^2$。固定 $A,j$ 后，所有截点均来自 $AWd'\le U$ 且 $d'\mid j$，故只需 $O(\tau(j)+1)$ 个 $W$ 区间。在 $j\le D$ 的部分置 $b'=Aj$，便可用上节结果。 $A,j$ 分解唯一。

两支中 $j>D$ 都可逐项取绝对值。固定 $q,W,A,j$，长支至多有 $n/(qWAj)$ 个商，短支至多有 $n/(Aj)$ 个并带 $1/(qW)$。每个 $m$ 上 $p,V,t$ 的表示数有界。对 $q,W,A$ 作调和求和，故只需下式，取 $\gamma=1/\log y$，

```math
\sum_{\substack{j>D\\P^+(j)\le y}}\frac{\tau(j)^2}j
\le D^{-\gamma}\prod_{\ell\le y,\ \ell\ {\rm prime}}
\sum_{k\ge0}\frac{(k+1)^2}{\ell^{k(1-\gamma)}}
\ll \exp(-(\log L)^2)L^{O(1)} .
```

一次项用 $\ell^\gamma\le e$，高次项一致可和。至此证明了 (2)，也证明两行若同用 $|w(h)|(P+C)$，则只相差 $O_K(nL^{-K})$。因此估计两份非负计数只需估计这样放大后的长支。

## 把光滑限制还原到已有的二阶矩

对任意正整数 $h$ 有恒等式

```math
C_X(s(h))=\sum_{\substack{a\mid h,\ a\le X\\ P^-(a)>y}}
 C_{X/a}(h/a).
\qquad (3)
```

把右端按乘积 $k\mid h,\ k\le X$ 合并。若 $k=sr$ 是光滑与粗数部分的分解，则系数为 $\mu(s)\sum_{a\mid r}\mu(r/a)$，只留下 $r=1$。这里允许重复素因子。

写 $q=rR$， $r$ 是长素数，分为 $B < r\le 2B$。固定 $R,W,A,a$，用 (3) 后写 $h=ak$。置

```math
H=\frac n{BRWAa},\qquad Y=\frac U{WAa}.
```

由 $WAa\le U$ 及右标记长度， $H\ge n^{0.426}$。固定 $k\le H$，筛 $r$ 和 $m=n-rRWAak$。在不整除 $2nRWAak$ 的素数 $\ell\le y$ 上，两者要避开两个不同零类。按[第 29 轮式 (3)](029-narrow-band.md)，可取的 $r$ 至多 $BL^{-2}(\log L)^C$。所略素数的代价由它们都整除同一多项式大小的整数控制。左侧表示数有界，两标记对数与 $L^{-2}$ 抵消。故只需合计

```math
B(\log L)^C\sum_{k\le H}|C_Y(k)|.
```

若 $\log Y\ge L^{0.9}$，由[第 157 轮](157-upper-edge.md)的非零支集 $O(HL^{-0.02})$ 与第 29 轮的二阶矩 $O(H)$，内和至多 $HL^{-0.01}$。这里没有第 157 轮的额外除数权，只用一次柯西。否则只用 $O(H)$，但固定 $A,a$ 后

```math
\frac{U}{Aa\exp(L^{0.9})}< W\le\frac{U}{Aa}.
```

在 $W>n^{0.05255}$ 上这段的素数调和和至多 $O(L^{-0.1})$。最后用 $BH=n/(RWAa)$， $R,W$ 的调和和有界。 $A,a$ 分别只需

```math
\sum_{\substack{j\le U\\ P^-(j)>y}}\frac1j
\le\prod_{y < \ell\le U,\ \ell\ {\rm prime}}(1-1/\ell)^{-1}
\ll(\log L)^3 .
```

合计 $O(L)$ 个 $B$ 段得到 (1)。仍缺两行在同一个 $n$ 上的下界比较。

## 核验范围

[SmoothSwitch.lean](../lean/SmoothSwitch.lean) 核验截断反演、完整除数和消去、整除换元、按符号换列和窗口余量。按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SmoothSwitch.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化，完整冻结命题未证。
