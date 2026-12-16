# 合并左商等频项并计算近邻重数

**第 204 轮，2026-12-16。** [上一轮](203-growing-moments.md)的左商频率有两个来源，左侧的 $Z=pV$ 和右侧的 $b=qWaj_0$。固定 $Z$ 后，等频项有相同的移位相位。即使右标记不同，变动的左商权也能由一组共同的向量生成。

## 先处理共同素因子

保留完整移动带、任一行和一列，使用上一轮的完整段及光滑反演。**先用整份整除指示**，尚不删任何频率。可要求 $ZqW$ 平方自由，代价为 $O(n^{1-0.05255+o(1)})$。若左侧或右侧重复， $m=Zt$ 或 $n-m$ 有大于 $n^{0.05255}$ 的素数的平方因子。若两侧共享一枚，则它整除 $n$ 和 $m$。前者用平方倒数尾，后者只需遍历 $n$ 的素因子。每个 $m$ 上的权及表示数都是约数级，且每份表示只落入一个段。又 $aj_0\le n^{0.004976}$，故 $(Z,b)=1$。

设 $\alpha=k/b$， $\beta=Z\alpha$，在 $\mathbb R/\mathbb Z$ 上取值。若另一模数 $c$ 给出 $Zk/b=Zl/c$，则 $bc\mid Z(kc-lb)$。因 $(Z,bc)=1$，可约去 $Z$。故 $\alpha=l/c$，从而 $\mathrm e(-n\alpha)$ 相同。此结论不要求 $(Z,n)=1$。例如 $Z=b=2$ 时，两种 $\alpha$ 都给 $\beta=0$，故跨侧互素确实用到了。

## 不同下限下的同一线性变换

固定完整段 $I$。沿用上一轮的 $v,G,M,B_I$，写 $\bar v=M^{-1}\sum_{t\in B_I}v(t)$。对任意 $t_0\in I$ 定义

```math
 K_I(t,t_0)=\mathbf1_{t=t_0}
 -\frac{\mathbf1_{B_I}(t)}M
 \left[1+v(t)^*G^{-1}(v(t_0)-\bar v)\right].
```

参考族以外的 $v$ 也用同一组特征和多项式定义。将上一轮的 $d$ 和 $N$ 同时展开，就得到

```math
 F_{I,\theta}(t)=\sum_{t_0\in I:\,P^-(t_0)>n^\theta}K_I(t,t_0).
 \qquad (1)
```

矩阵与 $\theta$ 无关。其逆的最大绝对行和至多为二，向量维数为 $O(L^{2A+1})$，每项为 $O(\sqrt L)$。所以对固定 $t$，整段 $\theta$ 上的总变差连同上确界至多为

```math
 2\sum_{t_0\in I}|K_I(t,t_0)|
 \ll 1+\frac{\eta T}{M}L^{2A+2}\ll L^{2A+3}.
```

这里每个 $t_0$ 的指示只跳一次。实际上第二项只需在 $B_I$ 上付出。合并同一 $\alpha$ 时可以把所有右权先按 $P^-(t_0)>n^\theta$ 累加，再作用以 $K_I$，整个过程中保持一个共同的 $\mathrm e(-n\alpha)$。不能直接将各份 $F_{I,\theta}$ 当作相等。

## 等频和近邻的准确重数

记 $g=(b,c)$， $D=bc/g$。在完整的 $b,c$ 两组频率间，差 $Z(k/b-l/c)$ 恰遍历 $j/D$ 各 $g$ 次。事实上 $b/g,c/g$ 互素，差映射满射，乘 $Z$ 仍置换像，核的大小为 $bc/D$。故在距零不超过 $0\le\delta < 1/2$ 处，按 $1/(bc)$ 加权的对数为

```math
 \frac{1+2\lfloor\delta D\rfloor}{D}
 \le \frac{g}{bc}+2\delta .
 \qquad (2)
```

只保留部分频率时右边仍给上界。设 $B=n^{0.573976}$， $w_b$ 为固定 $Z,I$ 后模 $b$ 的绝对外权合计，不含 $1/b$ 和左商变换。由[光滑反演](184-smooth-projection.md)及固定个位置的约数表示， $w_b\ll L^C\tau(b)^C$。等频部分有

```math
 \sum_{b,c\le B}w_bw_c\frac{(b,c)}{bc}
 =\sum_{d\le B}\varphi(d)
   \left(\sum_{d\mid b,\ b\le B}\frac{w_b}b\right)^2
 \ll L^{O(1)}.
```

内和以 $\tau(dj)\le\tau(d)\tau(j)$ 放大为 $L^{O(1)}\tau(d)^C/d$，再用固定次约数矩即可。于是合并后外权的平方和至多是对数幂。计入 (1) 后，对固定 $t$ 也一样。

但 (2) 对异频给出的附加上界可达 $L^{O(1)}\delta B^2$。取 $\delta=1/(\eta T)$ 时这个预算很大。具体地，在两份未截频的模数相等且 $b\delta\ge2$ 时，非零近邻的归一化个数已经至少为 $\delta$。这一步只计重数，未证明带移位的和大。下一步先检查能否把每枚右侧大素数保留在既约分母中，再对近邻保留相位。范围仅为 $S_1$，仍有 $S_0$ 及其它区域。

## 核验范围

[MergedFrequencies.lean](../lean/MergedFrequencies.lean) 核验公因子整除、跨模约去、相位差、差映射的公因子、线性展开、跳变及重数估计中的代数。

按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/MergedFrequencies.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化，完整冻结命题未证。
