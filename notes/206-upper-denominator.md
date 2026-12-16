# 局部配平后把右分母集中到上端

**第 206 轮，2026-12-16。** [上一轮](205-right-positions.md)保留了右侧大素数。固定一列后，还能同时保留左商的逐段矩条件和右侧分母的窄区间。这里给出比[第 171 轮](171-denom-localization.md)更小的截断因子，并核对同一分母对应的粗度。

## 一个精确分母

固定左列 $R=C$ 或 $R=-P$，各行均使用这列。置

```math
 L=\log(2n),\quad \lambda=\log L,\quad H=\exp(\lambda^{11}),\quad
 M_d(x)=\sum_{\substack{k\le x\\(k,d)=1}}\frac{\mu(k)}k .
```

写 $Z=pV$， $D=qW$， $v=n-Zt$， $U=\lfloor n^{1/16}\rfloor$。对每个充分大的偶数有

```math
 \boxed{\displaystyle
 S_1=\sum_{p,V,q,W}(\log p)(\log q)R(p)c_q
 \sum_{\substack{d\le U/W\\Wd>U/H}}\mu(d)M_d(U/(Wd))
 \sum_{I:\,ZT' < n}\sum_{t\in I}F_{I,\theta}(t)
 \frac{R_{Dd}(v)}{Dd}+o(n).}
 \qquad (1)
```

沿用[完整移动带](190-band-transfer.md)、 $ZD$ 平方自由和[第 203 轮](203-growing-moments.md)的完整段， $T'$ 是右端。右侧 $R_{Dd}$ 指 Ramanujan 和。实际分母 $b=Dd$ 平方自由且与 $Z$ 互素，

```math
 qU/H < b\le qU .
```

展开 $R_b$ 后仍可删除 $Zk/b$ 的小分母邻域。不能在本式中把 $R$ 随意换成逐格选择的列。

## 合回短因子

[第 190 轮式 (2)](190-band-transfer.md)取所有格权恒一或恒零，分别给出两列。先用上一轮式 (1)，再撤去光滑反演及对实际光滑部分的上限。说明代价。展开 $R_D(v)/D$，每项形如 $F^{-1}\mathbf1_{Q\mid v}$ 且 $FQ=D$。与一份短因子 $B$ 合用时， $B$ 由粗因子和光滑因子组成，均与 $Q$ 互素。因此按上一轮的 $n/(DB)$ 放大，反演尾和实际光滑部分的尾都由[第 184 轮](184-smooth-projection.md)的光滑倒数和处理。对后者可先指定实际光滑部分 $s$，权至多为 $\tau(s)$，此时用 $B=as$。

写 $e=1/16-[W]$。由纯右余因子所属的两条开带，均有 $2e < 0.009946$。故 $U/W < n^{0.004973}$，每个 $h\le U/W$ 的粗因子都满足原上限。合回唯一的粗、光滑分解后，右权为

```math
 \frac{R_D(v)}D\sum_{\substack{h\mid v\\h\le U/W}}\mu(h).
```

此处 $F_{I,\theta}$ 不看 $h$。用第 171 轮的有限展开和 $(D,h)=1$，得到 (1) 未加 $Wd>U/H$ 的形式。

## 把尾界推到双对数的固定幂

先证对任意固定 $J>0$，

```math
 \sup_{\sqrt H\le x\le n}|M_1(x)|\ll_J L^{-J}.
 \qquad (2)
```

在[第 5 轮](005-kernel-decay.md)的积分中，取 $X=\lfloor x\rfloor+1/2$， $\delta=1/\log X$， $T_0=L^{J+4}$。该轮实变量截断给

```math
 c_{T_0} M_1(x)=
 \frac1{2\pi\mathrm i}\int_{\delta-\mathrm iT_0}^{\delta+\mathrm iT_0}
 \frac{X^z}{z\zeta(1+z)}\,dz+O(\log X/T_0),\qquad c_{T_0}\ge1/2 .
```

置 $P=\log(2T_0)$， $h=c_1P^{-9}$，其中 $c_1>0$ 为充分小的绝对常数。第 5 轮的尾积分表达在 $\Re s>0$ 给出除极点外的解析延拓。取截点 $\lceil2T_0\rceil$，在 $1-h\le\Re s\le1+h$， $c\le|\Im s|\le2T_0$ 上仍有 $|\zeta(s)|\ll P$、 $|\zeta'(s)|\ll P^2$，因截点的 $h$ 次幂有界。这里 $c>0$ 取小常数。

第 5 轮欧拉乘积在 $c\le|t|\le T_0$ 给出 $|\zeta(1+h+\mathrm it)|\gg h^{3/4}P^{-1/4}$。移到带内任一点只花 $O(hP^2)$，与下界之比为 $O(c_1^{1/4})$。故保留下界 $\gg P^{-7}$。在 $|t|\le c$ 直接用 $z\zeta(1+z)=1+O(|z|)$。

现在 $\delta\le h$，可把积分移到 $-h$。两水平边代价 $O(P^7/T_0)$，竖边 $O(P^8 X^{-h})$。因 $h\log X\gg_J\lambda^2$，得到 (2)。两处取对数的尺度不同，不能只对 $\log x$ 取任意负幂。

对 $H\le x\le n$，按第 171 轮卷积

```math
 M_d(x)=\sum_{\substack{j\le x\\ \ell\mid j\Rightarrow\ell\mid d\ (\ell\ {\rm prime})}} M_1(x/j)/j .
```

取 $j\le\sqrt x$ 用 (2)，其余用 $\gamma=1/\lambda$ 和 $x^{-\gamma/2}\prod_{\ell\mid d}(1-\ell^{-1+\gamma})^{-1}$，后者对 $d\le n$ 至多 $\exp(-\lambda^{10}/2)\lambda^{O(1)}$。故 $M_d(x)$ 也有任意次对数节省。

若 $Wd\le U/H$，先保持 Ramanujan 和完整。对平方自由的 $b$，有 $|R_b(v)|\le(b,v)$。每个 $b$ 的表示有界，因大位置都来自 $b$ 的固定正幂以上的素因子。每个 $m=Zt$ 也只有有界种左表示，且 $F_{I,\theta}$ 有界。于是由 $\sum_{b\le n}(b,v)/b\le(1+L)\tau(v)$，所有尾项合计省任意次对数。这证明 (1)，其中原来的 $o(n)$ 仍保留。

## 同一个分母至多两种粗度

由 $b$ 取出全部大于 $n^{0.05255}$ 的素因子，恰得 $D$，从而 $d$ 也已知。由[右行表](148-marker-weights.md)，长素数 $r$ 唯一。单枚 $X,Y$ 不可能充当 $W$。两枚 $G$ 的指数和超过 $0.1381$，其中至多一枚不超过 $0.0625$。三枚 $G$ 中若有一枚不超过 $0.0625$，另外两枚各超过 $0.0756$，其和超过 $0.14805$，矛盾。故只有两枚 $G$ 的行可能出现两个 $W$ 候选。此时两份系数的行符号相同。

确有两选。取左单素数列，令 $[p],[V],[r]$ 分别趋向 $0.576,0.062,0.366$，另外三枚素数指数趋向 $0.082,0.061,0.061$。后两枚取不同素数且比值趋于一，任取其一作 $W$。两种情形下 $[q]\to0.509$，余因子指数趋向 $0.143$，纯右 $X$ 带两端趋向 $0.140437\ldots,0.14605$，全部子积均严格合格。用素数定理在 $U/(1.6W)$ 与 $U/(1.4W)$ 之间取同一素数 $d$，两份 $M_d$ 均为一。此处 $\theta$ 的第二个仿射式较小，故两份阈值不同。这只检验分母表示。

两候选 $W$ 的比值在 $1/H,H$ 之间。固定 $r$ 和行后， $\theta$ 关于 $[q]$ 是两个斜率绝对值至多为一的仿射式之最小值，所以两份 $\theta$ 之差至多 $\lambda^{11}/\log n$。仍保留两份左商权。下一步用共同移位相位估计[第 204 轮](204-merged-frequencies.md)的近邻对和。 $S_0$ 和其它区域未变。

## 核验范围

[UpperDenominator.lean](../lean/UpperDenominator.lean) 核验移动带、位置重数、长度与粗度变差、系数提取、扰动及移线尺度中的代数。

按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/UpperDenominator.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化，完整冻结命题未证。
