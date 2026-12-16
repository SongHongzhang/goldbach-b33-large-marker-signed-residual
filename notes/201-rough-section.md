# 左商下限变化后的逐格配平

**第 201 轮，2026-12-16。** 使用[上一轮](200-variable-roughness.md)的 $\theta=\theta(\rho,S)$ 后，粗数商密度会随右余因子改变。下面证明在完整移动带上，[第 193 轮](193-section-decay.md)的低三层配平仍然可用，比例改由新的截面决定。

## 跨过素因子个数变化的端点

沿用[第 191 轮](191-moving-layers.md)的记号， $l=\log n$， $\xi=1-\alpha-[V]$。在 $v\in[\xi-0.002,\xi]$ 上，由 $0.03555 < \theta < 0.04452$ 有

```math
 8\theta < v < 11\theta .
```

用[第 164 轮](164-signed-endpoint.md)的积分密度 $D_\theta(v)$，将其中 $\beta$ 改成 $\theta$。第 $j$ 项在 $j\ge2$ 时可写作

```math
 \frac{(v-j\theta)_+^{j-1}}{j!}
 \int_{\substack{t_1,\ldots,t_{j-1}\ge0\\ \sum_{i < j}t_i\le1}}
 \prod_{i=1}^j\frac{1}{\theta+(v-j\theta)_+ t_i}
 \,dt_1\cdots dt_{j-1},\qquad t_j=1-\sum_{i < j}t_i .
```

只有 $j=9,10$ 可能在这段中开始出现。前面的幂次至少为八，故一至六阶偏导均连续且一致有界。 $j=1$ 项为 $1/v$。沿用第 191 轮的逐位置调和积分和六次分部积分，得

```math
 \#\{t < n^\xi:P^-(t)>n^\theta\}=
 \frac{n^\xi}{l}\big(B_l(\xi,\theta)+O(l^{-6})\big),\qquad
 B_l(\xi,\theta)=\sum_{i=0}^5(-1/l)^i\partial_\xi^iD_\theta(\xi).
```

在 $\theta$ 两个仿射式相等处， $B_l$ 的复合函数仍一致 Lipschitz。这里不要求组合后有六阶导数。

## 积分递推给出的密度比

在递推中把 $D_\theta$ 定义到所有 $v>\theta$，按 $j\theta < v$ 取全部可能项。对每项乘 $v=\sum u_i$，依次消去分母中的一枚 $u_i$。由对称性， $j/j!=1/(j-1)!$，其余 $j-1$ 枚的总指数小于 $v-\theta$。于是

```math
 vD_\theta(v)=1+\int_\theta^{v-\theta}D_\theta(x)\,dx ,
```

上端不超过下端时积分按零计。令 $B(u)=\theta D_\theta(\theta u)$。在 $1 < u\le2$ 上为 $1/u$，在 $2\le u\le3$ 上为 $(1+\log(u-1))/u$。后一区间有

```math
 \frac{u-2}2\le\log(u-1)\le\log 2+\frac{u-3}2
 <0.7+\frac{u-3}2.
```

左侧用积分，右侧用切线和 $\exp(0.7)>2$。因此在 $[2,3]$ 上 $0.5\le B\le0.6$。对 $u\ge3$，有 $uB(u)=3B(3)+\int_2^{u-1}B(x) dx$，逐单位区间推得相同两界。

所以整个参数域内， $11.2\le D_\theta(\xi)\le16.9$。后五项合计对充分大 $n$ 至多 $0.05$。特别地

```math
 \boxed{\inf B_l\ge0.65\sup B_l>0.}
 \qquad (1)
```

## 加权后损失的截面

固定一个右行和左列 $R=P,C$，用 $P_R^\theta(e)$ 表示第 191 轮的标记积分，唯一变化是改乘上述 $B_l$ 代替原六项展开。它在固定 $\alpha,\rho,d$ 后仍依赖 $S$，但在固定标记位置时与 $e$ 无关。设 $0\le e < e+t\le0.0051$，暂去掉行系数的符号。

只取纯右检验时，第 193 轮式 (2) 给出未加权截面至少失去 $90t$ 的比例。对失去部分乘最小密度，对原截面乘最大密度，由 (1) 可知加权后至少失去 $58.5t$ 的比例。单素数列沿用此界。合数列只计两枚大素数构型的损失即可。其左截面 $p_0>0.229$，没有跨侧限制，其余构型的未加权左截面逐个右位置至多 $0.512$，随 $e$ 只会减小。因

```math
 58.5p_0\ge18(p_0+0.512),
```

对两列均有 $|P_R^\theta(e+t)|\le(1-18t)|P_R^\theta(e)|$。由 $18(1/16-e)>1$，得到

```math
 \frac{|P_R^\theta(e)|}{1/16-e}\quad
 \text{在}\quad 0\le e\le0.0051\quad\text{上不增}.
```

## 新的实际计数

第 191 轮式 (3) 及其截面变差证明仍成立。具体地，在短模平均中固定右标记后，左素数区间不因粗度改变而增加端点。平均标记时按 $\theta$ 的两个仿射分支划分，密度一致 Lipschitz。每个活动上端仍由原来的非恒定仿射函数给出，故换元后的一维变差界不变。这就保留了该轮式 (4) 的逐格误差和最小三枚差分的估计。

设 $\eta$ 为右行系数的符号，定义

```math
 K_R^\theta(x)=\int_x^{0.0051}\frac{P_R^\theta(e)}{1/16-e}\,de,\qquad
 U_R^\theta(a,s)=\eta\sum_{g\mid s}\mu(g)K_R^\theta([ag]).
```

$\eta K_R^\theta$ 非负、递减且凸，故 $\omega(s)\le2$ 时 $U_R^\theta\ge0$。在这些格取 $z=U_P^\theta/(U_P^\theta+U_C^\theta)$，分母为零时任选。其它格可任取 $0\le z(a,s)\le1$。每行分别选取。逐个充分大偶数有

```math
 \boxed{\displaystyle S_1=\sum_{\rm rows}
 \big(N_C^\theta(z)-N_P^\theta(1-z)\big)+o(n).}
```

确实，先在原长短差上选列，再按上一轮式 (1) 提高粗度。低三层用新比例消去两列短支的共同主项，高层仍有逐格合计的 $O(n\sigma_n/\lambda^2)$ 界。整份公式中保留实际的 $qaW\mid n-pVt$。旧比例未经重算不能直接使用。

[第 199 轮](199-all-cell-choices.md)的单素数见证已移出，未断言新公式的负部小。下一步尝试用带指定素因子的左商与保留的左商作比较，在每个外参数上精确消去总权。 $S_0$ 和其它区域不变。

## 核验范围

[RoughSection.lean](../lean/RoughSection.lean) 核验粗数密度的参数区间、积分递推上下界、密度比、加权截面、归一化和配平。按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RoughSection.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化，完整冻结命题未证。
