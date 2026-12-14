# 把抵消移到右侧的短除数

**第 17 轮，2026-12-14。** [第 15 轮](015-two-stage-dispersion.md)要求左侧短变量带莫比乌斯权。右侧保留完整除数和时，可以换一处消去零频。这样左侧任何一组因子的乘积落在适当区间内都能使用同一估计。

## 任意左侧双线性权

记 $B=\lfloor n^{1/3}\rfloor$， $U=\lfloor n^{1/16}\rfloor$， $X=n^{7/16}$， $L=\log(2n)$， $C(b)=\sum_{j\mid b,\ j\le U}\mu(j)$。取区间 $I'\subseteq (X,n^\rho]$，定义

```math
P_{I'}(r)=\sum_{\substack{q\in I',\ q\ {\rm prime}\\ qb=r,\ b>B}}(\log q) C(b).
```

取参数满足

```math
7/16 < \rho\le 0.465,\qquad
0.0005\le\theta\le 1/12,\qquad 7\rho+5\theta\le 3.498.
```

对任意固定 $A,C_0>0$ 及分别受 $L^{C_0}\tau(m)^{C_0},L^{C_0}\tau(t)^{C_0}$ 控制的复系数 $\alpha_m,\beta_t$，逐个大整数有纸面估计

```math
\left|\sum_{\substack{mt < n\\n^{0.0005}\le t\le n^\theta}}
\alpha_m\beta_t P_{I'}(n-mt)\right|\ll_{A,C_0} n L^{-A}.
\qquad (1)
```

例如 $(\rho,\theta)=(0.438,1/12)$ 和 $(0.455,1/16)$ 都适用。短变量可以是自由整数、对数权、素数权或若干卷积因子的乘积。模数端的 $j$ 要保留足够长的截断莫比乌斯和。

## 互素情形

沿用[第 15 轮式 (2) 至 (8)](015-two-stage-dispersion.md)的记号， $v\sim V$ 表示 $V/2 < v\le V$。令

```math
n^{0.9999}\le z\le n,\qquad M=z/T,\qquad
n^{0.0004}\le T\le n^\theta,\qquad
X\le Q\le n^\rho,\qquad n^{0.06}\le V\le U .
```

其中 $z$ 为整数。设 $1\le b_0\le n^2$， $q\sim Q$ 为与 $z$ 互素的素数， $|\gamma_q|\le L^{C_0}$。则

```math
\left|\sum_{m\le2M}\alpha_m
\sum_q\gamma_q
\sum_{\substack{j\le V\\(j,b_0 z)=1}}\mu(j)
\sum_{\substack{t\sim T\\mt\equiv z\bmod qj\\mt\ne z}}\beta_t\right|
\ll_{A,C_0} z L^{-A}.
\qquad (2)
```

在 $m$ 上用柯西，外层平方和 $\ll ML^{O_{C_0}(1)}$，见[第 8 轮的约数矩](008-one-small-modulus.md)。把 $j$ 分为完整初段 $j\le n^{0.005}$ 和其上的倍比段，后者可在下端截短。每段分别用第 15 轮的光滑非负权 $\Psi(m/M)$，证明内和模平方对所有整数 $m$ 的加权和为 $O_D(MT^2L^{-D})$， $D$ 可任取。

### 对角没有零差项

若 $t=t'$，两个模数都整除非零的 $mt-z$。由唯一分解及约数界，贡献至多 $MT n^{o(1)}$。若 $t\ne t'$，两模数的素数部分必不同。即使暂时放回 $mt=z$，仍由另一条同余得到 $t'\equiv t\bmod q_2$，因 $q_2\nmid z$ 而 $t,t' < q_2$，不可能。另一侧同理。故在非对角部分可以直接使用完整等差数列的泊松公式。

这样就消去了第 15 轮中 $Q^2J^2$ 的代价。式 (2) 中排除 $mt=z$ 是实质条件。

### 零频由右侧抵消

写 $j_1=gu,j_2=gv$， $g=(j_1,j_2)$。非零权要求 $g,u,v$ 平方自由且两两互素， $g\mid t-t'$。泊松零频的系数是

```math
\frac{M\widehat\Psi(0)}{gq_1q_2uv}.
```

在一段中固定 $q_1,q_2,t,t',g,v$，只对 $u$ 求和。由 $q_i>U,T$，所有与 $u$ 有关的条件和权恰合成

```math
\sum_{\substack{gu\ \text{在本段}\\(u,gvb_0zt)=1}}\frac{\mu(u)}u .
\qquad (3)
```

这里用到 $\mu(gu)\mu(gv)=\mu(g)^2\mu(u)\mu(v)$。若 $g\le n^{0.002}$，初段的上端及其余段的两个端点除以 $g$ 后均至少为 $n^{0.003}$。由[第 8 轮式 (4) 后的受限莫比乌斯和](008-one-small-modulus.md)，(3) 对任意固定 $E$ 都是 $O_E(L^{-E})$，因为互素限制中的整数至多是 $n$ 的固定次幂。再对 $v,g,q_1,q_2$ 作调和求和，且 $\sum_{t\sim T}|\beta_t|\ll TL^{O_{C_0}(1)}$，即可任取所需的对数节省。

若 $g>n^{0.002}$，非对角要求 $g\le T$，满足 $g\mid t-t'$ 的短变量对至多 $O(T^2/g)$ 个。其余各项直接取绝对值，得到

```math
\ll MT^2 n^{o(1)}\sum_{g>n^{0.002}}g^{-2}
\ll MT^2 n^{-0.002+o(1)}.
```

把初段保持完整很重要。对只有 $j=1$ 的单独一段不能声称 (3) 有节省。

### 非零频与指数

初段的泊松尺度至多 $Q^2 n^{0.01}/M$，其指数为

```math
2\rho+0.01+\theta-0.9999\le -0.011 .
```

故多次分部积分后非零频总量可取为 $O(n^{-10})$。其余倍比段记为 $j\sim J$。第 15 轮的换元和第二次平方仅用到 $|\beta_t|\le n^{o(1)}$。具体地，取 $R=J/g$， $K=T/g$， $H=n^\eta Q^2J^2/(gM)$， $\eta=10^{-5}$。第二次平方时把 $q_1u,q_2,t$ 放在外面，内层保留 $v,(t-t')/g$ 和泊松频率。对不同分数，模数 $q_2tvv'$ 的区间逆元和仍用[第 12 轮式 (6)](012-two-short-divisors.md)的 [Weil 界](https://arxiv.org/pdf/2304.11696#page=10)。分数碰撞仍按约分后的分母计数，固定 $t$ 至多 $RKH n^{o(1)}$ 对。没有用到 $t$ 的平方自由性。

因此第 15 轮式 (8) 仍给出固定 $g$ 的界

```math
\ll\frac{MT^2}{g^2}n^{\eta/2+o(1)}
\left(\frac H{RK}+H^2\sqrt{T/Q}+\frac{H^2}{Q}\right)^{1/2}.
```

三项分别至多

```math
g n^{\eta-0.0074},\qquad
g^{-2}n^{2\eta-0.0008},\qquad
g^{-2}n^{2\eta-0.188}.
```

中间一项用 $(7\rho+5\theta)/2+4/16-2(0.9999)\le-0.0008$。第一项开方后的 $g^{1/2}$ 可与外面的 $g^{-2}$ 一起求和。至此得到 (2)。

## 恢复原变量

在 (1) 中放宽 $b>B$ 只影响 $n-mt\le n^\rho B$，代价 $O(n^{\rho+1/3+o(1)})$。展开 $C(b)$，将原变量暂记为 $m_0,t_0,j_{\rm old}$，令 $s=(qj_{\rm old},n)$。若 $s>n^{0.0001}$，用 $s\mid m_0t_0$ 及频率的约数界，代价至多 $n^{1-0.0001+o(1)}$。

否则 $s$ 平方自由， $s\mid j_{\rm old}$。置

```math
s_1=(s,t_0),\qquad s_2=s/s_1,\qquad
j_{\rm old}=sj,\qquad t_0=s_1t,\qquad m_0=s_2m,\qquad z=n/s .
```

因 $(s_2,t)=1$，必有 $s_2\mid m_0$。反向只要求 $(s_2,t)=1$，允许 $t$ 与 $s_1$ 不互素。新模数满足 $(qj,z)=1$， $(j,s)=1$，且 $\mu(sj)=\mu(s)\mu(j)$。此时同余恰为 $mt\equiv z\bmod qj$，还需 $mt < z$。对 (2) 取 $V=U/s$， $b_0=s$。

按原上端点向下切分 $t,q$ 倍比段，有 $t\ge n^{0.0004}$ 和 $m\le2M$。要精确加上 $mt < z$，可用[第 8 轮](008-one-small-modulus.md)的区间分离。对 $m$ 取相位 $e(m\xi)$，对 $t$ 取 $\sum_{1\le k\le\lfloor(z-1)/t\rfloor}e(-k\xi)$，在 $[0,1]$ 积分。后者除以 $\min(n,1/(2\Vert\xi\Vert))$ 后模长至多一，归一化因子的积分为 $O(L)$。始终保留 $mt\ne z$。系数 $\alpha_{s_2m},\beta_{s_1t}$ 先分别除以 $\tau(s_2)^{C_0},\tau(s_1)^{C_0}$，再应用 (2)。最终因 $s$ 平方自由，

```math
\sum_{s\mid n}\frac ns \tau(s)^{C_0+1}\ll n L^{O_{C_0}(1)}
```

由约数矩分部求和即得。取足对数节省便证明了 (1)。

## 适用范围和核验

例如对 $q\le n^{0.455}$ 可直接消去左侧 $n^{0.0005}\le d\le U$ 的全部贡献，左标记 $p$ 可到 $n/(B+1)$。写 $m=pk,t=d$ 即可，条件 $dk>B$ 用同样的区间分离，在合并 $pk$ 前把相位放在 $k$ 上。较小的 $d$ 以及两个标记都较大的部分仍需另证。

[RightCancellation.lean](../lean/RightCancellation.lean) 中 `B33.spike_diagonal` 核验零差只在对角出现的自然数情形，`B33.exclusions` 和 `B33.separate_zero` 核验 (3) 的互素条件与求和因子，`B33.right_budget` 核验四个指数。按[第 1 轮环境](001-signed-overlap.md)运行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RightCancellation.lean
```

公理只用 `propext`、`Classical.choice`、`Quot.sound`。解析输入、完整求和估计和冻结命题尚未形式化。
