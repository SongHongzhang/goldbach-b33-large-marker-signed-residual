# 删边后补回对角，只保留少数大正特征值

**第 414 轮，2026-12-17。** 仍取最大伸缩。沿用[第 412 轮](412-frame-multiplicity.md)的 $r$ 和[第 413 轮](413-pair-overlap.md)的 $H=Q/j$。写 $E=B^{-5.07}$， $D_0=Q^2N$。以下只谈本片的充分条件 $\mathcal D\ll D_0rE$，要求对所有 $|\gamma_u|\le1$ 一致成立。

## 按边补对角

按 $e=u\bmod j$ 和 $h=(s,t)\bmod j$ 分块。一个块内，每个长整数位置 $(a,b)$ 给出一行，原平方是各行线性形式模平方之和。行内每个素数至多出现一次。令 $C_{e,h}$ 为上轮两次删选后只含非对角项的厄米矩阵，采用 $\gamma_e^* C_{e,h}\gamma_e$ 的次序。两个删选条件都对交换端点不变。每对端点之间至多一条边，故矩阵元模长至多为四。

若将遇到删边的整行都去掉，一行的平凡代价为 $O(N^2)$，此前的边数上界支付不了这个倍数。改为对每个被删的无序配对，向原平方加上 $|x-y|^2$，其中 $x,y$ 是该行中含权的两项。这样恰好消掉这对交叉项，另外增加两项的模平方。记 $D_{e,h}$ 为原对角加上全部补偿后的对角阵。于是

```math
 C_{e,h}+D_{e,h}\succeq0,\qquad
 \sum_{e,h}{\rm tr}\,D_{e,h}\ll D_0 r E .
```

原对角只花 $O(Q^2)$，其余按上轮删项数乘绝对常数。这里对角阵的系数不含 $\gamma$。

## 每块留下多少个方向

取

```math
 \tau=\frac{rHN}j E,\qquad
 W_{e,h}=\tau I+D_{e,h},\qquad
 K_{e,h}=W_{e,h}^{-1/2} C_{e,h} W_{e,h}^{-1/2}.
```

每个素数只属于一个 $e$，故新增对角总量至多 $O(j^2Q\tau)=O(D_0rE)$。以下暂略块下标。所有特征值至少为 $-1$。对每个 $\lambda>1$ 取标准正交特征向量 $v_\lambda$，重数分别计入，令 $Z$ 的列为 $\sqrt\lambda W^{1/2}v_\lambda$。保留区间以外的特征值都在 $[-1,1]$，所以

```math
 -W\preceq C-ZZ^*\preceq W .
```

固定 $u,h$，短向量至多 $O(N)$ 个。每个短向量对应 $O(Q/(ST))$ 个长位置，每行至多另有 $O(N)$ 个素数。因此每个顶点的度至多 $O(HN/j)$。块内至多 $O(H)$ 个顶点，从而

```math
 \#\{\lambda>1\}\le {\rm tr}\,K^2
 \ll \tau^{-2} H^2N/j
 =\frac{j}{Nr^2 E^2}
 \ll B^{15.842}/r^2 .
```

这里保留简单图性质才可将矩阵元的平方和按边数估计。每个 $e$ 横向拼接所有 $Z_{e,h}$ 为 $Z_e$，至多有 $O(B^{37.842}/r^2)$ 列。另有逐素数估计

```math
 (ZZ^*)_{uu}\le (W^{1/2}K^2W^{1/2})_{uu}
 =\sum_p |C_{up}|^2/W_{pp}\ll 1/(rE).
```

这是因为 $\lambda>1$ 时 $\lambda\le\lambda^2$。

## 共同素数权给出精确的范数目标

原平方与 $\sum_e\Vert Z_e^*\gamma_e\Vert_2^2$ 相差至多 $O(D_0 r E)$，误差来自上轮删边、对角及这里的谱截断。每个误差都对所有允许权一致成立。于是第 412 轮本片的条件等价于

```math
 \boxed{\sum_e\Vert Z_e\Vert_{2\to1}^2\ll D_0 r E .}\qquad (1)
```

确实各 $e$ 可独立取上确界，用有限维对偶即得。各 $h$ 不能独立取素数权，这正是先拼接的原因。这个等价只针对本片要求，没有证明它对冻结命题必要。

下一步比较两个不同短余类的列空间。先计两个图在同一素数对处的重合，检验仅凭重合数的正交估计够不够，并保留实际相位作对照。

[SimpleBlock.lean](../lean/SimpleBlock.lean) 的 `B33.spbl_patch`、`B33.spbl_floor`、`B33.spbl_tail`、`B33.spbl_entry`、`B33.spbl_width`、`B33.spbl_total`、`B33.spbl_ranges` 核验补偿、负谱下界、截断误差、矩阵元比较、维数及总预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SimpleBlock.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
