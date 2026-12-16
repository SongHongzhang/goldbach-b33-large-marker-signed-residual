# 消去共同单位，再同时考察一个比值和它的逆

**第 248 轮，2026-12-16。** 本轮只考虑素数模 $q$。从[上一轮](247-lifted-planes.md)的许多不同有序对出发，两条关系共用第二个单位时可以消去它。若消元重数集中在大公因子上，则得到一个短倍数集。否则消元强迫两个端点共用分母。再对第一个端点取逆，两边所需的高度都必须超过平方根。

## 结论

假设[第 243 轮的端点大值组](243-three-ratios.md)存在，且特征全奇。固定 $2/13 < m < 5/26$，写 $M=q^{m+o(1)}$， $B=q^{4/13}$， $N=B^2$。本轮的 $N$ 仅表示集合规模。符号 $\lesssim$ 允许 $q^{o(1)}$ 倍损失， $\asymp_{\ast}$ 表示两个方向都成立。可取逆闭单位集合 $A$， $|A|\asymp_{\ast} N$，在其上 $|Z|\asymp_{\ast}1/B$，使沿子列至少有下列一项成立。

**一、短倍数集中。** 有整数尺度 $M^2/B\lesssim D\lesssim M$，子集 $C\subset A$， $|C|\asymp_{\ast}N$，对每个 $c\in C$ 有整数 $D\le d(c)<2D$，满足

```math
 |\{d(c)c\bmod q:c\in C\}|\asymp_{\ast} N/D .
 \qquad (1)
```

像集可取成每个点都有 $\asymp_{\ast}D$ 个原像。

**二、两个方向的共同分母。** 有 $T\le T'$，满足

```math
 \boxed{q^{7/13}\lesssim T\le T'\lesssim q^{8/13},\qquad
 TT'^3\gtrsim q^{31/13},\qquad T'\gtrsim q^{31/52}.}
 \qquad (2)
```

有 $\asymp_{\ast}N$ 个相同的 $b\in A$，对 $b$ 使用高度 $T$，对 $b^{-1}$ 使用高度 $T'$，必要时交换两个方向。具体地，存在 $K$ 个正分母 $z\le T$，每个分母使 $\asymp_{\ast} E$ 个 $a\in A$ 满足

```math
 az\equiv x\bmod q,\qquad 0 < |x|\le T.
```

其中 $K E^2\asymp_{\ast} NT$，每个所选的 $b$ 至少有 $\gtrsim T/E$ 个这样的分母。对 $b^{-1}$ 有对应的 $K',E',T'$。还可要求

```math
 q/T'\lesssim E,E'\lesssim q^{6/13}.
```

这是必要条件，尚未排除两个分支。

## 从有序对取图

由第 245 轮，可先删去本原高度不超过 $\sqrt q/3$ 的方向，再对剩余同余解取绝对值。非同余项由第 243 轮的均匀项控制。取 $P=q^{m+o(1)}$ 为截频上限。若其中一个比值有约分高度不超过 $H_0=\sqrt q/(10P)$，例如 $b=x/z$，则由 $rb+sc+t=0\bmod q$ 得到方向

```math
 (sx,-rx-tz,sz),
```

约分后落入已删集合。其余两条边只需置换坐标。因此可使 $A$ 中每个元素的最小分数高度都超过 $H_0$，并且 $H_0/B$ 有固定幂次余量。和第 247 轮一样，每对只有一条线的短解，达到目标指数的层每对只有 $q^{o(1)}$ 个倍数。

将 $b,c$ 作为二部图两端，每对只留一条对应关系 $(r,s,t)$。边数 $\asymp_{\ast} NM^2$，每条边有 $b,c,c/b\in A$。以下还可以要求三个系数的绝对值均为 $\asymp_{\ast} M$。

说明所用的非对称估计。设 $f,g$ 是单位上的非负权函数， $R,S\le P$。对 $0 < |r|\le R,\ 0 < |s|\le S,\ 0 < |t|\le P$ 及同余 $rb+sc+t=0\bmod q$，则

```math
 \sum f(b)g(c)\lesssim
 \frac{RSP}q\Vert f\Vert_1\Vert g\Vert_1
 +P\sqrt{RS}\Vert f\Vert_2\Vert g\Vert_2 .
 \qquad (3)
```

只需将第 243 轮式 (4) 的柯西计算分别用在两种长度上。非零加法频率绝对值约为 $J$ 时，按乘积计重的两份因子为 $1+JR/q,1+JS/q$，其几何平均乘 $\min(P,q/J)$ 至多 $2P$。权函数用 Parseval 代替集合大小即可。于是任一系数短固定幂次的边可忽略，必要时先除以某个单位，把该系数移到变量上。取逆和商后的两端仍在 $A$ 内，变换一一对应。

同样，由 (3) 限制一端到任意子集 $U$，相关边数至多 $\lesssim M^2\sqrt{N|U|}$，因 $MN < q$ 有固定幂次余量。分层后可取 $\asymp_{\ast}N$ 个左端点，每个有 $\asymp_{\ast}M^2$ 条边，同时右端度数至多 $\lesssim M^2$。这里可先丢弃度数超过 $M^2q^\epsilon$ 的点所连的全部边，其数 $\lesssim NM^2q^{-\epsilon}$，再令 $\epsilon$ 足够缓慢地递减。对变换

```math
 (b,c)\longmapsto(1/b,c/b),\qquad
 (r,s,t)\longmapsto(t,s,r)
```

所得的图也同时作右端删点，之后再选左端。两图的对应左端度数始终相同。

## 两步路径的重数

可以先把左端限制在上述左端点的任意一个大小为 $\asymp_{\ast}N$ 的子集。两条边共用右端 $c$ 的有序路径数由柯西至少为 $\gtrsim NM^4$。记这两条边为

```math
 rb+sc+t=0,\qquad r'b'+s'c+t'=0\pmod q .
```

写 $d=(s,s')>0,\ s=du,\ s'=dv$，选出一段 $D\le d < 2D$ 保留上述量级。沿子列取 $\log_q D$ 的极限。

**若 $D\gtrsim M^2/B$。** 对右端 $c$，记 $n_j(c)$ 为其关联边中 $j\mid s$ 的条数。选使 $n_j(c)$ 最大的 $D\le j < 2D$ 为 $d(c)$。由约数界和度数上限，

```math
 \sum_{D\le j < 2D} n_j(c)^2
 \lesssim M^2 n_{d(c)}(c).
```

左侧计入公因子处于所选段的全部路径。故保留 $d(c)\mid s$ 后仍有 $\gtrsim NM^2$ 条边。置 $y=d(c)c$，令 $g(y)$ 为右端原像数。它至多为 $O(D)$，总和至多 $\lesssim N$。对 $rb+(s/d(c))y+t=0$ 用 (3)，取 $f$ 为 $A$ 的指示， $S\le P/D$。第一项可略，第二项迫使 $\sum g^2\gtrsim ND$。按原像数分层即得 (1)。

**否则 $D$ 比 $M^2/B$ 小一个固定幂次。** 消去 $c$ 得

```math
 (rv)b-(r'u)b'+tv-t'u=0\bmod q,\qquad H=4P^2/D .
```

三个新系数的绝对值均不超过 $H$，且 $H/B$ 有固定幂次余量。给定两端和三个新系数，由前两个非零乘积， $u,v,r,r'$ 只有约数级种选择。由于 $(u,v)=1$ 且 $|u|,|v|\asymp_{\ast} M/D$，给定 $tv-t'u$ 后 $t,t'$ 至多有 $\lesssim D$ 种选择。再计 $d$，即可由第一条关系恢复 $c$，故重数至多 $\lesssim D^2$。因此至少有 $\gtrsim NH^2$ 组端点和新系数。

## 消元后的格子只能靠二维部分达到上限

常数项为零时，固定 $b$，按 $b'/b$ 的约分高度 $J$ 分段。因 $2H^2 < q$，每个分数只有 $\lesssim H/J$ 个倍数，可选 $b'$ 至多 $\lesssim\min(J^2,N)$ 个。故总数至多 $\lesssim NHB$，可略。

按三维格子 $\Lambda_{b,b'}$ 在高度 $H$ 内所张成的秩分类。若满秩，点数 $O(H^3/q)$。例如取三个独立短向量，它们张成的子格基本平行体直径 $O(H)$，分别在每个陪集内用体积计数，再乘格指数即得。对全部端点加总因 $HN/q$ 幂小而可略。若秩一，可用[第 245 轮](245-rational-directions.md)的倍数分段。最短长度在 $J$ 段时，由 (3) 对尺度 $J$ 的计数至多 $\lesssim NJ^2$，另有平凡的 $O(N^2)$ 对端点。乘 $O(H/J)$ 取小加总至多 $\lesssim NHB$。

余下秩二。取短关系平面的本原法向量 $(x,y,z)$， $z>0$。两个独立向量的叉积坐标绝对值小于 $q$，故在模 $q$ 下非零且与 $(b,b',1)$ 成比例，得到

```math
 x\equiv bz,\qquad y\equiv b'z\bmod q.
```

按法向量高度分段为 $(T/2,T]$。平面整数格余面积至少为 $T/2$，每对至多有 $O(H^2/T)$ 个短关系。于是某段至少有 $\gtrsim NT$ 个不同端点对，故 $T\lesssim N$。

## 分母计数的平方和

对 $T\lesssim N$ 置

```math
 E_z=|\{a\in A:az\equiv x\bmod q,\ 0 < |x|\le T\}|,\qquad 1\le z\le T .
```

有

```math
 \sum_z E_z^2\lesssim NT .
 \qquad (4)
```

此处允许 $T$ 超过平方根，不能默认一个剩余类只有一个约分。固定 $a,a'\in A$，看所有整数向量 $(x,y,z)$ 满足 $x\equiv az,\ y\equiv a'z\bmod q$ 的格子。其行列式为 $q^2$，因此 $T$ 盒内秩至多二，因为 $T^3=o(q^2)$。

若秩一，令最短向量的最大范数约为 $S$。存在高度 $O(\sqrt S)$ 的非零整数关系垂直于它。确实，取边长为足够大常数倍 $\sqrt S$ 的整数立方体，内积的可能数小于点数，作差即可。这也是 $a,a',1$ 的同余关系。三系数非零时由 (3) 至多有 $\lesssim NS$ 对。若有零系数，只有常数项可为零，因为 $\sqrt S\lesssim B$ 小于 $H_0$ 一个固定幂次。此时每个 $a$ 至多给出 $O(S)$ 个 $a'$。每对至多贡献 $O(T/S)$ 个倍数。

若秩二，两个独立向量的叉积被 $q$ 逐坐标整除。取平面的本原法向量，长度约为 $J\ll T^2/q$。它给出 $a,a',1$ 的模 $q$ 关系，因为短向量的非零 $z$ 是单位。其垂直平面与当前格子的交格，余面积至少为常数倍 $qJ$，这是因为一对格基的叉积为本原法向量的整数倍且每个坐标都被 $q$ 整除。点数至多 $O(T^2/(qJ))$。同上，利用 $J\ll T^2/q$ 小于 $H_0$ 一个固定幂次，端点对数至多 $\lesssim NJ^2$。累计贡献至多 $\lesssim NT^4/q^2\lesssim NT$。这证明了 (4)。

对选出的 $\gtrsim NT$ 对按 $E_z$ 再分层。设有 $K$ 个分母的 $E_z$ 在 $[E,2E)$，保留原量级，则 $KE^2\asymp_{\ast} NT$。每个首端和分母至多搭配 $2E$ 个次端，故所选首端与分母之间至少有 $\gtrsim NT/E$ 个关联。每个首端最多有 $K$ 个分母，这个平凡上界还不够。对任意首端子集 $U$，由同样的平方和证明可将 (4) 右侧换成 $\lesssim |U|T$，因为两种秩的计数都只使用集合大小及 $H_0$ 下界。于是只计 $U$ 的关联数至多 $\lesssim\sqrt{K|U|T}$。这说明必有 $\asymp_{\ast} N$ 个首端各自至少关联 $\gtrsim T/E$ 个分母。具体地，先丢掉低于总关联数除以两倍首端总数的点，再对剩余点集应用该界。

## 反向重复并比较

将这些首端取逆，在变换后的图上重复整个过程。若出现大公因子，已经得到 (1)。否则得到 $T',K',E'$，且有 $\asymp_{\ast}N$ 个 $b$ 在两个方向同时达到上述关联下界。交换方向使 $T\le T'$。

对这些 $b$ 选两边的分母 $z,w$，记 $x\equiv bz,\ y\equiv b^{-1}w$，则 $xy\equiv zw\bmod q$。给定 $z,w$，非零整数 $xy$ 至多有 $O(1+TT'/q)$ 种选择，分解后可恢复 $b$。计数给出

```math
 N\frac{T}{E}\frac{T'}{E'}\lesssim KK'(1+TT'/q),
 \qquad EE'\lesssim N(1+TT'/q).
 \qquad (5)
```

记 $h_b$ 为 $b$ 的最小分数高度，也等于其逆的高度。二维格点计数给出高度 $T$ 的表示数至多 $O(T/h_b+T^2/q)$，后一项处理两个独立方向。因此 $E\gtrsim\min(h_b,q/T)$，同理 $E'\gtrsim\min(h_b,q/T')$。两者都比 $B$ 大固定幂次。

若其中 $\asymp_{\ast}N$ 个 $b$ 满足 $2h_b T' < q$，则两边的表示必定分别是同一约分及其倒数的整数倍，因而 $xy=zw$ 为整数等式。对这批点重新计算 (5)，得到 $EE'\lesssim N$，矛盾。故可取 $h_b\ge q/(2T')$，从而 $E,E'\gtrsim q/T'$。代入 (5)，右侧只可能由 $TT'/q$ 项主导，给出 $TT'^3\gtrsim q^3/N$。由 $T\le T'\lesssim N$ 得 (2)，再用 (5) 也得到 $E,E'\lesssim q^{6/13}$。

下一步仍须判断两种集中能否与真实特征组相容。平方和 (4) 本身允许这些参数。

## 核验范围

[TwoStepPaths.lean](../lean/TwoStepPaths.lean) 核验消元、取逆、两分母乘积的整除式、非对称估计的指数和最终高度比较。路径计数、格子估计及完整命题未形式化。

按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/TwoStepPaths.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。
