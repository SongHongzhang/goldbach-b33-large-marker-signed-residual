# 两种频率的区间可以同时删除到什么范围

**第 213 轮，2026-12-16。** [第 209 轮](209-moving-arcs.md)可按模数在 $\beta=Zk/b$ 上独立删弧。[上一轮](212-hard-arcs.md)在 $\alpha=k/b$ 的公共整数倍上处理一组公共区间。要同时删除两份，还要估计它们的交集。

## 可以逐模切割短弧

沿用[第 205 轮](205-right-positions.md)或[第 206 轮](206-upper-denominator.md)的实际和。写 $L=\log(2n)$， $B=n^{0.573976}$， $I=(T,T+H]$， $H=TL^{-D}$。固定 $C,A>0$。选一个公共正整数 $K$，满足

```math
 K\le n^{0.77}\qquad\text{或}\qquad K\le n,\ K\nmid n .
 \qquad (1)
```

允许对每份实际参数，包括 $Z,I,b$，独立选取以下两组区间，各端点可开可闭。

* $\mathcal J$ 在 $\beta$ 上至多 $L^C$ 段，总长至多 $L^C/H$。
* $\Omega$ 在 $K\alpha$ 上至多 $L^C$ 段，长度不限。

当 $D$ 取得充分大时，同时满足 $\beta\in\mathcal J$ 和 $K\alpha\in\Omega$ 的贡献为 $O_A(nL^{-A})$。选择在左商求和前固定，也可依第 209 轮逐模选段内前缀。

因此若 $K\le n^{0.85}$ 还满足 (1)，且 $\Omega$ 为公共集合、总长足够小，则可在完整段和中同时删除这两类频率。由容斥，两个单项分别用第 209、212 轮，交集用本轮。关于 $\Omega$ 的区间数，这一同时删除结论取对数幂，不取上一轮单独可用的正幂。

## 先在实际网格上作有限展开

固定原模数 $b$。对 $\mathbf1_\Omega(j/b)$ 作模 $b$ 的有限傅里叶展开，然后代入 $j=Kk$。无需 $K$ 可逆。得到

```math
 \mathbf1_\Omega(Kk/b)=
 \sum_{-b/2 < h\le b/2} c_{b,h}\mathrm e(hKk/b),
 \qquad |c_{b,h}|\ll\frac{L^C}{1+|h|}.
```

系数还可依赖其它外参数。把并集在网格上写成不交连续段，每段由等比和及 $|\sin(\pi h/b)|\ge 2|h|/b$ 得界，零频用一。补零到 $|h|\le B$。固定 $h$ 后只改变了移位，

```math
 (Zt-n)k/b+hKk/b=(Zt-N_h)k/b,\qquad N_h=n-Kh .
```

段、权和所有大小条件仍取原来的 $n$。

## 非零新移位

若 $Z\nmid N_h$，第 209 轮的证明逐行适用。用 $a=\lfloor T\rfloor$，代表元变成 $Z(a+v)\equiv N_h\bmod d$， $d\mid b$。在所用的 $|v|\le 2B$ 范围内，

```math
 0 < |N_h-Z(a+v)|\le n^2
```

对充分大的 $n$ 成立，因为 $K\le n$、 $Z\le n^{0.641}$。故[第 207 轮式 (3)](207-shifted-neighbours.md)的约数矩证明不变，允许 $N_h$ 为负。先在实际 $b$ 上取出系数上界，再反演单位条件。以第 209 轮逐模上确界合计，外加的 $L^C/(1+|h|)$ 合计只损失对数幂。

若 $N_h\ne0$ 且 $Z\mid N_h$，则固定 $h$ 后至多有 $n^{o(1)}$ 个这样的 $Z$。每个 $Z$ 的左表示有界，段的总长至多 $n/Z$，每个 $b$ 的全部分子除以 $b$ 至多花一份左权绝对质量。故未计傅里叶系数时这部分至多

```math
 n^{o(1)}B n^{1-0.627}=n^{0.946976+o(1)}.
```

这里直接在所有 $Z$ 上分类，原来满足 $Z\mid n$ 的参数也已包括。

## 完全抵消时改数网格点

若 $N_h=0$，必有 $K\mid n$，且仅有 $h=n/K$ 一项，系数至多 $O(L^C K/n)$。不能再按 $N_h$ 的约数放大。利用 $(Z,b)=1$，完整 $\beta$ 网格在短弧内至多有 $O(L^C(1+b/H))$ 个点。固定 $Z,I$，用左和的长度界，合计所有 $b$ 连同外权后，得到

```math
 \ll L^{O(1)}\frac K n
 \sum_{b\le B}\tau(b)^{O(1)}(H/b+1)
 \ll L^{O(1)}\frac K n (H+B).
```

因 $T\ge n^{0.35}$， (1) 在这里给出 $BK/(nH)\le n^{-0.006024}L^D$。固定 $D$ 后仍比 $H$ 小一个幂次。最后按段长求和，再用 $\sum_Z 1/Z\ll L$ 即可。此限制来自完全抵消项的长度估计，没有排除更大倍数的结论。

两类区间的并集仍未覆盖整个圆。下一步回到全频和，检查[第 211 轮](211-common-multiplier.md)的大相关个数界能否容许目标整数变化时所有截点一起移动。 $S_0$ 与其它区域仍保留。

## 核验范围

[JointArcs.lean](../lean/JointArcs.lean) 核验有限反演的组合公式、几何级数、移位相位、非零条件、特殊移位唯一性、两种预算及容斥代数。

按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/JointArcs.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化，完整冻结命题未证。
