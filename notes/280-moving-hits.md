# 让商的约数窗口随两枚标记移动

**第 280 轮，2026-12-16。** [上轮](279-first-divisor-hit.md)在选出第一个命中时固定了所有约数窗口。现在让端点随素数对移动。单独对每个网格点估算取整误差会丢掉网格宽度，这里先把误差转成正密度再合计。

## 允许的移动

沿用上轮两式及其全部长度条件。两式中把 $R(a)$ 换为 $R_{p,q}(a)$，即在每个求和项内按当前窗口计算命中次数并选择向量。对每个 $p$，允许将 $q$ 轴分成至多 $L^C$ 个区间，在每段上每个窗口的左右端点各自单调，方向可以不同，端点开闭固定。可在整段禁用某个窗口。固定 $C$，不要求不同 $p$ 之间相容。则上轮两式仍成立。

在上轮式 (2) 的长窗版本中，求和只取命中至少一个较长窗口的向量。这时还可把 $R_{p,q}(a)$ 换为 $R_{p,q,j}(a)$，逐 $p,j$ 选择分段和端点。任意右素数权 $\gamma_q$ 仍须预先给定。为明确量词，此时式 (2) 可写为

```math
\sum_{j\le U}\sum_p\sum_{r\in\mathcal H_{\rm long}}
(1+|r_0|)^K\max_I
\left|\sum_{q\in I}\gamma_q(\log p)(\log q)
\sum_{\substack{a>B,\ pa < n\\R_{p,q,j}(a)=r}}
\left(\mathbf1_{qj\mid n-pa,\ n-pa>qB}-\frac{\delta_j(a)}q\right)\right|
\ll_{A,K,C}nL^{-A}.
\qquad (1)
```

这里 $\delta_j(a)=\mathbf1_{(a,j)=d}/\varphi(j/d)$， $d=(n,j)$。较短窗口也可同时计数。式 (1) 的逐 $p,j$ 绝对值用到了[第 278 轮第二个估计](278-parallel-windows.md)中允许长端权依赖 $j$。未得出对任意联合权 $\gamma_{p,q}$ 的估计。

还可以指定固定有限个额外区间的普通约数个数。它们本身不参与决定是否命中合格窗口，可固定在 $[1,n]$ 内任意位置。若也按上述方式移动，要求其范围在 $[n^\epsilon,n]$ 内， $\epsilon>0$ 固定。对于固定区间，这直接来自上轮式 (3)，多加的坐标只要求数出光滑倍数，首次命中仍在原合格窗口中选。[第 277 轮的平均项](277-fibre-density.md)也允许这些计数。

## 向外取整

令 $\Delta=L^{-D}$， $D$ 固定且足够大。每个可用范围都按相邻点的比值 $1+\Delta$ 划格，最后一段可更短。每个端点指定唯一所属格，按需要包含边界。将每个活动区间扩大为从左端点所在格到右端点所在格的闭区间，留在其可用范围内。空区间如由两个相等的开端点给出，也可以这样处理。每个改变的约数都在某个端点格中。

每条轴只有 $O(L^{D+1})$ 格。先固定所有端点的格编号和活动状态，组合数仍为固定对数幂。给定编号，其对应的 $q$ 集逐行是至多 $L^C$ 个区间的并，因为在每段上它是各单调函数的区间原像的交。上轮的行区间可再与之相交。一般逐模式中不依赖 $j$ 的比较先并入 $I_{p,r}$，仍保留逐模的另一段区间。长窗式则直接逐 $p,j$ 取交集。对所有固定组合用上轮，允许预留任意大的对数次数。这样已证取整后的结论。

## 只在端点格内计非负量

如果一个点的旧向量或新向量合格，扩大后的向量必合格。向量改变时必有一个约数落入相应端点格。先去掉对数权与向量权，对这些点分别合计以下两种正质量，求和遍及 $p,q,j,a$， $a>B,\ pa < n$，

```math
\mathbf1_{qj\mid n-pa,\ n-pa>qB},
\qquad \frac{\delta_j(a)}q .
```

前一种质量可换成后一种，合计误差 $O_E(nL^{-E})$， $E$ 任意固定。确实，先按所有格编号分组，把待检端点格当成一个额外固定窗口，要求其约数个数正且扩大后的向量合格。使用上轮式 (2) 或其长窗版本，取所有素数权为一并对向量求和。为去掉原式的两个对数，可以用其倒数作权。这里估计的是这个扩大集合的质量，不在偏差内部任意筛取子集。端点个数固定，求上界时可允许重叠。

关键在于把换出的正密度按实际格编号合回再放宽。固定 $p,q,j$ 后，每个端点只使用一个格。令该格为 $[T,T(1+\Delta)]$ 的子集。对 $M=n/p$，丢开合格条件，只保留 $d\mid a$ 和格中约数 $t\mid a$，得

```math
\begin{aligned}
\sum_{\substack{a\le M\\\exists t\mid a\ {\rm in\ cell}}}\delta_j(a)
&\le\frac{M}{d\varphi(j/d)}
\sum_{T\le t\le T(1+\Delta)}\frac{(t,d)}t\\ &\le\frac{M}{d\varphi(j/d)}
\sum_{h\mid d}\frac hT\left(\frac{\Delta T}h+1\right)\\ &\le\frac{M\tau(d)}{\varphi(j/d)}
\left(\frac\Delta d+\frac1T\right).
\end{aligned}
\qquad (2)
```

第一步用 $[d,t]\mid a$，第二步对每个 $h\mid d$ 数倍数。所有移动格都有 $T\ge n^{c_0}$，其中 $c_0>0$ 固定。按 $d\mid n$ 及 $j/d\le U$ 合计，只需

```math
\sum_{d\mid n}\frac{\tau(d)}d\ll L^{O(1)},\qquad
\sum_{d\mid n}\tau(d)\le\tau(n)^2,\qquad
\sum_{m\le U}\frac1{\varphi(m)}\ll L^2 .
```

再对 $p,q$ 作调和和，两种质量都至多

```math
n\Delta L^{O(1)}+n^{1-c_0+o(1)}+O_E(nL^{-E}).
```

这里第一项的对数幂与格宽参数 $D$ 无关。

对完整右权的行和，上述第一种质量已经计入所有 $j\le U$，故能控制 $|C((n-pa)/q)|$。恢复 $(1+|r_0|)^K$ 和两枚标记的对数，只需对各正质量用一次柯西。实际项全域的加权二阶矩按 $pa$ 合并，用 $\tau(pa),\tau(n-pa)$ 的固定阶矩；密度项用 $\sum_{j\le U}\delta_j(a)\ll\tau(a)L^2$。两者均为 $nL^{O_K(1)}$。每个点最多影响新旧两个向量，故逐向量的区间与相位也无额外损失。先取 $D$，再取 $E$ 足够大，得到原窗口上的结论。

例如可在 $q\le n^{0.510}$ 时检查 $a$ 是否有约数同时满足 $n^{0.0827}\le t\le n^{0.12308}$ 与 $qt\le p$。另一侧的完整截断和不变。窗口随行改变不能覆盖两窗都未命中的左商，下一步检查这些点中靠近 $U$ 的因子与右除数的关系。原题下界仍未证明。

## 严格核验范围

[MovingHits.lean](../lean/MovingHits.lean) 中 `B33.mesh_hit`、`B33.mesh_modulus`、`B33.mesh_spacing`、`B33.mesh_cost` 核验端点覆盖、公倍数、格中间距和因子求和。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/MovingHits.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计与原命题尚未形式化。
