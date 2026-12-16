# 依第一素数变化的投影需要多宽的频谱

**第 422 轮，2026-12-17。** 取[上轮](421-square-covariance.md)的主尺度坐标集 $\mathcal M$，令 $d=\lfloor r B^{6.15}\rfloor$， $H=Q/j,\ M=jN$。写 $c=(p-u)/j$，在允许的同类异素数对上取

```math
 Y_{u,p}(m)=\sqrt{M/|m|}\,\mathcal K_p(-Cc/m)
 =\sqrt{M/|m|}\,\mathcal K_p(Cu/(jm)).
```

取每对任意秩至多 $d$ 的正交投影 $P_{u,p}$，先不要求使用共同的清单。以下只估计第二端自身的投影能量。这比[第 420 轮](420-frame-mask.md)删除投影时允许的选择更自由。

## 各矩阵元独立选频

固定 $p$，令 $c$ 走 $I=[-H,H]\cap\mathbb Z$，长度 $L$。当 $u=p-jc$ 不允许或等于 $p$ 时矩阵补零，向量仍用第一式。对每个矩阵元按 $c$ 在连续 $L$ 点上作归一化傅里叶展开，系数记作 $\widehat P_{mn}(h)$。则

```math
 \sum_{m,n,h}|\widehat P_{mn}(h)|^2
 =L^{-1}\sum_c {\rm tr}(P_{u,p})\le d .
```

对每个 $m\ne n$，独立保留任意至多 $R=\lfloor B^{51.5}\rfloor$ 个频率，对角元全部保留。记反演后为 $P^{(0)}$。它未必为投影，也不必非负。则

```math
 \left|\sum_{c\in I}Y_{u,p}^* P^{(0)}_{u,p}Y_{u,p}\right|
 \ll H d+M\sqrt{Q R d}\log Q
 \ll HM B^{-0.11}. \qquad (1)
```

对角用核有界和迹。其余每个频率按[第 418 轮](418-reciprocal-shift.md)的乘积变换及[第 419 轮](419-gap-band.md)的完成估计，花 $O(\sqrt Q\log Q)$ 乘系数模。共 $O(M^2R)$ 项，柯西即得。这里 $Q R d/H^2\ll B^{-0.22}$ 且有固定余量。注意 (1) 必须在补零前选定的整段上合计，不能在频率截断后再删掉非素数项。

若原投影覆盖上轮总能量的固定正比例，即使每处保留最大的 $R$ 个频率，其余系数也必须满足

```math
 \sum_p\sum_{m\ne n}\sum_{h\ {\rm omitted}}
 |\widehat P_{mn}(h)|^2\gg Q/(\log Q)^4 .
```

确实 (1) 合计后可忽略。余项按矩阵元平方和的柯西和 Parseval 估计，另一个因子平方为 $\sum_{p,c}\Vert Y_{u,p}\Vert^4\ll QHM^2$，比较 $QHM/(\log Q)^2$ 即得。此下界与总上界 $O(Qd)$ 仍相容。

## 把另一端的素数也固定

对固定 $p$，不带投影时由第 419 轮的算子范数界和迹界，

```math
 \sum_{u,u'}|\langle Y_{u,p},Y_{u',p}\rangle|^2
 \ll H^2 M .
```

确实矩阵 $\sum_u Y_{u,p}Y_{u,p}^*$ 的范数为 $O(H)$，其迹为 $O(HM)$。先补齐差商区间合法，因为每个增加项都是半正定的。这里可只取允许的 $u,u'$。

现在回到每个第一素数各选投影的情形。对每个 $u$ 任选 $\theta_{u,m}$，写 $Z_{u,p}(m)=e(\theta_{u,m}c)Y_{u,p}(m)$。对各 $u$ 取秩至多 $d$ 的投影 $P_u$，令 $G_u=\sum_p Z_{u,p}Z_{u,p}^*$。有

```math
 \left(\sum_u {\rm tr}(P_u G_u)\right)^2
 \le Qd\sum_u{\rm tr}(G_u^2)
 = Qd\sum_{u,p,p'}|\langle Z_{u,p},Z_{u,p'}\rangle|^2 .
```

因此若覆盖固定正比例，右侧最后一个三重和至少为常数乘 $QH^2M^2/(d(\log Q)^4)$。重复素数 $p=p'$ 至多花 $O(QHM^2)$，展开内积后 $m=n$ 至多花 $O(QH^2M)$，均可忽略。剩余的交叉项包含

```math
 \sum_{m\in\mathcal M} \frac M{|m|}
 e(\theta_{u,m}(p-p')/j)
 \mathcal K_p(Cu/(jm))\mathcal K_{p'}(Cu/(jm)).
```

此处固定的是 $u$，不能套用上面固定 $p$ 的结论。即使所有调制为零，先固定不同的 $p,p'$，对 $u$ 在同类中完成，按两个素模的乘积变换逐频率估计，尺度为 $\sqrt{pp'}\log(pp')$，仍长于 $H$。这里限于 $m\ne n$，两个素模的局部零频均为负一。没有得到单个 $u$ 任取投影的排除结论。

下一步直接比较两端的带符号积。先在没有短向量限制的伸缩平方上，按每个行列式指标对素数权施加调制，核对哪些共同频率或共同子空间可以用两端的不同正交方向控制。

[EdgeCovariance.lean](../lean/EdgeCovariance.lean) 的 `B33.edcv_reverse`、`B33.edcv_gram`、`B33.edcv_trace`、`B33.edcv_cost`、`B33.edcv_diag`、`B33.edcv_tail`、`B33.edcv_exp` 核验变模参数、两种平方的次序、柯西、频率与重复素数的预算、余项吸收和指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/EdgeCovariance.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
