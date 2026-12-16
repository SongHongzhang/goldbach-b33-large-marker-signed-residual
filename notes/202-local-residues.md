# 在左商的每个小区间内逐剩余类配平

**第 202 轮，2026-12-16。** [第 200 轮](200-variable-roughness.md)从长短差中移出的左商，也可以用来构造参考计数。每一列都能单独使用这种计数，对左商赋一个带符号的权。它在每个小区间上总和为零，甚至可以对所有小模数的每个剩余类同时做到这一点。

## 只在真实右模数上计数

沿用第 200 轮的完整移动带、格权 $z(a,s)$、 $\theta=\theta(\rho,S)$ 和长短差 $\Delta_R^\theta$。固定一个右行、 $R=P,C$ 和任意 $A,K>0$。取充分大的固定整数 $D$，令 $L=\log(2n)$， $\eta=L^{-D}$。从 $n^{0.35}$ 起用公比 $1+\eta$ 的区间 $I=(T,T']$，取到完整区间的右端不超过 $n^{0.38}$ 为止。置

```math
 \begin{aligned}
 U_I&=\{t\in I\cap\mathbb N:P^-(t)>n^\theta\},\\   B_I&=\{\ell b\in I:\ell,b\ {\rm prime},\quad
 0.03551\le[\ell]\le0.03554\}.
 \end{aligned}
```

第二行 $0.31 < [b] < 0.35$，表示唯一。两族不相交。对每个 $I,\theta$ 存在 $B_I$ 上的正权 $c_I(t)\ll L$，令

```math
 F_I(t)=\mathbf1_{U_I}(t)-c_I(t)\mathbf1_{B_I}(t).
```

按零延拓第二项。则

```math
 \boxed{\displaystyle\sum_{\substack{t\in I\cap\mathbb N\\t\equiv u\pmod h}}F_I(t)=0
 \qquad (1\le h\le L^A,\ u\bmod h).}
 \qquad (1)
```

**同一份权**满足所有这些等式。以 $N_R[F]$ 表示第 200 轮的长支，保留 $qaW\mid n-pVt$ 和实际 $s=s_y(n-pVt)$，但把左商的粗数指示换成

```math
 \sum_{I:\ pVT' < n} F_I(t).
```

这里 $T'$ 是该区间的右端。对每个充分大偶数，一致地有

```math
 \boxed{\displaystyle \Delta_R^\theta(z)=N_R[F,z]+O_{A,K}(nL^{-K}).}
 \qquad (2)
```

允许每行每格共同换列。第 200 轮原式若把截断和的权改成正部或负部的大小，(2) 也成立。这里无需像[上一轮](201-rough-section.md)那样在两列之间选定低阶比例，但参考计数须取负号。

## 只保留完整区间

设 $m=pVt$， $v=n-m$。 $t\le n^{0.35}$ 时 $m\le n^{0.991}$。另一端 $[t] < 0.373$，不会超出最后的完整区间。若原条件 $m < n$ 成立而 $pVT'\ge n$，则 $0 < v\le n\eta$。

长支在每个 $m$ 的绝对质量至多 $L^{O(1)}\tau(v)^{O(1)}$，因为左侧表示数有界，右侧取自 $v$ 的约数。短支先用 $\sum_{q,W}1/(qW)\ll1$，也有同样上界。用柯西和全段约数矩，删去以上两端只花 $O_K(nL^{-K})$，其中 $D$ 足够大。以下每段都用 $pVT' < n$。

## 先配平总数

记 $M=|B_I|$， $N=|U_I|$。由[第 9 轮式 (7)](009-balanced-cutoff.md)的素数估计，固定 $\ell$ 后在 $(T/\ell,T'/\ell]$ 中的素数数目与 $\eta T/(\ell L)$ 同阶。 $\ell$ 的倒数和与一同阶。又 $U_I$ 含 $I$ 中全部素数，故

```math
 M\asymp \eta T/L,\qquad \eta T/L\ll N\ll\eta T,\qquad
 1\ll r_I=N/M\ll L .
```

先令 $c_I=r_I$。在此权下，参考族 $B_I$ 上的长短差本身有任意次对数节省。具体地，取 $\ell$ 为第 200 轮的伸缩素数， $pVb$ 的系数仍为约数级。 $[\ell] < 0.03555 < \theta$，实际长度预算全部满足。只用 $b$ 素数和 $\ell b\in I$，无须处理最小素因子的排序。

说明 $r_I$ 的分离。把 $N$ 写成逐个 $t_0\in I$ 的指示和。对固定 $t_0$，条件 $P^-(t_0)>n^\theta$ 是关于 $\rho,S$ 的固定个有理幂乘积比较的并，因 $\theta$ 为两个仿射式的最小值。第 200 轮的估计对这些端点一致。先估每个 $t_0$ 再除以 $M$，仅花 $O(L)$ 倍。区间共有 $O(L^{D+1})$ 个，也可预留。区间端点涉及整数时取相邻整数间的截点。

现在比较两族的短支。按[第 184 轮式 (4)](184-smooth-projection.md)去掉光滑及短模条件。为核对假设，反演后 $aj\le n^{0.004976}$，两族中 $t$ 的每枚素因子均大于该上端。固定 $q,V,W,t$ 等以后， $U_I$ 的条件与 $r_I$ 均不看左标记， $pVT' < n$ 对左长素数只加一个区间。故[第 162 轮](162-baseline-size.md)的模平均及反演尾仍可用，误差预留固定对数幂。

去掉模数后，剩下的外参数和两标记对数都与段内的 $t$ 无关。主项逐段乘 $N-r_IM=0$，因此短支之差可删。结合参考族的长短差估计即得常数权下的 (2)。

## 一次消去所有小模数

令 $\mathcal X$ 为导子至多 $L^A$ 的全部本原狄利克雷特征，包括导子一的常数特征。两族内的整数均与全部这些小模互素。对 $t\in B_I$ 记列向量 $v(t)=(\chi(t))_{\chi\in\mathcal X}$，在 $U_I$ 上也如此定义。

先说明对所用模数至多 $L^{2A}$ 的非主特征 $\psi$，两份归一化平均均满足

```math
 \left|\frac1M\sum_{t\in B_I}\psi(t)\right|
 +\left|\frac1N\sum_{t\in U_I}\psi(t)\right|\ll_J L^{-J}
 \qquad(J>0).
```

对 $B_I$ 先固定 $\ell$，对 $U_I$ 唯一提出最大素因子 $b$，写 $t=ab$，要求 $b\ge P^+(a)$ 及 $P^-(a)>n^\theta$，另限 $b>n^\theta$。允许 $a=1$ 或最大素因子重复。固定 $a$，在 $b$ 的区间上按第 162 轮所用的素数模平均，只取指定的小模数并把各单位类乘 $\psi$ 后相加。主项因非主特征消失，模数大小只损失固定次对数。区间上端 $T'/a$ 至少为固定正幂，误差可取 $O_H((T'/a)L^{-H})$。合计 $1/a$ 及归一化的损失都可由 $H$ 吸收。

定义

```math
 G=\frac1M\sum_{t\in B_I}v(t)v(t)^*,\qquad
 d=\frac1M\left(\sum_{t\in U_I}v(t)-r_I\sum_{t\in B_I}v(t)\right).
```

不同本原特征在最小公倍数上诱导的特征不同，故非对角的乘积非主。对角恰为一。 $\mathcal X$ 的大小为 $O(L^{2A})$，故 $G-{\rm Id}$ 的最大绝对行和以及 $d$ 的最大坐标模都为 $O_J(L^{-J})$。于是 $G$ 可逆， $x=G^{-1}d$ 的最大坐标模仍有同一估计。取

```math
 c_I(t)=r_I+v(t)^*x.
```

由 $Gx=d$，两族的每个特征和精确相等。共轭置换 $\mathcal X$ 的坐标，故由解的唯一性， $c_I$ 为实数。修正逐点为任意次对数小量，所以 $c_I>0$，且由前述长支绝对质量界，(2) 仍成立。每个模 $h\le L^A$ 的特征在两族上都等于其本原特征。用单位群正交性得到 (1)，非单位类均为空。

因此固定 $p,V,q$ 后，任意模 $h\le L^A$ 的周期函数作用于 $pVt$ 时，段内都精确消去。实际右模数远大于这一范围。下一步检验能否在保持参考权正性的同时配平固定阶矩，以处理靠近这些有理频率的整段。仍保留 $S_0$ 和其它区域。

## 核验范围

[LocalResidues.lean](../lean/LocalResidues.lean) 核验位置、尾段、总权配平、逆矩阵所用标量界、正性、有限矩阵求和与误差传递。按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/LocalResidues.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化，完整冻结命题未证。
