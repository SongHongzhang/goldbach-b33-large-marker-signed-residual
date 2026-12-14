# 低位稠密矩形的逐点估计

**第 7 轮，2026-12-14。** 对每个充分大的整数 $n$，保留原来的余因子截点和宽弧，在以下素数矩形以及它的转置上，带符号余项的绝对值为 $O(n^{1-c})$，其中 $c>0$ 是常数。

```math
n^{7/16} < p\le n^{0.444},\qquad n^{59/128} < q\le n^{0.462}.
\qquad (1)
```

这是纸面结论。全圆与宽弧各有一个主项，二者相减才给出这个幂次节省。结合[算术因子衰减](005-kernel-decay.md)，也允许在[全圆目标](006-large-denominators.md)中以 $o(n)$ 代价删去 (1)。

## 一个可复用的除数和估计

取 $0\le s\le t\le 0.6$， $0 < \delta\le 1/10$ 固定，假设

```math
16t+11s\le14-\delta,\qquad 13t+20s\le17-\delta.
\qquad (2)
```

设 $\alpha_u,\beta_v$ 分别支于 $u\le n^t,v\le n^s$，模长一致为 $n^{o(1)}$。令 $f(x)$ 为 $1,\log x,\log(1-x),\log x\log(1-x)$ 中任一个。则某个 $c=c(\delta)>0$ 使

```math
\begin{aligned}
&\sum_{0 < m < n}f(m/n)
\left(\sum_{u\mid m}\alpha_u\right)
\left(\sum_{v\mid n-m}\beta_v\right)\\ &\quad=n\int_0^1 f(x) dx
\sum_{\substack{u,v\\(u,v)\mid n}}\alpha_u\beta_v\frac{(u,v)}{uv}
+O(n^{1-c}).
\end{aligned}
\qquad (3)
```

常数允许依赖系数的增长界。记 $\eta=\delta/500$。取光滑截断，在 $[2n^{-\eta},1-2n^{-\eta}]$ 上为一，支于 $[n^{-\eta},1-n^{-\eta}]$，取值在 $[0,1]$，乘上 $f$ 得 $W$。可用固定平滑阶跃的两次缩放构造。每个固定阶数 $j$ 的导数一致为 $O_j(n^{j\eta}\log^2(2n))$。

将两侧的 $f$ 换成 $W$，误差合计 $O(n^{1-\eta+o(1)})$。左侧按 $m$ 合并，用约数界。右侧端点的积分误差为 $O(n^{-\eta}\log^2(2n))$，系数绝对和按 $g=(u,v)\mid n$ 拆开后至多是 $n^{o(1)}\sum_{g\mid n}1/g$。

## 同余类与泊松求和

有解必有 $g\mid n$。置 $u=ga,v=gb,z=n/g$，此时 $(a,b)=1$。令 $m=uk$，则 $k\equiv z\bar a\bmod b$，横线表示乘法逆元。采用 $\widehat W(y)=\int W(x)e(-xy) dx$，其中 $e(x)=\exp(2\pi i x)$。对 $k$ 作泊松求和得

```math
\frac{z}{ab}\sum_{h\in\mathbb Z}
\widehat W\left(\frac{hz}{ab}\right)
 e\left(\frac{hz\bar a}{b}\right).
\qquad (4)
```

模一时指数取一。零频恰为 (3) 中的单对主项。相同 $g$ 的两侧系数为 $\alpha_{ga},\beta_{gb}$，唯一联合条件是互素。

把 $a,b$ 分到上端点为 $M,N$ 的倍比区间，分别从 $n^t/g,n^s/g$ 向下对半。若 $MN\le n^{9/10}$，每对的离散和减积分主项至多为 $\int|W'|=O(n^\eta\log^2(2n))$，由相邻格点间逐段比较可得。故这类块已足够小。其余块两尺度均大于 $n^{3/10}$。记 $H_0=MN/z$。由分部积分， $|\widehat W(y)|\ll_j\log^2(2n)n^{j\eta}|y|^{-j}$。于是 $|h|>H_0 n^{2\eta}$ 的总尾部可忽略。事实上每对在外因子 $z/(ab)$ 计入后为

```math
\ll_j H_0^{j-1} n^{j\eta}\log^2(2n)
\max(1,H_0 n^{2\eta})^{1-j}
\le n^{(2-j)\eta+o(1)}.
```

取充分大的固定 $j$ 即可，这也包括截点小于一时的全部非零频。

## 分离耦合权

正负频率分开，取 $L/2 < |h|\le L$， $1\le L\le H_0n^{2\eta}$，从截点向下分组。提出 $H_0^{-1}$，剩下的 $M/a,N/b$ 分到各自系数。取固定光滑紧支函数 $\chi$，在 $[-\log 2,\log 4]$ 上为一。作对数坐标变换

```math
y=\log\frac{|h|MN}{Lab},\qquad
G(y)=\chi(y)\widehat W\left(\pm(L/H_0)e^y\right).
```

前两阶导数及函数本身的积分范数至多 $n^{4\eta+o(1)}$，因为 $\widehat W$ 的前两阶导数由 $W$ 的绝对矩控制。由零次与二次分部积分， $\int|\widehat G|\ll n^{4\eta+o(1)}$。反演后 $e(\xi y)$ 分成常数及 $|h|,a,b$ 各自的纯虚幂。三组系数的二范数乘积至多为 $\sqrt{LMN} n^{o(1)}$，一致于 $\xi$。这一步保留了 (4) 的原相位。

## 先看对称估计

[Bettin–Chandee 定理 1 式 (1.2)](https://arxiv.org/pdf/1502.00769#page=2) 的分子参数取非零整数 $\vartheta=\pm z$，第三个变量为 $|h|$。其因子 $(1+|\vartheta|L/(MN))^{1/2}\ll n^\eta$。在二范数外另有两项

```math
(LMN)^{7/20}(M+N)^{1/4},\qquad
(LMN)^{3/8}\big(L(M+N)\big)^{1/8}
```

以及任意小的幂损失。因为 $\sqrt{LMN}/H_0\le\sqrt z n^\eta$，代入长度上界，先不计平滑等损失，两支关于 $n$ 的指数至多为

```math
\frac3{20}+\frac7{10}(s+t)+\frac{\max(s,t)}4,
\qquad
\frac78(s+t)+\frac{\max(s,t)}8.
```

代入最初较窄矩形的 $s=0.439+1/16,t=0.462+1/16$，分别为 $0.999325$ 和 $0.9633125$。取 $\eta=10^{-5}$ 时，分离、长度扩张、分子因子和定理的小幂合计可压在 $8\eta+o(1)$ 以内。这足以处理较窄矩形。要证明 (2) 范围内的 (3)，接下来保留方向。

## 保留四项的估计

用[同文第 7 节式 (7.1)](https://arxiv.org/pdf/1502.00769#page=25)，让允许长度较大的变量 $a$ 处在逆元端。四项为

```math
L^{1/2}M^{1/2}N^{3/8},\quad
L^{1/2}N^{7/8},\quad
L^{1/5}M^{3/5}N^{7/20},\quad
L^{7/20}M^{3/10}N^{13/20}.
\qquad (5)
```

该式在四项外有二范数乘积、 $(LMN)^\varepsilon$ 和 $(1+|\vartheta|L/(MN))^{1/4}$。为明确处理论文第 2 节的互素化，先按 $w=(b,z)$ 分开，写 $b=wb_0$，将相位改用 $\vartheta/w$ 与模数 $b_0$。保留 $(a,w)=1$ 在第一组系数， $(b_0,z/w)=1$ 在第二组系数， $(a,b_0)=1$ 仍在求和中。第二尺度变为 $N/w$，分子比值不变，二范数不增，各项可用原 $N$ 放大。若 $N/w < 1$ 则无项。因 $w\mid z$，只损失 $n^{o(1)}$。这里 $M>n^{3/10}$，其余参数均在 $M$ 的固定幂内。

写 $\gamma=\log_n g$， $\ell=\log_n L$， $m_0=\log_n M,v_0=\log_n N$， $h_0=m_0+v_0-1+\gamma$。则 $\ell\le h_0+2\eta$。计入分离、分子和取足够小的 $\varepsilon$ 后，公共指数至多

```math
-h_0+(\ell+m_0+v_0)/2+6\eta+o(1).
```

先把 $\ell$ 换成上界，公共指数变成 $(1-\gamma)/2+7\eta+o(1)$，再把 (5) 中的 $m_0,v_0$ 放大到 $t-\gamma,s-\gamma$，同步放大 $\ell$ 的上界。四项的总指数依次至多为下列值各加 $8\eta+o(1)$。

```math
t+\tfrac78s,\qquad
\tfrac12t+\tfrac{11}8s,\qquad
\tfrac3{10}+\tfrac45t+\tfrac{11}{20}s,\qquad
\tfrac3{20}+\tfrac{13}{20}t+s.
```

这里已丢去 $\gamma$ 带来的进一步节省。在 (2) 下，四项计入损失均至多 $1-\delta/40+o(1)$。求和只有约数与对数损失。合并端点误差即得 (3)，例如可取 $c=\eta/2$。

## 回到原矩形

记 $B=\lfloor n^{1/3}\rfloor,U=\lfloor n^{1/16}\rfloor$。在 (1) 内，先去掉 $a,b>B$ 的限制。全圆条件 $pa+qb=n$ 下，改动只影响两端共 $O(n^{0.462}B)$ 个整数频率，每个频率合并后权为 $n^{o(1)}$。余因子上界自动成立。

将除数合并成 $u=qj,v=pd$，其中 $1\le j,d\le U$。赋予系数 $(\log q)\mu(j),(\log p)\mu(d)$。素数都大于 $U$，故分解唯一。两个区间不交，故 $(u,v)=(d,j)$。取 $t=0.5245,s=0.5065,\delta=1/50$，满足 (2)。由 (3) 取 $f=1$，全圆主项为

```math
n K(U,n)\sum_p\frac{\log p}p\sum_q\frac{\log q}q,\qquad
K(U,n)=\sum_{\substack{d,j\le U\\(d,j)\mid n}}
\frac{\mu(d)\mu(j)(d,j)}{dj}.
```

[第 4 轮式 (1)](004-arc-approximation.md) 取 $P=n^{0.462},D=B$ 给出宽弧主项。其 $Z_{pq}=(n-B(p+q))_+$ 换成 $n$ 的代价至多 $n^{0.462+1/3+o(1)}$，因为 $|K|\le n^{o(1)}$。两个主项完全相消。所有误差均有幂次节省，(1) 的余项可取 $c=1/50000$。交换两侧即得转置。

## 严格核验的范围

[Progression.lean](../lean/Progression.lean) 的 `B33.poisson_class` 核验正余因子的存在唯一性与同余条件等价，给定模逆元。`B33.symmetric_budget`、`B33.asymmetric_budget` 和 `B33.expanded_box` 分别核验原矩形的两支指数、放大长度后的四项指数及扩大矩形的参数。按[第 1 轮环境](001-signed-overlap.md)运行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/Progression.lean
```

四条定理仅依赖 `propext`、`Classical.choice`、`Quot.sound`。泊松求和、外部三线性估计、(3) 与原题的组合仍属纸面推导。大标记的其余范围仍需逐点估计。
