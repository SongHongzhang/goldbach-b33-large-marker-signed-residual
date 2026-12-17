# 两个方向可以分别作一维仿射匹配

**第 508 轮，2026-12-17。** [第 507 轮](507-one-graph.md)让左边的方向对决定右边的方向对。现在可以要求右边的每个方向只由左边对应的那一个方向决定。为处理共用一个输入的项，需要用回[第 486 轮](486-scalar-mean.md)的算子范数。

## 结论

沿用上轮的 $`C_{x,y}=C_j`$、$`S`$、$`W`$ 和全部限制，仍为同对正频率满盒，$`55.99\le s\le56`$。取两个独立仿射函数 $`f(x)=ax+b`$、$`g(y)=cy+d`$，再取独立的平面仿射函数 $`L(x,y)`$。取上轮的公共整数参数，限制两个斜率对所用各素数均非零。令 $`l_0=\lceil q B^{-26}\rceil`$、$`R=q/l_0`$，定义

```math
 Z=q^2 R\sum_{x,y:\ 0\le L(x,y)< l_0}
 C_{x,y}\overline{C_{f(x),g(y)}},\qquad
 Y^\omega=\sup_{\beta,\ \Vert e\Vert_2^2=M}\sqrt{[\Re Z]_+}.
```

允许直接取 $`l_0=q`$、$`R=1`$，去掉平面取样。固定整数 $`N`$，记原组平均为 $`\mathbb E_{\rm gr}`$，置零规则不变。则

```math
 \boxed{G(N)\ll B^{-5.11+o(1)}
 +\left(\frac{\mathrm{med}_\omega\,\mathbb E_{\rm gr}Y^\omega}
 {M^3P^2}\right)^{1/4}.} \qquad (1)
```

两条一维匹配并不使所有输入对的像两两独立。下面将只共用一个方向造成的误差吸收到待估量中。

## 先合计另一方向

固定局部标量 $`\beta`$。写 $`C_{x,y}=e^*B_{xy}e`$，矩阵条目含中间行和两列的求和，保留全部星号限制。设 $`V`$ 为原相位矩阵，$`J=VV^*`$，$`\lambda=\max_\beta\Vert J\Vert_{\rm op}`$，$`X=\lambda/(MP)`$，$`\rho=B^{-11}`$。有

```math
 \Vert B_{xy}\Vert_F\ll M^2 d_x d_y,\qquad
 \left\Vert\sum_y B_{xy}\right\Vert_F\ll M^2P d_x(X+\rho).
 \qquad (2)
```

这里用条目平方和开根号的范数。第一式直接计数。第二式的交换版本由共轭反转得到。

固定第一列编号 $`p`$，方向为 $`x`$，列向量为 $`V_p`$。不加星号时，合计中间行和第二列得到 $`V_p V_p^* J`$。它的范数至多 $`\Vert V_p\Vert_2^2\lambda\ll M\lambda`$。将只涉及两个端点和 $`p`$ 的限制全部施加，相应条目置零，范数不增。

对余下任一条目，记端点为 $`i,r`$，中间行为 $`l`$，第二列为 $`k`$。还须移出的 $`(l,k)`$ 至多 $`O(MP\rho)`$ 个。逐项核对如下。

- 先数只需再看 $`l`$ 的限制。逐坐标重合、过原点共线、三行共线、与第一列的内积或差内积为零，都只给行点有限条直线。端点已有不同坐标，第一列点非零。
- 再固定合格的 $`l`$。第二列的坐标重合、与第一列过原点共线、行点或行差与第二列或列差正交，以及两处的总相位为零，各只给列点有限条直线。总相位对第二列的系数是 $`R_l-R_r`$，在两处均非零。其他法向量由非零的行点、行差或第一列点给出。
- 这些正是[第 484 轮](484-mixed-path.md)、[第 485 轮](485-orthogonal-blocks.md)及第 486 轮的具体限制。每条直线上的行列数分别为 $`O(M\rho)`$ 与 $`O(P\rho)`$，用[第 483 轮](483-inverted-lines.md)和第 485 轮的删组删行条件。没有加入额外的层间限制。

故矩阵改动的范数至多 $`O(M^2P\rho)`$。对方向为 $`x`$ 的第一列求和即得 (2)。这里先固定一列，再施加只涉及该列和端点的限制，避免误把整项置零的代价当作逐条目都省 $`\rho`$。

## 分开处理四项

用 $`u,v`$ 仍表示两个小素数。先在模域全参数下计算。设

```math
 F_{xx'}=q\mathbf1_{f(x)=x'},\quad
 H_{yy'}=q\mathbf1_{g(y)=y'},\quad
 U_{xy}=R\mathbf1_{0\le L(x,y)< l_0}.
```

展开 $`Z-|S|^2`$，系数差为

```math
 FHU-1=FH(U-1)+(F-1)(H-1)+(F-1)+(H-1).
```

先不与端点权收缩，每个系数乘 $`B_{xy}\otimes\overline{B_{x'y'}}`$。端点权张量范数为 $`M^2`$。对矩阵或张量系数 $`T`$ 有

```math
 \mathbb E\left\Vert\sum_{x,x'}(F_{xx'}-1)T_{xx'}\right\Vert_F^2
 \le q\sum_{x,x'}\Vert T_{xx'}\Vert_F^2 .
```

不同输入独立，同一输入只取一个输出，减去均值只减小二次矩。$`H`$ 也一样。写 $`D=\sum d_x^2`$。四项各自的张量二次矩满足下列估计。

1. 第一项先固定两个匹配。不同输入对的 $`U`$ 两两独立，方差至多 $`R`$。再对两个输出平均，使用 (2) 第一式，得 $`O(Rq^2 M^8D^4)`$。
2. 双中心项依次对两个匹配应用上式，得到 $`O(q^2M^8D^4)`$。
3. 两个单中心项分别先合计未匹配的方向，再用 (2) 第二式，均至多
```math
 O\left(q M^8P^4D^2(X+\rho)^4\right).
```

换回公共参数，限制斜率非零只损失常数，理由同[第 506 轮](506-three-offsets.md)。对每项先按至多 $`uv`$ 组标量对求平方和，再乘端点权范数。将所得偏差开方，用上轮的开方比较，得到逐组界

```math
 \frac{\mathbb E_\omega|Y^\omega-W|}{M^3P^2}
 \ll (uv)^{1/4}
 \left(\frac{q^{1/2}R^{1/4}D}{P^2}
 +\frac{q^{1/4}\sqrt D}{P}(X+\rho)\right).
```

## 吸收共用一侧的代价

记 $`w=\mathbb E_{\rm gr}W/(M^3P^2)`$。第 486 轮式 (1) 给出 $`\mathbb E_{\rm gr} X^2\ll w+\rho^2`$。对 $`\sqrt D`$ 和 $`X+\rho`$ 用柯西，只需 $`\mathbb E_{\rm gr}D\ll P B^{o(1)}`$。再在取样量的组平均不超过其中位数的事件上平均，得

```math
 w\le\frac{\mathrm{med}_\omega\,\mathbb E_{\rm gr}Y^\omega}{M^3P^2}
 +O\left(B^{-20.46+o(1)}
 +\sqrt{B^{-21.46+o(1)}(w+\rho^2)}\right).
```

根号中的系数来自 $`B^{11}\sqrt Q/P`$。由平方不等式吸收 $`w/2`$，因 $`\rho^2=B^{-22}`$，用第 486 轮得 (1)。这里得到的是可吸收的误差，没有把上轮的双向绝对误差界照搬到单中心项。

在两个方向各自匹配后，仍需得到 $`\mathrm{med}_\omega\,\mathbb E_{\rm gr}Y^\omega\ll B^{517-6s-\delta}`$，$`\delta>0`$。下一步检验能否让两个方向共用同一个低次多项式，保留交换两列的对称性。

[SplitGraphB.lean](../lean/SplitGraphB.lean) 的 `B33.bsgxt_parts`、`B33.bsgxt_tensor`、`B33.bsgxt_outer`、`B33.bsgxt_line`、`B33.bsgxt_absorb`、`B33.bsgxt_range` 核验中心化分解、张量重排、外积平方和、直线的单坐标唯一性、误差吸收及指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SplitGraphB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
