# 保留短坐标余类后，重复格基可全部删去

**第 411 轮，2026-12-17。** 考虑[第 408 轮式 (1)](408-frame-average.md)的所有长度片。令 $r=\max(1,S/T)\ll B^{5.12}$， $D_0=Q^2N$。对固定允许素数 $u$，一次表示是长短矩形内满足 $as+bt=u$ 的四元组，记

```math
z=a/t=-b/s\bmod u,\qquad h=(s,t)\bmod j,\qquad
G=\begin{pmatrix}a&-b\\t&s\end{pmatrix}.
```

固定 $z$ 时， $G$ 的两列恰成 $x\equiv zy\bmod u$ 这个格的一组有向基。两列在格内，行列式为 $u$，而同余核的指数也为 $u$。反过来要保留矩形和坐标非零条件。记表示数为 $\mu_u(z,h)$，并令 $\mu_u(z)=\sum_h\mu_u(z,h)$。

## 先不分余类

给定 $(s,t)$，必互素，且 $|s|\gg S$ 或 $|t|\gg T$。由[第 409 轮](409-fixed-line.md)的直线计数，表示至多 $O(Q/(ST))$ 个，故每个 $u$ 共 $O(Q)$ 个。斜率由 $(a,t)$ 确定，至多 $O(UT)=O(Q/r)$ 种。给定第一组基，第二组等于 $G H$，其中

```math
H=\begin{pmatrix}A_1&B_1\\C_1&D_1\end{pmatrix}\in{\rm SL}_2(\mathbb Z),
\quad |A_1|+|D_1|\ll1,\quad |B_1|\ll r,\quad |C_1|\ll 1/r.
```

各界直接用 $G^{-1}$，例如左下角分子至多 $O(UT)$，右上角至多 $O(VS)$。故 $\mu_u(z)\ll r$， $\sum_z\mu_u(z)^2\ll Qr$。每个素数都可任选至多 $\lfloor QB^{-5.14}/r\rfloor$ 个斜率，删去其全部表示。

## 加回两个余类

两基给同一个 $h$ 要求 $(t,s)(H-I)\equiv0\bmod j$。右乘伴随矩阵并利用 $(s,t)=1$ 得 $j\mid 2-A_1-D_1$。因对角元有界，充分大时迹为二。实际有

```math
\sum_{z,h}\mu_u(z,h)(\mu_u(z,h)-1)
 \ll Qr\,\tau(j)/j\ll Q B^{-5.87} .\qquad (1)
```

若 $C_1\ne0$，则 $r$ 有界，只有有界多种 $H$。固定 $t$，第一列要求 $C_1s\equiv(1-A_1)t\bmod j$，可选 $O(S/j)$ 个 $s$，这里 $S/j\gg1$。乘回每个短向量的直线计数得 $O(Q/j)$。

若 $C_1=0$，由行列式和迹， $A_1=D_1=1$。非恒等要求 $0 < |B_1|\ll r$ 且 $j\mid B_1t$。非零 $t$ 至多 $O(T(B_1,j)/j)$ 个。用 $\sum_{1\le k\ll r}(k,j)\ll r\tau(j)$，数完 $s$ 再用直线计数即得 (1)。这里 $j\ge B^{10.9999}$， $\tau$ 是正约数个数。故分余类后的二次矩等于一次矩加至多 (1) 的误差。

删除所有 $\mu_u(z,h)>1$ 的项，其数目不超过 (1)。与上面的删斜率同时做也可以。原平方展开时一个表示至多与 $O(N)$ 个表示配对，每项由素模 Weil 界控制。因此改变至多 $O(D_0 B^{-5.14})$。这是在原平方内按表示删项。

## 对偶中的缺口

在保留下来的矩形中，以 $R'$ 表示删后的和， $\mathcal D'$ 为它的平方和。对任意数组 $v_{a,b,h}$，有

```math
\sum_{a,b,h} R'_{a,b}(h)\overline{v_{a,b,h}}
 =\sum_u\gamma_u\sum_{z,h}^{\rm retained}
 \mathcal K_u(Ajz)e(\xi s+\eta t)\overline{v_{a,b,h}} .
```

右边每个 $(u,z,h)$ 唯一决定全部坐标。若直接用柯西，第一因子平方至多 $O(Q^2)$，第二因子平方至多 $O(N\Vert v\Vert_2^2)$。取 $v=R'$ 仍只得 $\mathcal D'\ll D_0$。下一步固定两个不同素数，利用它们在同一个 $(a,b,h)$ 处出现的条件，检查能否省掉这个 $N$ 中的大部分。

[SlopeFrames.lean](../lean/SlopeFrames.lean) 的 `B33.zbfr_lattice`、`B33.zbfr_transition`、`B33.zbfr_inverse`、`B33.zbfr_trace`、`B33.zbfr_shear`、`B33.zbfr_cost`、`B33.zbfr_tail` 核验斜率格的整数张成、换基行列式、系数公式、迹约束、剪切、删项代价与指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SlopeFrames.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
