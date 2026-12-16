# 保留两枚标记，同时筛左商与两个素数

**第 272 轮，2026-12-16。** [上轮](271-band-obstruction.md)给出了旧筛上界的匹配下界。这里在取绝对值以前先消去一侧的短除数，再保留两枚标记的位置。这样可以跳过旧上界中的整段补除数积分。

## 每对倍比段的估计

沿用[第 53 轮](053-root-band.md)的 $L=\log(2n)$， $U=\lfloor n^{1/16}\rfloor$， $B=\lfloor n^{1/3}\rfloor$， $C_T(a)=\sum_{d\mid a,\ d\le T}\mu(d)$，以及

```math
Z_{pq}=(\log p)(\log q)\sum_{\substack{pa+qv=n\\ a,v>B}} C_U(a)C_U(v).
```

两枚标记均为素数。取任意两个倍比段 $P < p\le 2P,\ Q < q\le 2Q$，分别与

```math
n^{7/16}< p\le n/(B+1),\qquad n^{7/16}< q\le n^{0.507}
```

相交。设 $|b_q|\le1$， $\eta=1-\beta+\beta\log\beta$， $\beta=1/\log2$。则对每个充分大的整数，有纸面估计

```math
\boxed{\sum_p\max_{I_p}\left|\sum_{q\in I_p} b_q Z_{pq}\right|
\ll nL^{-1-\eta+o(1)}.}\qquad (1)
```

这里每行独立选择一个区间，求和还要满足上面的段与范围。无需规定大小次序。估计允许每对段独立选权。

## 先换成粗数

给每行乘模长至多一的相位。[第 79 轮式 (1)](079-exceptional-blocks.md)给出[第 78 轮式 (1)](078-short-blocks.md)的短变量估计，取 $\ell=0.015$。可用范围为 $n^\ell\le t\le U$。这里用的是双线性估计，未用第 79 轮式 (2) 对 $p$ 的上限。按[第 64 轮末节](064-long-spectrum.md)，在带符号的行和内作替换

```math
C_U(a)\longrightarrow \mathbf1_{P^-(a)>U},
\qquad \text{合计误差为 } O_A(nL^{-A}).
\qquad (2)
```

核对这两次短变量的选择。取 $V=\lceil n^\ell\rceil-1$。首先删去 $V < d\le U$ 的项，取 $t=d,\ a=tk,\ m=pk$，剩下 $C_V(a)$。如果 $r=P^-(a)>U$，则 $C_V(a)=1$。否则将有无因子 $r$ 的平方自由约数配对，得到

```math
C_V(a)=\sum_{\substack{e\mid a,\ r\nmid e\\e\le V < re}}\mu(e).
```

取 $t=re$。若 $e=1$，有 $t=r\le U$。若 $e>1$，有 $r\le e$，故 $t\le V^2\le U$。两者均有 $t\ge n^\ell$。从 $t$ 恢复 $r=P^-(t)$ 和 $e=t/r$，在短端要求 $r\nmid e$，长端只需再保证 $P^-(k)\ge r$。允许 $r\mid k$，同一个素数值只取一次。

两次均按[第 47 轮](047-row-intervals.md)分离 $q\in I_p$、 $tk>B$ 和必要的最小素因子限制。给定 $m$，分解 $m=pk$ 至多 $\tau(m)$ 种。短变量估计允许任意固定次对数和约数权，且右权仍是只依赖 $q$ 的系数乘完整的 $C_U(v)$。因此仅在 (2) 的误差里支付固定次对数。主和恢复原限制后才取绝对值。

## 模右商的三重筛

在 (2) 的主和内，先去掉 $qv < n/L^K$。按 $h=qv$ 合并，两个标记各有至多两个候选，权至多常数倍的 $L^2\tau(h)$。故取 $K=20$ 时由约数和界只费 $O(nL^{-17})$。余下

```math
n/(2QL^K)\le v\le n/Q,\qquad v\le n^{9/16}.
```

若 $g=(n,v)>1$，则 $g\mid pa$，必有 $g>U$。以 $g\mid n$ 相加， $h$ 为 $g$ 的倍数，逐点权为 $n^{o(1)}$，代价至多 $n^{15/16+o(1)}$。余下 $g=1$。

固定 $v$，取 $P < p\le2P$， $1\le a\le n/P$。用[第 252 轮式 (3)](252-sparse-windows.md)中 $X=1$ 的矩形估计，在 $pa\equiv n\bmod v$ 上同时筛 $p,a,(n-pa)/v$。筛限 $n^{1/(\log L)^2}$ 小于 $U$。每个 $p,a$ 至多确定一个 $q$。去掉对数和右商权，每个矩形至多有

```math
\ll\frac nv L^{-3+o(1)}
+n^{o(1)}\left(\sqrt v+\frac{P+n/P}v\right)
```

个解。非空段有 $P\le n^{2/3},\ n/P\le2n^{9/16}$。计入所有权，误差至多 $n^{27/32+o(1)}+n^{2/3+o(1)}$。主项中 $v$ 仅占 $O(\log L)$ 个倍比段，下端至少为 $n^{0.493}/(2L^K)$。每段可用[第 181 轮式 (1)](181-tilted-moment.md)，所以

```math
\sum_v\frac{|C_U(v)|}v\ll L^{-\eta+o(1)} .
```

乘回 $L^2$ 即证 (1)。这里保留了右商的原权。未在同一项里反向再作一次 (2)。

## 哪些区域可以删去

在二的幂给出的网格里，若指定 $N$ 对段，则总界为 $nN L^{-1-\eta+o(1)}$。因此 $p,q$ 各占至多 $L^{b+o(1)},L^{d+o(1)}$ 个段时，只需 $b+d < 1+\eta$。若二者都在同一平方根带，宽度指数可取到 $(1+\eta)/2$ 以下。在两标记靠近平方根且按大小排序的部分，[第 72 轮](072-tilted-region.md)已有任意次对数节省。(1) 尤其用于 $p$ 可以一直到原上端的情形。

取全部 $p$ 和 $|\log(q/\sqrt n)|\le L^\delta$，固定 $0 < \delta < 1$，得到 $nL^{\delta-\eta+o(1)}$。所以[第 270 轮](270-reverse-scale.md)用于改变近根标记的条件可放宽到 $\delta < \eta=0.086071\ldots$。相应地，[第 259 轮](259-edge-removal.md)和[第 260 轮](260-smooth-cut.md)的反演恒等式可用 $0 < \xi < \delta < \eta$。这是因为改权区间包含在上述整带，另一侧只带有界行权，且 $L^\xi(\log L)^2=o(L^\delta)$ 仍给截点余量。各项附加的删点条件仍须另验。

下一步检验更细的窗口，尤其是位置随另一枚标记移动时能否按实际对数长度计费。一般区域仍需逐偶数证明带符号的合计下界。

## 严格核验范围

[ThreeSieve.lean](../lean/ThreeSieve.lean) 中 `B33.truncated_pair`、`B33.remove_modulus`、`B33.unique_quotient`、`B33.three_sieve_budget`、`B33.all_rows` 核验短变量端点、模数互素、商的唯一性及参数预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ThreeSieve.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。双线性估计、筛法、解析推导和原命题尚未形式化。
