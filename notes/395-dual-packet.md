# 全谱本原部分的两端对偶式

**第 395 轮，2026-12-17。** 对[第 394 轮](394-principal-window.md)的 $\mathcal A^\circ$ 给出精确变换。用 [BBM 的原始系数](379-common-height.md)和原谱测度。以下逐个谱向量计算，最后保持两端合计在谱积分之内。

## 向量与极点

按[标准谱分解及泛型部分](https://arxiv.org/pdf/2111.02297#page=21)选取纯张量基。非泛型的非退化 Fourier 系数为零。对泛型分量，写 $\pi$ 为其表示， $C$ 为有限导子， $D=M/C$。在充分靠右处有

```math
\sum_U \widetilde A_\varpi(1,U)\chi(U)U^{-z}
=L_f(z,\pi\otimes\chi)
 \sum_{d\mid D} c_d\chi(d)d^{-z}.
```

理由是取关于两个简单根的全局 Whittaker 系数，用 $t(U)=\mathrm{diag}(U,1,1)$ 作有理共轭。有限处整幺幂右不变，实处得到 BBM 式 (2.7) 的积分。实处高度变为 $(y_1,Uy_2)$，故有限处系数是公共标量乘 $U\prod_q W_q(t(U))$。此处只用 Whittaker 唯一性，标准球向量在好素数取值归一，坏素数套[上上轮式 (1)](393-old-polynomial.md)。不要求 $c_1$ 非零。连续谱按几乎处处的诱导表示作相同计算，选基不改变同一表示内的两端配对。

剩下的 $\chi$ 均在 $u$ 分歧。实轴上的泛型谱分量来自尖点或幺正尖点数据的抛物诱导。按标准 $L$ 函数的 Godement–Jacquet 定理及诱导乘法，二、三维尖点因子整，一维因子若可能给极点，扭后须为范数幂。但每个一维诱导因子在 $u$ 原先未分歧，扭后必分歧。因此这里的级数延拓无极点。[第 391 轮](391-cubic-twist.md)的函数方程按诱导因子相乘仍成立，中心角色的乘积平凡。对每个固定分量使用标准垂直带多项式增长即可移线，无须对整个谱一致移线。

## 统一的公式

令 $d_\pi^\vee(m)$ 为对偶有限标准级数的系数，记

```math
D_\varpi(l)=\sum_{e\mid(l,D)} c'_e d_\pi^\vee(l/e),\qquad
 c'_{D/d}=\epsilon_\pi c_d\sqrt D/d .
```

用[第 392 轮](392-gauss-cube.md)的 $K_j$，定义模 $u$ 的函数

```math
P_{u,j}(t)=1_{u\nmid t}\left(K_j(t)+\frac{1_{j=0}}{u-1}\right).
```

这个函数在全体剩余类上的和为零，来自删去平凡特征后的 Gauss 立方。保留零类上的零值。记 $f(v)=\phi(v-1/R)$， $\widehat f(s)=\int_0^\infty f(v)v^s dv/v$，并令

```math
H_j(y;x,T)=\int_{\Re s=-3}\widehat f(s)
 G_j(s-x-iT/3)y^s\frac{ds}{2\pi i}.
```

[第 390 轮](390-far-gamma.md)第一端取出 $U^{x+iT/3}u^{-iT}$，其余含 $V,Y,n$ 的公共因子仍留在式外。完整替换为

```math
\begin{aligned}
E^\circ_{u,j}(x,T)
&=\frac{u^{-iT}}N\sum_U f(U/N)b^\circ_j(U)
 \widetilde A_\varpi(1,U)U^{x+iT/3}\\[2pt]
&=\frac{i^{-3j}u\sqrt M}{N}
 \sum_{l\ge1}\frac{D_\varpi(l)}l P_{u,j}(nl\bar M)
 \left(\frac Ml\right)^{iT/3}
 \left(\frac{Mu^3}l\right)^x
 H_j\left(\frac{Nl}{Mu^3};x,T\right).
\end{aligned}\qquad (1)
```

这里 $b^\circ_j$ 为原窗中只保留非平凡特征的那一项。证明时从 $\Re s=4$ 移到 $-3$，再用函数方程及反序公式。对偶展开绝对收敛， $\widehat f$ 快速衰减。令 $z=s-x-iT/3$，合并 $\chi(M)\bar\chi(nl)$ 后由奇偶正交得到 $P_{u,j}$。余下幂为

```math
N^{s-1}u^{-iT} M^{1/2-z}u^{1-3z} l^{z-1},
```

拆成 (1) 的各因子即可。第二端是 $\overline{E^\circ_{p,i}(\bar x,T)}$。两端的显式大频率相位合为 $(l'/l)^{iT/3}$。此外仍有 $(2\pi^2Y/(nT))^{2x}$、径向变换、原谱权和两端素数权。系数与核仍随谱变化，不能直接对这个相位分部。没有交换无限对偶和与谱积分。下一步把反序系数认作共同尖点的原始系数。

[DualPacket.lean](../lean/DualPacket.lean) 的 `B33.dp_phase`、`B33.dp_mod`、`B33.dp_center`、`B33.dp_weyl`、`B33.dp_common` 核验幂次重排、换指标、平凡特征扣除后的系数和公共相位消去。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/DualPacket.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
