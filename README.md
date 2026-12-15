# B33 大标记区域的带符号余项

[证明路线图与计划书](plans/proof-plan.md) · [English summary](#english-summary) · [官方题面](https://www.goldbach.tech/?lemma=L-goldbach-b33-large-marker-signed-residual) · [正式状态](https://www.goldbach.tech/api/v1/tasks/L-goldbach-b33-large-marker-signed-residual) · [讨论与复核](https://github.com/SongHongzhang/goldbach-b33-large-marker-signed-residual/issues)

**2026-12-14 开题，完整命题未证。** 这里记录二元哥德巴赫问题中一个特定的双线性估计。我们把纸面推导、数值检验、Lean 已核验结论和官方裁决分开标明。

## 目标

给定充分大的偶数 $n$，设 $U=\lfloor n^{1/16}\rfloor$， $B_2=\lfloor n^{1/3}\rfloor$， $B_3=\lfloor n^{2/3}\rfloor$。在正整数对 $B_2 < a \le B_3$， $b>U$， $ab\le n$ 上定义

```math
w(a,b)=-\Lambda(b)\sum_{\substack{d\mid a\\ d\le U}}\mu(d).
```

这里 $\mu$ 是莫比乌斯函数， $\Lambda$ 是冯·曼戈尔特函数，后者在素数幂上也有贡献。令 $H=256 B_2\lfloor\log_2(n+2)\rfloor^2$，从单位区间中去掉下列宽弧的并集，再计算傅里叶积分。

```math
W_n=\bigcup_{\substack{1\le q\le B_2,\ 0\le c\le q\\ (c,q)=1}}
\left\{t\in\mathbb R:\left|t-\frac cq\right|\le\frac H{qn}\right\},
\qquad
I_n(h)=\int_{[0,1]\setminus W_n}e^{2\pi i h t}\,dt .
```

取两组上述整数对，星号表示同时满足 $\min(b,b')>n^{7/16}$ 和 $\max(b,b')>n^{59/128}$。这是[小标记区域](https://www.goldbach.tech/api/v1/tasks/L-goldbach-b33-small-marker-signed-residual)的严格补集。要证对每个 $\varepsilon>0$，所有充分大的偶数 $n$ 都满足

```math
\Re F(n)\ge -\varepsilon n,\qquad
F(n)=\sum_{(a,b),(a',b')}^{*}
w(a,b)w(a',b')I_n(ab+a'b'-n).
```

[上层问题](https://www.goldbach.tech/?lemma=L-goldbach-frontier-type2-b3-b3-parity)需要合并两个区域。困难在于控制负贡献，同时要保留截断莫比乌斯和里的符号。只在偶数上取平均，无法得到这里要求的逐点下界。

## 研究日志

- [第 100 轮 · 用混合矩扩大可去掉的导子范围](notes/100-conductor-moments.md)　用特征和的大值分组，把低导子及共同网格上的低分母门槛无条件提高到 $n^c$，任意固定 $0 < c < 13/16$。
- [第 99 轮 · 在两个标记间合选短因子](notes/099-joint-short.md)　对小标记不超过平方根的一块，在两个标记间合选子积，消去 $pq\le n^{1.112}$ 的合计。
- [第 98 轮 · 把四素因子归约推到乘积指数 17/16 以下](notes/098-quarter-window.md)　当两个标记均超过平方根时，四素因子归约覆盖任意固定小于 $17/16$ 的乘积指数上限，并限制了两侧模数的差。
- [第 97 轮 · 正负差值共用的贝塞尔首项](notes/097-signed-transform.md)　同时变换正负差值，消去例外谱在小差值处的损失。短对偶段另用周期权的绝对傅里叶和。
- [第 96 轮 · 配对两种分母后，偶数支有多大](notes/096-parity-mass.md)　配对分母 $p,2p$ 后，奇、偶支各自的平方质量都与 $n(\log n)^2$ 同阶。
- [第 95 轮 · 从小导子一次投影到整组加性频率](notes/095-frequency-layers.md)　按最大公因子分层并控制主特征，可同时删去所有约化分母 $r\mid N,\ r\le n^c$ 的加性频率， $n\le N\le4n$， $0 < c < 3/4$ 固定。
- [第 94 轮 · 用奇特征分离全和中的负项](notes/094-odd-projection.md)　按最大公因子分层后，逐个整数删去导子不超过 $n^c$ 的奇特征能量，任意固定 $0 < c < 3/4$ 均可。另列附加 GRH 输入的范围和张量度量的符号限制。
- [第 93 轮 · 提出平方因子，让三个可用区间相接](notes/093-square-windows.md)　两个标记同时展开，在 $1/2 < \rho < \alpha,\ \alpha+\rho\le1.0578$ 只余四枚均超过 $n^{0.24535}$ 的素因子及三条联合限制。
- [第 92 轮 · 用差值同余消去两段缺口](notes/092-periodic-difference.md)　对每个充分大的整数，在 $1/2 < \rho < \alpha, \alpha+\rho\le1.05$ 消去两段缺口项。四枚素因子都只需保留超过 $n^{0.2462}$ 的部分。
- [第 91 轮 · 按分母合并倒数相位的谱估计](notes/091-twist-energy.md)　对平方自由水平上的周期权，换尖点后先合并全部同分母相位，保留周期均方根。
- [第 90 轮 · 把移位的一部分送入差值指标](notes/090-shift-absorption.md)　若 $n$ 有指数在 $[0.027,0.073]$ 的约数，四素因子归约扩至 $\alpha+\rho\le1.05$。另给出只需检查 $n^2$ 的条件。
- [第 89 轮 · 两个自由除数与全部短因子的联合上界](notes/089-joint-prefixes.md)　在含缺口的分支中同时分解两个长除数，所有短因子的总乘积小于 $n^{0.00470}$。用完整位置与自由数上的两组限制消去密度。
- [第 88 轮 · 用缺口因子换出两侧自由整数](notes/088-gap-factors.md)　只要有一个短缺口因子，就可在中心化和中换出两侧自由整数。消去一整组配对，其余只需保留两个除数都大于 $n^{0.060608}$ 的项。
- [第 87 轮 · 双侧粗数换权与两个短缺口](notes/087-rough-markers.md)　在 $1.0468 < \alpha+\rho\le1.05$ 内将两侧素数换成粗合数，每侧只剩五类素因子组合。
- [第 86 轮 · 不对称标记的四素因子归约](notes/086-asymmetric-markers.md)　将单侧上限改为 $\alpha+\rho\le1.0468$，先换大标记，最后恢复素性。只需保留同时通过两条乘积限制的带符号计数。

- [第 85 轮 · 两个自由整数与两次零频](notes/085-double-completion.md)　保留大标记的一段自由因子后，在 $\alpha+\rho\le1.0468$ 内处理小标记的单长因子，非零频相对指数至多 $-0.007855$ 加小损失。

- [第 84 轮 · 把旧形式的缩放分给两个平方和](notes/084-split-spectrum.md)　合乘后大筛的指标从 $GMN$ 降到 $MN$，允许第二端系数有重数。

- [第 83 轮 · 移动下端后出现的线性主项](notes/083-density-moment.md)　同样保留 $S>0.820305$，两侧自由下端从 $n^{0.06025}$ 降至 $n^{0.055}$ 后，计数增加 $3n\mathfrak S(n)/343+O_A(n(\log n)^{-A})$。

- [第 82 轮 · 同一分拆合并后仍有任意大的负权](notes/082-varying-cut.md)　对任意固定正整数 $k$，构造总权为 $-k(\log p)(\log q)$ 的分拆。移动截点或取平均都保留该负值。

- [第 81 轮 · 在标记一侧消去密度](notes/081-marker-slice.md)　固定最小长因子，再合计同侧的另一个因子，四自由整数计数可直接加上 $S>0.820305$。

- [第 80 轮 · 四个自由整数的下端](notes/080-free-lengths.md)　在 $n^{0.507} < q < p\le n^{0.51}$ 中，每侧只留下四个自由整数与两个短系数。给出任意除数下端破坏密度消去的例子。

- [第 79 轮 · 光滑卷积与例外谱](notes/079-exceptional-blocks.md)　换层后用 Watt 的估计控制短端四次矩。可再逐行消去 $n^{0.5064} < q < p\le n^{0.5465}$ 中 $q\le n^{0.507}$ 的部分。

- [第 78 轮 · 第一次平方前把短变量分段](notes/078-short-blocks.md)　将两个短变量的差缩小，保留谱变换的小参数损失。逐行消去 $n^{0.5039} < q < p\le n^{0.5492}$ 中 $q\le n^{0.5064}$ 的部分。

- [第 77 轮 · 四个素因子的联合限制](notes/077-four-primes.md)　两标记的指数在 $(0.5039,0.51]$ 时，四个素因子都可限在 $n^{0.2478}$ 以上，同时 $dj>n^{0.1056}$。裁剪后仍可消去完整密度。

- [第 76 轮 · 越过第二道标记门槛](notes/076-full-threshold.md)　可将两侧的标记下界同时提到 $n^{0.4618}$。给出 $133/288$ 处整组调换自由因子也无余量的长度例子。

- [第 75 轮 · 三个独立光滑权](notes/075-three-boxes.md)　在平方自由模 $D\le x^{8/15-\delta}$ 上逐模处理三个自由变量，保留局部零频的修正。该分支可越过 $29/64$。

- [第 74 轮 · 三个自由变量与整条带的上端](notes/074-wider-strip.md)　另一标记取全范围时，较小标记的指数上端可取任意固定的 $\sigma < 29/64$。等号处模平均失去余量。

- [第 73 轮 · 消去一整条交叉项](notes/073-shortest-factor.md)　在 $n^{7/16} < q\le n^{0.438}$ 时，另一标记可取整个允许区间。第 16 轮的 $R\ast T$ 因而消去。

- [第 72 轮 · 按标记长度扩大逐行消去区域](notes/072-tilted-region.md)　较小标记指数为 $0.5$ 时，乘积上端从 $n^{1.0374}$ 提高到 $n^{1.07496}$。其他位置的上端随标记变化。

- [第 71 轮 · 内和同时容纳两侧除数](notes/071-paired-factors.md)　碰撞由两个内因子的乘积控制。中心化和中的双素数替换扩大到整个 $n^{7/16} < p,q\le n^{0.5234}$ 方形。

- [第 70 轮 · 标记化为两个素数的乘积](notes/070-prime-crossing.md)　在第 69 轮的范围内，首次过界的素因子把三个短变量合成完整卷积。可只替换一侧，给出相反的符号。

- [第 69 轮 · 每个标记化为两个自由因子](notes/069-twin-marker.md)　在 $n^{0.5039} < q < p\le n^{0.5088}$，标记和商各有两个自由整数。换向时保留合数标记的完整公因子。

- [第 68 轮 · 用自由整数替换大素因子](notes/068-free-spectrum.md)　对 $n^{0.5039} < q < p\le n^{0.5138}$，两侧商权均化为两个自由因子与一个不超过 $n^{0.010}$ 的短因子。新权仍有符号。

- [第 67 轮 · 双尾中的两个大素因子](notes/067-double-tail.md)　对 $n^{0.5039} < q < p\le n^{0.5098}$，只剩两侧除数各含一个大素因子的计数减密度，两个余因子都小于 $n^{0.0238}$。

- [第 66 轮 · 互反与谱系数合乘](notes/066-product-spectrum.md)　在 $p,q\le n^{0.52}$ 的方形内，原和可只保留两侧除数都超过 $n^{0.0255}$ 的部分。

- [第 65 轮 · 逐行估计中的两个光滑外变量](notes/065-row-spectrum.md)　纸面逐行消去 $q\le n^{0.5039}$、 $pq\le n^{1.0374}$ 的区域，以及 $q < p\le n^{0.50445}$ 的小三角。

- [第 64 轮 · 长段谱平均与粗数商](notes/064-long-spectrum.md)　对剩余区域的 $q\le n^{0.50095}$，左商可换成至多三个素因子的粗数。若 $q\le n^{0.448}$，至多两个。右商仍带符号。

- [第 63 轮 · 先后缩短两侧的截点](notes/063-two-cutoffs.md)　逐行抵消扩大到 $q\le n^{0.5039}$、 $pq\le n^{1.0148}$，包含两个素数标记同时超过平方根的一部分。

- [第 62 轮 · 小差值与短段的衔接](notes/062-close-frequencies.md)　纸面逐行消去 $q\le n^{0.494}$、 $pq\le n^{1.00005}$。短变量估计在 $q\le\sqrt n$ 时覆盖任意固定小正幂到 $n^{0.065}$。

- [第 61 轮 · 在谱平均中保留大移位](notes/061-spectral-average.md)　以短端四次矩配合固定指标的谱二次矩。水平 $F\asymp\sqrt z$、 $(F,z)=1$ 且 $M^2,N\le F$ 时，移位部分的平方损失降至 $z^{7/64}$。

- [第 60 轮 · 交换两侧的平均项](notes/060-swap-means.md)　在第 59 轮的范围内，只须考虑 $ak\le(pq/n)^2n^{2\varepsilon}$。这同时限制了两个余因子以及 $pd$ 与 $qj$ 的比值。

- [第 59 轮 · 两个大素因子](notes/059-prime-pair.md)　在 $q\le n^{0.494}$、 $pq\le n^{1.00005}$ 中把逐行估计归约到 $d=\ell a,\ j=rk$ 的中心化和。两个大素因子唯一，左余因子可限制在任意小的固定正幂以下。

- [第 58 轮 · 短段交界处的一个大素因子](notes/058-split-modulus.md)　对 $q\le n^{0.498}$，在两段之间只须估计含素因子 $r>Tn^{0.0038}$ 的右除数。余因子小于 $n^{0.0117}$，剩余中心化和未证。

- [第 57 轮 · 六次矩与重复频率](notes/057-six-cycle.md)　对固定 $\sigma < 221/448$，可逐行消去 $q\le n^\sigma$、 $pq\le n^{1.0019}$。按素数分别消元，允许合数模的不同素因子给出不同的重复频率。

- [第 56 轮 · 两个右除数一起进入内和](notes/056-inner-divisors.md)　对固定 $\sigma < 221/448$，短变量的下端可取任意固定小正指数。结合四角相关，逐行抵消扩大到 $q\le n^{0.49}$、 $pq\le n^{1.002}$。

- [第 55 轮 · 四角相关与逐行抵消](notes/055-four-corners.md)　保留完成求和中的非零频率，平均四个克洛斯特曼和的乘积。对 $q\le n^{0.48}$、 $pq\le n^{1.0025}$，逐行区间估计有任意次对数节省。

- [第 54 轮 · 最小素因子分层与短商绝对值上界](notes/054-rough-support.md)　将平方根附近的指数推进到 $\delta=0.021$。对短商表示取绝对值后得到 $O(nL^{2-\eta}(\log L)^{O(1)})$，其中 $\eta=0.08607133\ldots$。

- [第 53 轮 · 跨过平方根的整段抵消](notes/053-root-band.md)　对任意固定 $0 < \delta < 0.0075$，在 $|\log(q/\sqrt n)|\le L^\delta$ 内先对 $q$ 求和，再对 $p$ 取绝对值合计，得到 $o(n)$。每个 $p$ 可另选一个区间。

- [第 52 轮 · 平方根前的对数间隔](notes/052-log-window.md)　保留与目标共有的短因子，按频率权计算碰撞，把有界左权的适用范围推进到 $q\le\sqrt n/L^{K'}$。指数 $K'$ 随误差要求和权的幂次选取。

- [第 51 轮 · 平方根以下的有界左权](notes/051-rough-count.md)　对 $q\le n^\sigma$、固定 $\sigma < 1/2$，保留的高乘积区域内左商权可换成 $[-8,1]$ 中的整数，左侧绝对质量为 $O(n)$。

- [第 50 轮 · 长段的模数平均与最小素因子](notes/050-long-window.md)　对 $q\le n^{0.496}$，左商可换成 $n^{0.1105}$ 粗数。在保留的高乘积区域内，左商至多有四个素因子。

- [第 49 轮 · 高乘积区的整行抵消和幂次短距离配对](notes/049-product-wedge.md)　对固定低于 $19/40$ 的右标记指数，整行估计可越过 $pq=n$。在更宽的高乘积矩形内，固定同一个 $p$，在相对距离 $n^{-\omega}$ 内配对两种符号，总质量 $\gg nL^{0.012}$。

- [第 48 轮 · 两份短变量同时移动](notes/048-moving-short.md)　当 $q\le n^\sigma$、 $7/16 < \sigma < 1/2$ 时，可取 $\max(0,2\sigma-15/16) < \ell\le1/16$，处理 $n^\ell\le t\le U$ 的分离双线性权。

- [第 47 轮 · 固定较大标记的区间抵消](notes/047-row-intervals.md)　在两条线限定的区域，每个 $p$ 可独立选择一个 $q$ 区间。在第 45 轮示例中，同一 $p$ 下正负贡献可以在任意固定负对数幂的相对间距内配对。

- [第 46 轮 · 第二次平方中的模数平均](notes/046-second-spectrum.md)　将双线性估计推至 $q\le n^{0.468}$、 $n^{0.0005}\le t\le n^{3/32}$。左商可换成没有小素因子的整数。

- [第 45 轮 · 高乘积区逐个整数的两种符号](notes/045-high-rows.md)　在较小标记不超过 $n^{0.468}$ 的高乘积矩形内，每个大整数的正行和负行各自贡献 $\gg n(\log n)^{0.012}$。

- [第 44 轮 · 将公因子也放入平方](notes/044-mixed-diagonal.md)　对角按四因子等积计数，原题逐点归约到 $pq>n/\log^{51}(2n)$。

- [第 43 轮 · 平方后保留两个标记的平均](notes/043-modulus-average.md)　通过素因子分色和 Lichtman 定理，逐行消去全部 $pq\le n^{1-\delta}$ 的偏差。非对角在乘积边界仍有幂次余量。

- [第 42 轮 · 自由整数替换两侧的大素因子](notes/042-free-cofactor.md)　在第 41 轮的矩形内，两个商权都可以换成自由整数的计数，符号只依赖不超过 $n^{0.015}$ 的小除数。新权的完整密度有任意次对数节省。

- [第 41 轮 · 只剩一个大素因子的短除数](notes/041-one-large-factor.md)　对第 40 轮矩形的一个子区间，逐行归约到两侧各一个大素因子乘小于 $n^{0.010}$ 的整数。保留受限密度项。

- [第 40 轮 · 实际入选标记对的两种符号](notes/040-attached-prime.md)　在第 12 轮界外的一块矩形中，按倒数权几乎每对标记都有两种符号的解。每种符号的总质量均远大于线性尺度。

- [第 39 轮 · 中心化后逐个整数的正部和负部](notes/039-isolated-signs.md)　只计两侧都没有大标记的点，两种符号的质量分别至少为常数倍的 $n(\log n)^{0.012}$。

- [第 38 轮 · 两侧都只留平方根以上的分母](notes/038-concentrated.md)　结合窄标记段估计，两侧可同时限制到 $v>U/Y$、 $pv>\sqrt n Y$，其中 $Y=\exp(L^\delta)$。

- [第 37 轮 · 双侧投影与中心化](notes/037-bilateral-projection.md)　可在两侧分别调节小分母的权，逐整数只损失任意次对数小量。包含 $p$ 不整除频率时的负权。

- [第 36 轮 · 按倍数反演匹配共振](notes/036-multiple-projection.md)　对整个右标记区间，左标记不超过 $(2N)^\rho$ 时全圆相关的例外指数为 $2\rho-7/8$。在 $\rho=0.455$ 处降到 $0.035$。

- [第 35 轮 · 长商的幂次例外界](notes/035-cofactor-average.md)　左商至少为 $N^{1/16+\delta}$ 时，例外数至多为 $N^{1-2\delta}$ 乘对数幂。左商至少为 $\sqrt N$ 的区域，例外指数为 $1/8$。

- [第 34 轮 · 全部短商区间的共同例外集](notes/034-box-energy.md)　对真实素数对，同时控制商与除数的四个区间。几乎所有偶数上，内部的实际正部和负部都比线性量大一个对数幂。

- [第 33 轮 · 逐行指数和的局限](notes/033-matched-rows.md)　非负实数模型保持局部零项、行列和与逐项相对精度，逐行在任意区间、任意线性相位下的误差也很小，但总偏差为 $-4n+o(n)$。

- [第 32 轮 · 反复使用互补除数](notes/032-recursive-signs.md)　构造两族在整段上符号固定的粗短商。比较项的正负两部分各自至少比 $n\mathfrak S(n)$ 大一个固定对数幂。

- [第 31 轮 · 每对短商的局部密度](notes/031-local-model.md)　合计奇异级数后只留两个商都等于 $1$ 的主项。式 (1) 分离三个真实偏差，式 (7) 允许一侧区间随另一侧的商改变。

- [第 30 轮 · 两个短商的等价下界](notes/030-short-cofactor.md)　纸面上把余项写成 $a,b\le B$ 的带权素数对之和减 $n\mathfrak S(n)$，误差为 $o(n)$。

- [第 29 轮 · 平方根边界的窄段](notes/029-narrow-band.md)　用商权的稀疏性与二阶矩，消去 $X/\log^K n$ 到 $X$ 的标记对整个高标记区间的相关。

- [第 28 轮 · 最小素因子配对](notes/028-prime-boundary.md)　整块交叉项的一侧只留非负权。原素数标记不变，商最多有三个素因子。

- [第 27 轮 · 合计短除数的均方](notes/027-pooled-energy.md)　右标记上限为 $n^{0.455}$ 时，左侧任意双线性权的短因子可取到 $n^{0.1125}$。

- [第 26 轮 · 调整短除数分组](notes/026-shift-divisor.md)　消去 $q\le n^{0.455}$、 $p\le n^{0.5915}$ 的矩形，留下高端自相关和一块交叉项。

- [第 25 轮 · 合并标记素数](notes/025-pair-switch.md)　在 $p>n^{0.64}$ 段，把有序素数对改为单个素数，系数变成 $-2/3$。两种相关之和可估，个别项仍待处理。

- [第 24 轮 · 左侧短权相消](notes/024-rough-core.md)　移动乘积截点后，两次莫比乌斯反演消去左侧短权。交叉项只余三个标记素数与一个素数或半素数商。右侧仍有符号。

- [第 23 轮 · 三组模数的平均](notes/023-middle-moduli.md)　对合数标记先分配公因子，核对单位平均与原计数的比较项。交叉项进一步缩至 $pd>n^{0.6175}$。

- [第 22 轮 · 消去四变量和的一段](notes/022-factorable-count.md)　双向泊松保留整条零频线，将交叉项缩到 $pd>n^{0.61}$、 $k < n^{0.39}$。Lean 核验分配公因子、同余与长度。

- [第 21 轮 · 合并对偶频率与模数平移](notes/021-dual-shift.md)　对两个非零频率证明带权估计，包含非单位频率。典型长度下可省 $n^{0.025625}$，仍需处理原计数中的零频及端点。

- [第 20 轮 · 交叉项缩到四个自由变量](notes/020-balanced-range.md)　结合两条模平均估计，将 $R\ast T$ 归约到三个长标记因子与一个自由商。Lean 核验参数和剩余区间。

- [第 19 轮 · 固定除数的两次平方](notes/019-fixed-divisor.md)　仅减去模 $q$ 的平均值，将任意左侧短因子上端提高到 $n^{0.113}$。上轮六类和只剩四类。

- [第 18 轮 · 八阶分解与短因子合并](notes/018-marker-power.md)　把 $R\ast T$ 归约到含二至七个长自由因子的六类和。短因子总乘积小于 $n^{0.0005}$，Lean 核验八阶恒等式及系数。

- [第 17 轮 · 右侧短除数的抵消](notes/017-right-cancellation.md)　把左侧莫比乌斯权放宽到任意受约数函数控制的双线性权。对 $q\le n^{0.455}$ 覆盖左侧 $n^{0.0005}\le d\le U$，允许全部左标记。

- [第 16 轮 · 越过乘积边界的完整矩形](notes/016-split-marker.md)　在 $p\le n^{0.58},q\le n^{0.438}$ 内恢复全部短除数，逐个整数得到任意次对数节省。Lean 核验卷积、整除与指数。

- [第 15 轮 · 在高乘积区保留短除数](notes/015-two-stage-dispersion.md)　在较小标记不超过 $n^{0.438}$ 时，用两次柯西在纸面上消去另一侧 $d>n^{0.005}$ 的逐点相关。

- [第 14 轮 · 原积分的例外集](notes/014-moving-cutoffs.md)　保留全部截点与移动宽弧，纸面得到二次矩界。线性偏差的例外数至多为 $N^{11/24}$ 乘以对数幂。

- [第 13 轮 · 高乘积区的正行与负行](notes/013-both-signs.md)　每个固定开指数盒内，几乎所有偶数的正负质量都至少为线性量级。Lean 核验截断符号和例外计数不等式。

- [第 12 轮 · 同时保留两侧短除数](notes/012-two-short-divisors.md)　利用不同模数下的相位差，纸面消去更大的素数对区域。Lean 核验同余提升、对角重数和归一化指数。

- [第 11 轮 · 消去中间标记相关](notes/011-inverse-fourth-moment.md)　由逆元四次矩和频率重数推得逐点估计，纸面消去整个第二门槛。Lean 核验环恒等式、重数不等式及三个指数。

- [第 10 轮 · 同时取两个补集](notes/010-marker-complement.md)　换元后小分母主项消失，纸面归约到三个相关。Lean 核验截断卷积、端点与长度不等式。

- [第 9 轮 · 双侧截断的主项](notes/009-balanced-cutoff.md)　纸面识别硬截断产生的奇异级数，并构造相邻区间的补偿权。Lean 核验双线性分解、补偿等式和减号。

- [第 8 轮 · 一侧模数接近平方根](notes/008-one-small-modulus.md)　纸面证明带完整素数区间的一侧估计，允许任意固定次约数权。Lean 核验同余类约化与大筛后的长度不等式。

- [第 7 轮 · 低位稠密矩形](notes/007-dense-rectangle.md)　保留三线性估计的四项，纸面证明一块素数矩形的原余项有幂次节省。Lean 核验同余条件与指数。

- [第 6 轮 · 去掉全部宽弧](notes/006-large-denominators.md)　保留分子相位，按导子和公因子分组。纸面上归约到全圆格点和，Lean 核验周期与等比和引理。

- [第 5 轮 · 算术因子的一致衰减](notes/005-kernel-decay.md)　纸面证明宽弧主项有任意次对数节省。Lean 核验有限欧拉乘积不等式。

- [第 4 轮 · 宽弧的逐对逼近](notes/004-arc-approximation.md)　在较低素数段处理全部宽弧，在全部大素数段处理较小分母。Lean 核验了公因子双和恒等式。

- [第 3 轮 · 可消去的标记](notes/003-sparse-removal.md)　纸面估计消去高次素数幂、素数对角与稀疏配对。Lean 核验了分数间距、覆盖次数和条件归约。

- [第 2 轮 · 逐行平方的下界](notes/002-sparse-rows.md)　在原题宽弧扣除后，整块逐行柯西仍可能超出平方预算。纸面证明及三个已核验的有限引理。

- [第 1 轮 · 哪些平方项相消](notes/001-signed-overlap.md)　Lean 核验了共享端点的恒等式。39,600 行算术样本同时检验了行内与行间的抵消。

- [开题笔记 · 共享坐标的平方展开](notes/000-collision-budget.md)　纸面推导。比较两种误差上界，给出一个显示估计极限的例子。仍需估计真实算术行之间的抵消。

## English summary

This project tracks the large-marker part of the B33 signed residual in the binary Goldbach problem. The target is a one-sided lower bound for every sufficiently large even integer. The opening note isolates the cost of repeated indices in an auxiliary square expansion. The full estimate remains open here. Independent checks, counterexamples and alternative approaches are welcome.
