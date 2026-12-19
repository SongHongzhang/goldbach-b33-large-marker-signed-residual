# 分出完整四重相关的配等对角

**第 641 轮，2026-12-19。** 沿用[第 631 轮](631-dilation-moment.md)的 $`M_h`$ 和参数窗。记 $`\theta=\sqrt{Q/H}/K`$。逐素数有

```math
 \boxed{\frac1H\sum_h\|M_h\|_4^4\ll_\circ
 \frac1K+\frac Q{K^3}+\theta\ll_\circ\theta.} \qquad (1)
```

中心指数由 $`-20.5`$ 降为 $`-23`$。这里直接估计四次迹，避开[第 632 轮](632-partial-mass.md)末节对两份完整范数分别使用柯西的限制。

## 无序列对

在非零剩余类上取向量 $`a_h(x)=\mathbf1_{x\in h^2\mathcal I}`$，$`\mathcal I`$ 是第一频率盒。令 $`A=\sum_h a_h a_h^*`$。短频率在模素数下互异，所以 $`\mathrm{tr}(A)\ll_\circ HK`$。矩阵项 $`A(x,y)`$ 恰为第 631 轮的联合重数，由该轮碰撞计数 $`\|A\|_{\rm HS}\ll_\circ\sqrt H K`$。

设 $`c_0=b^2/g^2`$，令矩阵 $`U`$ 的列遍历第二频率盒中的无序异对 $`\{w,v\}`$，取

```math
 U_{x,\{w,v\}}=\mathcal K_q(c_0/(xw))\mathcal K_q(c_0/(xv)).
```

以 $`M_h^*M_h`$ 的平方范数展开。相同频率用二阶和逐点界，未归一时每行至多 $`O_\circ(K^3)`$。异对各出现两次，故

```math
 K^4\sum_h\|M_h\|_4^4
 =2\,\mathrm{tr}(A U U^*)+O_\circ(HK^3).
```

写 $`U^*U=D+E`$，$`D`$ 取对角。对角至多 $`O(Q)`$。不同列各自含两个不同频率，故四个参数不能两两配等。令 $`z=c_0/x`$，由第 631 轮式 (2) 及其后完整相关界，$`|E_{ij}|\ll\sqrt Q`$，从而 $`\|E\|_{\rm HS}\ll_\circ\sqrt Q K^2`$。

## 两种范数分别使用

取极分解 $`U=V(U^*U)^{1/2}`$。即使有零奇异值，$`V`$ 仍为收缩，$`UU^*=V(D+E)V^*`$。因 $`A`$ 半正定，

```math
 \mathrm{tr}(A U U^*)\le
 \|D\|_{\rm op}\mathrm{tr}(A)+\|E\|_{\rm HS}\|A\|_{\rm HS}
 \ll_\circ QHK+\sqrt Q K^2\sqrt H K .
```

除以 $`HK^4`$ 得 (1)。在全窗内 $`Q/K^3`$ 比 $`\theta`$ 至少再省 $`B^{5.24}`$。若对整个列格拉姆矩阵直接取平方范数，对角给 $`O_\circ(QK)`$，会恢复旧界。

取 $`q=71,97,131,181`$，$`c_0=1`$，两盒均取绝对值从 1 到 5 的有符号整数，$`1\le h\le13`$。比较未归一的行四次迹和列对展开的精确值，保留同对项，浮点差均小于 $`2\cdot10^{-12}`$。这里只核恒等式。

## 回到行平均

由于 $`\sum_{k,k'}|K C_h(k',k)|^2=K^2\|M_h\|_4^4`$，在[第 639 轮](639-row-degree.md)的度数估计中，可以直接用 (1)，不再要求先移出标记集。同频率和整除例外仍先移出。[第 640 轮](640-row-lift.md)的有限列权也适用。每端度数至多 $`D_0`$ 时，行平均平方中相应部分的绝对贡献至多

```math
 O_\circ(D_0\theta/(HL)).
```

取 $`D_0=B^{30.85}`$，指数加 $`2p`$ 后小于 $`-0.104`$。也可取 $`D_0=H/(LB^{9.12})`$，因为 $`2p+\log_B\theta-2\ell < 9.036`$。满盒按小分母合计后再取绝对值只得 $`O_\circ(\sqrt\theta/L)`$，中心指数 $`-22.5`$，离 $`-27`$ 仍差 4.5。下一步利用进位对两行的公因子作联合限制。

[ColumnTraceB.lean](../lean/ColumnTraceB.lean) 的 `B33.bcoltrace_norm`、`B33.bcoltrace_gram`、`B33.bcoltrace_window` 核验三项归一化、迹界合并与全窗指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ColumnTraceB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
