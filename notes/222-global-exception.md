# 整个大标记余项的例外指数严格低于 11/24

**第 222 轮，2026-12-16。** 令 $F(n)$ 为[原题](../README.md)的复数余项。存在固定 $\delta>0$，对任意固定 $A>0$，有

```math
 \boxed{\displaystyle
 \#\{n\in[N,2N]\cap\mathbb Z: |F(n)|>N(\log N)^{-A}\}
 \ll_A N^{11/24-\delta}.}
 \qquad (1)
```

这是纸面估计。与[第 36 轮](036-multiple-projection.md)的全域指数相比，节省为固定正幂，本文不给出优化的数值。允许例外仍是关键限制。对任一指定偶数，(1) 都没有提供所需的下界。

## 范围与共同积分域

写 $\mathcal L=\log(2N)$。先在正整数解 $pa+qb=n$、 $a,b>B_n=\lfloor n^{1/3}\rfloor$ 上考察

```math
 G(n)=\sum_{\substack{p,q,a,b\\pa+qb=n}}(\log p)(\log q)C_{U_n}(a)C_{U_n}(b),\qquad
 C_U(a)=\sum_{j\mid a,\ j\le U}\mu(j),\quad U_n=\lfloor n^{1/16}\rfloor.
```

上式对所有合格的 $p,q,a,b$ 求和， $p,q>n^{7/16}$ 为素数。可附加固定个 $p^\lambda q^\mu$ 与随 $n$ 改变的正门槛的比较及其布尔组合，指数为固定有理数。我们证明 (1) 也适用于 $G$。特别包括第三块上端。原题的严格补集取 $\max(p,q)>n^{59/128}$，由[第 3 轮](003-sparse-removal.md)的高次幂尾界及[第 4](004-arc-approximation.md)、[第 5](005-kernel-decay.md)、[第 6 轮](006-large-denominators.md)的宽弧估计， $F(n)-G(n)\ll_D N\mathcal L^{-D}$ 对每个固定 $D>0$ 成立。这里使用各误差项本身，强于只引用第 6 轮式 (1) 中的 $o(n)$。

取固定素数 $10N\le P\le20N$， $R=N^{0.30}$。在圆周上删去所有满足

```math
 \Vert d\alpha\Vert_{\mathbb R/\mathbb Z}\le 2R/P,\qquad 1\le d\le R
```

的点，记余下集合为 $\mathfrak m$。其中范数为到整数的距离。约分后每个既约中心的半宽为 $2R/(dP)$，各弧不交。这个选择只依赖 $N$。

先按[第 60 轮](060-swap-means.md)分离标记比较。每个比较的对数坐标在相邻可取值之间有 $N^{-O(1)}$ 的间隔，严格与非严格比较各按实际包含的端点选择间隙。公共傅里叶基的系数有一致的绝对上界，总质量 $\mathcal L^{O(1)}$。除以该上界后，剩下的系数只依赖 $n$ 和展开指标，模至多一。标记上各自只增加固定虚幂。以下各估计对这些虚幂一致。

固定一个展开项，单侧和为

```math
 S_n(\alpha)=\sum_{q>n^{7/16}} b_q
 \sum_{\substack{j\le U_n,\ \ell\ge1\\j\ell>B_n,\ qj\ell\le n}}
 \mu(j)\mathrm e(qj\ell\alpha),\qquad |b_q|\le\log q,
```

其中 $q$ 为素数， $b_q$ 不随 $n$ 变。另一侧同样记为 $S'_n$。全圆提取第 $n$ 个系数时，删去 $\mathfrak m$ 外的积分仅损失 $O_D(N\mathcal L^{-D})$。理由如下。

* 对分母不超过 $n^{1/5}$ 的部分，第 4 轮取半宽参数 $H'=2nR/P\asymp N^{0.30}$。其式 (1) 的三个误差指数为 $23/24,19/24,61/80$，主项由第 5 轮控制。此时还没有拆开 $j$ 的截点。
* 其余分母都在第 6 轮的大分母范围，积分区间只缩短。该轮两类能量上界适用于这些子区间。最后按模数提升分子时，每个分母都保留全部既约分子且各分子的偏移区间相同，故 $e(-n\alpha)$ 的抵消仍在。标记一端的混合大筛只用系数平方和，短商端未改权，允许上述虚幂。

下文在共同的 $\mathfrak m$ 上估计系数。

## 恢复移动截点的代价

置 $Q=N^{2/3}, J=N^{1/16}, L=N^{13/48}$。取 [第 221 轮](221-denominator-moments.md)中足够小的固定 $\eta$，再取 $0 < \kappa < \min(\eta/20,0.01)$。把 $q,j,\ell$ 各自的整数范围分成相对宽度至多 $\omega=\mathcal L^{-C}$ 的小段。可用倍比段细分，小于 $2/\omega$ 的整数直接取单点，故总盒数为 $\mathcal L^{O_C(1)}$。同时在 $QN^{-\kappa}$、 $JN^{-\kappa}$ 处分开前两坐标。每个 $n$ 只保留完全符合单侧条件的盒，单个盒内的多项式不再随 $n$ 变。

被遗漏的合格三元组至少有一个量 $q,j,j\ell,qj\ell$ 距相应截点在相对 $O(\omega)$ 内。这些截点都大于 $N$ 的某个固定正幂。对 $q$ 或 $j$ 的边缘，用该坐标的调和质量 $O(\omega)$，其余乘积不超过 $2N$，合计 $O(N\omega\mathcal L)$ 个三元组。对 $a=j\ell$ 的边缘，按 $2N/a$ 放大标记数，再用约数二次矩及柯西，得 $O(N\omega^{1/2}\mathcal L^{O(1)})$。对 $m=qj\ell$ 的边缘直接用三重约数二次矩也有同样的界。

把所有遗漏项合成频率系数 $E_m$，则 $\sum_m|E_m|\ll N\omega^{1/2}\mathcal L^{O(1)}$，且 $|E_m|\ll\mathcal L\tau(m)^2$。由柯西，

```math
 \sum_m|E_m|^2\le
 \left(\sum_m|E_m|\right)^{1/2}
 \left(\sum_m|E_m|^3\right)^{1/2}
 \ll N\omega^{1/4}\mathcal L^{O(1)}.
```

两侧完整向量及保留部分的平方和均为 $O(N\mathcal L^{O(1)})$。由全圆正交与积分柯西，任意积分子集的乘积误差均为 $O(N\omega^{1/8}\mathcal L^{O(1)})$。先按最终门槛及标记分离质量选 $C$，这一步没有乘盒数。

在 $q>QN^{-\kappa}, j>JN^{-\kappa}$ 的盒内，必有

```math
 q\ll Q,\quad j\ll J,\qquad L\ll\ell\ll L N^{2\kappa}.
```

把这些盒的 $\ell$ 区间改成支在原实区间内的光滑权，端宽为 $\mathcal L^{-C'}$ 乘本倍比尺度。短于两倍端宽的整盒可舍去。其余在中间取一，归一化各阶导数至多为对数幂。按每盒两端的长度计数，改动项至多 $O(N\mathcal L^{-C'})$ 加每对 $q,j$ 两个端点的代价 $O(QJ)$。沿用上面的约数矩，先固定 $C$ 再取足够大的 $C'$，可承受所有盒数损失。低乘积的盒仍用硬区间。

## 每个固定盒的频率上界

记一个盒的多项式为 $A(\alpha)$，前两坐标乘积尺度为 $X$，即 $qj\asymp X$。由原支集 $\ell\ll N/X$。在 $\mathfrak m$ 上有

```math
 |A(\alpha)|\le N^{o(1)}(X+N/R).
 \qquad (2)
```

取足够大的固定常数 $C_1$，以 $H=\lceil C_1\max(X,N/R)\rceil$ 作 Dirichlet 逼近，得既约 $a/d$， $d\le H$， $|d\alpha-a|\le 1/H$。因 $1/H\le 2R/P$，必有 $d>R$。合并 $x=qj$ 的权至多约数级， $\ell$ 权的总变差至多为对数幂。对 $d\mid x$ 用长度界，合计 $\ll N^{1+o(1)}/d$。对其余 $x$，有 $|x(\alpha-a/d)|\le1/(4d)$，按非零剩余类合计几何和得 $N^{o(1)}(X+d)$。这就得到 (2)。

因此每盒至多 $N^{35/48+o(1)}$。若至少一项满足 $q\le QN^{-\kappa}$ 或 $j\le JN^{-\kappa}$，则至多 $N^{35/48-\kappa+o(1)}$，因为 $1-0.30 < 35/48-\kappa$。

## 大值的平方质量

对其余每个光滑盒，尺度在第 221 轮的范围内。令

```math
 \mathcal H=\{\alpha\in\mathfrak m:|A(\alpha)|\ge QJ N^{-\eta}\}.
```

对每个 $0\le\theta < 1$ 在 $(i+\theta)/P$ 上用该轮式 (1)，再对 $\theta$ 积分，即有

```math
 |\mathcal H|\le L^2N^{-\eta}/P,\qquad
 \int_{\mathcal H}|A|^2\le N^{1-\eta+o(1)}.
```

第二式用 (2) 和 $2(13/48)-1+2(35/48)=1$。这里需要原盒的上确界，未把第 221 轮证明中的小幂次损失带到这个等式中。对另一侧任意固定盒 $B$，由正交和约数矩， $\int_0^1|B|^2\ll N\mathcal L^{O(1)}$。所以 $\mathcal H$ 上的乘积积分对每个 $n$ 都是 $O(N^{1-\eta/2+o(1)})$。低乘积的盒直接令 $\mathcal H$ 为空。

## 合计全部盒

对固定的一对盒取

```math
 T(n)=\int_{\mathfrak m\setminus\mathcal H}
 A(\alpha) B(\alpha)\mathrm e(-n\alpha)\,d\alpha .
```

积分域在这一对盒上与 $n$ 无关。Bessel 不等式给出

```math
 \sum_{N\le n\le 2N}|T(n)|^2
 \le \int_{\mathfrak m\setminus\mathcal H}|A B|^2
 \le N^{1+2(35/48-\kappa)+o(1)}.
```

每盒的取舍指示及标记分离后留给 $n$ 的系数都至多为一，在这一步之后相乘即可。按二范数三角不等式合计盒及分离项，右边只多对数幂。所有逐点误差事先压到门槛的一半以内。故例外数至多为

```math
 N^{2(35/48-\kappa)-1+o(1)}
 =N^{11/24-2\kappa+o(1)} .
```

取 $\delta=\kappa$ 即证 (1)。该结果涵盖最上端，但对较短的标记范围仍应优先用[第 217 轮](217-above-root.md)或[第 218 轮](218-sparse-pairs.md)。下一步需检查能否对例外集本身再用配对，或在指定整数上保留更多相位。

## 核验范围

[GlobalException.lean](../lean/GlobalException.lean) 核验共同弧宽、三个误差指数、上端商长度、几何和的指数间距、网格换算、平方预算以及例外计数。解析估计及其与冻结定义的合并未形式化，完整命题未证。

按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/GlobalException.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。
