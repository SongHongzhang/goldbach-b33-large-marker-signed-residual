# 小模数之间只须检验一段非零频

**第 306 轮，2026-12-16。** [第 305 轮](305-prime-mass.md)说明在未命中项内逐项取绝对值会损失过大。回到完整的三份光滑权。先对整行估计，再对留下的模数对做完成，可以删去大公因子及一段低频。以下为纸面归约，剩下的非零频估计尚未证明。

## 先规定要估计的平方

取[第 303 轮](303-rational-residue.md)的参数， $B=n^{1/176}$，可取 $0 < \varepsilon\le10^{-9}$。给 (R) 加回有窗口约数的部分不影响结论，因为它已有幂次节省。固定 $q,w$ 及同一符号，写 $b=\pm n/w$，按所在模数取剩余类。把 $j_0$ 写成 $j\sim J$， $j$ 平方自由且 $(nw,qj)=1$。沿用[第 301 轮](301-mixed-moduli.md)的对数坐标反演和共同倍比段，写 $m=t_1t_2\sim M$， $l=t_3\sim N$。现在

```math
\left|\log_B M-80\right|,\quad\left|\log_B N-32\right|,\quad
\left|\log_B q-85\right|,\quad\left|\log_B J-11\right|\le0.01.
```

允许固定倍数的支集扩张。取非负光滑紧支权 $W$，在外段上至少为一。记

```math
F_j(m)=\mathbf1_{(m,qj)=1}
 \sum_{(l,qj)=1} V(l)K_{qj}(blm),\qquad
E_{jk}=\sum_m W(m/M)F_j(m)\overline{F_k(m)} .
```

可以用 $V(l)=\psi(l/N)l^{\mathrm i t}$，其中 $\psi$ 为固定光滑倍比窗。确实，先插入一组共同光滑分割，再反演各自的原权。反演系数、原尺度及外层绝对值所需的相位均放入 $|\gamma_j|\le1$，另付可积的对数幂包络。 $m$ 的权与 $j$ 无关且为约数级。故柯西后只需对某个 $\delta>0$ 证明

```math
\frac M{(qJ^2)^2}
\left|\sum_{j,k}\gamma_j\overline{\gamma_k} E_{jk}\right|
\ll B^{-\delta}. \qquad (1)
```

以下只在 (1) 的归一化下计费。若能在上述范围统一做到，开方后可按第 303 轮合计。全部删项的界对 $t$ 一致。

## 先去掉整对模数

由[第 75 轮](075-three-boxes.md)式 (3) 后的平方估计，保留 $m$ 的单位限制（局部完整和只对单位求和），

```math
E_{jj}\ll n^{o(1)}
\left(MN+N^2\sqrt{qj}+\frac{MN^2}{\sqrt{qj}}\right).
```

也可直接展开，用每个 $a\mid qj$ 上 $l\equiv v\bmod a$ 的对数 $O(N+N^2/a)$ 和频率 $a\mid h$ 的总权 $O(1/a+M/(qj))$，乘以 $\sqrt{a qj}$ 后合计。 $|E_{jk}|\le\sqrt{E_{jj}E_{kk}}$。按全段 $J^2$ 对计，前两项归一化后至多为 $B^{0.07+o(1)}$，第三项更小。写 $g=(j,k)$，则 $g\ge B^{1/4}$ 的模数对至多为

```math
\ll J^2\sum_{g\ge B^{1/4}}g^{-2}\ll J^2 B^{-1/4}.
```

故整块只花 $O(B^{-0.17})$。这一步须在按频率删项之前做，不能把截断后的相关直接当作两行内积。

## 再按频率和局部零点分组

对其余对写 $j=gj_1,\ k=gk_1$， $D=qgj_1k_1$， $H=D/M$。沿用第 301 轮 $C(h)$，其中右边的短变量为 $v$。每对 $l,v$ 在 $E_{jk}$ 中的核是

```math
\frac1H\sum_{h\in\mathbb Z}\widehat W(h/H)C(h),\qquad
 C(h)=\sum_{x\bmod D}^{*}K_{qj}(blx)\overline{K_{qk}(bvx)}e_D(hx).
```

傅里叶变换取负号。零频由第 301 轮归一化后为 $O(B^{-9})$。此处还有 $q\mid lk^3-vj^3$ 迫使 $lk^3=vj^3$，因 $NJ^3\ll B^{66}$。两边分数约简给出 $j=k,l=v$，这种整对已移去。 $|h|>B^{0.01}H$ 的尾部由任意阶分部积分忽略。剩下 $0 < |h| < q$。置

```math
d=(h,g),\qquad e=(h,j_1k_1),\qquad
\Delta=lk_1^3-vj_1^3,\qquad P=g^3d^3e^5.
```

有加强的完整和估计

```math
|C(h)|\ll n^{o(1)}\sqrt D\, e^{-3/2}d^{-1/2}(d,\Delta). \qquad (2)
```

这里 $e$ 是整数公因子。在非零局部频率用 [Polymath 命题 6.11](https://arxiv.org/pdf/1402.0811#page=69) 和 [Maynard 引理 14.1](https://arxiv.org/pdf/2006.08250#page=69)。对单侧 $p\mid e$，单位和恰为 $-1/p$。对共享 $p\mid d$，两参数为 $A=bl/(qj/p)^3,\ C=bv/(qk/p)^3$。有

```math
\sum_{x\bmod p}^{*}K_p(Ax)\overline{K_p(Cx)}
=p\mathbf1_{A=C}-1-p^{-1}-p^{-2}.
```

展开两份双和，先对 $x$ 求和。记 $S(z)=\sum_{u\bmod p}^{*}e_p(u+z/u)$，结果为 $p^{-2}(p\sum_{z\ne0}S(z)\overline{S(Cz/A)}-1)$。再对 $z$ 用单位正交性，内和等于 $p(p\mathbf1_{A=C}-1)-1$。这里 $A=C$ 等价于 $p\mid\Delta$。相乘得到 (2)。

对每个 $a\mid d$，条件 $a\mid\Delta$ 固定 $l$ 后只许一个模 $a$ 的 $v$ 类，且 $N\gg d$。故

```math
\sum_{l,v\asymp N}(d,\Delta)
\ll\sum_{a\mid d}a\,N^2/a\ll n^{o(1)}N^2 .
```

## 剩下的频率区间

固定 $j,k,d,e$，若再限 $0 < |h|\le ZH$，因 $de\mid h$，变换权绝对值之和含 $1/H$ 后为 $O(\min(1,Z)/(de))$。每个二倍区间 $g\asymp G$ 至多有 $O(J^2/G)$ 对，且 $\sqrt D\ll\sqrt q J/\sqrt G$。每对可选的 $d,e$ 只有约数级。于是归一化花费至多为 $n^{o(1)}$ 乘

```math
\frac{M(JN)^2\sqrt q J}{(qJ^2)^2}
\max_{g,d,e}\frac{\min(1,Z)}{\sqrt P}
\le B^{5.56}\max_{g,d,e}\frac{\min(1,Z)}{\sqrt P}.
```

先去掉 $P\ge B^{12}$，再对其余取 $Z=B^{-6}\sqrt P$ 删掉短频。两次合计为 $O(B^{-0.4})$。所以在 (1) 中只须对以下部分取得任意固定幂次节省

```math
\boxed{g < B^{1/4},\quad P < B^{12},\quad
B^{-6}\sqrt P\,H < |h|\le B^{0.01}H .}
```

特别地 $|h|>B^{20.95}$（按 $j,k\ge J$ 取段）， $|h|\le B^{27.1}/g$， $(h,[j,k])=de < B^{2.4}$，最后一步用了 $d\mid g$。中心尺度上直接对完整和取绝对值仍差 $B^{5.5}$。下一步先在单侧素数上把频率整除条件还原成对原行的平均，看能否把 $e$ 进一步缩小。

[MixedCuts.lean](../lean/MixedCuts.lean) 的 `B33.cut_orthogonal`、`B33.cut_average`、`B33.cut_local`、`B33.cut_density`、`B33.cut_budget`、`B33.cut_remaining` 核验正交后化简、求和上界、局部大小、密度和指数预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/MixedCuts.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析归约未形式化，(1)、(R) 和完整命题均未证。
