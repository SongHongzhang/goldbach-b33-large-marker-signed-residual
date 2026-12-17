# 把路径闭合时保留整行的奇异值

**第 575 轮，2026-12-17。** [上轮](574-simple-walk.md)可以从开路径中去掉行绝对值重复。对于闭合路径，用每个整行的奇异值矩衡量重复代价，十二次迹就能覆盖全部列对数。与[第 555 轮](555-separated-loops.md)中完整下标互异相比，这次要求十二个行绝对值两两不同。所用权也不同。

## 闭合路径的一般比较

令 $`Y`$ 为厄米矩阵，按一族正交投影 $`P_i`$ 分块，$`\sum_i P_i=1`$，$`P_i Y P_i=0`$。固定整数 $`m\ge2`$，记 $`r=2m`$，$`T=\mathrm{tr}|Y|^r`$，

```math
 F_m=\sum_i\mathrm{tr}\big((P_iY^2P_i)^m\big),\qquad
 Z_r=\sum_{i_1,\ldots,i_r\ {\rm pairwise\ distinct}}
 \mathrm{tr}(P_{i_1}Y\cdots P_{i_r}Y).
```

反向给出共轭。以下范数下标是奇异值的幂次。我们有

```math
 |T-Z_r|\ll_m F_m^{1/(m-1)} T^{(m-2)/(m-1)},\qquad
 T\ll_m \max(0,Z_r)+F_m. \qquad (1)
```

零矩阵直接略过。第二式只须按误差是否超过 $`T/2`$ 分类。由 $`F_m\le \max_i\|P_iY\|_{\rm op}^{r-2}\mathrm{tr}(Y^2)`$ 还可得到一个只用行范数和总能量的版本。

## 重复位置把环切成两段

按上轮容斥。保留任意一处等号，其余等号用各自独立的块符号实现。相邻相等则为零。固定符号，两段长度为 $`a,b\ge2`$，$`a+b=r`$。令 $`\mathcal P(A)=\sum_i P_i A P_i`$。所需的量为两段经 $`\mathcal P`$ 后的乘积取迹，端点处还可插入块对角酉。长度为 $`a`$ 的段写作

```math
 C=\mathcal P(Y A Y),\qquad
 \theta=\frac{a-2}{r-2},\qquad
 \|C\|_{r/a}\le F_m^{(1-\theta)/m} T^\theta. \qquad (2)
```

其中 $`A`$ 由 $`a-2`$ 个 $`Y`$ 和若干块对角酉组成。下面证明 (2)。

在每个块内对 $`C`$ 作奇异值分解，得到全空间两组正交归一基 $`u_j,v_j`$，对应左右奇异向量属于同一块。对应奇异值为 $`|\langle Y u_j,A Y v_j\rangle|`$。记 $`d_j=\|Y u_j\|\|Y v_j\|`$，则

```math
 \sum_j d_j^m\le F_m .
```

确实，对两组范数用柯西。每组的 $`2m`$ 次幂和是各块 $`P_iY^2P_i`$ 在块内某组基下对角元的 $`m`$ 次幂和，按特征向量展开用凸性即得。若 $`a=2`$，直接用 $`A`$ 酉便证 (2)。

若 $`a>2`$，置 $`p=1/\theta`$。对 $`A`$ 的奇异值用加权赫尔德，有

```math
 |\langle Y u_j,A Y v_j\rangle|
 \le d_j^{1-\theta} e_j^\theta,\qquad
 e_j=\left(\langle Y u_j,|A^*|^pY u_j\rangle
 \langle Y v_j,|A|^pY v_j\rangle\right)^{1/2}.
```

权为两个向量在相应左右奇异向量上的系数模之积，其和至多 $`d_j`$。再对含奇异值 $`p`$ 次幂的加权和用柯西即得。合计 $`e_j`$ 用柯西，两侧分别用矩阵赫尔德，例如

```math
 \mathrm{tr}(Y^2 |A|^p)
 \le \|Y\|_r^2\|A\|_{rp/(r-2)}^p
 \le \|Y\|_r^{2+(a-2)p}=T.
```

最后一步因 $`rp/(r-2)=r/(a-2)`$。由 $`a/r=(1-\theta)/m+\theta`$ 合计奇异值，即得 (2)。

将另一段的参数记为 $`\theta'`$，则 $`\theta+\theta'=(r-4)/(r-2)`$。两段的范数指数 $`r/a,r/b`$ 共轭，相乘取迹得到 (1) 第一式的右端。这个界对每个固定符号选择都成立，故取期望、合计交集即证。

## 十二次在当前范围足够

用上轮 $`Y,p_h,x_h,R,m_q`$，按行绝对值分块。记 $`S=B_0 R`$，则每个行块的算子范数平方至多 $`O_\circ(S)`$。下面补一个元素平方和界，

```math
 \|P_iY\|_{\rm HS}^2\ll_\circ S\big(1+1/(L^2X_0)\big).
```

用[第 564 轮](564-spectral-cut.md)的第一列矩阵 $`X`$。逐行对局部变量平均有 $`\mathbb E_\xi\|X^* X\|_{\rm HS}^2\ll_\circ L^2+L^4\Phi_h`$，分别来自对角和异对。对单列对的两端使用
$`\|X^*X'\|_{\rm HS}^2\le\|XX^*\|_{\rm HS}\|X'X'^*\|_{\rm HS}`$。两个对角乘子只付小幂，先用凸性取回局部平均。由 $`L^2+L^4\Phi_h\le (L^2+L^4 X_0)x_h^2`$，得到单列对范数平方至多

```math
 O_\circ\big(K^2(L^2+L^4 X_0)x_h x_j\big).
```

重用上轮合计列对、两端除权及合并符号的推导，只须将 $`B_0`$ 中的 $`1+L^4X_0`$ 换成 $`L^2+L^4 X_0`$。二者之比按新除以旧估计，得到所需上界。

取 $`m=6`$，将每个行块的十二次奇异值和用算子范数的十次方乘元素平方和控制。因 $`X_0=(HL^2)^{-1/3}`$，

```math
 \frac{F_6}{U^{12}}\ll_\circ
 H\left(\frac S{U^2}\right)^6
 \left(1+B^{(d-4\ell)/3}\right)
 \ll_\circ B^{-2.57}.
```

这里保留上轮指数 $`-16.29+(x-d)/6`$，再用 $`d\le53.701,\ell>5.8`$。故由 (1) 及上轮的 $`\langle m_q\rangle\ll_\circ1`$，只须证明某个 $`\eta>0`$ 下

```math
 \left\langle m_q\max(0,Z_{12})^{1/12}\right\rangle
 \ll_\circ U B^{-\eta}.
```

这仍是未证的带符号条件。下一步用列对数分布和单边高次奇异值矩降低所需次数。

另用三种不等长分块、十二个实对称零对角块矩阵，取 $`m=2,3,4,5,6,8`$。对每种切法插入随机块符号，456 次整数检验都满足单个交集的界。只作有限核对。

[PinchTrB.lean](../lean/PinchTrB.lean) 的 `B33.bpinchtr_split`、`B33.bpinchtr_absorb`、`B33.bpinchtr_powers`、`B33.bpinchtr_gram`、`B33.bpinchtr_budget` 核验两段的指数关系、十二次吸收、奇异值高幂比较、Gram 阵比值和参数界。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/PinchTrB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
