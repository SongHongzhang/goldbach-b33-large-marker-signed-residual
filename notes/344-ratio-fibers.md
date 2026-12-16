# 两端同时伸缩时可删去的乘法特征

**第 344 轮，2026-12-16。** [上轮](343-moving-spectrum.md)在一端选取加性频率。现在回到[第 342 轮](342-reciprocal-rows.md)式 (4)，固定两端之比，同时移动两端。在这个变量上，每个频率和每个剩余类可删去任意至多 $B^{32.3}$ 个乘法特征。以下为纸面估计。

## 在一个群上交换两端

沿用上轮的频率集合 $\mathcal D$，写 $M=wj^3|d|,\ N=M/j,\ H=Q/j$。取

```math
G=\{x\in(\mathbb Z/M)^\times:x\equiv1\bmod j\},\qquad
g=|G|=\varphi(M)/\varphi(j)=N B^{o(1)} .
```

约化映射满射，按每个素数幂提升即可。固定一个有允许素数的类 $e\bmod j$，任选一个模 $M$ 单位 $v\equiv e\bmod j$。用 $A$ 表示满足下列条件的 $x\in G$ 的集合

```math
u\equiv vx\bmod M,\qquad Q < u\le 2Q .
```

这里 $u$ 只要求为整数。由 $N/H > B^{0.7}$，有 $M>2Q$，故 $u$ 唯一。写 $X_s=\lbrace x\in A:sx\in A\rbrace$， $E_s=|X_s|$。若 $x\in X_s$，用 $p$ 表示 $vsx$ 对应的整数，故 $s=p/u\bmod M$。置

```math
f(x,s)=\gamma_u D a_{up}(d)F_{u,a}(s/M),\qquad
h(x,s)=\gamma_u\overline{F_{u,-a}(s/M)}.
```

仅在 $u,p$ 为两个不同的允许素数时使用，否则两函数都置零。取计数内积，第一变量线性。令

```math
Jh(x,s)=h(sx,s^{-1}).
```

则 $J$ 是酉对合。第 342 轮 (4) 左边在删去小频率后恰为 $D^{-1}\Re\sum_{d,e}\langle f,Jh\rangle$。这里不使用上轮的逐行投影。

在 $x$ 上作酉乘法变换，记

```math
f_\chi(s)=g^{-1/2}\sum_{x\in G}f(x,s)\overline{\chi(x)}.
```

代入 $y=sx$ 可得 $`(Jh)_\chi(s)=\chi(s)h_\chi(s^{-1})`$。因此选定一组 $\Omega\subset\widehat G$ 时，删除它们的正交投影与 $J$ 交换。要求同一组用于所有 $s$，允许依赖 $d,e$。若对整个变换直接用柯西，只得到 $O(H^2 B^{o(1)})$，因为每个函数的支集大小至多为 $|A|^2$。

## 比值固定后的交集

令 $b_\chi=\sum_{x\in A}\chi(x)$，有 $|b_1|\ll H$，非平凡特征满足

```math
|b_\chi|\ll \sqrt M\log(2M). \qquad (1)
```

把 $\chi$ 延拓到模 $M$ 的单位群。有限阿贝尔群上可逐个加入生成元，为落回已有子群的最小正幂选相应次方根。再用模 $j$ 的全部特征选出 $u\equiv e\bmod j$。乘上其中任何一个特征，限制到 $G$ 后仍为 $\chi$，故均非主特征。[Pólya–Vinogradov 不等式，Ford 定理 6.7](https://ford126.web.illinois.edu/sieve_notes_large_sieve.pdf#page=13)适用于非本原情形，且对这些扭曲取的是平均。

写 $C_\eta(s)=\sum_{x\in X_s}\eta(x)$。对 $s$ 作变换，以 $y=sx$ 换元，得到

```math
\sum_s |C_\eta(s)|^2
=\frac1g\sum_\psi |b_\psi|^2|b_{\eta\bar\psi}|^2 .
```

当 $\eta\ne1$，每对至少有一项可用 (1)，另一项合计用 $\sum_\psi|b_\psi|^2=g|A|$。当 $\eta=1$，另加主项。因此

```math
\sum_s|C_\eta(s)|^2\ll B^{o(1)} HM\quad(\eta\ne1),\qquad
\sum_s E_s^2\ll B^{o(1)}(H^4/N+HM)\ll B^{o(1)}H^4/N .
\qquad (2)
```

## 先限制支集再取行和

令 $K=|\Omega|$。在 $X_s$ 上限制 $\Omega$ 中的特征，暂不作归一化。行 Gram 矩阵的对角为 $E_s$，非对角部分的 Frobenius 范数记为 $R_s$。由 (2)，

```math
\sum_s R_s^2=
\sum_{\substack{\chi,\psi\in\Omega\\\chi\ne\psi}}
\sum_s |C_{\chi\bar\psi}(s)|^2
\ll B^{o(1)} K^2 HM .
```

因此行 Gram 矩阵的算子范数至多为 $E_s+R_s$。对 $f$ 或 $h$ 均有逐项界 $B^{o(1)}$，故

```math
\frac1{H^2}\sum_{\chi\in\Omega}\sum_s |f_\chi(s)|^2
\ll\frac{B^{o(1)}}{g H^2}\sum_s E_s(E_s+R_s)
\ll B^{o(1)}\left(\frac{H^2}{N^2}
       +\frac{K\sqrt{HM}}{N^{3/2}}\right).
\qquad (3)
```

对 $h$ 也用 (3)，用柯西得到同一上界控制删除的内积除以 $H^2$。限制支集时扩大到了整数，实际权及素数限制全留在向量内。

## 合计小频率的代价

取 $K\le B^{32.3}$。写 $z=\log_B(|d|/D)$，有 $-5.2 < z\le0.01$。在频率的每个倍比段，合计后还须乘 $B^z$，来自段长除以 $D$。式 (3) 两项此时的中心指数分别为

```math
-12-z,\qquad 32.3+\frac{85}2-80=-5.2 .
```

计入参数偏差和对数，合计这两项花费 $O(B^{-5.18})$。因为 $jH^2=QH$，剩下只须证明

```math
\boxed{\Re\sum_{d,e}\sum_{\chi\notin\Omega_{d,e}}\sum_{s\in G}
 \overline{\chi(s)} f_\chi(s)\overline{h_\chi(s^{-1})}
 \ll QHD B^{-5.05}.}
```

此式仍待证。上面的投影估计没有使用 $f,h$ 的具体相位。(2) 仅用到一次最大特征和界。下一步对 $E_s$ 本身按二维格的最短向量估计方差，检查去除主项后能否缩小特征对的总损失。

[RatioFibers.lean](../lean/RatioFibers.lean) 的 `B33.rf_swap`、`B33.rf_character`、`B33.rf_energy`、`B33.rf_gram`、`B33.rf_budget` 核验交换对合、特征乘法、特征对中至少一项受控时的合计、交叉项柯西与指数预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RatioFibers.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。群上的解析归约未形式化，完整命题未证。
