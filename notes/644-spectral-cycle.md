# 六次迹中移出全部重复列对

**第 644 轮，2026-12-19。** 沿用[第 643 轮](643-spectral-tail.md)的列矩阵 $`E`$。令 $`S_6`$ 是下式的带符号和，$`i_7=i_1`$，每个 $`i_j`$ 是由两个不同短频率组成的无序对。

```math
 S_6=\sum_{\substack{i_1,\ldots,i_6\ {\rm distinct}\\[2pt]
 |\bigcup_j i_j|\ge9}}
 E_{i_1i_2}\cdots E_{i_6i_1}.
```

本轮证明的纸面归约是

```math
 \boxed{\mathbb E_q S_6\ll_\circ Q^3K^8 B^2
 \quad\Longrightarrow\quad
 \mathbb E_q A_{\rm orig}^2\ll_\circ B^{-p-0.15}.}
```

左侧只需上界，尚未取得。六个列对可以共享单个标量。

## 两次命中同一列对

固定素数。写 $`F=|E|`$ 为谱绝对值，$`T_j=\mathrm{tr}(F^j)`$。由非对角逐项界，

```math
 T_2\ll_\circ Q K^4,\qquad
 M=\max_i F_{ii}\le\max_i\sqrt{(E^2)_{ii}}\ll_\circ\sqrt Q K.
```

展开 $`T_6`$。对六个位置之间出现相等的事件作容斥。每个非空交集中，选一个相等条件，把循环切成两段。其余每个相等条件可独立用随机符号实现，给每个列对一个独立公平符号，在两个位置各乘一次，再取期望。因此只要一致地估计

```math
 \sum_i |X_{ii}Y_{ii}|,\qquad
 X=E D_1 E\cdots D_{r-1}E ,
```

其中 $`Y`$ 同形但有 $`6-r`$ 个因子 $`E`$，所有 $`D_j`$ 都是对角收缩。切口处的符号取模后消失。因 $`E_{ii}=0`$，只须 $`2\le r\le4`$。

令 $`b=4/(r-1)`$。有

```math
 \sum_i|X_{ii}|^b\le M^{b-1} T_5 . \qquad (1)
```

确实，写 $`X=F^{1/2} Z F^{1/2}`$，用 $`E`$ 的符号矩阵吸收两端的符号。$`Z`$ 中谱绝对值的总次数为 $`r-1`$，其余为收缩。对 $`v_i=F^{1/2}e_i`$ 用极分解柯西，再对正矩阵的谱权用凸性，得

```math
 |\langle v_i,Zv_i\rangle|^b\le
 \tfrac12 M^{b-1}\langle v_i,(|Z|^b+|Z^*|^b)v_i\rangle .
```

合计后用迹赫尔德，例如
$`\mathrm{tr}(F |Z|^b)\le\|F\|_5\|Z\|_{5b/4}^b\le T_5`$。最后一步对乘积用 Schatten 赫尔德，$`5b/4=5/(r-1)`$。这就证明了 (1)。

另一段的指数正是共轭指数。故全部重复列对的带符号贡献取模后至多

```math
 O(M T_5)\ll M T_2^{1/4} T_6^{3/4}.
```

这里先保留每段内部的求和，不能把六条边逐条取模。用幂比较吸收到左侧一半，代价为 $`O(M^4 T_2)\ll_\circ Q^3K^8`$。

## 六个互异列对

至多八个不同标量的部分只有 $`O_\circ(K^8)`$ 项，每项至多 $`O(Q^3)`$。因此
$`T_6/2\le S_6+O_\circ(Q^3 K^8)`$。假设所述上界，则前 $`H_0`$ 个正特征值总和按素数平均至多

```math
 O_\circ(H^{5/6}Q^{1/2}K^{4/3} B^{1/3}).
```

直接代入上轮的 $`\mathcal T`$ 界，再开根除以 $`L`$，此项指数加 $`p`$ 后为
$`p+x/4-d/12-5\kappa/6-\ell+1/6 < -0.153`$。其余两项由上轮不带 $`B^{2.8}`$ 的界处理。

作比较，若只知道 $`T_4\ll_\circ Q^2K^6`$，同样估前 $`H_0`$ 项的中心指数为 $`3\cdot51/4+85/2+3\cdot40/2=140.75`$，高于上轮充分条件的 $`138.8`$。这只说明该数值上界不够。下一步检查能否连共享一个标量的循环也移出。

[SpectralCycleB.lean](../lean/SpectralCycleB.lean) 的 `B33.bspecycle_six`、`B33.bspecycle_repeated`、`B33.bspecycle_size`、`B33.bspecycle_window` 核验六次幂比较、吸收不等式、余项规模及全窗指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SpectralCycleB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
