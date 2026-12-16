# 同模二阶和在四个顶点上的对齐

**第 426 轮，2026-12-17。** [上轮](425-vertex-character.md)删掉的是同一短区间上相关过大的特征对。本轮检验能否只用每个顶点单独的估计删去原整数指标的相等、相反两类。以下模型保留二阶和、素数标号、每个顶点共用一个指标的结构，改变模数和参数。结论仅限这个模型。

## 同一个模数，四种伸缩

仍取最大伸缩和对称全组 $\mathcal J$。取一个模 $j$ 的类中 $N=H B^{o(1)}$ 个标号，平分成四组，组号 $s_u\in\lbrace 1,-1,2,-2\rbrace$。可用倍长区间中的素数作标号，选含素数最多的单位类再舍去至多三个即可，因总素数数目为 $Q^{1+o(1)}$。另取素数 $w>2Q$ 且 $w\asymp Q$。用同一个模 $w$ 单位 $A$，令

```math
 f_{up}(a)=\mathcal K_w(Ap/(s_u a)),\qquad a\in\mathcal J.
```

先保留自环。对每个固定 $u$，在同一剩余类全段里这是平移后公差非零的[第 419 轮](419-gap-band.md)矩阵，列参数互异，故仍有逐列调制的近等距上界。乘法完整变换也不变。但各顶点的模数相同，系数可依组号而变。

写 $L_i(p)=\mathcal K_w(Ap/i)$，指标集取 $\mathcal I=\bigcup_s s\mathcal J$。对组号 $t$ 令

```math
 M^t_{ik}=\frac4N\sum_{s_p=t}L_i(p)L_k(p),\qquad
 E^t=M^t-I .
```

可选同一 $A$ 使四组同时满足

```math
 \sum_i |E^t_{ii}|^2\ll J/N,\qquad
 \sum_{i,k}|E^t_{ik}|^2\ll J^2/N. \qquad (1)
```

确实，若 $i\ne k$，把组的指示函数与 $z\mapsto\mathcal K_w(z/i)\mathcal K_w(z/k)$ 在模 $w$ 乘法群上作相关。[第 423 轮](423-prime-projection.md)式 (1) 给出该算子的范数 $O(\sqrt w)$，因为特征基上至多再有一个取逆置换。故在所有单位 $A$ 上的平均平方为 $O(1/N)$。对角用[第 421 轮](421-square-covariance.md)式 (1)，其中系数为 $4/N$，参数 $p/i$ 互异，补入 $A=0$ 上的非负平方，最后将均值 $(w-1)/w$ 改成一，仍得同一上界。把四组的两个非负量各除以目标尺度求和，再取平均，便有共同选择。

## 全部指标的误差绝对可加

记四个顶点按环次序为 $u,p,v,q$，其指标为 $a,b,c,d$。为简记写 $i=s_u a,k=s_v c,h=s_p b,l=s_q d$。固定四个组号，独立均匀选标号。八个核之积的均值精确为

```math
 M^{s_p}_{ik}M^{s_q}_{ik}M^{s_u}_{hl}M^{s_v}_{hl}. \qquad (2)
```

前两项按 $(a,c)$ 合计，与 $\mathbf1_{i=k}$ 的差的绝对值之和为

```math
 O(J/\sqrt N+J^2/N)=O(D).
```

这里取 $D=J/\sqrt N+J^2/N$。把两个矩阵写成单位阵加误差，线性项只在对角，按 (1) 用柯西。二次项直接用两个矩阵的平方和。另一对同理。两个指示函数的各自总量至多 $J$，故 (2) 与两个指示函数乘积的总绝对误差为 $O(JD+D^2)$。再删去任意两标号相同的项，每个核有界，至多多花 $O(J^4/N)$。

因此对**任意**指标子集 $\mathcal D\subseteq\mathcal J^4$，四个互异标号上的四边和，按 $N^4$ 归一化，等于

```math
 \boxed{\mathbb E_{s_u,s_p,s_v,s_q}
 \sum_{\mathcal D}\mathbf1_{s_u a=s_v c}\mathbf1_{s_p b=s_q d}
 +O(J^2/\sqrt N+J^3/N+J^4/N).}
```

组号独立均匀。误差为 $O(B^{-4.36})$。换回[第 424 轮](424-edge-rectangle.md)的 $H^4$ 分母时整体乘 $(N/H)^4$，只影响次幂损失。

## 三种不同的主量

- 对面要求 $a=c$ 或单独要求 $a=-c$，分别固定 $s_u=s_v$ 或 $s_u=-s_v$，再取 $s_p=s_q$，就有 $\gg J^2$。相邻要求 $a=b$ 或 $a=-b$，四个组号全取一，得到 $\gg J$。
- 即使四个指标绝对值两两不同，也有 $\gg J^2$。取 $s_u=s_p=2,s_v=s_q=1$，取正整数 $M/16 < a < M/8$ 与 $M/3 < b < M/2$，则 $c=2a,d=2b$ 给出 $a < c < b < d$。
- 全部指标的主量至多 $J^2$，因为给定组号和 $a,b$ 后其余两指标已经确定。因此对面碰撞、无碰撞两类都可与总量同阶。

这排除了仅靠上述单端性质删掉整数碰撞或只保留无碰撞便得到节省的方案。不能把同模模型用于否定实际异模四次迹界。下一步回到真实素模，把单个乘法特征看成作用在两个邻点之间的一整张矩阵，比较逐项界和矩阵范数的代价。

[UniformVertex.lean](../lean/UniformVertex.lean) 的 `B33.unvt_cost`、`B33.unvt_tensor`、`B33.unvt_scale`、`B33.unvt_ratio`、`B33.unvt_budget` 核验逐项乘积和张量误差、不交指标的次序、比值平方与指数预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/UniformVertex.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
