# 从逐谱展开到两端总阶十二的截断

**第 386 轮，2026-12-17。** [上轮式 (1)](385-near-residues.md)的余项先要乘未归一化的傅里叶系数。下面先给它一个粗界，再用整端谱平方逐项控制低阶系数。全程保留连续谱与旧型。

## 用两个输入给出粗界

仍在[第 384 轮](384-disc-power.md)的 $\mathcal S_\tau$ 内。对每个正整数 $U$ 有

```math
\int_{\mathcal S_\tau}|\widetilde A_\varpi(1,U)|^2\,d\varpi
 \ll U^3\tau^2 B^{5\delta}.\qquad (1)
```

这里只为估系数，另取实际 Whittaker 坐标尺度均为一，不作伸缩。上轮变换略去外部 $U^\lambda$。取光滑非负单位积分函数 $\psi$ 支于单位球内，用 $g=\eta^{-2}\psi(x/\eta)$ 和 $-\partial_e g$ 两种输入， $\eta=c_0 B^{-\delta}$， $c_0$ 是小正数， $e=(1,1)$。对前者，两种次序的零阶项记为 $A,C$。此时对数积分中的指数均接近一。写 $d=a-b$，由上轮振幅公式选较大次序得

```math
M_0=\max(|A|,|C|)\gg\tau^{-1}\sqrt{1+|d|}/|d|.
```

后一个测试的两个零阶项为 $dA,-dC$。在这两个测试中，其余近根项分别为 $O(\tau^{-1}M_0)$ 和 $O((1+|d|)\tau^{-1}M_0)$，这里移线取固定阶 $J=6$。确实，分部移走测试导数只多出 $d+2j+2l$ 或 $-d+2j+2l$。移线误差也可忽略。为核实缩支的一致性，在上轮低虚部区域直接保留衰减

```math
(1+|\Im s|+|\Im t|)\,(1+\eta(|\Im s|+|\Im t|))^{-m}.
```

这来自对缩放前的固定函数分部，并把一次测试导数移到指数上。新线实部为 $1-2J$，倒 Gamma 的多项式次数至多 $2J+1$。两维积分及一次导数至多多花 $O_J(B^{(2J+4)\delta})$。两坐标尺度均为一，至少一条新线给出上轮的因子 $\tau^{-1}B^{\delta/2+6.75-13.5(2J-1)}$。取 $J=6$ 已够。高虚部区可用 $\eta\tau\gg B^{26}$ 继续分部。

由 $d(A+C)\pm d(A-C)$，两测试变换的模长和至少为常数乘

```math
\frac{|d|M_0}{1+|d|}\gg \tau^{-1}B^{-\delta/2}.
```

因为 $|d|\gg B^{-\delta/2}$，前述误差可吸收。没有除以某一个可能为零的测试变换。

按[第 379 轮](379-common-height.md)展开庞加莱级数 $P_U(G)/U$。种子在幺幂单胞内，两个高度 $y\asymp1,h\asymp 1/U$，除以 $U$ 后种子的平方范数为对数输入的平方范数。任意一点的重叠数至多 $O(U^3)$。取一个贡献代表 $g_0=x\mathrm{diag}(yh,y,1)$，把别的贡献也以左整数上幺幂平移放回单胞。若相应整数矩阵为 $\gamma$，则 $\gamma g_0$ 是新代表乘正标量与正交矩阵，行列式比较给出标量与一可比。故矩阵各项有界。第一列限制 $\gamma_1=O(U)$，第二列限制 $\gamma_2+x_2\gamma_1=O(1)$，第三列限制 $\gamma_3+x_1\gamma_2+x_3\gamma_1=O(1)$。第一列定后，后两列依次各只有有界种选择。舍去水平整除条件只放大上界。

逐点柯西后展开平方和，再用谱分解，两个测试的谱平方和至多为 $O(U^3\eta^{-4})$。结合变换下界得 (1)。

## 只用一次小分母的插值

回到实际参数。对[第 381 轮](381-wall-moments.md)的 $Z=Z_j(\alpha;g,\phi)$，记 $Z_{ab}^{h,l}$ 为把每个 Whittaker 变换替换成上轮 $(a,b)$ 次序的第 $(h,l)$ 项所得向量，保留所有外权。特别地，写 $A_{ab}=Z_{ab}^{0,0}$。令 $\mathcal B_\alpha=(Q/N)\sum_u|\alpha_u|^2$。对固定 $k\ge1$ 和任意固定 $h,l\ge0$，

```math
\boxed{
\|\Delta^k Z_{ab}^{h,l}\|_{L^2(\mathcal S_\tau)}
 \ll_{h,l,k}\sqrt{\mathcal B_\alpha}
 (Y/\tau)^h(R^2Y/\tau)^l .}\qquad (2)
```

常数还依赖固定紧支集与有限阶光滑范数。交换两根仍成立。先把展开深度 $J$ 取足够大。对固定光滑输入，由 (1)、三角不等式和上轮余项，整端的未加权误差至多为

```math
O_J(B^{510-6.2J}\sqrt{\mathcal B_\alpha}).
```

确实 $U\ll B^{187}$，由 (1) 得系数范数 $\ll B^{311}$。各素数的平移权绝对和 $\ll Q$，素数系数绝对和 $\ll\sqrt H\lVert\alpha\rVert_2$， $\sqrt{N/Q}\ll B^{60}$。以上可用于每个固定阶导数输入。

在有限展开中，输入端的 $-\partial_1,-\partial_2$ 对 $(a,b)$ 次序产生因子 $a+2h,-b+2l$。取多项式

```math
P(X)=\prod_{\substack{t\in\{a+2h,b+2h:0\le h < J\}\\[1pt] t\ne a}}\frac{X-t}{a-t},
\qquad
Q_0(X)=\prod_{1\le l < J}\frac{X+b-2l}{-2l}.
```

第一处先选出 $(a,b)$ 且 $h=0$，第二处再选出 $l=0$。除 $a-b$ 外所有分母模长至少一。由于 $|\Delta|\asymp |a-b|^2$，乘上 $\Delta^k$ 后的乘积多项式各系数至多为

```math
O_{J,k}\big((1+|a|+|b|)^{3J+2k}\big).
```

把多项式展开，逐个固定阶导数输入使用第 381 轮的任意阶矩，谱系数放在变换外面。得到投影后的整端范数 $\ll_{J,k}\sqrt{\mathcal B_\alpha}$。投影后的移线误差则额外至多花 $O_{J,k}(B^{(3J+2k)\delta})$。因为 $\delta < 1$，先固定 $k,\delta$ 再取充分大的 $J$，此误差可压到任意指定负幂。由此得 (2) 的零阶，不曾把依赖谱参数的测试直接代入同端估计。

最后，把 $g$ 换为 $e^{2hx_1+2lx_2}g$，把 $\phi(t)$ 换为 $(t+1/R)^{2l}\phi(t)$。所求项就是新零阶乘

```math
\pi^{2h+2l}Y^{h+l}R^{2l}H_{hl}^{ab}.
```

由上轮升阶乘估计即得 (2)。

## 可丢弃的总阶

在第 384 轮式 (2) 的两端分别展开，乘积权各分 $\Delta^k$。先取足够高的有限展开深度，使未投影的整端余项乘权后也低于 $B^{-100}\sqrt{\mathcal B_\alpha}$。对任意有限阶项可另用更深展开证明 (2)，没有要求同一个 $J$ 同时控制任意增长的阶数。两端四个非负阶数之和为 $q$ 时，柯西和 (2) 给出

```math
O\left(B^{-6.2q}QH/N\right).
```

频率窗积分只付固定常数。故 $q\ge13$ 合计为 $O(B^{-80.6}QH/N)$，小于最紧的 $B^{-75.09}QH/N$ 预算。**只需在总阶至十二的有限表达式中证明原来的异端平均界。** 没有把它拆成每项都必须小的条件。下一步检查高于零阶的项能否由逆幂矩和符号消去，尤其是两坐标都升阶时留下的根差分母。

[RootModes.lean](../lean/RootModes.lean) 的 `B33.rmo_pair`、`B33.rmo_norm`、`B33.rmo_column`、`B33.rmo_product`、`B33.rmo_one`、`B33.rmo_gap`、`B33.rmo_budget` 核验两测试分离、范数比较、矩阵列式、插值乘积、根距和预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RootModes.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
