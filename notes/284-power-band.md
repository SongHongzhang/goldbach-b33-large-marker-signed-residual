# 让素数的倒数和与短余因子无关

**第 284 轮，2026-12-16。** [上轮](283-shared-factor.md)的强斜线留下了一个比较项。把已能估计的部分有选择地加回，便可使右侧只依赖右商，同时去掉比较项。以下为逐整数的纸面归约。

## 一段可调的素数区间

用[第 281 轮](281-edge-slopes.md)的 $\mathcal R,\mathcal S,C,B$ 及两窗。设 $X=n^{1/16}$， $U=\lfloor X\rfloor$， $L=\log(2n)$。固定

```math
0.001915\le \lambda\le0.010,\qquad
0.9\le k\le0.96936 .
```

定义右商权

```math
\boxed{T(v)=-\sum_{\substack{rb\mid v,\ b\le n^\lambda\\ (X/b)^k < r\le X/b,\ r\ {\rm prime}}}\mu(b).}
\qquad (1)
```

这里 $r>n^{0.04725}$，每个 $j=rb\le U$ 至多出现一次。取 $n^{7/16} < p\le n/(B+1)$， $n^{7/16} < q\le n^{0.510}$，两者均为素数。对 $pa+qv=n,\ a,v>B$，有替换

```math
C(a)C(v)\ \longrightarrow \mathbf1_{\mathcal R}(a) C(v)+\mathbf1_{\mathcal S}(a) C(a) T(v).
\qquad (2)
```

令差为 $E(a,v)$。对每个固定 $A,K>0$ 和 $|\gamma_q|\le1$，准确地说有

```math
\sum_p\sum_{z\ne0}(1+|z|)^K\max_I
\left|\sum_{q\in I}\gamma_q(\log p)(\log q)
\sum_{\substack{pa+qv=n\\a,v>B,\ C(a)=z}} E(a,v)\right|
\ll_{A,K} nL^{-A}.
```

其中 $I$ 为区间。特别可用 $\lambda=0.001915,\ k=0.96936$。该选择下 $r>n^{0.0587}$， $rb>n^{0.060585}$。新权仍有两个符号。原斜线右边的平均是否单独很小，不是 (2) 的前提。

## 为什么允许扩大

写 $x=\log_n r_1,\ s=\log_n r,\ l=\log_n b,\ u=1/16$。第 283 轮留下的中心化项有 $s+l\le u$ 及

```math
4x+4s+2(s+l)>0.61734 .
```

因 $x\le u$，必有 $s>0.060585,\ l < 0.001915$，所以 $s>k(u-l)$。这证明所需项全部落在 (1) 内。

还要核对多加的项可估。令 $h=n-pa$。先在 $j\mid h$ 上保留素数模差 $\mathbf1_{q\mid h}-1/q$。实际项的 $h>qB$ 可按上轮去掉再恢复。对 $a\in\mathcal S$，在完整右权和 (1) 的差中，所有右除数都只带原来的 $\mu(j)$ 乘一个只依赖 $j$ 的零一系数。按以下顺序分三段。

1. $r_1^4j^6\le n^{0.61734}$ 用第 281 轮第一条中心化估计。它允许任意单独的右除数系数，包含比 $n^{0.06122}$ 小的部分。
2. 若第一条失败且有第二枚满足 $(r_1r_2)^4j^2\le n^{0.61734}$，用该轮第二条中心化估计，依赖 $j$ 的限制直接留在逐模平方中。
3. 其余 $j>n^{0.06122}$。按第 283 轮末节选指定因子。若该轮式 (3) 不成立，必已落入 (1)，在差中系数为零。故可对其余者用该轮式 (4)。

命中两窗的左商仍连同完整右权一起去掉。粗数部分保持原样。完整右权的素数模平均已由[第 275 轮式 (3)](275-sign-fibres.md)处理。只有 (1) 的平均还需估计。

## 在长变量平方后消去平均

对任意 $|w_p|,|f(a)|\le1$ 和任意固定 $A>0$ 有

```math
\sum_{\substack{pa < n\\a>B}}w_p f(a) T(n-pa)\ll_A nL^{-A}.
\qquad (3)
```

按第 275 轮在 $P < p\le 2P$ 切段，置 $M=n/P$，在 $a$ 上用柯西。写两份右除数为 $j,j'$。固定 $p,p',j,j'$，令 $g=(j,j')$。区间内同时满足两条整除条件的计数为

```math
\mathbf1_{g\mid n(p-p')}\frac{\mathcal H(p,p')}{[j,j']}+O(1),
```

其中 $\mathcal H$ 是 $B < a < n/\max(p,p')$ 的非负长度。取整总误差 $O(P^2U^2)$ 比 $MP^2$ 省幂。若 $g>n^{0.0005}$，合格标记对数至多 $O(P^2(g,n)/g)$。按 $j/g,j'/g$ 调和求和，只需

```math
\sum_{g>n^{0.0005}}\frac{(g,n)}{g^2}
\ll n^{-0.0005}\tau(n).
```

对其余 $g$，固定 $g,j'=gt$，可设 $j'$ 平方自由。由于 $g < r$，在第一份 $j=rb$ 中一定有 $b=gc$。要求 $(j,j')=g$ 且 $j$ 平方自由，除 $\mu(c)$ 已处理的限制外，只需 $(c,gt)=1,\ r\nmid gt$，因为 $c < r$。从 $1/[j,j']$ 提出 $1/(gt)$，忽略符号常数，余下的和是

```math
\sum_{\substack{c\le n^\lambda/g\\(c,gt)=1}}
\frac{\mu(c)}c
\sum_{\substack{Z^k < r\le Z\\r\nmid gt,\ r\ {\rm prime}}}\frac1r ,
\qquad Z=X/(gc).
\qquad (4)
```

[第 9 轮式 (7)](009-balanced-cutoff.md)分部求和给出，对任意 $D>0$，内和一致为

```math
\log\frac{\log Z}{\log(Z^k)}+O_D(L^{-D})
=-\log k+O_D(L^{-D}).
```

因为 $Z^k\ge n^{0.04725}$，去掉 $gt$ 的素因子只损失 $O(Ln^{-0.04725})$。主项对所有 $c$ 完全相同，包括 $g=c=1$。因此 (4) 的主项用[第 8 轮的互素卷积](008-one-small-modulus.md)就能任意省对数，截点 $n^\lambda/g\ge n^{0.001415}$，互素模 $gt\le U$。误差按调和和处理。对 $g,t$ 合计也仅费固定次对数。选 $D$ 足够大，恢复柯西并合计各段就得 (3)。

这比先换成公因子密度少一步。若先用[第 277 轮](277-fibre-density.md)，还需处理与左商共有的素因子。(3) 允许任意有界的商权，甚至无需对其素数截面分段。回到 (2)，按第 275 轮先截 $|z|\le L^D$，取 $f(a)=\mathbf1_{a\in\mathcal S,\ C(a)=z}$，行相位、对数和右标记的倒数和归一化后并入 $w_p$。尾部由 $|T(v)|\le\tau(v)$ 和约数矩处理。这样可在每个值层恢复实际计数。

## 短因子区间

定义 $C_y(v)=\sum_{b\mid v,\ b\le y}\mu(b)$， $y < 1$ 时为零。交换 (1) 中的求和顺序可得

```math
T(v)=-\sum_{\substack{r\mid v,\ r\le X\\r\ {\rm prime}}}
\left(C_{\min(n^\lambda,X/r)}(v)
-C_{\min(n^\lambda,X/r^{1/k})}(v)\right).
```

因为 $r\le X$，第二个截点不大于第一个。贡献非零时 $r>n^{0.04725}$，故短因子整除 $v$ 自动整除 $v/r$。严格的左端不等式保证了两截点相等时贡献为零。下一步比较上轮原斜线与这里固定比例的幂区间，检验原平均在具体左商子族上的量级。

## 严格核验范围

[PowerBand.lean](../lean/PowerBand.lean) 的 `B33.band_inside`、`B33.band_unique` 核验最窄选择的覆盖及唯一性所需的指数，`B33.band_constant`、`B33.band_joint`、`B33.band_cross` 核验主项恒等式、主余项分离和短因子端点。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/PowerBand.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。素数估计、平方平均和原命题均未形式化。
