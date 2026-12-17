# 只取三个编号差的带权重建

**第 506 轮，2026-12-17。** [上轮](505-quadratic-label.md)从全部编号差中移出少量差。本轮改用两份独立的平面仿射映射，平方后只保留三个指定差，再乘回相应的权。与上轮的删项不叠加。保留[第 486 轮](486-scalar-mean.md)的同对正频率满盒、全部限制、局部标量和端点权，$`55.99\le s\le56`$，固定 $`N`$。

## 每个方向对只配三个方向对

用 $`j=(x,y)\in\mathbb F_q^2`$ 记原来两列各自的方向。固定三行 $`I=(i,l,r)`$ 和局部标量对 $`\beta`$。方向对为 $`j`$ 的可用列对各给一个相位 $`p=e(\theta)`$，见[第 500 轮](500-box-reverse.md)。记

```math
 U_{I,j}(z)=\sum_p e_q(z)\{2+2\Re(p\,e_q(-z))\},\qquad
 U_j(z)=\sum_I\overline{e_i} e_r U_{I,j}(z).
```

按列对计重。花括号内的权在零与四之间。取两个独立仿射映射

```math
 j\mapsto (z_j,t_j),\qquad k\mapsto (s_k,v_k)
```

从平面到平面，另取一个独立仿射函数 $`L(j,k)`$ 从四维到一维。取

```math
 C=\{0,\pm\lfloor q/3+1/2\rfloor\},\quad
 l_0=\lceil qB^{-26}\rceil,\qquad R=q/l_0.
```

所有系数含常数项，独立均匀取自 $`[0,\lceil2Q\rceil)`$ 的整数，全部原组共用。限制两平面映射的线性部分在所用各素数处都可逆。在此条件下取均匀参数 $`\omega`$。定义

```math
 \mathcal Z=\frac{q^2R}{3}
 \sum_{\substack{j,k:\ z_j-s_k\in C,\ t_j=v_k\\[2pt]
 0\le L(j,k)< l_0}}
 U_j(z_j)\overline{U_k(s_k)},\qquad
 V^\omega=\sup_{\beta,\ \Vert e\Vert_2^2=M}\sqrt{[\Re\mathcal Z]_+}.
```

最后一个条件用最小非负代表。原来置零的组仍置零。给定 $`j`$ 后，前两个条件只给出三个 $`k`$，最后再检查 $`L`$。两份三行分别固定时，平均至多取 $`O(P^4/(q^2R))`$ 个有序列四元组，中心为 $`O(B^{104})`$。补权约 $`B^{196}`$。有

```math
 \boxed{G(N)\ll B^{-5.11+o(1)}
 +\left(\frac{\mathrm{med}_\omega\,\mathbb E_g V^\omega}{M^3P^2}\right)^{1/4}.}
 \qquad (1)
```

仍需将分子估到 $`O(B^{517-6s-\delta})`$，其中 $`\delta>0`$。没有从三个差的数量直接得到抵消。

## 取样和可逆性

先在单组内用全体模系数。单个仿射函数在不同输入处两两独立均匀。每个列四元组入选概率为 $`3/(q^2R)`$。换回公共整数时，每个系数的最大点概率至多 $`2/q`$，总系数数目固定，对非负量只损失常数。

均匀模参数下每个二阶矩阵奇异的概率为 $`O(1/q)`$，按第一行是否为零计数即可。公共整数下也是同阶。区间内素数至多 $`O(Q/\log Q)`$ 个，可由它们除端点外整除中间二项式系数得到。因此所要求的同时可逆事件概率为 $`1-O(1/\log Q)`$。在所有非负误差估计完成后才加此限制。

## 为什么用三个差

写 $`u=e_q(z)`$。单项为

```math
 u(2+p/u+u\overline p)=p+2u+u^2\overline p .
```

均值恰为 $`p`$。在 $`u,-u`$ 两点平均还留下二次项。用三个三次单位根旋转 $`u`$ 则两项全消去。将三等分位置取整到 $`C`$ 上，每一旋转误差为 $`O(1/q)`$，故对所有起点有

```math
 \frac13\sum_{d\in C} U_{I,j}(z+d)
 =\mathbb E_s U_{I,j}(s)+O(A_j/q),\qquad A_j=d_xd_y .
```

这里 $`d_x`$ 为[第 498 轮](498-dual-ratio.md)的重数，$`|U_{I,j}|\le4A_j`$。记 $`D=\sum_x d_x^2`$，则 $`\sum A_j^2=D^2`$，$`\sum A_j\ll P^2`$。

## 两个独立和及它们的乘积

令 $`S_1=\sum_j U_j(z_j)`$，$`S_2=\sum_k U_k(s_k)`$，原始带权五重和为 $`S`$，故 $`W=\sup|S|`$。固定 $`I,\beta`$，第一份和减去其均值的二次矩至多 $`16 D^2`$。端点系数满足 $`\sum_I|e_i e_r|^2\ll M^3`$。按三行用柯西，再将最大值放入至多 $`uv`$ 个标量对的平方和，得到

```math
 \mathbb E_\omega\sup_{\beta,e}|S_i-S|\ll M^3\sqrt{uv}\,D,\qquad i=1,2 .
```

对 $`\mathcal Z-S_1\overline{S_2}`$，先固定两份三行和同一标量对，不带端点权。记此分量为 $`E_{I,I'}`$。有

```math
 \mathbb E|E_{I,I'}|^2\ll q^2R D^4+P^8/q^2. \qquad (2)
```

证明时把 $`(q^2R/3)\mathbf1_{\rm selected}-1`$ 拆成两项。先取

```math
 \frac q3\mathbf1_{z_j-s_k\in C}
 \left(qR\mathbf1_{t_j=v_k,\ 0\le L(j,k)< l_0}-1\right).
```

固定全部第一坐标后，括号内在不同 $`(j,k)`$ 上两两不相关。因为 $`t_j-v_k`$ 本身是四维上的均匀仿射函数，和 $`L`$ 独立。单项二次矩至多 $`qR`$。补上前因子及其命中概率，合计至多 $`O(q^2R D^4)`$。

第二项为 $`(q/3)\mathbf1_{z_j-s_k\in C}-1`$ 乘两份三行对应的 $`U`$ 之积，第二份取共轭。同一对的二次矩至多 $`O(q A_j^2 A_k^2)`$。两对只有一个共同输入时，固定共用的那一侧，另一侧两值独立。由三点平均，每个乘积连同此项系数的条件均值至多 $`O(A_j A_k/q)`$。两侧均不共用时直接用独立性和同一均值界。故所有不同对的交叉项合计至多 $`O((\sum A_j)^4/q^2)`$。两部分用平方和界合并，得到 (2)。

对于小素数 $`q=5,7,\ldots,43`$ 中的十二个素数，取九次单位根逐个作为 $`p`$，遍历全部起点和两侧编号。三点均值与 $`p`$ 的最大绝对偏差乘 $`q`$ 小于五。取整后第二项在两边用同一个 $`p`$ 时，均值为 $`\sum_{d\in C}(4e_q(d)+e_q(2d))/3`$，有限核对误差小于 $`10^{-12}`$。此均值一般非零。

## 开方后再对组平均

用两份三行的系数平方和 $`O(M^6)`$ 作柯西，由 (2) 得

```math
 \mathbb E_\omega\sup_{\beta,e}|\mathcal Z-S_1\overline{S_2}|
 \ll M^6\sqrt{uv}\left(q\sqrt R D^2+P^4/q\right).
```

以 $`a_i=|S_i-S|`$ 记各自偏差。展开乘积并吸收一次项，

```math
 |S|^2\le2[\Re\mathcal Z]_++2|\mathcal Z-S_1\overline{S_2}|
 +4(a_1^2+a_2^2).
```

取上确界，开方后才在原组上用 $`\mathbb E_g D\ll P B^{o(1)}`$。除以 $`M^3P^2`$，三项误差合计至多

```math
 B^{o(1)}\left(\frac{B^{11}}P+
 \frac{B^{5.5}\sqrt Q\,B^{6.5}}P+
 \frac{B^{5.5}}{\sqrt Q}\right)\ll B^{-20.46+o(1)} .
```

依[第 501 轮](501-shift-triangle.md)只在不超过中位数的事件上取平均，由第 486 轮得 (1)。下一步保留同一组三个仿射对应，分离共同的一项与三次单位根加权的两项，检查哪些项在两侧分别合计后会消失。

[ThreeOffsetsB.lean](../lean/ThreeOffsetsB.lean) 的 `B33.btofx_filter`、`B33.btofx_two`、`B33.btofx_three`、`B33.btofx_center`、`B33.btofx_square`、`B33.btofx_budget` 核验余弦权展开、两点残项、精确三等分恒等式、中心化、平方吸收与指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ThreeOffsetsB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
