# 固定大素数处的移位，只平均两个局部移位

**第 468 轮，2026-12-17。** [上轮](467-row-difference.md)把有权矩阵化为行差上的无权变换。现在固定大素数处的移位，只在两个小素数处取平均。在相同小模数对的正频率满盒上，四次均值能省 $5.5$ 个指数单位，超过所需的 $5$。这不保证某个指定移位也有节省。

## 同时适用的范围

取 $55.99\le s\le56$， $Q=B^{85}$， $H=B^{107-s}$， $K=B^{s-16}$， $M=H^2/Q$， $P=K^4/Q$。固定 $s$。对区间 $[Q,2Q]$ 中的素数 $q$，除去占比至多 $B^{-8.96+o(1)}$ 的一批，以下结论同时适用于所有相异素数 $u,v\asymp B^{11}$。

用[第 457 轮](457-ratio-cost.md)的完整正频率盒和相位。按中国剩余定理把公共单位 $b$ 记为 $(b_q,b_u,b_v)$，局部移位 $\theta=(b_u,b_v)$ 在两个单位群上跑动。对每个非零比值 $\tau$ 可以任意指定 $b_q$，要求它不随 $\theta$ 变化。定义

```math
 L_\tau(\theta)=
 \sup_{|e_i|,|d_j|\le1}\left|\sum_{i,j}e_i d_j\chi_{Y_i}(Z_j)\right|.
```

这里行、列权都可以随全部参数改变。用 $\mathbb E_\tau$ 对非零比值取平均， $\Vert\cdot\Vert_p$ 对 $\theta$ 用**未归一化**的计数范数。则

```math
 \boxed{\left\|\mathbb E_\tau L_\tau\right\|_4
 \le\mathbb E_\tau\|L_\tau\|_4\ll MP.} \qquad (1)
```

单位对个数为 $\asymp B^{22}$，取归一化四次均值就得到 $O(MP B^{-5.5})$。甚至任选 $J$ 个不同的局部移位，对它们的均值至多为 $O(MP J^{-1/4})$。要省过 $t=2s-107$，取 $J\ge B^{4t+\delta}$ 即可，其中 $\delta>0$ 固定。

## 选定大素数

写 $D=(uv)^2$， $m_\tau(\lambda)$ 是四个局部余类为 $\lambda$ 的列数。由[第 460 轮式 (1)](460-local-rank.md)，对固定的 $u,v$，除去占比 $O(B^{o(1)}D/P)$ 的大素数即可要求

```math
 \mathbb E_\tau\mathcal V_{q\tau}\le P^2/D .
```

对 $O(B^{22})$ 对小素数取并，例外比例即如上，因 $P=B^{4s-149}\ge B^{74.96}$。对余下每个 $q$，列数均值逐类为 $O(P/D)$，故

```math
 \mathbb E_\tau\sum_\lambda m_\tau(\lambda)^2\ll P^2/D,\qquad
 \mathbb E_\tau m_\tau^2\ll P^2. \qquad (2)
```

第二式由柯西得出。不用逐比值筛选列数。

高度至多 $B^{37}$ 的比值直接用 $L_\tau\le n_\tau m_\tau$。按第 457 轮的短比值计数，其平均除以 $MP$ 至多为

```math
 B^{o(1)}\left(\frac{Q B^{37}}{HK^2}+\frac{B^{74}}{K^2}\right)
 \ll B^{-5.98+o(1)} .
```

取四范数付 $O(B^{5.5})$ 后仍足够。下文只在长比值上计数， $n_\tau\ll M$。

## 行差上平均局部移位

用上轮无权变换，写 $W_\tau=\sum_{i,l}|T_0(Y_i-Y_l)|$，则 $L_\tau^2\le m_\tau W_\tau$。先取一对行，要求行差在模 $u$ 的两个坐标不同时为零，模 $v$ 处也如此。固定这对行，变换作为 $\theta$ 的函数可写成

```math
 \sum_\lambda c_\lambda
 e_u(b_u A(\lambda_1,\lambda_2))e_v(b_v C(\lambda_3,\lambda_4)),
 \qquad |c_\lambda|\le m_\tau(\lambda) .
```

$\lambda$ 的顺序为 $k,k',w,w'$。取逆后 $A,C$ 分别是非零线性型，系数包括公共单位和相应行差。大素数处的相位已并入 $c_\lambda$，这正是固定 $b_q$ 的用处。给定两个线性型的值，至多有 $uv$ 个原像。将两个频率补到全部剩余类，正交和柯西给出

```math
 \|T_0(Y_i-Y_l)\|_2^2
 \le (uv)^2\sum_\lambda m_\tau(\lambda)^2 .
```

以三角不等式对这些行对合计，再用 (2)，它们对 $\mathbb E_\tau\Vert W_\tau\Vert_2$ 的贡献至多为 $O(M^2 P)$。这一步不要求行差首坐标互异。

## 局部退化行对

相同行对至多 $O(M)$ 个。其余若在模 $p=u$ 或 $v$ 的两个坐标都相同，则整数向量

```math
 ((h_i-h_l)/p,(h_i'-h_l')/p)
```

非零，长度至多常数乘 $H/p$，且它决定 $\tau$。每个向量至多有 $O(M)$ 个第一行。记两处退化情形的并集大小为 $R_\tau$，不含相同行，则

```math
 \mathbb E_\tau R_\tau\ll M H^2/(QB^{22})=M^2 B^{-22},
 \qquad R_\tau\ll M^2 .
```

因此 $\mathbb E_\tau R_\tau^2\ll M^4 B^{-22}$。平凡二范数至多为 $O(B^{11}m_\tau)$，故由 (2)，退化行对连同相同行的总贡献至多为

```math
 B^{11}\mathbb E_\tau (M+R_\tau)m_\tau
 \ll B^{11}(M+M^2 B^{-11})P\ll M^2 P .
```

最后对长比值用柯西，

```math
 \mathbb E_\tau\|L_\tau\|_4
 \le\left(\mathbb E_\tau m_\tau\right)^{1/2}
     \left(\mathbb E_\tau\Vert W_\tau\Vert_2\right)^{1/2}
 \ll MP .
```

加回短比值即得 (1)。对例外大素数，仍可用短比值计数和长比值上的 $n_\tau\ll M,\sum_\tau m_\tau\le 2K^4$ 得到平均 $O(MP)$ 的逐移位平凡界。

在原题中，两个小素数处的移位都来自同一个指定整数。即使 (1) 只允许 $O(B^{20})$ 个局部移位对的比值平均达到 $MP B^{-5}$，这个集合仍可能包含所需的一对。下一步检验当同一个整数在一条模 $q$ 等差数列上变化时，多个小素数对能否共用这个估计。不同小模数对之间的项也仍待估。

[LocalShiftGram.lean](../lean/LocalShiftGram.lean) 的 `B33.blsgz_fiber`、`B33.blsgz_pair`、`B33.blsgz_occupancy`、`B33.blsgz_main`、`B33.blsgz_moments`、`B33.blsgz_cut` 核验线性型纤维、逆元差、列数方差放缩、例外指数与开方。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/LocalShiftGram.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
