# 反序系数对应的共同尖点

**第 396 轮，2026-12-17。** [上轮](395-dual-packet.md)的 $D_\varpi(l)$ 可以直接在同一算术群上解释。这里核对平移、周期和系数，不假定该尖点已有带任意谱权的迹公式。

## 反序就是右平移

用[第 393 轮](393-old-polynomial.md)的记号。取 $h=t(M^{-1})\omega$，只在有限处使用。在逆转置所得的表示上作右平移 $h$，得到 $\varpi^\flat$。若 $\widetilde W_q(g)=W_q(w_3 {}^tg^{-1})$，则新局部函数为 $\widetilde W_q(gh)$，在 $t(l)$ 的值正是 $W'_q(t(l/M))$。全局上这是把原向量取值于逆转置矩阵，再作右平移。事实上将 Whittaker 积分中的幺幂变量逆转置后用有理 $w_3$ 共轭，两个简单根交换并变号，故新取逆加性特征。实处球向量交换两个高度，由 [BBM (2.6)](https://arxiv.org/pdf/1410.5106#page=5) 对应 $-\mu$，归一化分母相同。若需两个正号，用有理对角阵 $\mathrm{diag}(1,-1,1)$ 同时换号。逆转置保持商空间测度，右平移酉，保留原谱测度与基的规范，连续部分亦按此变换输送。

写 $m=v_q(M),w=1-z$。对偶局部积分从赋值 $-m$ 开始。置新指标为 $r$，则

```math
\sum_{r\ge0}q^{(r-m)(1-w)}W'_q(t(q^{r-m}))
=q^{-mz}\sum_{r\ge0}q^r\widetilde W_q(t(q^r)h)q^{-rw}.
```

这里单位可由右不变性消去。取所有素数的乘积，左端由局部函数方程等于实际导子和旧多项式乘对偶标准因子，公共标量沿用原值。未扭曲实球型的根数为一，因此所有有限根数相乘即为 $\epsilon_\pi$。第 393 轮反序还要除以 $M^{1/2-z}$，右端的 $M^{-z}$ 于是留下 $M^{-1/2}$。若以单位体积平均提取新尖点的 Fourier 系数，按[第 379 轮](379-common-height.md)相同的指标约定，便有

```math
D_\varpi(l)=M^{-1/2}\widetilde A_{\varpi^\flat}(1,l).
```

## 尖点与体积

记 $K=K_0(M)$， $b=\mathrm{diag}(1,1,M)\omega$。直接将矩阵各格换位和缩放，得

```math
h K^{-t}h^{-1}=b K b^{-1}
=\begin{pmatrix}
\mathcal O&\mathcal O&M^{-1}\mathcal O\\[2pt]
M\mathcal O&\mathcal O&\mathcal O\\[2pt]
M\mathcal O&M\mathcal O&\mathcal O
\end{pmatrix}_{\det\ \mathrm{unit}} .
```

$\mathcal O$ 表示各有限处整数环。矩阵说明格的取值范围，两侧行列式都是单位，反向代入也成立。因此实处算术群为 $b\Gamma_0(M)b^{-1}$。这是原空间换了尖点，不能直接用无穷远处的长元有限和。

在上幺幂中两个简单根周期仍为一，中心周期为 $1/M$。其基本域可在两简单根取单位区间，随后将中心折回长度 $1/M$ 的区间。用 BBM 的实 Haar 测度展开庞加莱级数时，未取平均的积分比提取系数的平均多乘 $1/M$。为使种子平方范数和原来一样，除以指标 $l$ 外再乘 $\sqrt M$。故谱内积的系数恰为 $D_\varpi(l)$。这个核对解释了为什么双端应保留两个平方根。下一步核算实变换的长度与小指标一侧的衰减。

[DualTrace.lean](../lean/DualTrace.lean) 的 `B33.dc_inverse`、`B33.dc_cusp`、`B33.dc_shift`、`B33.dc_weight`、`B33.dc_volume` 核验两次矩阵共轭、局部换指标、水平指数及周期平方根。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/DualTrace.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
