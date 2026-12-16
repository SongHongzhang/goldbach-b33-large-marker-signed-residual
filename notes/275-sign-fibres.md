# 按左商截断和的每个非零值分别消去

**第 275 轮，2026-12-16。** [上轮](274-stable-signs.md)说明每种符号都可能有很大的质量。这里保留右商完整的截断和，左商则可以先选正负，甚至先指定一个非零整数值。结论对每个充分大的整数成立。

## 逐行分开各个值

令 $L=\log(2n)$， $B=\lfloor n^{1/3}\rfloor$， $U=\lfloor n^{1/16}\rfloor$， $C(a)=\sum_{d\mid a,\ d\le U}\mu(d)$。取素数 $n^{7/16}< p\le n/(B+1)$， $n^{7/16}< q\le n^{0.507}$， $|b_q|\le1$。对 $j\in\mathbb Z$ 写

```math
T_j(p,I)=\sum_{q\in I} b_q(\log p)(\log q)
\sum_{\substack{pa+qv=n\\ a,v>B\\ P^-(a)\le U,\ C(a)=j}}C(v).
```

任取固定 $A,K>0$，有纸面估计

```math
\boxed{\sum_p\sum_{j\ne0}(1+|j|)^K\max_I|T_j(p,I)|
\ll_{A,K} nL^{-A}.}
\qquad (1)
```

可以逐 $p,j$ 选择不同区间。例如左商只取 $C_-(a)=\max(-C(a),0)$ 时，配完整 $C(v)$ 的和可消去。取 $C_+(a)$ 时，除 $P^-(a)>U$ 的部分外也一样。这强化了[第 272 轮](272-three-sieve.md)的单侧替换。未估计 $T_0$，也没有把右商改成绝对值。

## 两个强度不同的输入

先去掉 $v>B$，只影响 $qv\le n^{0.507}B$，按 $qv$ 合并并用约数界只费 $n^{0.507+1/3+o(1)}$。对 $h=n-pa>0$， $q\mid h$ 时 $C(h/q)=C(h)$，因为 $q>U$。故可把右权写成

```math
C(h)\sum_q\gamma_q\left(\mathbf1_{q\mid h}-\frac1q\right)
+C(h)\sum_q\frac{\gamma_q}q .
```

在这里可以先按[第 47 轮](047-row-intervals.md)分离行区间。第一项称为中心化部分。对任意 $|\alpha_m|,|\beta_t|,|\gamma_q|\le1$，存在固定 $c>0$ 使

```math
\left|\sum_{\substack{mt < n\\n^{0.015}\le t\le U}}
\alpha_m\beta_t C(n-mt)
\sum_q\gamma_q\left(\mathbf1_{q\mid n-mt}-\frac1q\right)\right|
\ll n^{1-c}.
\qquad (2)
```

这里需要核对[第 79 轮](079-exceptional-blocks.md)证明中节省的强度，不能只用其结论中的任意次对数节省。

* [第 58 轮](058-split-modulus.md)先中心化后， $q\mid n$、右除数与目标的大公因子、短变量的大平方部分均省固定幂次。保留 $mt\ne n$，取出小公因子后的参数损失为 $n^{O(\kappa)}$ 或约数级。第一项里不需要再加回素数模平均。
* [第 78 轮](078-short-blocks.md)在分段后对角及其余删项相对第一次平方的预算均有固定幂次余量。不同素数时四个零频逐组抵消，无须在该处使用莫比乌斯和。按第 79 轮，短端分段参数依次取 $0,0.014$，碰撞指数在 $\xi\le0.03$ 时至多 $0.014-0.015+O(\kappa)$，在其余处至多 $0.028-0.03+O(\kappa)$。完成后的零频和非零频平方指数至多 $-0.104,-0.000043$，另有可任取充分小的参数损失。故两次开方与有限次对数分离后仍有某个固定 $c$。这给出 (2)。

第二项只需任意对数节省，但要在展开坐标以前处理。对任意 $|u(a)|\le1$， $|w(p)|\le1$，有

```math
\sum_{\substack{pa < n\\a>B}} u(a)w(p) C(n-pa)\ll_A nL^{-A}.
\qquad (3)
```

按[第 19 轮式 (4)](019-fixed-divisor.md)的思路，改在 $a$ 上用柯西。切 $p$ 到 $P < p\le 2P$，记 $M=n/P$。内和模平方展开，固定 $p,p'$ 和两个除数 $d,e\le U$。由于两个素数都超过 $U$，对 $a$ 的两个同余相容当且仅当 $g=(d,e)$ 整除 $n(p-p')$。区间长度 $H\le M$ 只依赖 $p,p'$，计数为 $H/[d,e]+O(1)$。取整总误差 $O(P^2 U^2)$， $M\gg n^{1/3}$，故相对 $MP^2$ 省固定幂次。

主项写 $d=gs,\ e=gt$。对每个 $g$ 固定 $t$，合计 $s$ 出现

```math
\sum_{\substack{s\le U/g\\(s,gt)=1}}\frac{\mu(s)}s .
```

若 $g\le n^{0.01}$，由[第 8 轮](008-one-small-modulus.md)的受限莫比乌斯和可任意省对数， $g,t$ 仅费调和和。更大的 $g$ 令 $d_0=(g,n)$，则 $p-p'$ 是 $g/d_0$ 的倍数，包括零差。因 $g\le U < P$，合格对数至多常数倍的 $P^2d_0/g$。其余调和因子以外只需

```math
\sum_{g>n^{0.01}}\frac{(g,n)}{g^2}
\le \sum_{d_0\mid n}\frac1{d_0}
\sum_{h>n^{0.01}/d_0}\frac1{h^2}
\ll n^{-0.01}\tau(n).
```

由此得到 (3)。

## 选出长度合适且约数不多的因子

记 $\lambda=\log L$，取充分小的固定 $b>0$，令

```math
y=n^{b\log\lambda/\lambda}.
```

按所需的任意固定对数节省，先删以下三类左商。

1. $\tau(a)>L^D$，其中 $D$ 充分大。
2. 存在大于 $y$ 的素数的平方整除 $a$。
3. $a$ 的整个 $y$ 光滑部分超过 $n^{0.04}$。

第一类用固定阶约数矩。第二类在整数 $pa$ 上只有 $O(n/y)$ 个候选。第三类以 $\sigma=(\log\lambda)/(2\log y)$ 作幂次估计，候选整数 $pa$ 个数至多

```math
n\exp(-0.02\lambda/b)
\prod_{r\le y,\ r\ {\rm prime}}(1-r^{-1+\sigma})^{-1}.
```

乘积的对数为 $O(\lambda)$，常数可与 $b$ 无关。高次项一致可和，一次项在 $r\le y^{1/\log\lambda}$ 上只比素数倒数和多常数倍，其余至多 $O(\sqrt\lambda(1+\log\log\lambda))$。取 $b$ 足够小。合并同一 $pa$ 的表示后，所有非零值的绝对权合计至多 $L^{O(1)}\tau(pa)^{O_K(1)}\tau(n-pa)^{O(1)}$，按柯西可支付删项。对于第一类也可直接用 $\tau(pa)\ge\tau(a)$。删项在拆出大批坐标以前完成。

现在 $P^-(a)\le U$ 且 $C(a)\ne0$。故 $a$ 中不超过 $U$ 的全部素因子之积计重数必大于 $U$，否则是完整莫比乌斯和。即使删去 $y$ 光滑部分，余下 $(y,U]$ 中的素因子乘积仍超过 $n^{0.015}$。从大到小取最短前缀 $t$ 达到此值。若首枚就达到，则 $t\le U$。否则 $t < n^{0.03}$。写 $a=tk$。所有前缀条件等价于短端素因子范围、平方自由性、

```math
n^{0.015}\le t\le U,\qquad
t/P^-(t)< n^{0.015},\qquad
\max\big(\lbrace 1\rbrace\cup\lbrace r\mid k:y < r\le U,\ r\ {\rm prime}\rbrace\big)< P^-(t).
```

最后一条中 $r\mid k$ 表示只取 $k$ 的素因子。在 $k$ 端仍排除大于 $y$ 的素数平方，并限制光滑部分。故 $(t,k)=1$，分解唯一。关键是

```math
h=\tau(t)\le2^{\log U/\log y}=\exp(O_b(\lambda/\log\lambda))=L^{o(1)} .
\qquad (4)
```

对于保留的点， (3) 可按 $0 < |j|\le L^D$ 逐层使用，取 $u(a)$ 为所有左商限制的指示， $w(p)$ 吸收行相位、对数与 $\sum_{q\in I}\gamma_q/q$，归一化只花固定次对数。因而只余中心化部分。

## 将非线性选择分到短端和长端

固定 $h$，把 $t$ 的约数依大小列为 $d_1,\ldots,d_h$。有

```math
C(a)=\sum_{i=1}^h\mu(d_i) C_{U/d_i}(k).
```

规定一个向量 $x_i=\mu(d_i)C_{U/d_i}(k)$ 的全部整数坐标，要求它们的和为 $j$。先在长端加 $\tau(k)\le L^D$，故向量候选至多 $(2L^D+1)^h$ 个。对每个 $i$ 固定 $\mu(d_i)$，作为短端条件。固定 $k$ 后，使 $C_{U/d}(k)$ 等于指定值的 $d$ 是至多 $\tau(k)+1$ 个整数区间的并，因为每个 $k$ 的约数只产生一次跳变。故 $d_i$ 的限制可按[第 17 轮](017-right-cancellation.md)作几何和分离，频率绝对质量至多 $O(L^{D+1})$。对所有坐标同时使用后，长端仍可共同依赖 $k$，短端仍可共同依赖 $t$，无需独立选择约数。

前缀末条与 $tk>B$ 各只需一次区间分离， $\tau(tk)=h\tau(k)\le L^D$ 在固定 $h$ 时是长端条件。行区间与相位可逐 $p,j$ 选择。固定各分离频率后取 $m=pk$，合并每个 $m$ 的至多 $\tau(m)$ 种表示。全部向量、符号、分离与归一化代价至多

```math
n^{o(1)}\exp\big(O_D(h\log L)\big)=n^{o(1)}.
```

由 (4) 可知最后一步成立。因而 (2) 仍省固定幂次。这就证明 (1)。若反过来先把向量展开再对每项使用 (3)，任意固定次对数节省不能支付这里的总开销。

## 还剩哪些符号

在 $q\le n^{0.507}$ 范围内，上轮在左商构造的大量负值配对，按真实左商的每个负值合计后，右侧正负两份的差都可忽略。这个结论针对整个值层，不保证其任意子集也抵消。剩余的左粗数配右商两种符号，正是上轮已证明绝对值质量可能过大的部分。

下一步在该处保留右商的小因子，检查改变素数模平均与改变短除数权能否分别处理。两枚标记都超过当前谱范围时仍无此替换。原命题的逐偶数下界未证。

## 严格核验范围

[SignFibres.lean](../lean/SignFibres.lean) 中 `B33.fibre_join`、`B33.prime_average_gap`、`B33.prefix_exponent`、`B33.smooth_remainder`、`B33.counted_gap`、`B33.fibre_cost` 核验有限坐标重组、同余必要条件、前缀长度、光滑剩余量、计数代数及对数换算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SignFibres.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。中心化谱估计、解析论证和原命题尚未形式化。
