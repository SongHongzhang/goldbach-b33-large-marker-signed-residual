# 用光滑卷积的例外谱平均估计短端四次矩

**第 79 轮，2026-12-15。** [第 78 轮](078-short-blocks.md)按短区间分组后，谱变换在平方估计中损失 $W^{7/32}$。只把其中随区间长度变化的部分放进[第 61 轮](061-spectral-average.md)短端的四次矩。对所有水平求和时可以使用 Watt 的光滑卷积估计，但本题实际出现的水平稀疏，仍会有损失。下文给出纸面证明。

## 新增区域

第 78 轮式 (1) 仍成立，条件换成

```math
I\subseteq(n^{7/16},n^{0.507}],\qquad 0.014 < \ell\le1/16 .
\qquad (1)
```

对同一轮的 $Z_{pq}$，每个充分大的整数 $n$ 和任意固定 $A>0$ 满足

```math
\sum_{p\le n^{0.5465}}\max_I
\left|\sum_{\substack{q\in I,\ n^{0.5064} < q < p\\q\le n^{0.507}}}Z_{pq}\right|
\ll_A n L^{-A}.
\qquad (2)
```

这里逐行的区间可独立选取。较小标记不超过 $n^{0.5064}$ 时仍保留第 78 轮较大的左端上界。

## 所有水平上的四次矩

输入为 [Pascadi 命题 3.5](https://arxiv.org/pdf/2505.00653#page=11) 所述的 Watt 定理 2。对水平 $q\sim Q$ 的全体例外 Maass 尖点形式，令 $\theta_f=\sqrt{1-4\lambda_f}$，此处 $\lambda_f$ 是拉普拉斯特征值。对两段独立光滑权的乘积卷积，在无穷远尖点的傅里叶系数上求和，模平方后乘 $X^{\theta_f}$，再对形式与水平合计。若两段长度都为 $B\gg1$，光滑权在固定倍比区间上且第 $j$ 阶导数为 $O_j(Z^j)$，可用的上界与条件为

```math
\ll_\epsilon Q^\epsilon Z^5(Q+B^2)B^2,\qquad X B^3\ll Q^2 .
```

两权须在不同水平上相同。这里沿用第 61 轮的归一化，例外谱上的双曲余弦因子有统一上下界。该谱的平方和对各特征空间内的正交基选择不变。

设 $F\asymp Y^2,\ 1\le M\le Y$，水平 $L_0\mid F$ 的新形式 $f$ 在水平 $F$ 归一化，首系数模平方为 $w_f^F$。写 $\lambda_f(k)$ 为 Hecke 特征值。对 $d\mid F/L_0$ 及一个固定光滑权 $\Psi$，定义

```math
A_{f,d}=\sqrt d\sum_{l\ge1}\Psi(dl/M)\lambda_f(l).
```

各尺度为 $n$ 的多项式量级。只计例外新形式，各水平取一组正交归一的新形式。我们有

```math
\sum_{F\asymp Y^2}\sum_{L_0\mid F}\sum_{d\mid F/L_0}
\sum_{f\ {\rm new\ at}\ L_0}
w_f^F\,Y^{\theta_f}|A_{f,d}|^4
\ll_\epsilon n^\epsilon Z^5Y^2M^2 .
\qquad (3)
```

事实上，先固定 $d$，改在 $F'=F/d$ 计算首系数。因 $L_0\mid F'$，有 $w_f^F\le w_f^{F'}/d$。这是由指数 $[\Gamma_0(F'):\Gamma_0(F)]\ge d$ 得到的，左下角为 $jF'$ 的下三角幺幂矩阵在 $0\le j < d$ 时分属不同陪集。

由第 61 轮的 Hecke 展开，

```math
A_{f,d}^2=d\sum_{\substack{g\ll M/d\\(g,L_0)=1}} C_{f,d,g},
\quad
C_{f,d,g}=\sum_{u,v\ge1}\Psi(dgu/M)\Psi(dgv/M)\lambda_f(uv).
```

对 $g$ 用权 $1/g$ 的柯西，代价为对数乘 $\sum_g g|C_{f,d,g}|^2$，另有 $d^2$。这时才能放宽 $(g,L_0)=1$。不同 $L_0\mid F'$ 的未缩放新形式在水平 $F'$ 相互正交，见第 61 轮的旧空间分解。补成该水平的正交基， $w_f^{F'}|C_{f,d,g}|^2$ 就是未缩放那部分的系数和模平方。对固定 $d,g$ 用上述 Watt 界，取

```math
Q=Y^2/d,\qquad B=M/(dg),\qquad X=Y .
```

此时 $B^2\le Q,\ YB^3\le Q^2$。非空项满足 $B\gg1$。计入换层与柯西后，每组的尺度为

```math
dgQB^2=\frac{Y^2 M^2}{d^2g}.
```

对 $d,g$ 合计得到 (3)。特别地，若跳过换层而在原水平直接对每个 $d$ 放宽，以上可求和的 $d^{-2}$ 就没有了。

## 从全部水平回到稀疏支集

用第 78 轮的 $Y,V,W$，其中 $V=Y/W$。只在 $y=\log_n Y\ge0.248$ 和 $W=n^{0.014}$ 时需要改进。其余情况仍用原估计。令 $\mathcal S$ 表示实际有贡献的 $(r,s)$，有 $|\mathcal S|\ll_\circ V^2$，每个水平 $F=rs$ 出现至多约数次。仍用 $\ll_\circ$ 允许 $n^{O(\kappa+\eta)+\epsilon}$ 的损失。

第 78 轮的谱变换有 $X_{\rm sp}^2\asymp_\circ MN/(WYD)$。按第 61 轮，例外形式损失中来自分段的因子为 $W^{\theta_f/2}$，其余用 $\theta=7/32$ 及第 78 轮的小差值估计。在指数 $4,4,2$ 的 Hölder 不等式中把这个因子全给 $A_{f,d}$，故其四次矩要带 $W^{2\theta_f}$。

取 $b=0.113$。若 $\theta_f\le b$，使用 $W^{2b}$ 与第 61 轮式 (6) 的逐水平四次矩。若 $\theta_f>b$，因 $Y^b\ge W^2$ 且 $Y\ge W^2$，有

```math
W^{2\theta_f}\le W^{2b}Y^{\theta_f}/W^2 .
```

第二部分用 (3)。所以对 $\mathcal S$ 的四次矩总和至多

```math
\ll_\circ W^{2b}M^2\left(V^2+\frac{Y^2}{W^2}\right)
=2 W^{2b}M^2 V^2 .
\qquad (4)
```

这里说明如何保证光滑性与参数一致。按[第 62 轮](062-close-frequencies.md)式 (4) 后的分离，在所有水平采用同一组光滑倍比段 $m\asymp M$，统一截到 $M\ll_\circ Y$。因 $s\asymp_\circ Y$，再远的尾部可一并用分部积分处理。把依赖 $m/M$ 的权在公共区间作傅里叶展开，取固定光滑截点。每项的短权为 $\psi(m/M)e(km/(CM))$， $C$ 为固定周期常数。与水平相关的振幅及变换留在系数中。对 $k$ 多作分部积分，使 $Z\ll 1+|k|$ 带来的固定次幂可求和。长端则允许各水平独立的系数。实际 $M\ll_\circ Y,\ F\asymp_\circ Y^2$ 的小幂变化只需切成公共倍比段，按需将 (3) 中 Watt 参数 $X$ 缩小 $n^{O(\kappa+\eta)}$ 倍，再以 $\theta_f\le7/32$ 补回。若 $B^2$ 略大于 $Q$，也只损失同量级的小幂。

为看清 (4) 如何进入总界，对每个 $(r,s)$ 记短端带权四次矩为 $E_{r,s}$，其余两个矩仍用第 61 轮式 (4)、(5)。旧形式缩放与新水平的选择仅花约数级重数。对每一倍比段及分离项，在原来对 $(r,s)$ 用柯西的位置采用

```math
\sum_{\mathcal S} E_{r,s}^{1/4}\Vert b_{\cdot,r,s}\Vert_2
\le |\mathcal S|^{1/4}
\left(\sum_{\mathcal S} E_{r,s}\right)^{1/4}
\left(\sum_{\mathcal S}\Vert b_{\cdot,r,s}\Vert_2^2\right)^{1/2}.
```

故前两项合计至多 $\ll_\circ V\sqrt M W^{b/2}$，最后一项用第 78 轮式 (3)。实谱、全纯谱和连续谱没有该例外损失。这样第 78 轮相对界平方中的 $W^\theta$ 可换成 $W^b$，大移位处的 $n^{\theta/2}$ 仍然保留。

## 代入长度

用第 78 轮的 $\rho,i,\xi,h,y,v$。当 $\xi\le0.03$ 时仍取 $w_0=0$，否则取 $w_0=0.014$。令 $b_0=\theta$ 若 $y < 0.248$，其余取 $b_0=0.113$。碰撞指数 $2\rho-1-\xi+w_0$ 在两个区间都有固定余量，零频指数 $2h-\rho\le-0.104$。非零频平方指数满足

```math
2(h+y-\rho)+\theta/2+
\frac{\max(0,1/2-2y)}2+\max(0,v-w_0-2y)
+b_0w_0+\max(0,\theta(v-w_0)-h)
\le-0.000043 .
```

可按三个最大值分支逐一核对。等号在 $\rho=0.507,\ i=\xi=1/16$ 处达到，左端为 $-1/64+0.014(1+0.113)$。其余删项只需 $T/W$ 仍大于固定正幂、 $QU^2\ll M_0 n^{-0.3}$ 及 $QUT\ll M_0T^2 n^{-0.3}/W$，均成立。得到 (1)。

对 (2)，将第 78 轮左除数的截点指数换为 $0.01401$。仍用其末节的分组及方向。第一类指数至多 $-0.042$ 和 $-0.43$。第二类有 $a\le0.56051$，右模数指数至多 $0.5695$，内组总指数至多 $0.2535$。三项指数依次至多 $-0.00004,-0.04,-0.0000575$。恢复完整密度的步骤不变，故得 (2)。

## 核验范围

[ExceptionalBlocks.lean](../lean/ExceptionalBlocks.lean) 的 `B33.watt_lengths` 核验换层后的参数与系数，`B33.watt_split`、`B33.watt_sparse` 核验稀疏支集上的指数分支和尺度，`B33.watt_budget`、`B33.watt_first`、`B33.watt_row` 核验分段估计和逐行应用。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ExceptionalBlocks.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。Watt 定理、谱分解及 (1) 至 (4) 未在 Lean 中证明。更大标记的合计下界仍未证。
