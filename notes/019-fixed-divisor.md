# 固定短除数，只减去素数模的平均值

**第 19 轮，2026-12-14。** 对 $X < q\le n^{0.438}$，本轮把[第 17 轮式 (1)](017-right-cancellation.md)中的 $\theta$ 从 $1/12$ 提高到 $0.113$。因此[上轮式 (1)](018-marker-power.md)可以将每个长因子的下端改为 $n^{0.113}$，同时将求和范围改为 $2\le r\le5$。依然只得到纸面归约，所余四类和还没有全部控制。

## 为什么要减平均值

沿用第 17 轮的 $B,U,X,L$ 和 $P_{I'}$， $I'\subseteq(X,n^{0.438}]$。取原文同样的任意约数权 $\alpha_m,\beta_t$。需要补证的部分是

```math
\left|\sum_{\substack{mt < n\\ n^{1/12} < t\le n^{0.113}}}
\alpha_m\beta_t P_{I'}(n-mt)\right|\ll_A n L^{-A}.
\qquad (1)
```

原来的第一次柯西在同一个平方内使用两个不同短除数。若固定短除数 $j$，泊松模数由约 $Q^2J^2$ 降到 $Q^2j$，却不能再靠 $j$ 的莫比乌斯权消去这个平方的零频。为此先将模 $q$ 的同余指示函数减去 $1/q$，保持模 $j$ 的条件不变。最后只对所减的平均项把所有 $j$ 放回同一个平方。

## 固定模数的一部分

令 $z$ 为 $[n^{0.9999},n]$ 中的整数， $M=z/T$， $n^{0.08}\le T\le n^{0.113}$， $X\le Q\le n^{0.438}$。固定 $j\le U$， $(j,z)=1$。令 $q\sim Q$ 为不整除 $z$ 的素数， $|\gamma_q|\le L^C$。这里 $v\sim V$ 表示 $V/2 < v\le V$。置

```math
D_j(m)=\sum_q\gamma_q
\sum_{\substack{t\sim T\\mt\equiv z\bmod j}}\beta_t
\left(\mathbf 1_{mt\equiv z\bmod q}-\frac1q\right).
```

取[第 15 轮](015-two-stage-dispersion.md)的光滑权 $\Psi$。下面证明

```math
\mathcal E_j=\sum_{m\in\mathbb Z}\Psi(m/M)|D_j(m)|^2
\ll \frac{MT^2}{j^2}n^{-0.001}.
\qquad (2)
```

这里可以让 $mt=z$ 出现在平方里。与第 17 轮不同，本轮的长度足以控制它。

### 相等的短变量

对 $t=t'$，若 $mt\ne z$，素数模的和由约数界和调和和控制为 $n^{o(1)}$，每个 $t$ 有 $O(M/j+1)$ 个符合模 $j$ 条件的 $m$。若 $mt=z$，只有 $\tau(z)$ 个因子对。合计上界为

```math
n^{o(1)}(MT/j+Q^2).
```

除以 $MT^2/j^2$，得到 $j/T\le n^{-0.0175}$ 和 $Q^2j^2/(zT)\le n^{-0.0789}$。

### 不同短变量的零频

设 $t\ne t'$，必须有 $(tt',j)=1$ 和 $t\equiv t'\bmod j$，故这样的短变量对有 $O(T^2/j)$ 个。素数分别记为 $x,w$。因 $t,t' < x,w$，若 $x=w$，两条素数同余不能同时成立。其余三个乘积项按模 $jx$ 或模 $j$ 计数，每一素数及短变量对的贡献至多 $n^{o(1)}M/(jx^2)$，合计 $\ll n^{o(1)}MT^2/(j^2Q)$。

若 $x\ne w$，用泊松求和。四项的零频有共同因子 $M\widehat\Psi(0)$，余下

```math
\frac1{jxw}-\frac1{jx}\frac1w-\frac1{jw}\frac1x+\frac1j\frac1{xw}=0.
```

只保留一条或零条素数同余的项，模数至多 $jQ\ll M n^{-0.38}$，故非零频之和可压至 $O(n^{-10})$。只须处理两条同余都保留时的非零频。

## 第二次平方把两个短变量都放在内层

写 $t'=t-jk$， $0 < |k|\le K=T/j$。令 $H_0=jQ^2/M$， $H=H_0n^\eta$， $\eta=10^{-5}$。同第 15 轮式 (4)，截到 $0 < |h|\le H$，尾部任意次衰减。若 $H < 1$，不再有余项。

用第 15 轮式 (5)，取其中的 $g=j,y=w$。选择 $t'\ell=1+jwb$， $Z=wb+k\ell$，于是 $t'Z=k+wtb$。提出 $1/H_0$ 及光滑振幅后，相位为

```math
e_{wt}(hzZ\bar x),\qquad e_c(a)=\exp(2\pi i a/c).
```

振幅包含实相位 $e(hz/(jxwt))$，对 $x\sim Q$ 的总变差为 $O(n^\eta)$。在 $(x,w)$ 上用柯西，外层权仅有 $\gamma_x\overline{\gamma_w}$。内层保留 $(t,k,h)$ 及两份短变量权。可把 $x$ 放宽到区间内整数，每项保持 $(x,wt)=1$。在原素数支集上这也排除了 $x=w$。变量 $Z$ 与 $x$ 无关。

记内和模平方在放宽后的 $x$ 与原来的 $w$ 上的和为 $\mathcal B$，令 $P=TKH$。则

```math
\frac{\mathcal B}{Q^2}\ll n^{\eta+o(1)}
\left(P+P^2\left(\frac{T}{\sqrt Q}+\frac1Q\right)\right).
\qquad (3)
```

为证此式，展开两组内变量，记 $t_i'=t_i-jk_i$。模数取 $V=wt_1t_2$，相位差为 $e_V(A_0\bar x)$，其中

```math
\begin{aligned}
A_0&=z(h_1t_2Z_1-h_2t_1Z_2),\\ A_0t_1't_2'&\equiv z\Delta\bmod w,\\ \Delta&=h_1k_1t_2t_2'-h_2k_2t_1t_1'.
\end{aligned}
```

若 $\Delta\ne0$，用[第 12 轮式 (6)](012-two-short-divisors.md)的区间逆元界，对 $x$ 的和至多

```math
n^{\eta+o(1)}\left(\sqrt Q\,T+Q\frac{(z\Delta,w)}w\right).
```

这里 $\Delta$ 与 $w$ 无关，按 $w$ 求和时，公因子比之和至多 $n^{o(1)}$。除以 $Q^2$ 后得到 (3) 中的两项非对角代价。

若 $\Delta=0$，两个分数 $h_i k_i/(t_i t_i')$ 相等。固定第一组三元组，记 $D_0=(h_1k_1,t_1t_1')$。第二个分母是约分后分母的倍数，处于 $(T^2/4,T^2]$，故选择数 $O(D_0)$。每个分母至多有 $n^{o(1)}$ 个有序因子对，而 $k_2,h_2$ 随之确定。由

```math
(hk,tt')\le(h,tt')(k,t^2),\qquad t'\equiv t\bmod |k|,
```

先对 $h$ 再对 $k$ 用 $\sum_{1\le i\le Y}(i,d)\le Y\tau(d)$，分数相等的总对数至多 $P n^{o(1)}$。这证明了 (3)。

## 指数与主项的恢复

由柯西，非零频的上界为 $O(n^{o(1)}Q\sqrt{\mathcal B}/H_0)$。用 $Q^2P/H_0=(MT^2/j^2)H$，除以 (2) 右侧的 $MT^2/j^2$ 后，所得上界是

```math
\ll n^{\eta/2+o(1)}
\left(\frac H{TK}+\frac{H^2T}{\sqrt Q}+\frac{H^2}Q\right)^{1/2}.
```

括号中三项依次至多 $n^{\eta-0.0789}$、 $n^{2\eta-0.0028}$ 和 $n^{2\eta-0.33}$。最紧的一项用到

```math
2/16+(7/2)(0.438)+3(0.113)-2(0.9999)=-0.0028 .
```

故 (2) 成立。再对 $m$ 用柯西， $\sum_{m\le2M}\alpha_mD_j(m)$ 的模长至多 $n^{-0.0005+o(1)}z/j$，可以按 $j$ 作调和求和。

现在按[第 17 轮末节](017-right-cancellation.md)处理 (1)，放宽 $b>B$、删去大公因子、按 $s=(qj_{\rm old},n)$ 分组、分配 $s_1,s_2$ 并切分倍比段。此时 $t$ 被缩短至多 $n^{0.0001}$ 倍，仍满足 $T\ge n^{0.08}$。用该轮的区间分离精确保留 $mt < z$。在每段中，上面已处理减过平均值的部分。加回的部分除去 $\sum_q\gamma_q/q$ 和常数权后，具有形式

```math
\sum_{m\le2M}\alpha_m
\sum_{\substack{j\le U/s\\(j,sz)=1}}\mu(j)
\sum_{\substack{t\sim T\\mt\equiv z\bmod j}}\beta_t .
\qquad (4)
```

这里 $t$ 上的互素限制和区间分离因子已经并入 $\beta_t$。要估计 (4)，再对 $m$ 用柯西，此次在平方内保留所有 $j$。两条同余的合并模数至多 $U^2$，远小于 $M$。所以非零频总量可以压至 $O(n^{-10})$。零频按 $j_1=gu,j_2=gv$ 分组，系数为 $M\widehat\Psi(0)/(guv)$，要求 $g\mid t-t'$ 和 $(t,gu)=(t',gv)=1$。对角 $t=t'$ 按 $g,u,v$ 调和求和，至多 $MT n^{o(1)}$。其余项在 $g\le n^{0.002}$ 时对 $u$ 使用第 17 轮式 (3) 的受限莫比乌斯和，端点为 $U/(sg)$。较大的 $g$ 仍用 $O(T^2/g)$ 个短变量对和 $\sum g^{-2}$ 的尾界。由此 (4) 得任意次对数节省。乘回 $\sum_q\gamma_q/q$ 并按第 17 轮的约数矩合并 $s,s_1$，就证明了 (1)。

## 对八阶分解的作用

在第 18 轮式 (1) 中，若任一 $x_i\le n^{0.113}$，按顺序选第一个作 $t$，把其余变量乘成 $m$。条件 $p\in I$ 按上轮分离， $\log p$ 拆成 $\log t+\log(p/t)$，故 (1) 可用。六个剩余长因子的乘积会超过 $n^{0.678}>n^{2/3}$，所以只剩二至五个。

[FixedDivisor.lean](../lean/FixedDivisor.lean) 中 `B33.centered_density`、`B33.moving_determinant`、`B33.gap_gcd`、`B33.fixed_budget` 和 `B33.five_or_less` 核验零频恒等式、判别式、分母的公因子、三个指数与因子数上限。按[第 1 轮环境](001-signed-overlap.md)运行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/FixedDivisor.lean
```

公理仅有 `propext`、`Classical.choice`、`Quot.sound`。解析估计仍依赖前述纸面步骤，冻结命题尚未证明。
